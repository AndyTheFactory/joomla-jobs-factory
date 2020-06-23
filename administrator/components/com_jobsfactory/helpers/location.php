<?php



class JTheFactoryLocationHelper
{
    function getFirstSpaces($string)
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

    function getLocationName($locationid)
    {
        $location = '';
        $database = JFactory::getDbo();
        $database->setQuery("SELECT locname FROM `#__jobsfactory_locations` WHERE id='" . $locationid . "' ");
        $location = $database->loadResult();

        return $location;
    }
}
