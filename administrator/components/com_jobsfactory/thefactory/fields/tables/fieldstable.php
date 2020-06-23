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

jimport('joomla.html.parameter');

/**
 * Class JTheFactoryFieldsTable
 */
class JTheFactoryFieldsTable extends JTable
{

    /**
     * id
     *
     * @var null
     */
    public $id = NULL;

    /**
     * name
     *
     * @var null
     */
    public $name = NULL;

    /**
     * db_name
     *
     * @var null
     */
    public $db_name = NULL;

    /**
     * page
     *
     * @var null
     */
    public $page = NULL;

    /**
     * ftype
     *
     * @var null
     */
    public $ftype = NULL;

    /**
     * compulsory
     *
     * @var null
     */
    public $compulsory = NULL;

    /**
     * categoryfilter
     *
     * @var null
     */
    public $categoryfilter = NULL;

    /**
     * status
     *
     * @var null
     */
    public $status = NULL;

    /**
     * own_table
     *
     * @var null
     */
    public $own_table = NULL;

    /**
     * validate_type
     *
     * @var null
     */
    public $validate_type = NULL;

    /**
     * css_class
     *
     * @var null
     */
    public $css_class = NULL;

    /**
     * style_attr
     *
     * @var null
     */
    public $style_attr = NULL;

    /**
     * search
     *
     * @var null
     */
    public $search = NULL;

    /**
     * params
     *
     * @var null
     */
    public $params = NULL;

    /**
     * ordering
     *
     * @var null
     */
    public $ordering = NULL;

    /**
     * help
     *
     * @var null
     */
    public $help = NULL;

    /**
     * @param JDatabaseDriver $db
     */
    public function __construct($db)
    {
        parent::__construct('#__' . APP_PREFIX . '_fields', 'id', $db);
    }

    /**
     *
     * Store Custom Field
     *
     * @param bool $forceCreateField
     *
     * @return bool|mixed
     */
    public function store($forceCreateField = FALSE)
    {
        $db = $this->getDbo();

        $field_type_obj = CustomFieldsFactory::getFieldType($this->ftype);
        $existing_fields = $db->getTableColumns($this->own_table);

        $must_create = $forceCreateField || (!isset($existing_fields[$this->db_name]));

        if (is_array($this->params)) $this->params = join("\n", $this->params);

        $res = parent::store();

        if ($res && $must_create) {
            if ($sqlfield_len = $field_type_obj->length) $sqlfield_len = "($sqlfield_len)";
            $sqlfield_type = $field_type_obj->sql_type;
            $db->setQuery("ALTER TABLE {$this->own_table} ADD `{$this->db_name}` {$sqlfield_type} {$sqlfield_len};");
            $res = $db->execute();
        }

        return $res;
    }

    /**
     * delete
     *
     * @param null $oid
     */
    public function delete($oid = NULL)
    {
        $this->load($oid);

        // Core Test: Some fields can not be deletable!
        $db = $this->getDbo();
        // DELETE actual field from table

        if (!in_array($this->db_name, ["title", "start_date", "end_date", "id", "userid", "user_id"])) {
            $db->setQuery("ALTER TABLE $this->own_table DROP `$this->db_name` ;");
            $db->execute();
        }

        // DELETE all it's options
        $db->setQuery("DELETE FROM #__" . APP_PREFIX . "_fields_options WHERE fid = '{$this->id}'");
        $db->execute();

        // DELETE all it's assignings to categories
        $db->setQuery("DELETE FROM #__" . APP_PREFIX . "_fields_categories WHERE fid = '{$this->id}'");
        $db->execute();

        // DELETE all it's assignings to positions
        $db->setQuery("DELETE FROM #__" . APP_PREFIX . "_fields_positions WHERE fieldid = '{$this->id}'");
        $db->execute();

        parent::delete($oid);
    }

