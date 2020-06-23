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
 * @subpackage: Pay per listing
 * -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

class JjobsfactoryAdminListingController extends JControllerLegacy
{
    var $name = 'AdminListing';

    var $_name = 'AdminListing';

    var $itemname = 'listing';

    var $itempath = null;

    function __construct()
    {
        $this->itempath = JPATH_COMPONENT_ADMINISTRATOR . DS . 'pricing' . DS . $this->itemname;
        $config = [
            'view_path' => $this->itempath . DS . "views",
        ];
        JLoader::register(APP_PREFIX . 'AdminListingToolbar', $this->itempath . DS . 'toolbars' . DS . 'toolbar.php');
        JLoader::register(APP_PREFIX . 'AdminListingHelper', $this->itempath . DS . 'helpers' . DS . 'helper.php');
        jimport('joomla.application.component.model');
        JModelLegacy::addIncludePath($this->itempath . DS . 'models');
        JTable::addIncludePath($this->itempath . DS . 'tables');
        $lang = JFactory::getLanguage();
        $lang->load(APP_PREFIX . '.' . $this->itemname);
        parent::__construct($config);
    }

    function execute($task)
    {
        JobsFactoryAdminListingToolbar::display($task);

        return parent::execute($task);
    }

    function config()
    {
        JHtml::addIncludePath(JPATH_COMPONENT_ADMINISTRATOR . DS . 'htmlelements');

        $model = JModelLegacy::getInstance('Listing', APP_PREFIX . 'PricingModel');
        $r = $model->getItemPrices();

        JModelLegacy::addIncludePath(JPATH_COMPONENT_ADMINISTRATOR . DS . 'thefactory' . DS . 'category' . DS . 'models');
        $catModel = JModelLegacy::getInstance('Category', 'JTheFactoryModel');
        $cattree = $catModel->getCategoryTree();

        $view = $this->getView('Config');
        $view->currency = $r->default_currency;
        $view->default_price = $r->default_price;
        $view->price_powerseller = $r->price_powerseller;
        $view->price_verified = $r->price_verified;
        $view->category_pricing_enabled = $r->category_pricing_enabled;
        $view->category_pricing = $r->category_pricing;
        $view->category_tree = $cattree;
        $view->itemname = $this->itemname;

        $view->display();
    }

    function getView($name = '', $type = 'html', $prefix = '', $config = [])
    {
        $MyApp = JTheFactoryApplication::getInstance();
        $config['template_path'] = $this->itempath . DS . 'views' . DS . strtolower($name) . DS . "tmpl";

        return parent::getView($name, $type, APP_PREFIX . 'PricingViewListing', $config);
    }

    function save()
    {
        $d = JFactory::getApplication()->input->getArray($_POST);
        $model = JModelLegacy::getInstance('Listing', APP_PREFIX . 'PricingModel');
        $model->saveItemPrices($d);

        $this->setRedirect('index.php?option=' . APP_EXTENSION . '&task=pricing.config&item=' . $this->itemname, JText::_('COM_JOBS_SETTINGS_SAVED'));
    }

    function listing()
    {
        $this->setRedirect('index.php?option=' . APP_EXTENSION . '&task=pricing.listing', JText::_('FACTORY_PRICING_SETTINGS_CANCELED'));
    }

}
