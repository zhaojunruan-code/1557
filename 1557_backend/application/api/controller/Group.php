<?php

namespace app\api\controller;

use app\api\validate\GroupValidate;
use app\common\constant\ResponseCode;
use app\common\controller\Api;
use app\common\model\Config as ConfigModel;
use app\common\model\Group as GroupModel;
use app\common\model\User as UserModel;
use think\Db;
use think\Exception;

/**
 * 社区警务接口
 */
class Group extends Api
{
    protected $noNeedLogin = ['index', 'detail'];
    protected $noNeedRight = ['*'];

    /**
     * 社区警务列表
     *
     * @ApiTitle (社区警务列表)
     * @ApiSummary (获取社区警务列表)
     * @ApiMethod (GET)
     */
    public function index()
    {
        $list = GroupModel::where('status', 'normal')
            ->field('id,title,leader_name')
            ->order('weigh desc,id desc')
            ->select();

        ConfigModel::incrementCounter('stats_views_group', '系统统计-社区警务浏览数');

        $this->success(__('获取成功'), $list);
    }

    /**
     * 社区警务详情
     *
     * @ApiTitle (社区警务详情)
     * @ApiSummary (获取社区警务详情)
     * @ApiMethod (GET)
     * @ApiParams (name="id", type="integer", required=true, description="社区警务ID")
     */
    public function detail(GroupValidate $validate)
    {
        $params = $this->request->param();
        if (!$validate->scene(__FUNCTION__)->check($params)) {
            $this->error($validate->getError(), '', ResponseCode::VALIDATE_CODE_COMMON);
        }

        $detail = GroupModel::where('id', (int)$params['id'])
            ->where('status', 'normal')
            ->find();

        if (empty($detail)) {
            $this->error(__('No Results were found'));
        }

        $userList = UserModel::where('groups_id', (int)$detail->id)
            ->where('type', '0')
            ->where('status', 'normal')
            ->field('password,salt,token', true)
            ->order('id desc')
            ->select();

        $detail = $detail->toArray();
        $detail['user_list'] = collection($userList)->toArray();

        ConfigModel::incrementCounter('stats_views_group', '系统统计-社区警务浏览数');

        $this->success(__('获取成功'), $detail);
    }

    /**
     * 加入组织
     *
     * @ApiTitle (加入组织)
     * @ApiSummary (当前登录用户加入指定组织)
     * @ApiMethod (POST)
     * @ApiParams (name="group_id", type="integer", required=true, description="组织ID")
     */
    public function join(GroupValidate $validate)
    {
        $params = $this->request->param();
        if (!$validate->scene(__FUNCTION__)->check($params)) {
            $this->error($validate->getError(), '', ResponseCode::VALIDATE_CODE_COMMON);
        }

        $user = $this->auth->getUser();
        $groupId = (int)$params['group_id'];
        $userId = (string)$user->id;

        Db::startTrans();
        try {
            $group = GroupModel::lock(true)
                ->where('id', $groupId)
                ->where('status', 'normal')
                ->find();
            if (empty($group)) {
                throw new Exception(__('No Results were found'));
            }

            $oldGroupId = (int)($user->groups_id ?? 0);
            if ($oldGroupId && $oldGroupId !== $groupId) {
                $oldGroup = GroupModel::lock(true)->where('id', $oldGroupId)->find();
                if (!empty($oldGroup)) {
                    $oldUserIds = array_values(array_filter(explode(',', (string)$oldGroup->user_ids)));
                    $oldUserIds = array_values(array_diff($oldUserIds, [$userId]));
                    $oldGroup->save(['user_ids' => implode(',', $oldUserIds)]);
                }
            }

            $userIds = array_values(array_filter(explode(',', (string)$group->user_ids)));
            if (!in_array($userId, $userIds, true)) {
                $userIds[] = $userId;
            }

            $group->save(['user_ids' => implode(',', $userIds)]);
            $user->save(['groups_id' => $groupId]);

            Db::commit();
        } catch (Exception $e) {
            Db::rollback();
            $this->error($e->getMessage());
        }

        $this->success(__('加入成功'));
    }
}
