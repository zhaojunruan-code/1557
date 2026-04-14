<?php

namespace app\api\validate;

class GroupValidate extends BaseValidate
{
    protected $rule = [
        'id|社区警务ID' => 'require|integer',
        'group_id|组织ID' => 'require|integer',
    ];

    protected $message = [
    ];

    protected $scene = [
        'detail' => ['id'],
        'join' => ['group_id'],
    ];
}
