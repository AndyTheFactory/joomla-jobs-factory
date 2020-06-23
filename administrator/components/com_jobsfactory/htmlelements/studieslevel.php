<?php



abstract class JHTMLStudieslevel
{
    static function selectlist($name = 'study_level', $attributes = '', $defaultvalue = null)
    {
        $db = JFactory::getDbo();
        $db->setQuery("select id as `value`,`levelname` as text from `#__" . APP_PREFIX . "_studieslevel` where `published`=1 order by `ordering`,`levelname`");
        $studieslevel = $db->loadObjectList();

        if (!$defaultvalue) {
            $db->setQuery("select `levelname` as value from `#__" . APP_PREFIX . "_studieslevel` where `id`=1");
            $defaultvalue = $db->loadResult();
        }

        $emptyopt[] = JHTML::_('select.option', '', JText::_("COM_JOBS__ANY_LEVEL"));
        $studieslevel = array_merge($emptyopt, $studieslevel);

        return JHtml::_('select.genericlist', $studieslevel, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
