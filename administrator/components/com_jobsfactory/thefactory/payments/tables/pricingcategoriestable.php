<?php
/**------------------------------------------------------------------------
 * thefactory - The Factory Class Library - v 3.0.0
 * ------------------------------------------------------------------------
 *
 * @author    thePHPfactory
 * @copyright Copyright (C) 2011-2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 *            Websites: http://www.thePHPfactory.com
 *            Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @build     : 01/04/2012
 * @package   : thefactory
 * @subpackage: payments
 *            -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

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
