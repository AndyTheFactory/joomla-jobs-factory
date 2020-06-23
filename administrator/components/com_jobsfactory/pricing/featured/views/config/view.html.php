<?php




jimport('joomla.application.component.view');

class JobsPricingViewFeaturedConfig extends JViewLegacy
{
    function display($tpl = null)
    {
        JHtml::_('behavior.framework');
        JHtml::_('bootstrap.tooltip');
        JHtml::_('dropdown.init');

        $this->sidebar = JHtmlSidebar::render();

        parent::display($tpl);
    }

}
