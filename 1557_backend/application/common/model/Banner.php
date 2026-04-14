<?php

namespace app\common\model;


class Banner extends Base
{
    // 开启自动写入时间戳字段
    protected $autoWriteTimestamp = 'int';
    // 定义时间戳字段名
    protected $createTime = 'createtime';
    protected $updateTime = 'updatetime';
    // 追加属性
    protected $append = [
    ];

    public function getImageAttr($v)
    {
        return !empty($v) ? cdnurl($v, true) : '';
    }
}