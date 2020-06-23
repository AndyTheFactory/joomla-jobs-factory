<?php




/**
 * Class JTheFactoryOrderItemsTable
 */
class JTheFactoryOrderItemsTable extends JTable
{
    /**
     * id
     *
     * @var
     */
    public $id;

    /**
     * orderid
     *
     * @var
     */
    public $orderid;

    /**
     * itemname
     *
     * @var
     */
    public $itemname;

    /**
     * itemdetails
     *
     * @var
     */
    public $itemdetails;

    /**
     * iteminfo
     *
     * @var
     */
    public $iteminfo;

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
     * quantity
     *
     * @var
     */
    public $quantity;

    /**
     * params
     *
     * @var
     */
    public $params;

    /**
     * @param JDatabaseDriver $db
     */
    public function __construct($db)
    {
        parent::__construct('#__' . APP_PREFIX . '_payment_orderitems', 'id', $db);
    }

}
