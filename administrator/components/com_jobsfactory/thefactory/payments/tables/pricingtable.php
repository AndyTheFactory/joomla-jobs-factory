<?php




/**
 * Class JTheFactoryPricingTable
 */
class JTheFactoryPricingTable extends JTable
{
    /**
     * id
     *
     * @var
     */
    public $id;

    /**
     * itemname
     *
     * @var
     */
    public $itemname;

    /**
     * pricetype
     *
     * @var
     */
    public $pricetype;

    /**
     * name
     *
     * @var
     */
    public $name;

    /**
     * price
     *
     * @var
     */
    public $price;

    /**
     * currency
     *
     * @var
     */
    public $currency;

    /**
     * enabled
     *
     * @var
     */
    public $enabled;

    /**
     * params
     *
     * @var
     */
    public $params;

    /**
     * ordering
     *
     * @var
     */
    public $ordering;

    /**
     * @param JDatabaseDriver $db
     */
    public function __construct($db)
    {
        parent::__construct('#__' . APP_PREFIX . '_pricing', 'id', $db);
    }
}
