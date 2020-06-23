<?php




class TableRatings extends FactoryFieldsTbl
{
    var $id;

    var $userid;//user voting

    var $rated_userid;

    var $rating_user;

    function __construct(&$db)
    {
        parent::__construct('#__jobsfactory_ratings', 'id', $db);
    }

    public function bind($array, $ignore = '')
    {
        return parent::bind($array, $ignore);
    }

}

