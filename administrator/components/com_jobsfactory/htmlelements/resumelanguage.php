<?php




abstract class JHTMLResumelanguage
{
    static function selectlist($name = 'resume_language', $attributes = '', $defaultvalue = null)
    {
        $opts = [];
        $opts[] = JHTML::_('select.option', 0, JText::_("English"));
        $opts[] = JHTML::_('select.option', 1, JText::_("French"));
        $opts[] = JHTML::_('select.option', 2, JText::_("Dutch"));
        $opts[] = JHTML::_('select.option', 3, JText::_("Romana"));

        return JHTML::_('select.genericlist', $opts, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
