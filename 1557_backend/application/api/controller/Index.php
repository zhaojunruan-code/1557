<?php

namespace app\api\controller;

use app\api\validate\IndexValidate;
use app\common\constant\ResponseCode;
use app\common\controller\Api;
use app\common\exception\UploadException;
use app\common\library\Upload;
use app\common\model\Attachment;
use app\common\model\User;
use fast\Http;
use fast\Random;
use OSS\OssClient;
use think\Db;
use think\Env;
use think\Exception;
use think\Log;
use think\Request;

/**
 * 首页接口
 */
class Index extends Api
{
    protected $noNeedLogin = ['index', 'upload', 'wechatLogin', 'wechatAuthLogin'];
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

    /**
     * 首页
     *
     */
    public function index()
    {
        $this->success(__('获取成功'));
    }

    public function getToken()
    {
        $is_debug = Env::get('app.debug');
        if (!$is_debug) {
            $this->error('请在开发模式下调试');
        }
        $user_id = $this->request->param('user_id', 1);
        $this->auth->direct($user_id);
        return $this->auth->getToken();
    }

    // 微信公众号授权登录
    public function wechatAuthLogin()
    {
        $code = input('code'); // 获取前端传递的 code

        if (empty($code)) {
            $this->error(__('参数错误'));
        }

        // 通过 code 获取 access_token 和 openid
        $url = "https://api.weixin.qq.com/sns/oauth2/access_token?appid={$this->wechat_appid}&secret={$this->wechat_secret}&code={$code}&grant_type=authorization_code";

        $response = file_get_contents($url);
        $data = json_decode($response, true);

        if (isset($data['errcode'])) {
            $this->error(__('请求失败'));
        }

        $accessToken = $data['access_token'];
        $openid = $data['openid'];

        // 根据 openid 获取用户信息
        $userInfoUrl = "https://api.weixin.qq.com/sns/userinfo?access_token={$accessToken}&openid={$openid}&lang=zh_CN";
        $userInfoResponse = file_get_contents($userInfoUrl);
        $userInfo = json_decode($userInfoResponse, true);
        Log::notice([
            'msg' => '获取用户信息',
            'data' => $userInfo,
        ],'wechatAuthCallback');
        if (isset($userInfo['errcode'])) {
            $this->error(__('授权失败'));
        }

        $user = User::get(['openid' => $openid]);
        if (!empty($user)) {
            if ($user->status != User::STATUS_1) {
                $this->error(__('账户异常~请联系管理员'));
            }
            // 直接登陆
            $res = $this->auth->direct($user->id);
        } else {
            //增加用户
            $ip = request()->ip();
            $time = time();
            $params = [
                'nickname' => $userInfo['nickname'],
                'salt' => Random::alnum(),
                'jointime' => $time,
                'joinip' => $ip,
                'logintime' => $time,
                'avatar' => $userInfo['headimgurl'],
                'loginip' => $ip,
                'prevtime' => $time,
                'openid' => $openid,
                'status' => User::STATUS_1,
                'audit_status' => 0,
            ];
            //账号注册时需要开启事务,避免出现垃圾数据
            Db::startTrans();
            try {
                $user = User::create($params, true);
                $this->auth->direct($user->id);
                //注册成功的事件
                Db::commit();
            } catch (Exception $e) {
                Db::rollback();
                $this->error('注册失败');
            }
        }
        $token = $this->auth->getToken() ?? '';

        if ($token) {
            $this->success('授权登录成功', $this->auth->getUserInfo() + ['token' => $token]);
        } else {
            $this->error('授权登录失败');
        }
    }

    // 小程序登录-先授权获取openid登录（可静默登录）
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
        $user = User::get(['openid' => $openid]);
        if (!empty($user)) {
            if ($user->status != User::STATUS_1) {
                $this->error(__('账户异常~请联系管理员'));
            }
            // 直接登陆
            $res = $this->auth->direct($user->id);
        } else {
            //增加用户
            $ip = request()->ip();
            $time = time();
            $params = [
                'nickname' => $nick_name,
                'salt' => Random::alnum(),
                'jointime' => $time,
                'joinip' => $ip,
                'logintime' => $time,
                'avatar' => $avatar_url,
                'loginip' => $ip,
                'prevtime' => $time,
                'openid' => $openid,
                'status' => User::STATUS_1,
                'audit_status' => 0,
            ];
            //账号注册时需要开启事务,避免出现垃圾数据
            Db::startTrans();
            try {
                $user = User::create($params, true);
                $this->auth->direct($user->id);
                //注册成功的事件
                Db::commit();
            } catch (Exception $e) {
                Db::rollback();
                $this->error('注册失败');
            }
        }
        $token = $this->auth->getToken() ?? '';

