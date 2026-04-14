<?php

namespace app\api\validate;

class UserValidate extends BaseValidate
{
    protected $rule = [
        'username|真实姓名' => 'require|max:32',
        'gender|性别' => 'require|in:0,1,2',
        'type|类别' => 'require',
        'mobile|联系方式' => 'require|mobile',
        'idNo|身份证号' => 'require|regex:/^\\d{15}(\\d{2}[0-9Xx])?$/',
        'groups_id|管辖单位' => 'require|integer',
        'job|职业' => 'require|max:255',
        'is_party|是否党员' => 'require|in:0,1',
    ];

    protected $message = [
    ];

    protected $scene = [
        'realname' => ['username', 'gender', 'type', 'mobile', 'idNo', 'groups_id', 'job', 'is_party'],
    ];
}
