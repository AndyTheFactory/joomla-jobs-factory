<?php
/**------------------------------------------------------------------------
 * com_jobsfactory - Jobs Factory 1.6.5
 * ------------------------------------------------------------------------
 * @author thePHPfactory
 * @copyright Copyright (C) 2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 * Websites: http://www.thePHPfactory.com
 * Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @package: Jobs
 * @subpackage: Pay per contact
 * -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

jimport('joomla.application.component.model');
jimport('joomla.html.parameter');

class JobsfactoryPricingModelContact extends JModelLegacy
{
    var $description = "Pay for Contact";

    var $name = 'contact';

    var $context = 'contact';

    function getItemPrices()
    {
        $r = new stdClass();
        $db = JFactory::getDbo();
        $db->setQuery("select * from `#__" . APP_PREFIX . "_pricing` where `itemname`='" . $this->name . "'");
        $r = $db->loadObject();
        $params = new JRegistry($r->params);

        $res = new stdClass();
        $res->default_price = $r->price;
        $res->default_currency = $r->currency;
        $res->price_powerseller = $params->get('price_powerseller');
        $res->price_verified = $params->get('price_verified');

        return $res;
    }

    function checkContact($userid)
    {
        if (!$userid) return false;
        $user = JFactory::getUser();
        $db = JFactory::getDbo();

        $db->setQuery('select * from `#__' . APP_PREFIX . '_pricing_contacts` where userid=' . $user->id . ' and contact_id=' . $userid);

        return $db->loadObject();
    }

    function getContactList()
    {
        $user = JFactory::getUser();
        $db = JFactory::getDbo();
        $db->setQuery('select * from `#__' . APP_PREFIX . '_pricing_contacts` where userid=' . $user->id);

        return $db->loadObjectList();
    }

    function addContact($contactId, $userid)
    {
        $db = JFactory::getDbo();
        $db->setQuery('insert into `#__' . APP_PREFIX . '_pricing_contacts` set userid=' . $userid . ', purchase_date=now(), contact_id=' . $contactId);

        return $db->execute();
    }

    function saveItemPrices($d)
    {
        $params = new JRegistry();
        $params->set('price_powerseller', \Joomla\Utilities\ArrayHelper::getValue($d, 'price_powerseller'));
        $params->set('price_verified', \Joomla\Utilities\ArrayHelper::getValue($d, 'price_verified'));
        $params->set('category_pricing_enabled', \Joomla\Utilities\ArrayHelper::getValue($d, 'category_pricing_enabled'));
        $p = $params->toString('INI');
        $price = \Joomla\Utilities\ArrayHelper::getValue($d, 'default_price');
        $currency = \Joomla\Utilities\ArrayHelper::getValue($d, 'currency');

        $db = JFactory::getDbo();
        $db->setQuery("update `#__" . APP_PREFIX . "_pricing`
            set `price`='$price',`currency`='$currency',
            `params`='$p'
            where `itemname`='" . $this->name . "'");
        $db->execute();
    }

    function getOderitem($userid)
    {
        $price = $this->getItemPrice();
        $item = new stdClass();
        $item->itemname = $this->name;
        $item->itemdetails = JText::_($this->description);
        $item->iteminfo = $userid;
        $item->price = $price->price;
        $item->currency = $price->currency;
        $item->quantity = 1;
        $item->params = '';

        return $item;
    }

    function getItemPrice()
    {
        $userprofile = JobsHelperTools::getUserProfileObject();
        $userprofile->getUserProfile();

        $r = $this->loadPricingObject();
        $params = new JRegistry($r->params);
        if ($userprofile->powerseller)
            $defaultprice = $params->get('price_powerseller', $r->price);
        elseif ($userprofile->verified)
            $defaultprice = $params->get('price_verified', $r->price);
        else
            $defaultprice = $r->price;
        $res = new stdClass();
        $res->price = $defaultprice;
        $res->currency = $r->currency;

        return $res;
    }

    function loadPricingObject()
    {
        $db = JFactory::getDbo();
        $db->setQuery("select * from `#__" . APP_PREFIX . "_pricing` where `itemname`='" . $this->name . "'");

        return $db->loadObject();
    }

}
