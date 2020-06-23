<?php




/**
 * Class JTheFactoryPriceItem
 */
class JTheFactoryPriceItem extends JObject
{
    /**
     * contex
     *
     * @var null|string
     */
    var $contex = NULL;

    /**
     * JTheFactoryPriceItem constructor
     */
    public function __construct()
    {
        $this->contex = APP_PREFIX . '.orderclass';
    }

    /**
     * getInstance
     *
     * @static
     * @return JTheFactoryOrder
     */
    public static function getInstance()
    {
        static $instance;

        if (!is_object($instance)) $instance = new JTheFactoryOrder();

        return $instance;
    }

    /**
     * addOrderItem
     *
     * @static
     *
     * @param null $item
     *
     * @return array
     */
    public static function addOrderItem($item = NULL)
    {
        static $items = [];
        if ($item) $items[] = $item;

        return $items;
    }

} // End Class
