<?php

namespace app\api\validate;

class TaskValidate extends BaseValidate
{
    protected $rule = [
        'id'      => 'require|integer',
        'task_id' => 'require|integer',
        'type'    => 'require|in:0,1,2,3',
        'is_me'   => 'in:0,1',
    ];

    protected $message = [
    ];

    protected $scene = [
        'index'  => ['type', 'is_me'],
        'detail' => ['id'],
        'join'   => ['task_id'],
        'sign'   => ['task_id'],
        'signout' => ['task_id'],
    ];
}
