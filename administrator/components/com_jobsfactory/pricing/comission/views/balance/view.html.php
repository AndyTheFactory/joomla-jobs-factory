<?php




class JobsPricingViewComissionBalance extends JViewLegacy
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

?>
