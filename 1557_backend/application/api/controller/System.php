<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\model\Config as ConfigModel;
use app\common\model\User as UserModel;

/**
 * 系统信息接口
 */
class System extends Api
{
    protected $noNeedLogin = ['info'];
    protected $noNeedRight = ['*'];

    /**
     * 系统信息
     *
     * @ApiTitle (系统信息)
     * @ApiSummary (获取义警注册数和总浏览数)
     * @ApiMethod (GET)
     */
    public function info()
    {
        $registerNum = UserModel::where('type', '0')
            ->where('is_real', '1')
            ->count();

        $totalViews = 0;
        $totalViews += ConfigModel::getIntValue('stats_views_intro');
        $totalViews += ConfigModel::getIntValue('stats_views_train');
        $totalViews += ConfigModel::getIntValue('stats_views_task');
        $totalViews += ConfigModel::getIntValue('stats_views_style');
        $totalViews += ConfigModel::getIntValue('stats_views_honor');
        $totalViews += ConfigModel::getIntValue('stats_views_group');

        $this->success(__('获取成功'), [
            'register_num' => (int)$registerNum,
            'total_views' => (int)$totalViews,
        ]);
    }
}
