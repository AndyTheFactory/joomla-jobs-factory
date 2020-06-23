<?php




class jobsViewSearch extends JobsSmartyView
{

    function display($tmpl = null)
    {
        JHtml::_("behavior.calendar");
        JHtml::script("joomla.javascript.js", "includes/js/");
        JHtml::script('date.js', 'components/com_jobsfactory/js/');

        parent::display($tmpl);
    }
}
