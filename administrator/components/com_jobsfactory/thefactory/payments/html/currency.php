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
 * Class JHTMLPayments
 */
abstract class JHTMLCurrency
{
    public static function FormatList($value = null)
    {
        $opt[] = JHtml::_('select.option', 'nnn_nam', '100 USD');
        $opt[] = JHtml::_('select.option', 'nnn_sym', '100 $');
        $opt[] = JHtml::_('select.option', 'sym_nnn', '$ 100');
        $opt[] = JHtml::_('select.option', 'nam_nnn', 'USD 100');

        return JHtml::_('select.genericlist', $opt, 'displayformat', 'inputbox', 'value', 'text', $value);
    }

    public static function Icon($currency, $width = 24)
    {
        if ($currency->picture) {
            return "<img src='$currency->picture' width='{$width}' border=0 class='icon-currency'/>";
        }
        else {
            return "";
        }
    }

    public static function PrintValue($currency, $value)
    {
        switch ($currency->displayformat) {
            case 'nnn_sym':
                return $value . " " . $currency->symbol;
            case 'sym_nnn':
                return $currency->symbol . " " . $value;
            case 'nam_nnn':
                return $currency->name . " " . $value;
            default:
            case 'nnn_nam':
                return $value . " " . $currency->name;
        }
    }

    public static function selectlist($name = 'currency', $attributes = '', $defaultvalue = NULL)
    {
        $db = JFactory::getDbo();
        $db->setQuery("select `name` as text,`name` as value from `#__" . APP_PREFIX . "_currency` order by `name`");
        $currencies = $db->loadObjectList();
        if (!$defaultvalue) {
            $db->setQuery("select `name` as value from `#__" . APP_PREFIX . "_currency` where `default`=1");
            $defaultvalue = $db->loadResult();
        }

        return JHtml::_('select.genericlist', $currencies, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
