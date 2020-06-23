<?php




class JTheFactoryAboutToolbar
{
    static function display($task = NULL)
    {
        $appname = JTheFactoryApplication::getInstance()->getApplicationName(TRUE);
        JToolBarHelper::title(JText::_('FACTORY_ABOUT_THE_FACTORY_EXTENSION') . ' - ' . $appname);
        switch ($task) {
            default:
                JToolBarHelper::back();
                break;
        }
    }
}

