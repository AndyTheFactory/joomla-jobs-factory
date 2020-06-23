<?php




abstract class JHTMLJobuselocation
{
    static function selectlist($name = 'use_location', $attributes = '', $defaultvalue = null)
    {
        $opts = [];
        $cfg = JTheFactoryHelper::getConfig();

        if ($cfg->enable_location_management) {
            $opts[] = JHTML::_('select.option', 1, JText::_("COM_JOBS_LOAD_COUNTRY_AND_LOCATION_LIST"));
            $opts[] = JHTML::_('select.option', 0, JText::_("COM_JOBS_HIDE_COUNTRY_AND_LOCATION_LIST"));
        }
        else {
            $opts[] = JHTML::_('select.option', 1, JText::_("COM_JOBS_LOAD_COUNTRY_LIST"));
            $opts[] = JHTML::_('select.option', 0, JText::_("COM_JOBS_HIDE_COUNTRY_LIST"));
        }

        return JHTML::_('select.radiolist', $opts, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
