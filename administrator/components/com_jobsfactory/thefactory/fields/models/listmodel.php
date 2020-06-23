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

jimport('joomla.application.component.model');

/**
 * Class JTheFactoryListModel
 */
class JTheFactoryListModel extends JModelLegacy
{

    /**
     * context
     *
     * @var string
     */
    protected $context;

    /**
     * @param array $config
     */
    public function __construct($config = [])
    {
        $this->context = APP_EXTENSION . '.model_' . $this->getName() . (isset($config['task']) ? ('.' . $config['task']) : '');
        parent::__construct($config);
    }

    /**
     * setContext
     *
     * @param $task
     */
    public function setContext($task)
    {
        if (!$task)
            return;
        $this->context .= '.' . $task;
    }

    /**
     * setCustomFilters
     *
     * @param null $profile
     */
    public function setCustomFilters($profile = NULL)
    {
        $app = JFactory::getApplication();
        $searchableFields = CustomFieldsFactory::getSearchableFieldsList();

        //the listing includes some profile filters
        if ($profile)
            $this->pushProfileIntegrationFields($searchableFields, $profile);

        foreach ($searchableFields as $field) {
            //TO DO: add 3rd and 4th params: default, type
            $requestKey = $field->page . '%' . $field->db_name;
            $value = $app->getUserStateFromRequest($this->context . '.filters.' . $requestKey, $requestKey);

            if (!empty($value))
                $this->setState('filters.' . $requestKey, $value);
        }
    }

    /**
     * pushProfileIntegrationFields
     *
     * @param $searchableFields
     * @param $profileObject
     */
    public function pushProfileIntegrationFields(&$searchableFields, $profileObject)
    {
        $integrationArray = $profileObject->getIntegrationArray();

        foreach ($integrationArray as $alias => $fieldName) {
            if ('' != $fieldName) {
                $newSearchableProfileField = new stdClass();
                $newSearchableProfileField->name = $alias;
                $newSearchableProfileField->db_name = $profileObject->getFilterField($fieldName);
                $newSearchableProfileField->page = 'user_profile';
                $newSearchableProfileField->own_table = $profileObject->getFilterTable($fieldName);
                $newSearchableProfileField->ftype = NULL;

                $searchableFields[] = $newSearchableProfileField;
            }
        }
    }

    /**
     * resetFilters
     *
     * @param $resetKey
     */
    public function resetFilters($resetKey)
    {
        $app = JFactory::getApplication();
        $resetFilter = $this->getState('filters.' . $resetKey);

        //reset all filters
        if (!empty($resetFilter))
            $app->setUserState($this->context . '.filters', NULL);
    }

    /**
     * @param object $query
     * @param string $profileObject profile mode - helps decide if we use profile tables in this query; if so, we know the second table, that extends the basic joomla profile
     * @param string $useridField userid foreign key
     * @param array $selectIntegrationFields additional integration fields to be selected
     */
    public function buildCustomQuery(&$query, $profileObject = NULL, $useridField = NULL, $selectIntegrationFields = [])
    {
        $queriedTables = $query->getQueriedTables();

        $searchableFields = CustomFieldsFactory::getSearchableFieldsList();

        if ($profileObject) {
            //first look for Joomla's users table; join it only if not queried
            $usersAlias = array_search('#__users', $queriedTables);
            if (FALSE === $usersAlias) {
                if (!$useridField) {
                    JFactory::getApplication()->enqueueMessage('When using profile mode, the USERID foreign key is required!', 'error');

                    return;
                }
                $query->join('left', '`#__users`', '`u`', $useridField . '=`u`.`id`');
                $usersAlias = 'u';
            }
            $usersAlias = trim($usersAlias, '`');
            //join the extended profile table
            $tableName = $profileObject->getIntegrationTable();
            $tableKey = $profileObject->getIntegrationKey();
            $query->join('left', '' . $tableName . '', 'ui', '`' . $usersAlias . '`.`id`=`ui`.`' . $tableKey . '`');

            //the listing includes some profile filters
            $this->pushProfileIntegrationFields($searchableFields, $profileObject);

            //we need to "refresh" this because of the previous joins
            $queriedTables = $query->getQueriedTables();
        }

        $field_object = JTable::getInstance('FieldsTable', 'JTheFactory');
        foreach ($searchableFields as $field) {
            $requestKey = $field->page . '%' . $field->db_name;
            $searchValue = $this->getState('filters.' . $requestKey);

            $fieldName = $field->db_name;
            $tableName = $field->own_table;
            $tableAlias = array_search($tableName, $queriedTables);

            if (FALSE === $tableAlias) {
                //this IS a searchable field, but its parent table is not loaded in this context
                //i.e.: we use CB and this is a searchable CF for "component profile"
                continue;
            }
            $tableAlias = trim($tableAlias, '`');

            //SELECT the field no matter what
            $query->select('`' . $tableAlias . '`.`' . $fieldName . '`');

            //no value from request => no SQL filter
            if (empty($searchValue)) {
                continue;
            }

            $ftype = CustomFieldsFactory::getFieldType($field->ftype ? $field->ftype : 'inputbox');

            $field_object->bind($field);

            $query->where($ftype->getSQLFilter($field_object, $searchValue, $tableAlias));
        }

        foreach ($selectIntegrationFields as $f) {
            $fieldName = $profileObject->getFilterField($f);
            $fieldTable = $profileObject->getFilterTable($f);

            $tableAlias = array_search($fieldTable, $queriedTables);
            if (!$fieldTable || !$tableAlias) {
                $query->select('NULL AS ' . $f);
            }
            else {
                $tableAlias = trim($tableAlias, '`');
                $query->select('`' . $tableAlias . '`.`' . $fieldName . '` AS ' . $f);
            }
        }
    }

    /**
     * getFilters
     *
     * @return JObject
     */
    public function getFilters()
    {
        $filters = new JObject;
        //unset "_errors" so it does not interfere with filters
        unset($filters->_errors);

        foreach ($this->getState() as $k => $v) {
            if (preg_match('/filters\.(.*)/i', $k, $m)) {
                $filters->{$m[1]} = $v;
            }
        }

        return $filters;
    }
}

