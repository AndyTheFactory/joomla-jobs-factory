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
 * @subpackage: integration
 *            -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

/**
 * Class JTheFactoryIntegrationLove
 */
class JTheFactoryIntegrationLove extends JTheFactoryIntegration
{
    /**
     * mode
     *
     * @var string
     */
    var $mode = "love";

    /**
     * table
     *
     * @var string
     */
    var $table = "#__lovefactory_profiles";

    /**
     * keyfield
     *
     * @var string
     */
    var $keyfield = "user_id";

    /**
     * detectIntegration
     *
     * @return bool
     */
    public static function detectIntegration()
    {
        $database = JFactory::getDBO();
        $database->setQuery("SELECT count(*) FROM `#__extensions` WHERE `element`='com_lovefactory'");

        return $database->loadResult() > 0;
    }

    /**
     * getUserProfile
     *
     * @param int $userid
     *
     * @return array
     */
    public function getUserProfile($userid = 0)
    {
        $db = JFactory::getDBO();
        $query = "SELECT `p`.*,
					   `u`.`username`,
					   `m`.`title`,
					   `m`.`title` AS `testering`,
					   `m`.`ordering`,
					   `u`.`lastvisitDate`,
					   COUNT(`se`.`userid`) AS `loggedin`
				   FROM `#__lovefactory_profiles` AS `p`
				   LEFT JOIN `#__users` AS `u` ON `u`.`id` = `p`.`user_id`
				   LEFT JOIN `#__lovefactory_memberships_sold` AS `s` ON `s`.`id` = `p`.`membership_sold_id`
				   LEFT JOIN `#__lovefactory_memberships` AS `m` ON `m`.`id` = `s`.`membership_id`
				   LEFT JOIN `#__session` AS `se` ON `se`.`userid` = `p`.`user_id` AND `se`.`client_id` = 0
				   WHERE `p`.`user_id` = '{$userid}'
				   GROUP BY `p`.`user_id`
				 ";
        // Rows removed from query because table  #__lovefactory_geo no longer exist
        // ,
        // IF (`g`.`lat` IS NOT NULL, `g`.`lat`, 0) AS `googleX`,
        // IF (`g`.`lng` IS NOT NULL, `g`.`lng`, 0) AS `googleY`
        // LEFT JOIN `#__lovefactory_geo` AS `g` ON `g`.`user_id` = `p`.`user_id`
        $db->setQuery($query);
        $userdata = $db->loadObject();
        // Trick inserted for compatibility with all of the others thefactory components
        // where is used userid instead of user_id used by lovefactory
        $userdata->userid = isset($userdata->user_id) ? $userdata->user_id : NULL;

        // Get country name by its id stored in lovefactory_profile
        $fieldsMap = $this->getIntegrationArray();
        $countryMapField = $fieldsMap['country'];
        $countryCFId = filter_var($countryMapField, FILTER_SANITIZE_NUMBER_INT);
        $query_CF_love = "SELECT `params` FROM `#__lovefactory_fields` WHERE `id`='" . $countryCFId . "'";
        $db->setQuery($query_CF_love);
        $countriesObj = json_decode($db->loadResult());
        // Replace here country id with corespondent country name
        if (isset($userdata->$countryMapField)) {
            $userdata->$countryMapField = $countriesObj->choices->default[$userdata->$countryMapField];
        }

        if ($userdata) {
            foreach ($userdata as $k => $v) {
                // Ignore other fields than custom fields
                $pos_1 = strpos($k, 'field_');
                $pos_2 = strpos($k, '_visibility');
                if (FALSE === $pos_1 || FALSE !== $pos_2) {
                    continue;
                }
                $fieldId = filter_var($k, FILTER_SANITIZE_NUMBER_INT);
                // Get correspondent field name for this user data profile field from #__lovefactory_field
                $query = "SELECT `title` FROM `#__lovefactory_fields` WHERE `id` = '{$fieldId}'";
                $db->setQuery($query);

                $replacedKey = str_replace(' ', '_', strtolower($db->loadResult()));
                $userdata->$replacedKey = $v;
            }

            return get_object_vars($userdata);
        }
        else {
            return [];
        }
    }

