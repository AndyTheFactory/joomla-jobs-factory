<?php




class TableWatchlist extends JTable
{
    var $id;

    var $userid;

    var $job_id;

    function __construct(&$db)
    {
        parent::__construct('#__jobsfactory_watchlist', 'id', $db);
    }

}
