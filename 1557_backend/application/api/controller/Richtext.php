<?php

namespace app\api\controller;

use app\api\validate\RichtextValidate;
use app\common\constant\ResponseCode;
use app\common\controller\Api;
use app\common\model\Config as ConfigModel;
use app\common\model\Richtext as RichtextModel;

/**
 * 富文本接口
 */
class Richtext extends Api
{
    protected $noNeedLogin = ['detail'];
    protected $noNeedRight = ['*'];

    /**
     * 富文本详情
     *
     * @ApiTitle (富文本详情)
     * @ApiSummary (根据类型获取富文本详情)
     * @ApiMethod (GET)
     * @ApiParams (name="type", type="integer", required=true, description="类型:1=用户协议,2=隐私政策,3=协会介绍")
     */
    public function detail(RichtextValidate $validate)
    {
        $params = $this->request->param();
        if (!$validate->scene(__FUNCTION__)->check($params)) {
            $this->error($validate->getError(), '', ResponseCode::VALIDATE_CODE_COMMON);
        }

        $detail = RichtextModel::where('type', (int)$params['type'])
            ->order('id desc')
            ->find();

        if (empty($detail)) {
            $this->error(__('No Results were found'));
        }

        if ((int)$params['type'] === 3) {
            ConfigModel::incrementCounter('stats_views_intro', '系统统计-协会介绍浏览数');
        }

        $this->success(__('获取成功'), $detail);
    }
}
