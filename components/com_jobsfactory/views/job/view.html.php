<?php




//jimport( 'joomla.application.component.view');

class jobsViewJob extends JobsSmartyView
{
    function display($tmpl = null)
    {
        JHtml::_('behavior.calendar');
        JHtml::_('bootstrap.tooltip');

        $document = JFactory::getDocument();
        $cfg = JTheFactoryHelper::getConfig();
        $document->addScript(JUri::root() . 'components/com_jobsfactory/js/Stickman.MultiUpload.js');
        $document->addScript(JUri::root() . 'components/com_jobsfactory/js/job_edit.js');
        $document->addScript(JUri::root() . 'components/com_jobsfactory/js/date.js');
        $document->addScript(JUri::root() . 'components/com_jobsfactory/js/jobs.js');
        // Get stylesheet for active template
        $document->addStyleSheet(JURI::root() . 'components/' . APP_EXTENSION . '/templates/' . $cfg->theme . '/' . APP_PREFIX . '_template.css');
        JHtml::_('behavior.framework');

        parent::display($tmpl);
    }

}

