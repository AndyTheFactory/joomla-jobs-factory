<?php




class JobsFactoryAdminComissionToolbar
{
    public static function display($task = null)
    {
        JToolBarHelper::title(JText::_('COM_JOBS_COMMISSION'));

        JHtmlSidebar::addEntry(
            JText::_('COM_JOBS_PAYMENT_ITEMS'),
            'index.php?option=' . APP_EXTENSION . '&task=pricing.listing',
            'listing'
        );

        switch ($task) {
            case 'config':
            default:
                JToolBarHelper::title(JText::_('COM_JOBS_COMMISSION__CONFIGURATION'));
                JToolBarHelper::apply('pricing.save');
                JToolBarHelper::cancel('pricing.listing');
                break;
            case 'balance':
                JToolBarHelper::title(JText::_('COM_JOBS_COMMISSION__USER_BALANCES'));
                break;
            case 'payments':
                JToolBarHelper::title(JText::_('COM_JOBS_COMMISSION__USER_PAYMENTS'));
                break;
            case 'notices':
                JToolBarHelper::title(JText::_('COM_JOBS_COMMISSION__NOTIFY_USERS'));
                break;
        }
    }
}
