<?php




class JTableComission extends JTable
{
    var $id = null;

    var $userid = null;

    var $job_id = null;

    var $app_id = null;

    var $comission_date = null;

    var $amount = null;

    var $currency = null;

    function __construct(&$db)
    {
        parent::__construct('#__' . APP_PREFIX . '_pricing_comissions', 'id', $db);
    }

}


