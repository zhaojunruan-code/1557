<?php
/**
 * Created by PhpStorm.
 * User: 阿桂
 * Date: 2021/11/6
 * Time: 11:08
 */

namespace app\api\validate;



class IndexValidate extends BaseValidate
{
    protected $rule = [
        'id'            => 'require',
        'page'          => 'require',
        'rows'          => 'require',
    ];

    protected $message = [

    ];

    protected $scene = [

    ];


}