        if ($token) {
            $this->success('授权登录成功', $this->auth->getUserInfo() + ['token' => $token]);
        } else {
            $this->error('授权登录失败');
        }
    }

    // 小程序授权登录- 再获取微信手机号
    public function getWechatMobile()
    {
        $encryptedData = $this->request->get('encryptedData');
        $iv = $this->request->get('iv');
        $code = $this->request->get("code");
        $name = $this->request->get("name");
        $nick_name = $this->request->get('nick_name', '');
        $avatar_url = $this->request->get('avatar_url', '/assets/img/avatar');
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
        if ($result['ret']) {
            $json = (array)json_decode($result['msg'], true);
            $aesIV = base64_decode($iv);
            $aesCipher = base64_decode($encryptedData);
            $aesKey = base64_decode($json['session_key']);
            $re = openssl_decrypt($aesCipher, "AES-128-CBC", $aesKey, 1, $aesIV);
            $data = json_decode($re, true);
            if ($data) {
                $mobile = $data['phoneNumber'];
                User::where('id', $this->auth->id)->update([
                    'mobile' => $mobile,
                ]);
            } else {
                $this->error("配置参数错误");
            }
        } else {
            $this->error("授权失败");
        }
        $this->success('获取成功', $mobile);
    }

    // 阿里云上传
    public function upload()
    {
        $config = get_addon_config('alioss');
        $oss = new OssClient($config['accessKeyId'], $config['accessKeySecret'], $config['endpoint']);

        //检测删除文件或附件
        $checkDeleteFile = function ($attachment, $upload, $force = false) use ($config) {
            //如果设定为不备份则删除文件和记录 或 强制删除
            if ((isset($config['serverbackup']) && !$config['serverbackup']) || $force) {
                if ($attachment && !empty($attachment['id'])) {
//                    $attachment->delete();
                    //@author Gui @data 2022/1/20 @purpose 修改成为保存
                    $attachment->storage = 'alioss';
                    $attachment->save();
                }
                if ($upload) {
                    //文件绝对路径
                    $filePath = $upload->getFile()->getRealPath() ?: $upload->getFile()->getPathname();
                    @unlink($filePath);
                }
            }
        };

        $chunkid = $this->request->post("chunkid");
        if ($chunkid) {
            $action = $this->request->post("action");
            $chunkindex = $this->request->post("chunkindex/d");
            $chunkcount = $this->request->post("chunkcount/d");
            $filesize = $this->request->post("filesize");
            $filename = $this->request->post("filename");
            $method = $this->request->method(true);
            $key = $this->request->post("key");
            $uploadId = $this->request->post("uploadId");

            if ($action == 'merge') {
                $attachment = null;
                $upload = null;
                //合并分片
                if ($config['uploadmode'] == 'server') {
                    //合并分片文件
                    try {
                        $upload = new Upload();
                        $attachment = $upload->merge($chunkid, $chunkcount, $filename);
                    } catch (UploadException $e) {
                        $this->error($e->getMessage());
                    }
                }

                $etags = $this->request->post("etags/a", []);
                if (count($etags) != $chunkcount) {
                    $checkDeleteFile($attachment, $upload, true);
                    $this->error("分片数据错误");
                }
                $listParts = [];
                for ($i = 0; $i < $chunkcount; $i++) {
                    $listParts[] = array("PartNumber" => $i + 1, "ETag" => $etags[$i]);
                }
                try {
                    $ret = $oss->completeMultipartUpload($config['bucket'], $key, $uploadId, $listParts);
                } catch (\Exception $e) {
                    $checkDeleteFile($attachment, $upload, true);
                    $this->error($e->getMessage());
                }

                $result = json_decode(json_encode(simplexml_load_string($ret['body'], "SimpleXMLElement", LIBXML_NOCDATA)), true);
                if (!isset($result['Key'])) {
                    $checkDeleteFile($attachment, $upload, true);
                    $this->error("上传失败");
                } else {
                    $checkDeleteFile($attachment, $upload);
                    $this->success("上传成功", ['url' => "/" . $key, 'fullurl' => cdnurl("/" . $key, true)]);
                }
            } else {
                //默认普通上传文件
                $file = $this->request->file('file');
                try {
                    $upload = new Upload($file);
                    $file = $upload->chunk($chunkid, $chunkindex, $chunkcount);
                } catch (UploadException $e) {
                    $this->error($e->getMessage());
                }
                try {
                    //上传分片到OSS
                    $ret = $oss->uploadPart($config['bucket'], $key, $uploadId, ['fileUpload' => $file->getRealPath(), 'partNumber' => $chunkindex + 1]);
                } catch (\Exception $e) {
                    $this->error($e->getMessage());
                }

                $this->success("上传成功", "", [], 3, ['ETag' => $ret]);
            }
        } else {
            $attachment = null;
            //默认普通上传文件
            $file = $this->request->file('file');
            try {
                $upload = new Upload($file);
                $attachment = $upload->upload();
            } catch (UploadException $e) {
                $this->error($e->getMessage());
            }

            //文件绝对路径
            $filePath = $upload->getFile()->getRealPath() ?: $upload->getFile()->getPathname();

            $url = $attachment->url;

            try {
                $ret = $oss->uploadFile($config['bucket'], ltrim($attachment->url, "/"), $filePath);
                //成功不做任何操作
            } catch (\Exception $e) {
                $checkDeleteFile($attachment, $upload, true);
                $this->error("上传失败");
            }
            $checkDeleteFile($attachment, $upload);

            $this->success("上传成功", ['url' => $url, 'fullurl' => cdnurl($url, true)]);
        }
        return;
    }

    // 百度云上传
    public function bosUpload()
    {
        $config = get_addon_config('bos');
        $oss = new Bos();

        //检测删除文件或附件
        $checkDeleteFile = function ($attachment, $upload, $force = false) use ($config) {
            //如果设定为不备份则删除文件和记录 或 强制删除
            if ((isset($config['serverbackup']) && !$config['serverbackup']) || $force) {
                if ($attachment && !empty($attachment['id'])) {
                    $attachment->delete();
                }
                if ($upload) {
                    //文件绝对路径
                    $filePath = $upload->getFile()->getRealPath() ?: $upload->getFile()->getPathname();
                    @unlink($filePath);
                }
            }
        };

        $chunkid = $this->request->post("chunkid");
        if ($chunkid) {
            $action = $this->request->post("action");
            $chunkindex = $this->request->post("chunkindex/d");
            $chunkcount = $this->request->post("chunkcount/d");
            $filesize = $this->request->post("filesize");
            $filename = $this->request->post("filename");
            $method = $this->request->method(true);
            $key = $this->request->post("key");
            $uploadId = $this->request->post("uploadId");

            if ($action == 'merge') {
                $attachment = null;
                $upload = null;
                //合并分片
                if ($config['uploadmode'] == 'server') {
                    //合并分片文件
                    try {
                        $upload = new Upload();
                        $attachment = $upload->merge($chunkid, $chunkcount, $filename);
                    } catch (UploadException $e) {
                        $this->error($e->getMessage());
                    }
                }

                $etags = $this->request->post("etags/a", []);
                if (count($etags) != $chunkcount) {
                    $checkDeleteFile($attachment, $upload, true);
                    $this->error("分片数据错误");
                }
                $listParts = [];
                for ($i = 0; $i < $chunkcount; $i++) {
                    $listParts[] = array("partNumber" => $i + 1, "eTag" => $etags[$i]);
                }
                try {
                    $result = $oss->completeMultipartUpload($key, $uploadId, $listParts);
                } catch (\Exception $e) {
                    $checkDeleteFile($attachment, $upload, true);
                    $this->error($e->getMessage());
                }
                $result = json_decode($result, true);
                if (!isset($result['key'])) {
                    $checkDeleteFile($attachment, $upload, true);
                    $this->error("上传失败");
                } else {
                    $checkDeleteFile($attachment, $upload);
                    $this->success("上传成功", '', ['url' => "/" . $key, 'fullurl' => cdnurl("/" . $key, true)]);
                }
            } else {
                //默认普通上传文件
                $file = $this->request->file('file');
                try {
                    $upload = new Upload($file);
                    $file = $upload->chunk($chunkid, $chunkindex, $chunkcount);
                } catch (UploadException $e) {
                    $this->error($e->getMessage());
                }
                try {
                    $ret = $oss->uploadPart($key, $chunkindex + 1, $uploadId, $file->getRealPath());
                } catch (\Exception $e) {
                    $this->error($e->getMessage());
                }

                $etag = isset($ret[0]) ? $ret[0] : '';
                $this->success("上传成功", "", [], 3, ['ETag' => $etag]);
            }
        } else {
            $attachment = null;
            //默认普通上传文件
            $file = $this->request->file('file');
            try {
                $upload = new Upload($file);
                $attachment = $upload->upload();
            } catch (UploadException $e) {
                $this->error($e->getMessage());
            }

            //文件绝对路径
            $filePath = $upload->getFile()->getRealPath() ?: $upload->getFile()->getPathname();

            $url = $attachment->url;

            try {
                $ret = $oss->putObject($attachment->url, $filePath);
                //成功不做任何操作
            } catch (\Exception $e) {
                $checkDeleteFile($attachment, $upload, true);
                $this->error("上传失败");
            }
            $checkDeleteFile($attachment, $upload);

            // 记录云存储记录
            $data = $attachment->toArray();
            unset($data['id']);
            $data['storage'] = 'bos';
            Attachment::create($data, true);

            $this->success("上传成功", ['url' => $url, 'fullurl' => cdnurl($url, true)]);
        }
        return;
    }

    // 腾讯云上传
    public function cosUpload()
    {

        $config = get_addon_config('cos');
        $cos_config = array(
            'region' => $config['region'],
            'schema' => 'https', //协议头部，默认为http
            'credentials' => array(
                'secretId' => $config['secretId'],
                'secretKey' => $config['secretKey']
            )
        );
        $oss = new Client($cos_config);

        //检测删除文件或附件
        $checkDeleteFile = function ($attachment, $upload, $force = false) use ($config) {
            //如果设定为不备份则删除文件和记录 或 强制删除
            if ((isset($config['serverbackup']) && !$config['serverbackup']) || $force) {
                if ($attachment && !empty($attachment['id'])) {
                    $attachment->delete();
                }
                if ($upload) {
                    //文件绝对路径
                    $filePath = $upload->getFile()->getRealPath() ?: $upload->getFile()->getPathname();
                    @unlink($filePath);
                }
            }
        };

        $chunkid = $this->request->post("chunkid");
        if ($chunkid) {
            $action = $this->request->post("action");
            $chunkindex = $this->request->post("chunkindex/d");
            $chunkcount = $this->request->post("chunkcount/d");
            $filesize = $this->request->post("filesize");
            $filename = $this->request->post("filename");
            $method = $this->request->method(true);
            $key = $this->request->post("key");
            $uploadId = $this->request->post("uploadId");

            if ($action == 'merge') {
                $attachment = null;
                $upload = null;
                //合并分片
                if ($config['uploadmode'] == 'server') {
                    //合并分片文件
                    try {
                        $upload = new Upload();
                        $attachment = $upload->merge($chunkid, $chunkcount, $filename);
                    } catch (UploadException $e) {
                        $this->error($e->getMessage());
                    }
                }

                $etags = $this->request->post("etags/a", []);
                if (count($etags) != $chunkcount) {
                    $checkDeleteFile($attachment, $upload, true);
                    $this->error("分片数据错误");
                }
                $listParts = [];
                for ($i = 0; $i < $chunkcount; $i++) {
                    $listParts[] = array("PartNumber" => $i + 1, "ETag" => $etags[$i]);
                }
                try {
                    $result = $oss->completeMultipartUpload(array(
                            'Bucket' => $config['bucket'],
                            'Key' => $key,
                            'UploadId' => $uploadId,
                            'Parts' => $listParts
                        )
                    );
                } catch (\Exception $e) {
                    $checkDeleteFile($attachment, $upload, true);
                    $this->error($e->getMessage());
                }

                if (!isset($result['Key'])) {
                    $checkDeleteFile($attachment, $upload, true);
                    $this->error("上传失败");
                } else {
                    $checkDeleteFile($attachment, $upload);
                    $this->success("上传成功", '', ['url' => "/" . $key, 'fullurl' => cdnurl("/" . $key, true)]);
                }
            } else {
                //默认普通上传文件
                $file = $this->request->file('file');
                try {
                    $upload = new Upload($file);
                    $file = $upload->chunk($chunkid, $chunkindex, $chunkcount);
                } catch (UploadException $e) {
                    $this->error($e->getMessage());
                }
                try {
                    $params = array(
                        'Bucket' => $config['bucket'],
                        'Key' => $key,
                        'UploadId' => $uploadId,
                        'PartNumber' => $chunkindex + 1,
                        'Body' => $file->fread($file->getSize())
                    );
                    $ret = $oss->uploadPart($params);
                    $etag = $ret['ETag'];
                } catch (\Exception $e) {
                    $this->error($e->getMessage());
                }

                $this->success("上传成功", "", [], 3, ['ETag' => $etag]);
            }
        } else {
            $attachment = null;
            //默认普通上传文件
            $file = $this->request->file('file');
            try {
                $upload = new Upload($file);
                $attachment = $upload->upload();
            } catch (UploadException $e) {
                $this->error($e->getMessage());
            }

            //文件绝对路径
            $filePath = $upload->getFile()->getRealPath() ?: $upload->getFile()->getPathname();

            $url = $attachment->url;

            try {
                $ret = $oss->upload($config['bucket'], ltrim($attachment->url, "/"), $upload->getFile());
                //成功不做任何操作
            } catch (\Exception $e) {
                $checkDeleteFile($attachment, $upload, true);
                $this->error("上传失败");
            }
            $checkDeleteFile($attachment, $upload);

            $this->success("上传成功", ['url' => $url, 'fullurl' => cdnurl($url, true)]);
        }
        return;
    }

}
