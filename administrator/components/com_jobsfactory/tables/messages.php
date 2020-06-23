<?php




class TableMessages extends JTable
{
    var $id;

    var $job_id;

    var $userid1;

    var $userid2;

    var $parent_message;

    var $message;

    var $app_id;

    var $modified;

    var $wasread;

    var $published;

    function __construct(&$db)
    {
        parent::__construct('#__jobsfactory_messages', 'id', $db);
    }
}
