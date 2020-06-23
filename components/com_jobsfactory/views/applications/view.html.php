<?php




class jobsViewApplications extends JobsSmartyView
{
    function display($tmpl = null)
    {
        JHtml::_("behavior.modal");
        $document = JFactory::getDocument();
        $document->addScript(JUri::root() . 'components/com_jobsfactory/js/jobs.js');

        $this->smarty->assign("page_title", JText::_('COM_JOBS_APPLY_JOB'));

        parent::display($tmpl);
    }

}
