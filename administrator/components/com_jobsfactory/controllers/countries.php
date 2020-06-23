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
 * -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

class JJobsfactoryAdminControllerCountries extends JControllerLegacy
{

    function execute($task)
    {
        if (file_exists(JPATH_COMPONENT_ADMINISTRATOR . DS . 'toolbar.countries.php'))
            require JPATH_COMPONENT_ADMINISTRATOR . DS . 'toolbar.countries.php';

        parent::execute($task);
    }

    function Listing()
    {
        $db = JFactory::getDBO();
        $app = JFactory::getApplication();

        $context = 'com_jobsfactory.countrylist';
        $limit = $app->getUserStateFromRequest('global.list.limit', 'limit', $app->get('list_limit'), 'int');
        $limitstart = $app->getUserStateFromRequest($context . 'limitstart', 'limitstart', 0, 'int');

        $activefilter = $app->getUserStateFromRequest($context . 'activefilter', 'activefilter', 2, 'int');
        $searchfilter = $app->getUserStateFromRequest($context . 'searchfilter', 'searchfilter', '', 'string');

        $options = [];
        $options[] = JHtml::_('select.option', "2", JText::_("COM_JOBS_ALL"));
        $options[] = JHtml::_('select.option', "1", JText::_("COM_JOBS_PUBLISHED"));
        $options[] = JHtml::_('select.option', "0", JText::_("COM_JOBS_UNPUBLISHED"));
        $active_html = JHtml::_('select.genericlist', $options, "activefilter", 'class="inputbox" onchange="javascript:document.adminForm.submit();" ', 'value', 'text', $activefilter);

        $where = [];
        if ($activefilter != "2") {
            $where[] = " active ='{$activefilter}' ";
        }
        if ($searchfilter != "") {
            $where[] = " name LIKE '%{$searchfilter}%' ";
        }

        $whereSQL = "";
        if (count($where) > 0) {
            $whereSQL = "WHERE " . implode("AND", $where);
        }

        // In case limit has been changed, adjust limitstart accordingly
        $limitstart = ($limit != 0 ? (floor($limitstart / $limit) * $limit) : 0);

        $db->setQuery("SELECT COUNT(*) FROM #__jobsfactory_country $whereSQL ");
        $total = $db->loadResult();

        jimport('joomla.html.pagination');
        $pagination = new JPagination($total, $limitstart, $limit);

        $db->setQuery("SELECT * FROM #__jobsfactory_country $whereSQL ", $pagination->limitstart, $pagination->limit);
        $rows = $db->loadObjectList();

        $view = $this->getView('country', 'html');
        $view->countries = $rows;
        $view->pagination = $pagination;

        $view->active_filter = $active_html;
        $view->search = $searchfilter;
        $view->display();
    }

    function Toggle()
    {
        $cid = $this->input->get('cid', [], 'array');
        if (empty($cid)) {
            JFactory::getApplication()->enqueueMessage(JText::_("JLIB_HTML_PLEASE_MAKE_A_SELECTION_FROM_THE_LIST"), 'warning');
        }

        if (count($cid) > 0) {
            $cids = implode(",", $cid);
            $db = JFactory::getDbo();
            $db->setQuery("UPDATE #__jobsfactory_country SET active = 1- active WHERE id IN ($cids)");
            $db->execute();
        }
        $this->setRedirect("index.php?option=com_jobsfactory&task=countries.listing", JText::_("COM_JOBS_COUNTRIES_PUBLISHING_TOGGLED"));
    }

}
