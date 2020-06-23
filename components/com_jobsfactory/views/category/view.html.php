<?php




jimport('joomla.application.component.view');

class jobsViewCategory extends JobsSmartyView
{
    function display($tmpl = null)
    {
        JHtml::_("behavior.tooltip");
        parent::display($tmpl);
    }

}
