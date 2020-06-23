<?php




class TableCity extends JTable
{
    var $id = null;

    var $cityname = null;

    var $location = null;

    var $hash = null;

    var $ordering = null;

    var $status = null;

    function __construct(&$db)
    {
        $myApp = JTheFactoryApplication::getInstance();
        parent::__construct($myApp->getIniValue('table', 'cities'), 'id', $db);
    }
}
