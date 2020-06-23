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
 * Class Pay_Example
 */
class Pay_Paytrail extends TheFactoryPaymentGateway
{
    /**
     * name
     *
     * @var string
     */
    var $name = 'pay_paytrail';

    /**
     * fullname
     *
     * @var string
     */
    var $fullname = 'Paytrail Payment Gateway';

    /**
     * Supported currencies list
     *
     * @var array
     */
    protected $_supportedCurrencies = ['EUR'];

    public function __construct()
    {
        $app = JFactory::getApplication();
        if ($app->isClient('administrator')) {
            $app->enqueueMessage('The PayTrail Gateway only accepts EUR, and the Minimum payment amount accepted by the service is 0.65€.', 'warning');
        }
        parent::__construct();
        // Gateway FORM specs along with full documentation at http://docs.paytrail.com/en/index-all.html#idm140346260925488

        // Test credentials
        //merchant id 13466
        //merchant secret  6pKF4jkv97zmqBJ3ZL8gUw5DfT2NMQ

        $this->action = 'https://payment.paytrail.com';
    }

    /**
     * Getter for Pay Example supported currencies
     *
     * @return array
     */
    public function getSupportedCurrencies()
    {
        return $this->_supportedCurrencies;
    }

    /**
     * getPaymentForm
     *
     * @param      $order
     * @param      $items
     * @param      $urls
     * @param null $shipping
     * @param null $tax
     *
     * @return string
     */
    public function getPaymentForm($order, $items, $urls, $shipping = NULL, $tax = NULL, $params = NULL)
    {
        $app = JFactory::getApplication();
        if ($order->order_currency != 'EUR') {
            $app->enqueueMessage(JText::_('FACTORY_PAYTRAIL_ONLY_EUR'), 'warning');
        }

        $model = JModelLegacy::getInstance('Gateways', 'JTheFactoryModel');
        $params = $model->loadGatewayParams($this->name);

        $image = JURI::root() . "administrator/components/" . APP_EXTENSION . "/thefactory/payments/images/paytrail.png";

        for ($i = 0; $i < count($items); $i++)
            if ($items[$i]->price > 0) {
                if (count($items) > 1) {
                    $order_price = $items[$i]->price + $items[$i + 1]->price;
                }
                else {
                    $order_price = $items[$i]->price;
                }
            }

        if ($order_price < 0.65) {
            $app->enqueueMessage(JText::_('FACTORY_PAYTRAIL_MIN_PRICE'), 'warning');
        }

        if (!$params->get('merchant_id')) {
            $app->enqueueMessage(JText::_('FACTORY_PAYTRAIL_MERCHANT_ID_MISSING'), 'warning');
        }
        if (!$params->get('merchant_secret')) {
            $app->enqueueMessage(JText::_('FACTORY_PAYTRAIL_MERCHANT_SECRET_MISSING'), 'warning');
        }

        $form = [];

        $form['MERCHANT_ID'] = $params->get('merchant_id');
        $form['AMOUNT'] = $order_price;
        $form['ORDER_NUMBER'] = $order->id;
        $form['REFERENCE_NUMBER'] = '';
        $form['ORDER_DESCRIPTION'] = '';
        $form['CURRENCY'] = $order->order_currency;

        $form['RETURN_ADDRESS'] = $urls['return_url'];
        $form['CANCEL_ADDRESS'] = $urls['cancel_url'];
        $form['PENDING_ADDRESS'] = '';
        $form['NOTIFY_ADDRESS'] = $urls['notify_url'];

        $form['TYPE'] = 'S1';
        $form['CULTURE'] = $params->get('culture');
        $form['PRESELECTED_METHOD'] = '';
        $form['MODE'] = 1;
        $form['VISIBLE_METHODS'] = '';
        $form['GROUP'] = '';

        // This is the way you authenticate a payment on paytrail - every payment gateways specific form field must be present in the md5, in the exact order.
        //upper case -> md5 -> (string) merchant_secret|merchant_id|amount|order_number|..|..|..|
        $authcode = strtoupper(md5($params->get('merchant_secret') . '|' . implode('|', $form)));

        // Build HTML form.
        $result = "<form name='paytrailForm' action='" . $this->action . "' method='post'>";

        foreach ($form as $k => $v) {
            $result .= "<input type='hidden' name='" . $k . "' value='" . $v . "' />";
        }

        $result .= "<input name='AUTHCODE' type='hidden' value='" . $authcode . "'/>";
        $result .= "<input type='image' src='{$image}' border='0' name='submit' alt='" . JText::_("FACTORY_BUY_NOW") . "'/>";
        $result .= "</form>";

        return $result;
    }

    /**
     * processIPN
     *
     * @return mixed
     */
    public function processIPN()
    {
        $input = JFactory::getApplication()->input;
        $model = JModelLegacy::getInstance('Gateways', 'JTheFactoryModel');
        $params = $model->loadGatewayParams($this->name);

        $order_id = $input->getInt('ORDER_NUMBER');
        $timestamp = $input->getInt('TIMESTAMP');
        $paid = $input->getString('PAID');
        $method = $input->getInt('METHOD');
        $return_authcode = $input->getString('RETURN_AUTHCODE');
        $date = date("Y-m-d H:i:s", $timestamp);

        $order = JTable::getInstance('OrdersTable', 'JTheFactory');
        $order->load($order_id);

        $paylog = JTable::getInstance('PaymentLogTable', 'JTheFactory');

        // TODO is it ok to keep adding balance if the IPN gets called again?
        if ($order->status == 'C') {
            die('Order already paid!');
        }

        $paylog->orderid = $order_id;
        $paylog->date = $date;
        $paylog->amount = $order->order_total;
        $paylog->currency = 'EUR';
        $paylog->ipn_response = print_r($_REQUEST, TRUE);
        $paylog->ipn_ip = $_SERVER['REMOTE_ADDR'];
        $paylog->status = 'error';
        $paylog->userid = NULL;
        $paylog->payment_method = $this->name . ' ' . $input->get('METHOD');

        $authcode = $order_id . '|' . $timestamp . '|' . $paid . '|' . $method . '|' . $params->get('merchant_secret');
        $authorised = strtoupper(md5($authcode)) === $return_authcode;

        // URL to test an order with id 8 http://localhost/joomla/reverse/index.php?option=com_rbids&task=orderprocessor.ipn&ORDER_NUMBER=8&gateway=pay_paytrail&TIMESTAMP=1176557554&RETURN_AUTHCODE=621C7E8DC80887ABA27DCFF8658DE95C&PAID=123456&METHOD=123456

        if ($paid && $method && $authorised) {
            $paylog->status = 'ok';
        }
        elseif (!$authorised) {
            $paylog->status = 'manual_check';
        }
        else {
            $paylog->status = 'error';
        }

        $paylog->store();

        return $paylog;
    }
}


