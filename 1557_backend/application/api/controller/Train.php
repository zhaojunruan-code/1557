<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\model\Config as ConfigModel;
use app\common\model\Train as TrainModel;

/**
 * 教育培训接口
 */
class Train extends Api
{
    protected $noNeedLogin = ['index'];
    protected $noNeedRight = ['*'];

    /**
     * 教育培训列表
     *
     * @ApiTitle (教育培训列表)
     * @ApiSummary (获取教育培训列表)
     * @ApiMethod (GET)
     */
    public function index()
    {
        $list = TrainModel::where('status', 'normal')
            ->field('id,image')
            ->order('weigh desc,id desc')
            ->select();

        ConfigModel::incrementCounter('stats_views_train', '系统统计-教育培训浏览数');

        $this->success(__('获取成功'), $list);
    }
}
