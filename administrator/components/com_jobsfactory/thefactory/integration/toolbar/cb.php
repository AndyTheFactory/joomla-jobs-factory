<?php




/**
 * Class JTheFactoryIntegrationCBToolbar
 */
class JTheFactoryIntegrationCBToolbar
{
    /**
     * display
     *
     * @param null $task
     */
    public static function display($task = NULL)
    {
        $appname = JTheFactoryApplication::getInstance()->getApplicationName();
        JToolBarHelper::title(JText::_('FACTORY_COMMUNITY_BUILDER_INTEGRATION') . ' - ' . $appname);
        switch ($task) {
            default:
                JToolBarHelper::save('integrationcb.save', JText::_('FACTORY_SAVE'));
                JToolBarHelper::cancel('integration');
                JToolBarHelper::custom('integrationcb.installPlugins', 'upload', 'upload', JText::_("FACTORY_INSTALL_CB_PLUGINS"), FALSE);
                break;
            case 'installPlugins':
                JToolBarHelper::custom('integrationcb.display', 'back', 'back', JText::_("FACTORY_BACK"), FALSE);
                break;
        }
    }
}
