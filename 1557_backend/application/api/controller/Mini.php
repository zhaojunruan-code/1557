<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\model\User;
use fast\Http;
use fast\Random;
use think\Request;

class Mini extends Api
{
    protected $noNeedLogin = ['getWechatMobile'];
    protected $noNeedRight = ['*'];

    protected $appid = '';
    protected $secret = '';

    protected $wechat_appid = '';
    protected $wechat_secret = '';

    protected $loginUrl = 'https://api.weixin.qq.com/sns/jscode2session?appid=%s&secret=%s&js_code=%s&grant_type=authorization_code';

    public function __construct(Request $request = null)
    {
        parent::__construct($request);
        $third = get_addon_config('third');
        $this->appid = $third['wechat']['min_id'];
        $this->secret = $third['wechat']['min_key'];
        $this->wechat_appid = $third['wechat']['app_id'];
        $this->wechat_secret = $third['wechat']['app_secret'];
    }

    // 小程序授权登录-手机号授权登录
    public function getWechatMobile()
    {
        $encryptedData = $this->request->get('encryptedData');
        $iv = $this->request->get('iv');
        $code = $this->request->get("code");
        $nick_name = $this->request->get('nick_name', '');
        $avatar_url = $this->request->get('avatar_url', '');

        if (!$encryptedData || !$iv) {
            $this->error('参数错误！');
        }
        if (strlen($iv) != 24) {
            $this->error('iv不正确！');
        }
        $params = [
            'appid' => $this->appid,
            'secret' => $this->secret,
            'js_code' => $code,
            'grant_type' => 'authorization_code'
        ];
        $result = Http::sendRequest("https://api.weixin.qq.com/sns/jscode2session", $params, 'GET');
        if (empty($result['ret'])) {
            $this->error("授权失败");
        }

        $json = (array)json_decode($result['msg'], true);
        $aesIV = base64_decode($iv);
        $aesCipher = base64_decode($encryptedData);
        $aesKey = base64_decode($json['session_key']);
        $re = openssl_decrypt($aesCipher, "AES-128-CBC", $aesKey, 1, $aesIV);
        $data = json_decode($re, true);
        if (empty($data)) {
            $this->error("配置参数错误");
        }

        $mobile = $data['phoneNumber'];
        $user = User::get(['mobile' => $mobile]);
        if (!empty($user)) {
            if ($user->status != 'normal') {
                $this->error(__('账号已被禁用~请联系管理员'));
            }
            //如果已经有账号则直接登录
            $ret = $this->auth->direct($user->id);
        } else {
            $nickname = !empty($nick_name) ? $nick_name : $mobile;
            $extend = [];
            if (!empty($avatar_url)) {
                $extend['avatar'] = $avatar_url;
            }
            $ret = $this->auth->register($nickname, Random::alnum(), '', $mobile, $extend);
        }

        if ($ret) {
            $data = ['userinfo' => $this->auth->getUserinfo()];
            $this->success(__('授权登录成功'), $data);
        } else {
            $this->error($this->auth->getError());
        }
    }

    // 小程序授权登录-再获取openid
    public function wechatLogin()
    {
        $code = $this->request->get('code', '');
        $nick_name = $this->request->get('nick_name', '');
        $avatar_url = $this->request->get('avatar_url', '');
        if (!$code) {
            $this->error('缺少必要参数code');
        }
        $url = sprintf($this->loginUrl, $this->appid, $this->secret, $code);
        $result = json_decode(file_get_contents($url), true);
        if (!$result || !isset($result['openid'])) {
            $this->error('获取sessionKey和openId时异常');
        }
        $openid = $result['openid'];
        User::where('id', $this->auth->id)->update([
            'openid' => $openid,
            'nickname' => $nick_name,
            'avatar' => $avatar_url,
        ]);

        $this->success('授权成功');
    }
}