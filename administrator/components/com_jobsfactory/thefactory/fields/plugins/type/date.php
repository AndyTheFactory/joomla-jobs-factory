<?php
/**------------------------------------------------------------------------
 * thefactory - The Factory Class Library - v 3.0.0
 * ------------------------------------------------------------------------
 *
 * @author    thePHPfactory
 * @copyright Copyright (C) 2011-2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 *            Websites: http://www.thePHPfactory.com
 *            Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @build     : 01/04/2012
 * @package   : thefactory
 * @subpackage: custom_fields
 *            -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

/**
 * Class FieldType_date
 */
class FieldType_date extends FactoryFieldTypes
{

    /**
     * type_name
     *
     * @var string
     */
    var $type_name = "Date Picker";

    /**
     * class_name
     *
     * @var string
     */
    var $class_name = "date";

    /**
     * has_options
     *
     * @var bool
     */
    var $has_options = FALSE;

    /**
     * multiple
     *
     * @var bool
     */
    var $multiple = FALSE;

    /**
     * sql_type
     *
     * @var string
     */
    var $sql_type = "varchar";

    /**
     * length
     *
     * @var int
     */
    var $length = 30;

    /**
     * store_as_id
     *
     * @var bool
     */
    var $store_as_id = FALSE;

    /**
     * _params
     *
     * @var array
     */
    var $_params = ["size" => "numeric", "date_format" => "text"];

    /**
     * getTemplateHTML
     *
     * @param $field
     * @param $fieldvalue
     *
     * @return string
     */
    public function getTemplateHTML($field, $fieldvalue)
    {
        $date_format = $field->getParam('date_format', 'Y-m-d');

        if ($fieldvalue)
            return htmlspecialchars(JHtml::date($fieldvalue, $date_format, FALSE), ENT_COMPAT, 'UTF-8');
        else
            return '';
    }

    /**
     * @param      $field
     * @param null $fieldvalue
     *
     * @return mixed
     */
    public function getSearchHTML($field, $fieldvalue = NULL)
    {
        $f = clone $field;
        $f->db_name = $f->page . '%' . $f->db_name;

        return $this->getFieldHTML($f, NULL);
        //return $this->getFieldHTML($f, $fieldvalue);
    }

    /**
     * @param      $field
     * @param null $fieldvalue
     *
     * @return mixed
     */
    public function getFieldHTML($field, $fieldvalue = NULL)
    {
        JHTML::_('behavior.calendar');
        /* @var $field JTheFactoryFieldsTable */

        $fieldid = $field->getHTMLId();
        $css_class = $this->getCSSClass($field);
        $style_attributes = ($field->style_attr) ? "style='{$field->style_attr}'" : "";

        $size = "size='" . $field->getParam('size', 15) . "'";
        $date_format = $field->getParam('date_format', 'Y-m-d');
        // Note: '$fieldvalue' is in Unix time stamp
        if ($fieldvalue || $field->compulsory) {
            $init = self::isoDateToUTC($fieldvalue);
            $fieldvalue = JFactory::getDate(JHtml::date($init, 'Y-m-d'))->toSql();
        }

        $html = JHtml::_('calendar', $fieldvalue, $field->db_name, $fieldid, self::dateFormatConversion($date_format), "class='cal-input $css_class' $size $style_attributes");

        if ($fieldvalue) //ISODATES and JHtml::_('calendar') doesn't take kindly all formats
        {
            $html = str_replace(' value="' . htmlspecialchars($fieldvalue, ENT_COMPAT, 'UTF-8') . '"', ' value="' . htmlspecialchars(JHtml::date($fieldvalue, $date_format, FALSE), ENT_COMPAT, 'UTF-8') . '"', $html);
        }

        return $html;
    }

    private static function isoDateToUTC($isodate)
    {
        $config = JFactory::getConfig();
        //$userTz = JFactory::getUser()->getParam('timezone');

        // Get the server timezone setting.
        $timeZone = $config->get('offset');

        // Get the user timezone setting defaulting to the server timezone setting.
        $userTz = JFactory::getUser()->getParam('timezone', $timeZone);

        // Gets and sets timezone offset from site configuration
        // Convert the created and modified dates to local user time for display in the form.

        if ($userTz) {
            $timeZone = $userTz;
        }
        $DateTime = JFactory::getDate($isodate, $timeZone);

        return JHtml::date($DateTime->toSql(), 'Y-m-d');
    }

