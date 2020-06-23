<?php




abstract class JHTMLJobpublished
{
    static function selectlist($name = 'published', $attributes = '', $defaultvalue = null)
    {
        $opts = [];
        $opts[] = JHTML::_('select.option', 1, JText::_("COM_JOBS_PUBLISHED"));
        $opts[] = JHTML::_('select.option', 0, JText::_("COM_JOBS_UNPUBLISHED"));

        return JHTML::_('select.radiolist', $opts, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
