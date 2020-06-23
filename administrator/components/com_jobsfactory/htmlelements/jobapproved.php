<?php




abstract class JHTMLJobApproved
{
    static function selectlist($name = 'filter_approved', $attributes = '', $defaultvalue = null)
    {
        $opts = [];
        $opts[] = JHTML::_('select.option', "", JText::_("COM_JOBS__ANY_JOB"));
        $opts[] = JHTML::_('select.option', 1, JText::_("COM_JOBS_APPROVED"));
        $opts[] = JHTML::_('select.option', 0, JText::_("COM_JOBS_PENDING_APPROVAL"));

        return JHTML::_('select.genericlist', $opts, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
