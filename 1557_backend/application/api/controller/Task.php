<?php

namespace app\api\controller;

use app\api\validate\TaskValidate;
use app\common\constant\ResponseCode;
use app\common\controller\Api;
use app\common\model\Config as ConfigModel;
use app\common\model\Enroll as EnrollModel;
use app\common\model\ScoreLog as ScoreLogModel;
use app\common\model\Task as TaskModel;
use app\common\model\User as UserModel;
use think\Db;
use think\Exception;

/**
 * 任务接口
 */
class Task extends Api
{
    const TYPE_ALL = '0';

    // index 不需要的原因是 任务列表 在不需要登录的时候 也可以查看
    protected $noNeedLogin = ['index', 'detail'];
    protected $noNeedRight = ['*'];

    /**
     * 任务列表
     *
     * @ApiTitle (任务列表)
     * @ApiSummary (获取任务列表)
     * @ApiMethod (GET)
     * @ApiParams (name="type", type="integer", required=true, description="类型:0=全部,1=待开始,2=进行中,3=已结束")
     * @ApiParams (name="is_me", type="integer", required=false, description="是否只看我自己的活动:0=否,1=是")
     */
    public function index(TaskValidate $validate)
    {
        $params = $this->request->param();
        if (!$validate->scene(__FUNCTION__)->check($params)) {
            $this->error($validate->getError(), '', ResponseCode::VALIDATE_CODE_COMMON);
        }

        $isMe = (int)($params['is_me'] ?? 0);
        if ($isMe === 1) {
            if (!$this->auth->isLogin()) {
                $this->error(__('Please login first'), null, 401);
            }

            $user = $this->auth->getUser();
            $query = TaskModel::alias('t')
                ->join('__ENROLL__ e', 'e.task_id = t.id', 'INNER')
                ->where('e.user_id', $user->id)
                ->where('e.status', 'normal')
                ->where('t.status', 'normal');

            if ((string)$params['type'] !== self::TYPE_ALL) {
                $query->where('t.type', (string)$params['type']);
            }

            $list = $query->field("
                t.*,
                e.id as enroll_id,
                e.task_id as enroll_task_id,
                e.user_id as enroll_user_id,
                e.group_id as enroll_group_id,
                e.flowstate,
                e.jointime,
                e.signtime,
                e.signouttime,
                e.weigh as enroll_weigh,
                e.status as enroll_status,
                e.createtime as enroll_createtime,
                e.updatetime as enroll_updatetime
            ")
                ->order('e.id desc')
                ->select();
        } else {
            $query = TaskModel::where('status', 'normal');
            if ((string)$params['type'] !== self::TYPE_ALL) {
                $query->where('type', (string)$params['type']);
            }

            $list = $query->order('weigh desc,id desc')->select();
        }

        ConfigModel::incrementCounter('stats_views_task', '系统统计-任务管理浏览数');

        $this->success(__('获取成功'), $list);
    }

    /**
     * 任务详情
     *
     * @ApiTitle (任务详情)
     * @ApiSummary (获取任务详情)
     * @ApiMethod (GET)
     * @ApiParams (name="id", type="integer", required=true, description="任务ID")
     */
    public function detail(TaskValidate $validate)
    {
        $params = $this->request->param();
        if (!$validate->scene(__FUNCTION__)->check($params)) {
            $this->error($validate->getError(), '', ResponseCode::VALIDATE_CODE_COMMON);
        }

        $detail = TaskModel::alias('t')
            ->leftJoin('__ENROLL__ e', "e.task_id = t.id AND e.status = 'normal'")
            ->where('t.id', (int)$params['id'])
            ->where('t.status', 'normal')
            ->field("
                t.id,
                t.images,
                t.title,
                t.leader_name,
                t.leader_mobile,
                t.starttime,
                t.endtime,
                t.address,
                t.detailcontent,
                t.score,
                t.createtime,
                COUNT(CASE WHEN e.flowstate <> 'cancel' THEN 1 END) AS join_num,
                COUNT(CASE WHEN e.flowstate IN ('signed','signedout') THEN 1 END) AS sign_num,
                COUNT(CASE WHEN e.flowstate = 'signedout' THEN 1 END) AS signout_num
            ")
            // 报名、签到、签退统计直接在详情查询内聚合，避免额外多次 count 查询。
            ->group('t.id')
            ->find();

        if (empty($detail)) {
            $this->error(__('No Results were found'));
        }

        $this->success(__('获取成功'), $detail);
    }

    /**
     * 报名活动
     *
     * @ApiTitle (报名活动)
     * @ApiSummary (当前登录用户报名指定活动)
     * @ApiMethod (POST)
     * @ApiParams (name="task_id", type="integer", required=true, description="活动ID")
     */
    public function join(TaskValidate $validate)
    {
        $params = $this->request->param();
        if (!$validate->scene(__FUNCTION__)->check($params)) {
            $this->error($validate->getError(), '', ResponseCode::VALIDATE_CODE_COMMON);
        }

        // 获取请求参数
        $user = $this->auth->getUser();
        $taskId = (int)$params['task_id'];
        $groupId = (int)($user->groups_id ?? 0);
        $now = time();

        // 使用数据库事务 保证数据库 操作要么一起成功，要么一起失败，不会只执行一半
        // 使用原因：防止并发出现脏数据
        Db::startTrans();
        try {
            // 查询是否存在该活动
            $task = TaskModel::lock(true)
                ->where('id', $taskId)
                ->where('status', 'normal')
                ->find();

            // 活动不存在则报错
            if (empty($task)) {
                throw new Exception(__('No Results were found'));
            }

            // 活动已结束   结束时间存在  && 结束时间 早于 当前时间
            if (!empty($task->endtime) && $task->endtime < $now) {
                throw new Exception('活动已结束，不能报名');
            }

            // 查询用户是否已报名
            $enroll = EnrollModel::lock(true)
                ->where('task_id', $taskId)
                ->where('user_id', $user->id)
                ->find();

            // 存在报名记录
            // flowstate  ==>  joined：已参加 / 已报名
            //                 signed：已签到
            //                 signedout：已签退
            //                 cancel：已取消
            if (!empty($enroll)) {
                // 状态是正常的 并且流程不是已取消 那么显示 已经报名
                if ($enroll->status === 'normal' && $enroll->flowstate !== 'cancel') {
                    throw new Exception(__('您已报名该活动'));
                }

                $enroll->save([
                    'group_id' => $groupId,
                    'flowstate' => 'joined',
                    'jointime' => $now,
                    'status' => 'normal',
                ]);
            } else {
                // 创建报名记录
                EnrollModel::create([
                    'task_id' => $taskId,
                    'user_id' => $user->id,
                    'group_id' => $groupId,
                    'flowstate' => 'joined',
                    'jointime' => $now,
                    'status' => 'normal',
                ], true);
            }

            Db::commit();               // 提交事务
        } catch (Exception $e) {
            Db::rollback();
            $this->error($e->getMessage());
        }

        $this->success(__('报名成功'));
    }

    /**
     * 活动签到
     *
     * @ApiTitle (活动签到)
     * @ApiSummary (当前登录用户签到指定活动)
     * @ApiMethod (POST)
     * @ApiParams (name="task_id", type="integer", required=true, description="活动ID")
     */
    public function sign(TaskValidate $validate)
    {
        $params = $this->request->param();
        if (!$validate->scene(__FUNCTION__)->check($params)) {
            $this->error($validate->getError(), '', ResponseCode::VALIDATE_CODE_COMMON);
        }

        $user = $this->auth->getUser();
        $taskId = (int)$params['task_id'];
        $now = time();

        Db::startTrans();
        try {
            $task = TaskModel::lock(true)
                ->where('id', $taskId)
                ->where('status', 'normal')
                ->find();
            if (empty($task)) {
                throw new Exception(__('No Results were found'));
            }
            if (!empty($task->starttime) && $task->starttime > $now) {
                throw new Exception('活动未开始，不能签到');
            }
            if (!empty($task->endtime) && $task->endtime < $now) {
                throw new Exception('活动已结束，不能签到');
            }

            $enroll = EnrollModel::lock(true)
                ->where('task_id', $taskId)
                ->where('user_id', $user->id)
                ->where('status', 'normal')
                ->find();

            if (empty($enroll) || $enroll->flowstate === 'cancel') {
                throw new Exception('您尚未报名该活动');
            }
            if ($enroll->flowstate === 'signed') {
                throw new Exception('您已签到该活动');
            }
            if ($enroll->flowstate === 'signedout') {
                throw new Exception('您已签退该活动，不能重复签到');
            }

            $enroll->save([
                'flowstate' => 'signed',
                'signtime' => $now,
            ]);

            Db::commit();
        } catch (Exception $e) {
            Db::rollback();
            $this->error($e->getMessage());
        }

        $this->success(__('签到成功'));
    }

    /**
     * 活动签退
     *
     * @ApiTitle (活动签退)
     * @ApiSummary (当前登录用户签退指定活动)
     * @ApiMethod (POST)
     * @ApiParams (name="task_id", type="integer", required=true, description="活动ID")
     */
    public function signout(TaskValidate $validate)
    {
        $params = $this->request->param();
        if (!$validate->scene(__FUNCTION__)->check($params)) {
            $this->error($validate->getError(), '', ResponseCode::VALIDATE_CODE_COMMON);
        }

        $user = $this->auth->getUser();
        $taskId = (int)$params['task_id'];
        $now = time();

        Db::startTrans();
        try {
            $task = TaskModel::lock(true)
                ->where('id', $taskId)
                ->where('status', 'normal')
                ->find();

            if (empty($task)) {
                throw new Exception(__('No Results were found'));
            }

            $startTime = (int)$task->starttime;
            $endTime = (int)$task->endtime;

            // 先判断活动时间，只有当前时间处于活动开始和结束之间，才允许签退。
            if ($startTime > 0 && $now < $startTime) {
                throw new Exception('活动未开始，不能签退');
            }
            if ($endTime > 0 && $now > $endTime) {
                throw new Exception('活动已结束，不能签退');
            }

            $enroll = EnrollModel::lock(true)
                ->where('task_id', $taskId)
                ->where('user_id', $user->id)
                ->where('status', 'normal')
                ->find();

            if (empty($enroll) || $enroll->flowstate === 'cancel') {
                throw new Exception('您尚未报名该活动');
            }
            if ($enroll->flowstate === 'joined') {
                throw new Exception('您尚未签到该活动，不能签退');
            }
            if ($enroll->flowstate === 'signedout') {
                throw new Exception('您已签退该活动');
            }

            $enroll->save([
                'flowstate' => 'signedout',
                'signouttime' => $now,
            ]);

            // 获取用户积分
            $taskScore = (int)$task->score;

            if ($taskScore > 0) {
                $userModel = UserModel::lock(true)->find($user->id);

                if (empty($userModel)) {
                    throw new Exception(__('No Results were found'));
                }
                // 获取当前积分
                $beforeScore = (int)$userModel->score;
                $afterScore = $beforeScore + $taskScore;

                // 签退成功后发放活动积分，并同步记录积分变更日志。
                $userModel->save([
                    'score' => $afterScore,
                    'level' => UserModel::nextlevel($afterScore),
                ]);

                ScoreLogModel::create([
                    'user_id' => $user->id,
                    'score' => $taskScore,
                    'before' => $beforeScore,
                    'after' => $afterScore,
                    'memo' => '活动签退获得积分: ' . $task->title,
                ], true);
            }

            Db::commit();
        } catch (Exception $e) {
            Db::rollback();
            $this->error($e->getMessage());
        }

        $this->success(__('签退成功'));
    }
}
