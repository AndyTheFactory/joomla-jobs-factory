<?php
/**------------------------------------------------------------------------
 * com_jobsfactory - Jobs Factory 1.6.5
 * ------------------------------------------------------------------------
 * @author thePHPfactory
 * @copyright Copyright (C) 2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 * Websites: http://www.thePHPfactory.com
 * Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @package: Jobs
 * -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

class JHTMLListResumes
{

    function selectOrderDir($selected)
    {
        $opts = [];
        $opts[] = JHTML::_('select.option', 'DESC', JText::_('COM_JOBS_APPLICATION_ORDER_DESC'));
        $opts[] = JHTML::_('select.option', 'ASC', JText::_('COM_JOBS_APPLICATION_ORDER_ASC'));

        return JHTML::_('select.genericlist', $opts, 'filter_order_Dir', 'class="inputbox" onchange="document.jobForm.submit();"', 'value', 'text', $selected);
    }

    function inputKeyword($value)
    {
        return '<input type="text" id="search_box" name="keyword" size="30" value="' . $value . '" />';
    }

    function inputsHiddenFilters($filters)
    {
        $html = '';

        foreach ($filters as $name => $filter) {
            if (empty($filter)) {
                continue;
            }

            if (is_array($filter)) {
                foreach ($filter as $opt) {
                    $html .= '<input type="hidden" name="' . $name . '[]" value="' . $opt . '" />' . PHP_EOL;
                }
            }
            else {
                $html .= '<input type="hidden" name="' . $name . '" value="' . $filter . '" />' . PHP_EOL;
            }
        }

        return $html;
    }

    function htmlLabelFilters($filters, $asArray = true)
    {
        $database = JFactory::getDBO();
        $cfg = JTheFactoryHelper::getConfig();

        $searchstrings = [];
        if ($filters->get('keyword')) {
            $searchstrings[JText::_('COM_JOBS_FILTER_KEYWORD')] = $filters->get('keyword');
        }

        if ($filters->get('userid')) {
            $u = JFactory::getUser($filters->get('userid'));
            if ($u && !$u->block) {
                $searchstrings[JText::_('COM_JOBS_FILTER_USERS')] = $u->username;
            }
        }

        if ($filters->get('cat')) {
            $database->setQuery("select catname from #__jobsfactory_categories where id='" . $database->escape($filters->get('cat')) . "'");
            $catname = $database->loadResult();
            $searchstrings[JText::_('COM_JOBS_FILTER_CATEGORY')] = $catname;
        }
        if ($filters->get('afterd')) {
            $searchstrings[JText::_('COM_JOBS_FILTER_START_DATE')] = $filters->get('afterd');
        }

        if ($filters->get('befored')) {
            $searchstrings[JText::_('COM_JOBS_FILTER_END_DATE')] = $filters->get('befored');
        }

        if ($filters->get('tag')) {
            $searchstrings[JText::_('COM_JOBS_FILTER_TAGS')] = $filters->get('tag');
        }

        if ($filters->get('job_nr')) {
            $searchstrings[JText::_('COM_JOBS_FILTER_JOB_NUMBER')] = $filters->get('job_nr');
        }

        if ($filters->get('inarch')) {
            $searchstrings[JText::_('COM_JOBS_FILTER_ARCHIVE')] = ($filters->get('inarch') == 1) ? JText::_('COM_JOBS_YES') : JText::_('COM_JOBS_NO');
        }

        if ($filters->get('filter_rated')) {
            $searchstrings[JText::_('COM_JOBS_FILTER_RATED')] = JText::_('COM_JOBS_UNRATED');
        }

        if ($filters->get('country')) {
            $searchstrings[JText::_('COM_JOBS_FILTER_COUNTRY')] = $filters->get('country');
        }

        if ($filters->get('city')) {
            $searchstrings[JText::_('COM_JOBS_FILTER_CITY')] = $filters->get('city');
        }

        if ($filters->get('area')) {
            $searchstrings[JText::_('COM_JOBS_FILTER_AREA')] = $filters->get('area');
        }

        //integration filter labels
        $profile = JobsHelperTools::getUserProfileObject();
        $integrationArray = $profile->getIntegrationArray();
        foreach ($integrationArray as $alias => $fieldName) {
            if ($fieldName) {
                if ($fValue = $filters->get('user_profile%' . $fieldName)) {
                    $searchstrings[JText::_(strtoupper('JOB_' . $alias))] = $fValue;
                }
            }
        }

        //custom fields filter labels
        $searchableFields = CustomFieldsFactory::getSearchableFieldsList();
        foreach ($searchableFields as $field) {
            $requestKey = $field->page . '%' . $field->db_name;
            if ($filters->get($requestKey)) {
                $ftype = CustomFieldsFactory::getFieldType($field->ftype);
                $searchstrings[JText::_($field->name)] = $ftype->htmlSearchLabel($field, $filters->get($requestKey));;
            }
        }

        return $searchstrings;
    }
}
