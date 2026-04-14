<?php

namespace app\api\validate;


use think\Validate;

class BaseValidate extends Validate
{

    //@author Gui @data 2022/7/5 @purpose 手机号验证
    protected function mobile($value){
        $preg_phone='/^1[3456789]\d{9}$/ims';
        if(preg_match($preg_phone,$value)){
            return true;
        }
        else{
            return false;
        }
    }

    //@author Gui @data 2022/7/5 @purpose 身份证验证
    function idCard($IDCard){
        $result['error']=0;//0：未知错误，1：身份证格式错误，2：无错误
        $result['flag']='';//0标示成年，1标示未成年
        $result['tdate']='';//生日，格式如：2012-11-15<br>　　　　　
        if(!preg_match("/^[1-9]([0-9a-zA-Z]{17}|[0-9a-zA-Z]{14})$/i",$IDCard)){
            //5.3以下
            $result['error']=1;
            return false;
        }else{
            if(strlen($IDCard)==18){
                $tyear=intval(substr($IDCard,6,4));
                $tmonth=intval(substr($IDCard,10,2));
                $tday=intval(substr($IDCard,12,2));
                if($tyear>date("Y")||$tyear<(date("Y")-100)){
                    $flag=0;
                }elseif($tmonth<0||$tmonth>12){
                    $flag=0;
                }elseif($tday<0||$tday>31){
                    $flag=0;
                }else{
                    $tdate=$tyear."-".$tmonth."-".$tday;
                    if((time()-mktime(0,0,0,$tmonth,$tday,$tyear))>18*365*24*60*60){
                        $flag=0;
                    }else{
                        $flag=1;
                    }
                }
            }elseif(strlen($IDCard)==15){
                $tyear=intval("19".substr($IDCard,6,2));
                $tmonth=intval(substr($IDCard,8,2));
                $tday=intval(substr($IDCard,10,2));
                if($tyear>date("Y")||$tyear<(date("Y")-100)){
                    $flag=0;
                }elseif($tmonth<0||$tmonth>12){
                    $flag=0;
                }elseif($tday<0||$tday>31){
                    $flag=0;
                }else{
                    $tdate=$tyear."-".$tmonth."-".$tday." 00:00:00";
                    if((time()-mktime(0,0,0,$tmonth,$tday,$tyear))>18*365*24*60*60){
                        $flag=0;
                    }else{
                        $flag=1;
                    }
                }
            }
        }
        $result['error']=2;//0：未知错误，1：身份证格式错误，2：无错误

        return $result['error'] ==2 ? true : false;
    }
    public function check($data, $rules = [], $scene = '')
    {
        $this->error = [];

        if (empty($rules)) {
            // 读取验证规则
            $rules = $this->rule;
        }

        // 分析验证规则
        $scene = $this->getScene($scene);
        if (is_array($scene)) {
            // 处理场景验证字段
            $change = [];
            $array  = [];
            foreach ($scene as $k => $val) {
                if (is_numeric($k)) {
                    $array[] = $val;
                } else {
                    $array[]    = $k;
                    $change[$k] = $val;
                }
            }
        }

        foreach ($rules as $key => $item) {
            // field => rule1|rule2... field=>['rule1','rule2',...]
            if (is_numeric($key)) {
                // [field,rule1|rule2,msg1|msg2]
                $key  = $item[0];
                $rule = $item[1];
                if (isset($item[2])) {
                    $msg = is_string($item[2]) ? explode('|', $item[2]) : $item[2];
                } else {
                    $msg = [];
                }
            } else {
                $rule = $item;
                $msg  = [];
            }
            if (strpos($key, '|')) {
                // 字段|描述 用于指定属性名称
                list($key, $title) = explode('|', $key);
            } else {
                $title = isset($this->field[$key]) ? $this->field[$key] : $key;
            }
            $title = __($title);

            // 场景检测
            if (!empty($scene)) {
                if ($scene instanceof \Closure && !call_user_func_array($scene, [$key, $data])) {
                    continue;
                } elseif (is_array($scene)) {
                    if (!in_array($key, $array)) {
                        continue;
                    } elseif (isset($change[$key])) {
                        // 重载某个验证规则
                        $rule = $change[$key];
                    }
                }
            }

            // 获取数据 支持二维数组
            $value = $this->getDataValue($data, $key);

            // 字段验证
            if ($rule instanceof \Closure) {
                // 匿名函数验证 支持传入当前字段和所有字段两个数据
                $result = call_user_func_array($rule, [$value, $data]);
            } else {
                $result = $this->checkItem($key, $value, $rule, $data, $title, $msg);
            }

            if (true !== $result) {
                // 没有返回true 则表示验证失败
                if (!empty($this->batch)) {
                    // 批量验证
                    if (is_array($result)) {
                        $this->error = array_merge($this->error, $result);
                    } else {
                        $this->error[$key] = $result;
                    }
                } else {
                    $this->error = $result;
                    return false;
                }
            }
        }
        return !empty($this->error) ? false : true;
    }
}