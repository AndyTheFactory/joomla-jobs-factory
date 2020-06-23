<?php




class TableWatchlist_Cats extends JTable
{
    var $id;

    var $catid;

    var $userid;

    function __construct(&$db)
    {
        parent::__construct('#__jobsfactory_watchlist_cats', 'id', $db);
    }

}

