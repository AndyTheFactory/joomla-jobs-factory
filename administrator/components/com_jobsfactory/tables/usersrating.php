<?php




class TableUsersRating extends FactoryFieldsTbl
{
    var $id;

    var $userid;

    var $user_rating;

    var $users_count;

    function __construct(&$db)
    {
        parent::__construct('#__jobsfactory_users_rating', 'id', $db);
    }

    function isMyCompany()
    {
        $my = JFactory::getUser();
        if ($my->id && $my->id == $this->userid) return true;
        else return false;
    }

    public function bind($array, $ignore = '')
    {
        return parent::bind($array, $ignore);
    }

}

