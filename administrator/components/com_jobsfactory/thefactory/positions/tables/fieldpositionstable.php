<?php




/**
 * Class JTheFactoryFieldsPositionsTable
 */
class JTheFactoryFieldsPositionsTable extends JTable
{

    /**
     * id
     *
     * @var null
     */
    public $id = NULL;

    /**
     * fieldid
     *
     * @var null
     */
    public $fieldid = NULL;

    /**
     * templatepage
     *
     * @var null
     */
    public $templatepage = NULL;

    /**
     * position
     *
     * @var null
     */
    public $position = NULL;

    /**
     * ordering
     *
     * @var null
     */
    public $ordering = NULL;

    /**
     * params
     *
     * @var null
     */
    public $params = NULL;

    /**
     * @param JDatabaseDriver $db
     */
    public function __construct($db)
    {
        parent::__construct('#__' . APP_PREFIX . '_fields_positions', 'id', $db);
    }

}
