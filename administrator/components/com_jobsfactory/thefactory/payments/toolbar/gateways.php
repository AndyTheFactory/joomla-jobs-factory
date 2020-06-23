<?php




class JTheFactoryGatewaysToolbar
{
    /**
     * display
     *
     * @static
     *
     * @param $task
     */
    public static function display($task)
    {
        $appname = JTheFactoryApplication::getInstance()->getApplicationName();
        JToolBarHelper::title(JText::_('FACTORY_PAYMENT_GATEWAYS_LIST') . ' - ' . $appname);
        switch ($task) {
            default:
                break;
            case 'install':
                JToolBarHelper::custom('gateways.doupload', 'upload.png', 'upload_f2.png', JText::_('FACTORY_UPLOAD_NEW_PAYMENT_GATEWAY'), FALSE);
                JToolBarHelper::back();
                break;
            case 'listing':
                JToolBarHelper::publish('gateways.toggle', JText::_('FACTORY_TOGGLE_ENABLE'));
                JToolBarHelper::publish('gateways.setdefault', JText::_('FACTORY_SET_DEFAULT_GATEWAY'));
                JToolBarHelper::custom('gateways.install', 'upload.png', 'upload_f2.png', JText::_('FACTORY_INSTALL_NEW_ITEM'), FALSE);
                JToolBarHelper::custom("settingsmanager", 'back', 'back', JText::_('FACTORY_BACK'), FALSE);
                break;
        }
    }
} // End Class
