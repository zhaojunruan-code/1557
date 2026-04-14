<?php

namespace app\common\model;

class Task extends Base
{
    // 开启自动写入时间戳字段
    protected $autoWriteTimestamp = 'int';

    // 定义时间戳字段名
    protected $createTime = 'createtime';
    protected $updateTime = 'updatetime';

    // 追加属性
    protected $append = [
        'images_text',
        'starttime_text',
        'endtime_text',
        'createtime_text',
    ];

    public function getImagesAttr($value)
    {
        $images = [];
        if (!empty($value)) {
            $images = explode(',', $value);
            foreach ($images as &$image) {
                $image = cdnurl($image, true);
            }
        }
        return $images;
    }

    public function getImagesTextAttr($value, $data)
    {
        $images = [];
        if (!empty($data['images'])) {
            $images = explode(',', $data['images']);
            foreach ($images as &$image) {
                $image = cdnurl($image, true);
            }
        }
        return $images;
    }

    public function getStarttimeTextAttr($value, $data)
    {
        $value = $value ?: ($data['starttime'] ?? '');
        return is_numeric($value) ? date('Y-m-d H:i:s', $value) : $value;
    }

    public function getEndtimeTextAttr($value, $data)
    {
        $value = $value ?: ($data['endtime'] ?? '');
        return is_numeric($value) ? date('Y-m-d H:i:s', $value) : $value;
    }

    public function getCreatetimeTextAttr($value, $data)
    {
        $value = $value ?: ($data['createtime'] ?? '');
        return is_numeric($value) ? date('Y-m-d H:i:s', $value) : $value;
    }
}
