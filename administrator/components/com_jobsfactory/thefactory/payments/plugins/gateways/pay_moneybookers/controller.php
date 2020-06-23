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
 * Class Pay_Moneybookers
 */
class Pay_Moneybookers extends TheFactoryPaymentGateway
{
    /**
     * name
     *
     * @var string
     */
    var $name = 'pay_moneybookers';

    /**
     * fullname
     *
     * @var string
     */
    var $fullname = 'Moneybookers Payment Gateway';

    /**
     * Supported currencies list
     *
     * @var array
     */
    protected $_supportedCurrencies = [
        'EUR', // Euro
        'USD', // U.S. Dollar
        'GBP', // British Pound
        'HKD', // Hong Kong Dollar
        'SGD', // Singapore Dollar
        'JPY', // Japanese Yen
        'CAD', // Canadian Dollar
        'AUD', // Australian Dollar
        'CHF', // Swiss Franc
        'DKK', // Danish Krone
        'SEK', // Swedish Krona
        'NOK', // Norwegian Krone
        'ILS', // Israeli Shekel
        'MYR', // Malaysian Ringgit
        'NZD', // New Zealand Dollar
        'TRY', // New Turkish Lira
        'AED', // Utd. Arab Emir. Dirham
        'MAD', // Moroccan Dirham
        'QAR', // Qatari Rial
        'SAR', // Saudi Riyal
        'TWD', // Taiwan Dollar
        'THB', // Thailand Baht
        'CZK', // Czech Koruna
        'HUF', // Hungarian Forint
        'SKK', // Slovakian Koruna
        'EEK', // Estonian Kroon
        'BGN', // Bulgarian Leva
        'PLN', // Polish Zloty
        'ISK', // Iceland Krona
        'INR', // Indian Rupee
        'LVL', // Latvian Lat
        'KRW', // South-Korean Won
        'ZAR', // South-African Rand
        'RON', // Romanian Leu New
        'HRK', // Croatian Kuna
        'LTL', // Lithuanian Litas
        'JOD', // Jordanian Dinar
        'OMR', // Omani Rial
        'RSD', // Serbian dinar
        'TND', // Tunisian Dinar
    ];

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
     * @return mixed|string
     */
    public function getPaymentForm($order, $items, $urls, $shipping = NULL, $tax = NULL, $params = NULL)
    {
        $model = JModelLegacy::getInstance('Gateways', 'JTheFactoryModel');
        $params = $model->loadGatewayParams($this->name);
        $emailaddress = $params->get('email', '');

        if (!$emailaddress) {
            echo "<div class='error'>" . sprintf(JText::_("FACTORY_PAYMENT_GATEWAY_INTITALIZATION_MISSING"), $this->fullname) . "</div>";

            return "";
        }

        $result = "<form name='moneybookerForm' action='https://www.moneybookers.com/app/payment.pl' method='post' >";
        $result .= "<input type='hidden' name='pay_to_email' value='$emailaddress'>";
        $result .= "<input type='hidden' name='recipient_description' value=''>";
        $result .= "<input type='hidden' name='logo_url' value=''>";
        $result .= "<input type='hidden' name='language' value='en'>";
        $result .= "<input type='hidden' name='hide_login' value='0'>";
        $result .= "<input type='hidden' name='merchant_fields' value='m_orderid'>";
        $result .= "<input type='hidden' name='m_orderid' value='{$order->id}'>";
        $result .= "<input type='hidden' name='pay_from_email' value=''>";
        $result .= "<input type='hidden' name='transaction_id' value='{$order->id}'>";
        $result .= "<input type='hidden' name='return_url' value='" . $urls['return_url'] . "'>";
        $result .= "<input type='hidden' name='cancel_url' value='" . $urls['cancel_url'] . "'>";
        $result .= "<input type='hidden' name='status_url' value='" . $urls['notify_url'] . "'>";
        $result .= "<input type='hidden' name='amount' value='{$order->order_total}'>";
        $result .= "<input type='hidden' name='currency' value='{$order->order_currency}'>";
        $result .= "<input type='hidden' name='detail1_description' value='" . JText::_('FACTORY_ORDER') . $order->id . "'>";
        $result .= "<input type='image' src='https://www.skrill.com/fileadmin/templates/main/res/material/promocenter/skrill-logos/skrill-85x37_en.gif' name='submit' alt='" . JText::_("FACTORY_BUY_NOW") . "' style='margin-left: 30px;'>";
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
        $paypal_address = $params->get('paypalemail', '');

        $paylog = JTable::getInstance('PaymentLogTable', 'JTheFactory');
        $date = new JDate();
        $paylog->date = $date->toSQL();
        $paylog->amount = $input->getString('mb_amount', '');
        $paylog->currency = $input->getString('mb_currency', '');
        $paylog->refnumber = $input->getString('mb_transaction_id', '');
        $paylog->invoice = $input->getString('transaction_id', '');
        $paylog->ipn_response = print_r($_REQUEST, TRUE);
        $paylog->ipn_ip = $_SERVER['REMOTE_ADDR'];
        $paylog->status = 'error';
        $paylog->userid = NULL;
        $paylog->orderid = $input->getString('mb_transaction_id', '');
        $paylog->payment_method = $this->name;

        $receiver_email = $input->getString('pay_to_email', '');
        $payment_status = $input->getString('status', '');
        switch ($payment_status) {
            case "2":
                $paylog->status = 'ok';
                break;
            case "-1":
            case "-2":
            case "-3":
                $paylog->status = 'error';
                break;
            default:
            case "0":
                $paylog->status = 'manual_check';
                break;
        }

        if ($receiver_email <> $paypal_address) {
            $paylog->status = 'error';
        }
        $paylog->store();

        return $paylog;
    }

} // End Class
