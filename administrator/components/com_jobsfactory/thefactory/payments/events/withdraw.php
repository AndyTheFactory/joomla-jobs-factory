<?php




/**
 * Class JTheFactoryEventWithdraw
 */
class JTheFactoryEventWithdraw extends JTheFactoryEvents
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
        return "withdraw";
    }

    /**
     * onPaymentForOrder
     *
     * @param $paylog
     * @param $order
     */
    public function onPaymentForOrder($paylog, $order)
    {
        if (!$order->status == 'C') return;
        $modelorder = JTheFactoryPricingHelper::getModel('orders');

        // Payment item must be withdraw
        $items = $modelorder->getOrderItems($order->id, self::getItemName());
        if (!is_array($items) || !count($items)) return; //no Listing items in order

        foreach ($items as $item) {
            if ($item->itemname != self::getItemName()) continue;

            $modelbalance = JTheFactoryPricingHelper::getModel('balance');
            $modelcurrency = JTheFactoryPricingHelper::getModel('currency');

            // Work with amount paid not with amount requested
            // Prevent to work with price in another currency then order currency
            $price = $modelcurrency->convertCurrency($paylog->amount, $paylog->currency, $order->order_currency);
            $modelbalance->lastStepWithdraw($price, $order->userid);
        }
    }

}
