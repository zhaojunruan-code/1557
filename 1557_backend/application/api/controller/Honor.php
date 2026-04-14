<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\model\Config as ConfigModel;
use app\common\model\Honor as HonorModel;

/**
 * 荣誉墙接口
 */
class Honor extends Api
{
    protected $noNeedLogin = ['index'];
    protected $noNeedRight = ['*'];

    /**
     * 荣誉墙列表
     *
     * @ApiTitle (荣誉墙列表)
     * @ApiSummary (获取荣誉墙列表)
     * @ApiMethod (GET)
     */
    public function index()
    {
        $list = HonorModel::where('status', 'normal')
            ->field('id,image')
            ->order('weigh desc,id desc')
            ->select();

        ConfigModel::incrementCounter('stats_views_honor', '系统统计-荣誉墙浏览数');

        $this->success(__('获取成功'), $list);
    }
}
