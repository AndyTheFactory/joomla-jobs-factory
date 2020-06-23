<?php




class JTheFactoryConfigToolbar
{
    /**
     * @static display
     *
     * @param null $task
     */
    public static function display($task = NULL)
    {
        $appname = JTheFactoryApplication::getInstance()->getApplicationName();
        JToolBarHelper::title(JText::_('FACTORY_GLOBAL_CONFIGURATION') . ' - ' . $appname);
        switch ($task) {
            default:
                JToolBarHelper::save('config.savesettings', JText::_("FACTORY_SAVE"));
                JToolBarHelper::custom('settingsmanager', 'back', 'back', JText::_('FACTORY_BACK'), FALSE);
                break;
        }
    }
}
