<?php




abstract class JHTMLEmployervisibility
{
    static function selectlist($name = 'employer_visibility', $attributes = '', $defaultvalue = null)
    {
        $opts = [];
        $opts[] = JHTML::_('select.option', '', JText::_("COM_JOBS__SELECT_EMPLOYER_VISIBILITY"));
        $opts[] = JHTML::_('select.option', EMPLOYER_TYPE_PUBLIC, "Public");
        $opts[] = JHTML::_('select.option', EMPLOYER_TYPE_CONFIDENTIAL, "Confidential");

        return JHTML::_('select.genericlist', $opts, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