    /**
     * getIntegrationArray
     *
     * @return array
     */
    public static function getIntegrationArray()
    {
        $MyApp = JTheFactoryApplication::getInstance();
        $tablename = $MyApp->getIniValue("field_map_table", "profile-integration");
        $fieldmap = [];

        $database = JFactory::getDBO();
        $database->setQuery("SELECT `field`, `assoc_field` FROM `" . $tablename . "`");
        $r = $database->loadAssocList();

        for ($i = 0; $i < count($r); $i++) {
            $fieldmap[$r[$i]['field']] = $r[$i]['assoc_field'];
        }

        return $fieldmap;
    }

    /**
     * getProfileLink
     *
     * @param $userid
     *
     * @return string
     */
    public function getProfileLink($userid)
    {
        $link = JURI::root() . "index.php?option=com_lovefactory&view=profile";
        if ($userid) {
            $link .= "&user_id=" . $userid;
        }

        return $link;
    }

    /**
     * getUserList
     *
     * @param int $limitstart
     * @param int $limit
     * @param null $filters
     * @param null $ordering
     *
     * @return mixed
     */
    public function getUserList($limitstart = 0, $limit = 30, $filters = NULL, $ordering = NULL)
    {
        $db = JFactory::getDBO();
        $integrationArray = $this->getIntegrationArray();
        $integrationFields = $this->getIntegrationFields();

        $colums = ['u.username', 'profile.*'];

        foreach ($integrationFields as $field) {
            if ($field == 'googleX' || $field == 'googleY') continue;
            if ($integrationArray[$field]) $colums[] = 'profile.' . $integrationArray[$field] . " as `{$field}`";
            else
                $colums[] = "'' AS `{$field}`"; //field not defined, thus provided empty
        }
        //$colums[]=" `g`.`lat` AS `googleX`";
        //$colums[]=" `g`.`lng` AS `googleY`";

        $query = "SELECT " . implode(',', $colums);

        $query .= " FROM `#__users` AS `u` ";
        $query .= " LEFT JOIN `#__lovefactory_profiles` AS `profile` ON `u`.`id` = `profile`.`user_id` ";
        //$query.=" LEFT JOIN `#__lovefactory_geo` AS `g` ON `u`.`id` = `g`.`user_id` ";

        $where = $this->_buildWhere($filters);

        if (count($where)) $query .= " WHERE " . implode(',', $where);

        if (count($ordering)) $query .= " ORDER BY " . implode(',', $ordering);

        $db->setQuery($query, $limitstart, $limit);
        $list = $db->loadObjectList();

        return $list;
    }

    /**
     * _buildWhere
     *
     * @param $filters
     *
     * @return array
     */
    public function _buildWhere($filters)
    {
        $integrationArray = $this->getIntegrationArray();
        $where = [];
        $w = [];

        if (count($filters)) foreach ($filters as $key => $value) {
            if (is_array($value)) {
                foreach ($value as $k => $v) if (isset($integrationArray[$k])) {
                    if (strpos($v, '%') !== FALSE) $w[] = 'profile.' . $integrationArray[$k] . " LIKE '$v'";
                    else
                        $w[] = 'profile.' . $integrationArray[$k] . "='$v'";
                }
                if (count($w)) $where[] = '(' . implode(' OR ', $w) . ')';
            }
            elseif (isset($integrationArray[$key])) {
                if (strpos($value, '%') !== FALSE) $where[] = 'profile.' . $integrationArray[$key] . " LIKE '$value'";
                else
                    $where[] = 'profile.' . $integrationArray[$key] . "='$value'";
            }
        }

        return $where;
    }

    /**
     * getUserListCount
     *
     * @param null $filters
     *
     * @return mixed
     */
    public function getUserListCount($filters = NULL)
    {
        $db = JFactory::getDBO();
        $query = "SELECT COUNT(*) ";

        $query .= " FROM `#__users` AS `u` ";
        $query .= " LEFT JOIN `#__lovefactory_profiles` AS `profile` ON `u`.`id` = `profile`.`user_id` ";

        $where = $this->_buildWhere($filters);

        if (count($where)) $query .= " WHERE " . implode(',', $where);

        $db->setQuery($query);
        $total = $db->loadResult();

        return $total;
    }

    /**
     * checkProfile
     *
     * @param null $userid
     *
     * @return bool
     */
    public function checkProfile($userid = NULL)
    {
        return TRUE;
    }

} // End Class
