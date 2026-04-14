<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\model\Config as ConfigModel;
use app\common\model\Style as StyleModel;

/**
 * 义警风采接口
 */
class Style extends Api
{
    protected $noNeedLogin = ['index'];
    protected $noNeedRight = ['*'];

    /**
     * 义警风采列表
     *
     * @ApiTitle (义警风采列表)
     * @ApiSummary (获取义警风采列表)
     * @ApiMethod (GET)
     */
    public function index()
    {
        $list = StyleModel::where('status', 'normal')
            ->field('id,image')
            ->order('weigh desc,id desc')
            ->select();

        ConfigModel::incrementCounter('stats_views_style', '系统统计-义警风采浏览数');

        $this->success(__('获取成功'), $list);
    }
}
