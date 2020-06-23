<?php




abstract class JHTMLCandidateactions
{
    static function selectlist($name = 'action', $attributes = '', $defaultvalue = null)
    {
        $opts = [];
        $opts[] = JHTML::_('select.option', 1, JText::_('COM_JOBS_ACTION_CALL'));
        $opts[] = JHTML::_('select.option', 2, JText::_('COM_JOBS_ACTION_ANALYZE'));
        $opts[] = JHTML::_('select.option', 3, JText::_('COM_JOBS_ACTION_REJECT'));

        return JHTML::_('select.radiolist', $opts, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
