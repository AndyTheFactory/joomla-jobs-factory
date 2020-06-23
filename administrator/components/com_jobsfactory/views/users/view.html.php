<?php




class JJobsfactoryAdminViewUsers extends JViewLegacy
{
    function display($tpl = null)
    {
        JHtml::_('behavior.framework');
        JHtml::_('bootstrap.tooltip');

        $doc = JFactory::getDocument();
        $doc->addStyleSheet(JURI::base() . 'components/com_jobsfactory/css/jobsfactory.css');
        JobsHelper::addSubmenu('users');
        $this->sidebar = JHtmlSidebar::render();

        parent::display($tpl);
    }

}
