<?php




class TableReport_Jobs extends JTable
{
    var $id;

    var $job_id;

    var $userid;

    var $message;

    var $processing;

    var $solved;

    var $modified;

    function __construct(&$db)
    {
        parent::__construct('#__jobsfactory_report_jobs', 'id', $db);
    }

}

