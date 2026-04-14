<?php

namespace app\index\controller;

use app\common\controller\Frontend;

class Index extends Frontend
{

    protected $noNeedLogin = '*';
    protected $noNeedRight = '*';
    protected $layout = '';

    public function index()
    {
        $isMobile = $this->request->isMobile();
        // 先根据手机端或电脑端适配h5目录或者dist目录
        if ($isMobile) {
            if (is_dir(ROOT_PATH.'public/h5')) {
                $this->redirect('/h5');
            }
        } else {
            if (is_dir(ROOT_PATH.'public/dist')) {
                $this->redirect('/dist');
            }
        }
        // 如果是自适应适配不同端的，则判断是否有对应的h5目录或者dist目录进行指向
        if (is_dir(ROOT_PATH.'public/h5')) {
            $this->redirect('/h5');
        }
        if (is_dir(ROOT_PATH.'public/dist')) {
            $this->redirect('/dist');
        }
        // 默认指向kong.html
        $this->redirect('/kong.html');

        return $this->view->fetch();
    }

}
