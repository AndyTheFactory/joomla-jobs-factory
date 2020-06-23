<?php




class JTheFactoryMailmanToolbar
{
    /**
     * display
     *
     * @static
     *
     * @param null $task
     */
    public static function display($task = NULL)
    {
        $appname = JTheFactoryApplication::getInstance()->getApplicationName();
        JToolBarHelper::title(JText::_('FACTORY_MAILS_MANAGEMENT') . ' - ' . $appname);
        switch ($task) {
            default:
                JToolBarHelper::save('mailman.save', JText::_("FACTORY_SAVE"));
                JToolBarHelper::custom("settingsmanager", 'back', 'back', JText::_('FACTORY_BACK'), FALSE);
                break;
        }
    }
} // End Class

