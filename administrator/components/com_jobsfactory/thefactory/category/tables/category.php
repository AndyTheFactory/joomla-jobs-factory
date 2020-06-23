<?php




/**
 * Class JTheFactoryTableCategory
 */
class JTheFactoryTableCategory extends JTable
{
    /**
     * id
     *
     * @var null
     */
    public $id = NULL;

    /**
     * catname
     *
     * @var null
     */
    public $catname = NULL;

    /**
     * parent
     *
     * @var null
     */
    public $parent = NULL;

    /**
     * hash
     *
     * @var null
     */
    public $hash = NULL;

    /**
     * description
     *
     * @var null
     */
    public $description = NULL;

    /**
     * ordering
     *
     * @var null
     */
    public $ordering = NULL;

    /**
     * status
     *
     * @var null
     */
    public $status = NULL;

    /**
     * @param JDatabaseDriver $db
     */
    public function __construct($db)
    {
        $myApp = JTheFactoryApplication::getInstance();
        parent::__construct($myApp->getIniValue('table', 'categories'), 'id', $db);
    }

    /**
     * store
     *
     * @param bool $updateNulls
     *
     * @return bool
     */
    public function store($updateNulls = FALSE)
    {
        if (!$this->ordering) {
            $db = $this->getDbo();
            $db->setQuery("SELECT MAX(`ordering`) FROM `" . $this->getTableName() . "`");
            $this->ordering = $db->loadResult();
        }
        $lang = JFactory::getLanguage();
        $this->hash = md5(strtolower(JFilterOutput::stringURLSafe($lang->transliterate($this->catname))));

        return parent::store($updateNulls);
    }
}
