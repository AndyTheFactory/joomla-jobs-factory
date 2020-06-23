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
jimport('joomla.application.component.model');

abstract class jobsModelGeneric extends JTheFactoryListModel
{
    var $_name = 'Generic';

    var $name = 'Generic';

    var $context = 'generic';

    var $knownFilters = [];

    var $order_fields = [];

    protected $pagination = null;

    protected $items = null;

    protected $total = null;

    protected $state = null;

    function loadItems()
    {
        $this->setFilters();
        $query = $this->buildQuery();
        $this->items = $this->_getList((string)$query, $this->getState('limitstart'), $this->getState('limit'));
        $this->setPagination();

        return $this->items;
    }

    function setFilters()
    {
        $app = JFactory::getApplication();

        $reset = $app->input->getString('reset', '');
        $this->setState('filters.reset', $reset);
        $this->resetFilters('reset');

        foreach ($this->knownFilters as $keyName => $attribs) {
            $default = isset($attribs['default']) ? $attribs['default'] : null;
            $type = isset($attribs['type']) ? $attribs['type'] : 'none';
            $value = $app->getUserStateFromRequest($this->context . '.filters.' . $keyName, $keyName, $default, $type);

            if (!empty($value)) {
                $this->setState('filters.' . $keyName, $value);
            }
        }

        $list_limit = JobsHelperTools::getItemsPerPage();

        // Get the pagination request variables
        $this->setState('limit', $app->getUserStateFromRequest($this->context . '.limit', 'limit', $list_limit, 'int'));
        $this->setState('limitstart', $app->input->getInt('limitstart', 0));
        // In case limit has been changed, adjust limitstart accordingly
        $this->setState('limitstart', ($this->getState('limit') != 0 ? (floor($this->getState('limitstart') / $this->getState('limit')) * $this->getState('limit')) : 0));

        $this->setState('filter_order_Dir', $app->getUserStateFromRequest($this->context . '.filter_order_Dir', 'filter_order_Dir', "ASC"));
        $this->setState('filter_order', $app->getUserStateFromRequest($this->context . '.filter_order', 'filter_order', "start_date"));

        //this sets the model's filters according to custom fields
        $profile = JobsHelperTools::getUserProfileObject();
        parent::setCustomFilters($profile);
    }

    public function getState($property = null, $default = null)
    {
        if (!$this->__state_set) {
            // Protected method to auto-populate the model state.
            $this->populateState();

            // Set the model state set flag to true.
            $this->__state_set = true;
        }

        return $property === null ? $this->state : $this->state->get($property, $default);
    }

    public function setState($property, $value = null)
    {
        return $this->state->set($property, $value);
    }

    abstract function buildQuery();

    function setPagination()
    {
        // Lets load the content if it doesn't already exist
        if (empty($this->pagination)) {
            jimport('joomla.html.pagination');
            $this->pagination = new JPagination($this->getTotal(), $this->getState('limitstart'), $this->getState('limit'));
        }

        return $this->pagination;
    }

    abstract function getTotal();

}