    /**
     * @param $phpformat
     *
     * @return mixed
     */
    public function dateFormatConversion($phpformat)
    {
        /* Joomla's calendar format:

                %a � abbreviated weekday name
                %A � full weekday name
                %b � abbreviated month name
                %B � full month name
                %C � the century number
                %d � the day of the month (range 01 to 31)
                %e � the day of the month (range 1 to 31)
                %H � hour, range 00 to 23 (24h format)
                %I � hour, range 01 to 12 (12h format)
                %j � day of the year (range 001 to 366)
                %k � hour, range 0 to 23 (24h format)
                %l � hour, range 1 to 12 (12h format)
                %m � month, range 01 to 12
                %o � month, range 1 to 12
                %M � minute, range 00 to 59
                %n � a newline character
                %p � PM or AM
                %P � pm or am
                %s � UNIX time (number of seconds since 1970-01-01)
                %S � seconds, range 00 to 59
                %t � a tab character
                %W � week number
                %u � the day of the week (range 1 to 7, 1 = MON)
                %w � the day of the week (range 0 to 6, 0 = SUN)
                %y � year without the century (range 00 to 99)
                %Y � year with the century
                %% � a literal '%' character

            */
        $calendar_format = $phpformat;

        $calendar_format = str_replace('%', '%%', $calendar_format);
        $calendar_format = str_replace('Y', '%Y', $calendar_format);
        $calendar_format = str_replace('y', '%y', $calendar_format);
        $calendar_format = str_replace('d', '%d', $calendar_format);
        $calendar_format = str_replace('D', '%A', $calendar_format);
        $calendar_format = str_replace('m', '%m', $calendar_format);
        $calendar_format = str_replace('F', '%B', $calendar_format);

        //Y-m-d H:i:s --> %Y-%m-%d %H:%M:%S
        $calendar_format = str_replace('H', '%H', $calendar_format);
        $calendar_format = str_replace('i', '%M', $calendar_format);
        $calendar_format = str_replace('s', '%S', $calendar_format);

        return $calendar_format;
    }

    /**
     * FieldType_date::getSQLFilter()
     *
     * Returns converted Date where clause (according to preset date formats)
     * @param mixed $field
     * @param mixed $filter
     * @param mixed $tableAlias
     * @return
     */
    public function getSQLFilter($field, $filter, $tableAlias = NULL)
    {
        $cfg = CustomFieldsFactory::getConfig();
        $db = JFactory::getDbo();

        $date_format = $field->getParam('date_format', 'Y-m-d');
        $filter = self::isoDateToUTC(self::DateToIso($filter, $date_format));

        if ($tableAlias) $table_alias = $tableAlias . ".";
        else
            $table_alias = isset($cfg['aliases'][$field->own_table]) ? ($cfg['aliases'][$field->own_table] . ".") : "";

        $sql = " " . $db->quote($table_alias) . $db->quote($field->db_name) . "=" . $db->quote($filter);

        return $sql;
    }

    private static function DateToIso($date, $date_format = null)
    {
        if (isset($date_format)) {
            $df = $date_format;
        }
        else {
            $cfg = JTheFactoryHelper::getConfig();
            $df = $cfg->date_format;
        }

        if (!$date)
            return $date; //empty date
        if ($df == 'Y-m-d') {
            return $date;
        }

        if ($df == 'm/d/Y') {
            if (preg_match("/([0-9]+)\/([0-9]+)\/([0-9]+)/", $date, $matches))
                return $matches[3] . "-" . $matches[1] . "-" . $matches[2];
        }
        if ($df == 'd/m/Y') {
            if (preg_match("/([0-9]+)\/([0-9]+)\/([0-9]+)/", $date, $matches))
                return $matches[3] . "-" . $matches[2] . "-" . $matches[1];
        }
        if ($df == 'd.m.Y') {
            if (preg_match("/([0-9]+)\.([0-9]+)\.([0-9]+)/", $date, $matches))
                return $matches[3] . "-" . $matches[2] . "-" . $matches[1];
        }
        if ($df == 'D, F d Y') {
            $d = strtotime($date);

            return date("Y-m-d", $d);
            //return date("Y-m-d H:i:s", $d);
        }

        return date("Y-m-d", strtotime($date));
    }

} // End Class
