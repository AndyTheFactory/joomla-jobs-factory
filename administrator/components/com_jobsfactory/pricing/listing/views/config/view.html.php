<?php




jimport('joomla.application.component.view');

class JobsfactoryPricingViewListingConfig extends JViewLegacy
{
    function display($tpl = null)
    {
        JHtml::_('behavior.framework');
        JHtml::_('bootstrap.tooltip');
        JHtml::_('dropdown.init');

        $doc = JFactory::getDocument();
        $doc->addStyleSheet(JURI::base() . 'components/com_jobsfactory/css/jobsfactory.css');
        $this->sidebar = JHtmlSidebar::render();

        parent::display($tpl);
    }

}

