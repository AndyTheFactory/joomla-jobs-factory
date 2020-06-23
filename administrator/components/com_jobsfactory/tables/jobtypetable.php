<?php



class JTheFactoryJobtypeTable extends JTable
{

    var $id = null;

    var $typename = null;

    var $published = null;

    var $ordering = null;

    function __construct(&$db)
    {
        $myApp = JTheFactoryApplication::getInstance();
        parent::__construct($myApp->getIniValue('table', 'jobtype'), 'id', $db);
    }

    public function bind($array, $ignore = '')
    {
        if (isset($array['params']) && is_array($array['params'])) {
            $registry = new JRegistry;
            $registry->loadArray($array['params']);
            $array['params'] = (string)$registry;
        }

        return parent::bind($array, $ignore);
    }

    public function store($updateNulls = false)
    {
        return parent::store($updateNulls);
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
