<?php




class JobsSmartyView extends JTheFactorySmartyView
{
    function __construct()
    {
        JViewLegacy::__construct();
        $this->smarty = new JobsSmarty();
    }

}
