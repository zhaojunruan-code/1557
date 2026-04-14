<?php

namespace app\common\model;

use think\db\Connection;
use think\db\Expression;
use think\Model;

/**
 * 新建一个中间类来专门处理翻译
 */
class Base extends Model
{


    public function __construct($data = [])
    {
        parent::__construct($data);
    }


    //处理翻译字段处理
    public function changeField($fields = false)
    {
        if (is_string($fields)) {
            $fields = explode(',', $fields);
        }
        if (!$fields) {
            $fields = self::getTableFields();
        }
        $need_del_key = [];
        foreach ($fields as $k => $v) {
            //判断是否存在+_的字段，则用别名替换原字段
            if (in_array($v.'_', $fields)) {
                $v_ = $v . '_';
                if (session('833lang')) {
                    $fields[] = "$v_ as $v";
                }

                $need_del_key[] = array_search($v_, $fields);
            }
        }
        //删除不需要显示的字段
        foreach ($need_del_key as $k => $v) {
            unset($fields[$v]);
        }
        self::field($fields);
        return $this;

    }

    //静态方法
    public static function changeFieldStatic($fields = false)
    {
        if (is_string($fields)) {
            $fields = explode(',', $fields);
        }
        if (!$fields) {
            $fields = self::getTableFields();
        }
        $need_del_key = [];
        foreach ($fields as $k => $v) {
            //判断是否存在+_的字段，则用别名替换原字段
            if (in_array($v.'_', $fields)) {
                $v_ = $v . '_';
                if (session('833lang')) {
                    $fields[] = "$v_ as $v";
                }

                $need_del_key[] = array_search($v_, $fields);
            }
        }
        //删除不需要显示的字段
        foreach ($need_del_key as $k => $v) {
            unset($fields[$v]);
        }
        return  self::field($fields);
    }

}
