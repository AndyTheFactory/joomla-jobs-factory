<?php




/**
 * Class JTheFactoryIntegrationSocialToolbar
 */
class JTheFactoryIntegrationSocialToolbar
{
    /**
     * display
     *
     * @param null $task
     */
    public static function display($task = NULL)
    {
        $appname = JTheFactoryApplication::getInstance()->getApplicationName();
        JToolBarHelper::title(JText::_('FACTORY_SOCIAL_FACTORY_INTEGRATION') . ' - ' . $appname);
        switch ($task) {
            default:
                JToolBarHelper::save('integrationsocial.save', JText::_('FACTORY_SAVE'));
                JToolBarHelper::cancel('integration');
                break;
            case 'installPlugins':
                JToolBarHelper::custom('integrationsocial.display', 'back', 'back', JText::_("FACTORY_BACK"), FALSE);
                break;
        }
    }
}
