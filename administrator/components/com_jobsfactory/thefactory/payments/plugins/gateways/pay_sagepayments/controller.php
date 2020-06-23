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

require_once(realpath(dirname(__FILE__) . '/../../../classes/gateways.php'));

/**
 * Class Pay_Sagepayments
 */
class Pay_Sagepayments extends TheFactoryPaymentGateway
{
    /**
     * name
     *
     * @var string
     */
    var $name = 'pay_sagepayments';

    /**
     * fullname
     *
     * @var string
     */
    var $fullname = 'SagePayments Payment Gateway';

    /**
     * Supported currencies list
     *
     * @var array
     */
    protected $_supportedCurrencies = [];

    /**
     * getPaymentForm
     *
     * @param      $order
     * @param      $items
     * @param      $urls
     * @param null $shipping
     * @param null $tax
     *
     * @return mixed|string
     */
    public function getPaymentForm($order, $items, $urls, $shipping = NULL, $tax = NULL)
    {
        $model = JModelLegacy::getInstance('Gateways', 'JTheFactoryModel');
        $params = $model->loadGatewayParams($this->name);

        $result = "<form action='https://www.sagepayments.net/eftcart/forms/order.asp' name=sagePaymentForm method=post>";
        $result .= "<input type='hidden' name='m_id' value='" . $params->get("Terminal_id") . "'>";
        $result .= "<input type='hidden' name='M_image' value='" . $params->get("Logo_url") . "'>";
        $result .= "<input type='hidden' name='B_color' value='" . $params->get("B_color") . "'>";
        $result .= "<input type='hidden' name='BF_color' value='" . $params->get("BF_color") . "'>";
        $result .= "<input type='hidden' name='M_color' value='" . $params->get("M_color") . "'>";
        $result .= "<input type='hidden' name='F_color' value='" . $params->get("F_color") . "'>";
        $result .= "<input type='hidden' name='t_amt' value='{$order->order_total}'>";

        $result .= "<input type='hidden' name='Approved_url' value='" . $urls['return_url'] . "'>";
        $result .= "<input type='hidden' name='Declined_url' value='" . $urls['cancel_url'] . "'>";
        $result .= "<input type='image' src='http://www.sagenorthamerica.com/~/media/Images/logo_sage.gif' border='0' name='submit' alt='" . JText::_("FACTORY_BUY_NOW") . "' style='margin-left: 30px;'>";
        for ($i = 0; $i < count($items); $i++) {
            $result .= "<input type='hidden' name='P_desc" . ($i + 1) . "' value='" . $items[$i]->itemdetails . " '>";
            $result .= "<input type='hidden' name='P_part" . ($i + 1) . "' value='" . $items[$i]->itemname . " '>";
            $result .= "<input type='hidden' name='P_price" . ($i + 1) . "' value='" . $items[$i]->price . " '>";
            $result .= "<input type='hidden' name='P_qty" . ($i + 1) . "' value='" . $items[$i]->quantity . " '>";
        }
        $result .= "</form>";

        return $result;
    }

    /**
     * processIPN
     *
     * @return mixed|void
     */
    public function processIPN()
    {
    }
} // End Class


