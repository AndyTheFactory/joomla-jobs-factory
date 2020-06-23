<?php




/**
 * Class JTheFactoryIntegrationLoveToolbar
 */
class JTheFactoryIntegrationLoveToolbar
{
    /**
     * display
     *
     * @param null $task
     */
    public static function display($task = NULL)
    {
        $appname = JTheFactoryApplication::getInstance()->getApplicationName();
        JToolBarHelper::title(JText::_('FACTORY_LOVE_FACTORY_INTEGRATION') . ' - ' . $appname);
        switch ($task) {
            default:
                JToolBarHelper::save('integrationlove.save', JText::_('FACTORY_SAVE'));
                JToolBarHelper::cancel('integration');
                break;
            case 'installPlugins':
                JToolBarHelper::custom('integrationlove.display', 'back', 'back', JText::_("FACTORY_BACK"), FALSE);
                break;
        }
    }
} // End Class
