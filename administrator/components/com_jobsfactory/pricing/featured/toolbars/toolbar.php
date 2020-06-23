<?php




class JobsFactoryAdminFeaturedToolbar
{
    public static function display($task = null)
    {
        JToolBarHelper::title(JText::_('COM_JOBS_PAYMENT_ITEM__FEATURED_LISTING__CONFIGURATION'));
        switch ($task) {
            default:
                JToolBarHelper::apply('pricing.save');
                JToolBarHelper::cancel('pricing.listing');

                JHtmlSidebar::addEntry(
                    JText::_('COM_JOBS_PAYMENT_ITEMS'),
                    'index.php?option=' . APP_EXTENSION . '&task=pricing.listing',
                    'listing'
                );

                break;
        }
    }
}
