<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\model\Banner as BannerModel;

/**
 * 轮播图接口
 */
class Banner extends Api
{
    protected $noNeedLogin = ['index'];
    protected $noNeedRight = ['*'];

    /**
     * 轮播图列表
     *
     * @ApiTitle (轮播图列表)
     * @ApiSummary (获取首页轮播图列表)
     * @ApiMethod (GET)
     */
    public function index()
    {
        $list = BannerModel::where('status', 'normal')
            ->field('id,image')
            ->order('weigh desc,id desc')
            ->select();

        $this->success(__('获取成功'), $list);
    }
}
