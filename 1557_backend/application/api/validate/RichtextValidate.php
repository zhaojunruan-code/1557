<?php

namespace app\api\validate;

class RichtextValidate extends BaseValidate
{
    protected $rule = [
        'type|类型' => 'require|in:1,2,3',
    ];

    protected $message = [
    ];

    protected $scene = [
        'detail' => ['type'],
    ];
}
