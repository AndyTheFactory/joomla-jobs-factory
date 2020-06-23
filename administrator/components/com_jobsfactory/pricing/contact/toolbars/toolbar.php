<?php




class JobsFactoryAdminContactToolbar
{
    public static function display($task = null)
    {
        JToolBarHelper::title(JText::_('COM_JOBS_PAYPERCONTACT__CONFIGURATION'));
        switch ($task) {
            default:
                JToolBarHelper::apply('pricing.save');
                JToolBarHelper::cancel('pricing.listing');
                JHtmlSidebar::addEntry(
                    JText::_('COM_JOBS_PAYMENT_ITEMS'),
                    'index.php?option=' . APP_EXTENSION . '&task=pricing.listing',
                    false
                );
                break;
        }
    }
}
