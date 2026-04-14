<?php

namespace app\common\model;

class Train extends Base
{
    // 开启自动写入时间戳字段
    protected $autoWriteTimestamp = 'int';

    // 定义时间戳字段名
    protected $createTime = 'createtime';
    protected $updateTime = 'updatetime';

    // 追加属性
    protected $append = [
    ];

    public function getImageAttr($value)
    {
        return !empty($value) ? cdnurl($value, true) : '';

    }
}
