<?php



abstract class JHTMLJobtype
{
    static function selectlist($name = 'job_type', $attributes = '', $defaultvalue = null)
    {
        $db = JFactory::getDbo();
        $db->setQuery("select `typename` as text,`id` as value from `#__" . APP_PREFIX . "_jobtype` WHERE `published` = 1 order by `ordering`,`typename`");
        $jobtypes = $db->loadObjectList();

        if (!$defaultvalue) {
            $db->setQuery("select `typename` as value from `#__" . APP_PREFIX . "_jobtype` where `id`=1");
            $defaultvalue = $db->loadResult();
        }

        $emptyopt[] = JHTML::_('select.option', '', JText::_("COM_JOBS__CHOOSE_JOB_TYPE"));
        $jobtypes = array_merge($emptyopt, $jobtypes);

        return JHtml::_('select.genericlist', $jobtypes, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
