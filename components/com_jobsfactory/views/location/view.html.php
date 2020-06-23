<?php




jimport('joomla.application.component.view');

class jobsViewLocation extends JobsSmartyView
{
    function display($tmpl = null)
    {
        JHTML::_("behavior.tooltip");
        parent::display($tmpl);
    }

}
