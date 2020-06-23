<?php



abstract class JHTMLExperiencelevel
{
    static function selectlist($name = 'experience_level', $attributes = '', $defaultvalue = null)
    {
        $db = JFactory::getDbo();
        $db->setQuery("select id as `value`, `levelname` as text from `#__" . APP_PREFIX . "_experiencelevel` where `published`=1 order by `ordering`,`levelname`");
        $levelnames = $db->loadObjectList();

        if (!$defaultvalue) {
            $db->setQuery("select `id` as value from `#__" . APP_PREFIX . "_experiencelevel` where `id`=1");
            $defaultvalue = $db->loadResult();
        }

        return JHtml::_('select.genericlist', $levelnames, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
