<?php




abstract class JHTMLJobgender
{
    static function selectlist($name = 'gender', $attributes = '', $defaultvalue = null)
    {
        $opts = [];
        $opts[] = JHTML::_('select.option', 1, JText::_("COM_JOBS_MALE"));
        $opts[] = JHTML::_('select.option', 0, JText::_("COM_JOBS_FEMALE"));

        return JHTML::_('select.radiolist', $opts, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
