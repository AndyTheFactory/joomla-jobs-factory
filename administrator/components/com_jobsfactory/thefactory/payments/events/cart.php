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
 * Class JTheFactoryEventCart
 */
class JTheFactoryEventCart extends JTheFactoryEvents
{
    /**
     * getContext
     *
     * @return string
     */
    public function getContext()
    {
        return APP_PREFIX . "." . self::getItemName();
    }

    /**
     * getItemName
     *
     * @return string
     */
    public function getItemName()
    {
        return "cart";
    }

    /**
     * onAddToCart
     *
     *
     * Event responsible for adding items to Cart session
     *
     * @param array $items Array of order items objects
     */
    public function onAddToCart($items)
    {
        $cartState = new stdClass();
        $cartState->items = [];
        $cartState->quantity = 0;

        $session = JFactory::getSession();
        $namespace = APP_PREFIX . '_shopping_cart';

        if ($session->has('cart_info', $namespace)) {
            $sessCart = $session->get('cart_info', '', $namespace);
            $cartState->items = $sessCart->items;
        }

        $cartState->items[] = $items;

        $cartState->quantity = count($cartState->items);
        $session->set('cart_info', $cartState, $namespace);
    }

    /**
     * onDoCheckout
     *
     *
     * Create new pending order containing cart items
     *
     * Clear cart session before checkout
     *
     * @param array $orderItems Array of order items objects
     * @param float $orderTotal Cart total price
     *
     */
    public function onDoCheckout($orderItems)
    {
        $app = JFactory::getApplication();
        $my = JFactory::getUser();
        $session = JFactory::getSession();
        $namespace = APP_PREFIX . '_shopping_cart';
        JModelLegacy::addIncludePath(JPATH_ADMINISTRATOR . '/components/' . APP_EXTENSION . '/thefactory/payments/models');
        $modelCurrency = JModelLegacy::getInstance('Currency', 'JTheFactoryModel');

        /* @var $modelOrders JTheFactoryModelOrders */
        $modelOrders = JTheFactoryPricingHelper::getModel('orders');
        $orderTotal = 0;
        if (count($orderItems))
            foreach ($orderItems as $item) {
                $orderTotal += $item->price * $item->quantity;
            }

        // Remove cart content from session
        if ($session->has('cart_info', $namespace)) {
            $session->clear('cart_info', $namespace);
        }
        if ($orderTotal <= 0) {
            $order = $modelOrders->createNewOrder($orderItems, $orderTotal, $modelCurrency->getDefault(), $my->id, 'C');

            JTheFactoryEventsHelper::triggerEvent('onPaymentForOrder', [NULL, $order]);
            $app->redirect('index.php?option=' . APP_EXTENSION . '&task=orderprocessor.details&orderid=' . $order->id, FALSE);
        }
        else {
            $order = $modelOrders->createNewOrder($orderItems, $orderTotal, $modelCurrency->getDefault(), $my->id, 'P');

            $app->redirect('index.php?option=' . APP_EXTENSION . '&task=orderprocessor.checkout&orderid=' . $order->id, FALSE);
        }
    }
}
