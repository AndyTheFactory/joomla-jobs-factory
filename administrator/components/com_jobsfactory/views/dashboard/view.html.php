<?php




jimport('joomla.application.component.view');

class JJobsfactoryAdminViewDashboard extends JViewLegacy
{
    function display($tpl = null)
    {
        JHtml::_('behavior.framework');
        JHtml::_('bootstrap.tooltip');

        $doc = JFactory::getDocument();
        $doc->addStyleSheet(JURI::base() . 'components/com_jobsfactory/css/jobsfactory.css');
        JobsHelper::addSubmenu('dashboard');

        $this->sidebar = JHtmlSidebar::render();
        parent::display($tpl);
    }

}

?>