    /**
     *
     * Custom Field Options methods
     *
     * @param $option
     */
    public function store_option($option)
    {
        $db = $this->getDbo();
        $db->setQuery("SELECT MAX(`ordering`) from #__" . APP_PREFIX . "_fields_options where fid = '{$this->id}'");
        $ordering = (int)$db->loadResult() + 1;

        $option = $db->escape($option);
        $db->setQuery("INSERT INTO #__" . APP_PREFIX . "_fields_options SET `fid` = '{$this->id}', `option_name` ='{$option}', `ordering`={$ordering}");
        $db->execute();
    }

    /**
     * del_option
     *
     * @param $id_opt
     *
     * @return mixed
     */
    public function del_option($id_opt)
    {
        $db = $this->getDbo();
        $db->setQuery("DELETE FROM #__" . APP_PREFIX . "_fields_options WHERE id =" . $db->quote($id_opt) . " AND fid=" . $db->quote($this->id));

        return $db->execute();
    }

    /**
     * update_option
     *
     * @param $id_opt
     * @param $value
     *
     * @return mixed
     */
    public function update_option($id_opt, $value)
    {
        $db = $this->getDbo();
        $db->setQuery("UPDATE #__" . APP_PREFIX . "_fields_options SET option_name =" . $db->quote($value) . " WHERE id =" . $db->quote($id_opt));

        return $db->execute();
    }

    /**
     * getOptions
     *
     * @param null $fieldid
     *
     * @return array|mixed
     */
    public function getOptions($fieldid = NULL)
    {
        $db = $this->getDbo();
        if (!$fieldid) $fieldid = $this->id;
        if (!$fieldid) return [];
        $db->setQuery("SELECT * FROM #__" . APP_PREFIX . "_fields_options WHERE fid = '{$fieldid}' order by `ordering`");

        return $db->loadObjectList();
    }

    /**
     * getParam
     *
     * @param      $paramname
     * @param null $defaultval
     *
     * @return mixed
     */
    public function getParam($paramname, $defaultval = NULL)
    {
        $paramobj = new JRegistry($this->params);

        return $paramobj->get($paramname, $defaultval);
    }

    /**
     * getValues
     *
     * @param $section
     * @param $owner_id
     *
     * @return null
     */
    public function getValues($section, $owner_id)
    {
        $cfg = CustomFieldsFactory::getConfig();
        $db = $this->getDbo();
        $db->setQuery("SELECT * FROM " . $cfg['tables'][$section] . " WHERE " . $cfg['pk'][$section] . " = '$owner_id' ");
        $ret = $db->loadObjectList();

        return (count($ret)) ? $ret[0] : NULL;
    }

    /**
     * setDefaults
     *
     */
    public function setDefaults()
    {
        $this->search = 0;
        $this->compulsory = 0;
        $this->categoryfilter = 0;
        $this->status = 1;

        $this->validate_type = NULL;
        $types = CustomFieldsFactory::getFieldTypesList();
        $this->ftype = $types[0];
        $pages = CustomFieldsFactory::getPagesList();
        $this->page = $pages[0];
    }

    /**
     * getHTMLId
     *
     * @return mixed|null|string
     */
    public function getHTMLId()
    {
        if ($this->page) $fieldid = $this->page . "_" . $this->db_name;
        elseif ($this->db_name) $fieldid = "cfield_" . $this->db_name;
        else
            return NULL;

        $fieldid = strtolower($fieldid);
        $fieldid = str_replace([" ", "'", '"', "(", ")", ".", "!", "?"], "_", $fieldid);

        return $fieldid;
    }

    /**
     * check
     *
     * @return array
     */
    public function check()
    {
        $errors = [];
        if (!$this->db_name) $errors[] = JText::_("FACTORY_FIELD_DB_NAME_MUST_BE_PROVIDED");
        if (!$this->name) $errors[] = JText::_("FACTORY_FIELD_NAME_MUST_BE_PROVIDED");
        if (!$this->id && $this->db_name) {
            $db = $this->getDbo();
            $db->setQuery("SELECT count(*) FROM `" . $this->getTableName() . "` WHERE own_table='{$this->own_table}' and db_name='$this->db_name' ");
            if ($db->loadResult()) $errors[] = JText::_("FACTORY_FIELD_NAME_MUST_BE_UNIQUE_FOR_SECTION");
        }

        return $errors;
    }
}
