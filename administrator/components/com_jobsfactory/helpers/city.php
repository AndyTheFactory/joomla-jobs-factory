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

class JTheFactoryCityHelper
{
    static function getFirstSpaces($string)
    {
        $count = 0;
        $nr = strlen($string);
        if (!$nr) {
            return $count;
        }
        for ($i = 0; $i <= $nr; $i++) {
            if (' ' == $string[$i]) {
                $count++;
            }
            else {
                break;
            }
        }

        return $count;
    }

    static function getCityName($cityid)
    {
        $city = '';
        $database = JFactory::getDbo();
        $database->setQuery("SELECT cityname FROM `#__jobsfactory_cities` WHERE id='" . $cityid . "' ");
        $city = $database->loadResult();

        return $city;
    }

    static function getLocationName($locationid)
    {
        $location = '';
        $database = JFactory::getDbo();
        $database->setQuery("SELECT locname FROM `#__jobsfactory_locations` WHERE id='" . $locationid . "' ");
        $location = $database->loadResult();

        return $location;
    }

}
