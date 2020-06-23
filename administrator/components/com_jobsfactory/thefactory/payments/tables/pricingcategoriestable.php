<?php




/**
 * Class JTheFactoryPricingCategoriesTable
 */
class JTheFactoryPricingCategoriesTable extends JTable
{
    /**
     * id
     *
     * @var
     */
    public $id;

    /**
     * category
     *
     * @var
     */
    public $category;

    /**
     * price
     *
     * @var
     */
    public $price;

    /**
     * itemname
     *
     * @var
     */
    public $itemname;

    /**
     * @param JDatabaseDriver $db
     */
    public function __construct($db)
    {
        parent::__construct('#__' . APP_PREFIX . '_pricing_categories', 'id', $db);
    }
} // End Class
