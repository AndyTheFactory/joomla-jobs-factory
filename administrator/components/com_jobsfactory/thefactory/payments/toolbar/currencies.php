<?php
/**------------------------------------------------------------------------
 * thefactory - The Factory Class Library - v 3.0.0
 * ------------------------------------------------------------------------
 * @author    thePHPfactory
 * @copyright Copyright (C) 2011-2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 *            Websites: http://www.thePHPfactory.com
 *            Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @build     : 01/04/2012
 * @package   : thefactory
 * @subpackage: payments
 * -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

class JTheFactoryCurrenciesToolbar
{
    /**
     * display
     *
     * @static
     *
     * @param $task
     */
    public static function display($task)
    {
        $appname = JTheFactoryApplication::getInstance()->getApplicationName();
        JToolBarHelper::title(JText::_('FACTORY_CURRENCY_MANAGER') . ' - ' . $appname);
        switch ($task) {
            default:
            case "listing":
                JToolBarHelper::addNew('currencies.newitem');
                JToolBarHelper::editList('currencies.edit');
                JToolBarHelper::deleteList(JText::_('FACTORY_ARE_YOU_SURE_YOU_WANT_TO_DELETE_THESE_CURRENCIES'), 'currencies.delete');
                JToolBarHelper::custom('currencies.refreshconversions', 'refresh', 'refresh', JText::_("FACTORY_REFRESH_CONVERSION_RATES"), false);
                JToolBarHelper::custom("settingsmanager", 'back', 'back', JText::_('FACTORY_BACK'), FALSE);
                break;
            case "edit":
            case "newitem":
                JToolBarHelper::save2new('currencies.saveadd');
                JToolBarHelper::save('currencies.save');
                JToolBarHelper::cancel('currencies.listing');
                break;
            case "refreshconversions":
                JToolBarHelper::custom('currencies.listing', "back", "back", JText::_("FACTORY_BACK"), FALSE);
                break;
        }
    }
}

