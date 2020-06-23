<?php




class JTheFactoryPricingToolbar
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
        JToolBarHelper::title(JText::_('FACTORY_PAYMENT_ITEMS_AND_PRICES') . ' - ' . $appname);
        switch ($task) {
            default:
            case 'listing':
                JToolBarHelper::custom('pricing.install', 'upload.png', 'upload_f2.png', JText::_('FACTORY_INSTALL_NEW_ITEM'), FALSE);
                JToolBarHelper::custom("settingsmanager", 'back', 'back', JText::_('FACTORY_BACK'), FALSE);
                break;
            case 'install':
                JToolBarHelper::custom('pricing.doupload', 'upload.png', 'upload_f2.png', JText::_('FACTORY_UPLOAD_NEW_ITEM'), FALSE);
                JToolBarHelper::custom("pricing.listing", 'back', 'back', JText::_('FACTORY_BACK'), FALSE);
                break;
        }
    }
}
