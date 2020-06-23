<?php


jimport('joomla.html.parameter');

class JTheFactoryExperiencelevelTable extends JTable
{

    var $id = null;

    var $levelname = null;

    var $published = null;

    var $ordering = null;

    function __construct(&$db)
    {
        $myApp = JTheFactoryApplication::getInstance();
        parent::__construct($myApp->getIniValue('table', 'experiencelevel'), 'id', $db);
    }

    public function bind($array, $ignore = '')
    {
        return parent::bind($array, $ignore);
    }

    function getHTMLId()
    {
        if ($this->page)
            $fieldid = $this->page . "_" . $this->db_name;
        elseif ($this->db_name)
            $fieldid = "cfield_" . $this->db_name;
        else
            return null;

        $fieldid = strtolower($fieldid);
        $fieldid = str_replace(
            [" ", "'", '"', "(", ")", ".", "!", "?"],
            "_", $fieldid
        );

        return $fieldid;
    }

}
