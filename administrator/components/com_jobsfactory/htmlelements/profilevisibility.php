<?php




abstract class JHTMLProfilevisibility
{
    static function selectlist($name = 'isVisible', $attributes = '', $defaultvalue = null)
    {
        $opts = [];
        $opts[] = JHTML::_('select.option', 1, JText::_("COM_JOBS_VISIBLE"));
        $opts[] = JHTML::_('select.option', 0, JText::_("COM_JOBS_CONFIDENTIAL"));

        return JHTML::_('select.radiolist', $opts, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
