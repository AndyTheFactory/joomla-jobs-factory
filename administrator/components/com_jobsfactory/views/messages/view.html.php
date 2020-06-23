<?php




class JJobsfactoryAdminViewMessages extends JViewLegacy
{
    function display($tpl = null)
    {
        JHtml::_('behavior.framework');
        JHtml::_('bootstrap.tooltip');
        JHtml::_('dropdown.init');
        $doc = JFactory::getDocument();
        $doc->addStyleSheet(JURI::base() . 'components/com_jobsfactory/css/jobsfactory.css');
        JobsHelper::addSubmenu('comments_administrator');

        $this->sidebar = JHtmlSidebar::render();

        parent::display($tpl);
    }

}
