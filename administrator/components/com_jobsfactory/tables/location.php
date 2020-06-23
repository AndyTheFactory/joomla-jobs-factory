<?php




class TableLocation extends JTable
{
    var $id = null;

    var $locname = null;

    var $country = null;

    var $hash = null;

    var $ordering = null;

    var $status = null;

    function __construct(&$db)
    {
        $myApp = JTheFactoryApplication::getInstance();
        parent::__construct($myApp->getIniValue('table', 'locations'), 'id', $db);
    }

    function getLocationId($location)
    {
        $db = $this->getDbo();

        $db->setQuery("SELECT id FROM #__jobsfactory_locations WHERE locname LIKE '{$location}' OR id ='{$location}'  ");

        return $db->loadResult();
    }
}

