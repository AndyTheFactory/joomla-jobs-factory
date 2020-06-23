<?php



jimport('joomla.application.component.view');

class jobsViewResume extends JobsSmartyView
{
    function display($template)
    {
        JHTML::_("behavior.modal");
        JHtml::_('behavior.framework', true);
        JHtml::_('behavior.calendar');
        JHtml::script("jquery.noconflict.js", 'components/com_jobsfactory/js/jquery/');

        parent::display($template);
    }

}
