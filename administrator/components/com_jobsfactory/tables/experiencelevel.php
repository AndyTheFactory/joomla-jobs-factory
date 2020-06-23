<?php




class TableExperiencelevel extends JTable
{
    var $id;

    var $levelname;

    var $published;

    var $ordering;

    function __construct(&$db)
    {
        parent::__construct('#__jobsfactory_experiencelevel', 'id', $db);
    }

}
