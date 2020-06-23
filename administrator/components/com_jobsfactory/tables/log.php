<?php




class TableLog extends JTable
{
    var $id;

    var $priority;

    var $event;

    var $logtime;

    var $log;

    function __construct(&$db)
    {
        parent::__construct('#__jobsfactory_log', 'id', $db);
    }

}
