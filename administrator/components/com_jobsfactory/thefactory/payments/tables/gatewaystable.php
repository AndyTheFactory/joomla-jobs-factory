<?php




/**
 * Class JTheFactoryGatewaysTable
 */
class JTheFactoryGatewaysTable extends JTable
{
    /**
     * id
     *
     * @var null
     */
    public $id = NULL;

    /**
     * paysystem
     *
     * @var null
     */
    public $paysystem = NULL;

    /**
     * classname
     *
     * @var null
     */
    public $classname = NULL;

    /**
     * enabled
     *
     * @var null
     */
    public $enabled = NULL;

    /**
     * params
     *
     * @var null
     */
    public $params = NULL;

    /**
     * ordering
     *
     * @var null
     */
    public $ordering = NULL;

    /**
     * isdefault
     *
     * @var null
     */
    public $isdefault = NULL;

    /**
     * @param JDatabaseDriver $db
     */
    public function __construct($db)
    {
        parent::__construct('#__' . APP_PREFIX . '_paysystems', 'id', $db);
    }
}
