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
 * @subpackage: installer
 *            -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

/**
 * TheFactoryInstallerMenuHelper
 */
class TheFactoryInstallerMenuHelper
{
    /**
     * id
     *
     * @var null
     */
    public $id = NULL;

    /**
     * module_id
     *
     * @var null
     */
    public $module_id = NULL;

    /**
     * menutype
     *
     * @var null
     */
    public $menutype = NULL;

    /**
     * componentid
     *
     * @var null
     */
    public $componentid = NULL;

    /**
     * title
     *
     * @var null
     */
    public $title = NULL;

    /**
     * menu_list
     *
     * @var array
     */
    public $menu_list = [];

    /**
     * storeMenu
     */
    public function storeMenu()
    {
        $f = new JFilterInput();
        $this->_getMenuType_ID();
        $menuType = JTableMenuType::getInstance('Menutype', 'JTable');
        $menuType->id = $this->id;
        $this->menutype = $menuType->menutype = $f->clean($this->title, 'word');
        $menuType->title = $this->title;
        $menuType->store();
        $this->storeMenuModule();

        return JText::sprintf("%s", $menuType->title);
    }

    /**
     * _getMenuType_ID
     */
    protected function _getMenuType_ID()
    {
        $menuType = JTableMenuType::getInstance('Menutype', 'JTable');
        // Joomla 1.6 will fail this
        $menuType->set("_tbl_key", "title");
        $menuType->load($this->title);
        $this->id = $menuType->id;
        $this->menutype = $menuType->menutype;
    }

    /**
     * storeMenuModule
     *
     * @return object
     */
    public function storeMenuModule()
    {
        $db = JFactory::getDbo();

        $this->_getMenuModule_ID();
        $module = JTable::getInstance('module');
        $module->id = $this->module_id;
        $module->title = $this->title;
        $module->position = 'position-7';
        $module->module = 'mod_menu';
        $module->published = 1;
        $module->access = 1;
        $module->params = '{"menutype":"' . $this->menutype . '"}';
        $module->client_id = 0;
        $module->store();

        $module->reorder('position=' . $db->Quote($module->position));

        // module assigned to show on All pages by default
        // Clean up possible garbage first
        $query = 'DELETE FROM `#__modules_menu` WHERE `moduleid` = ' . (int)$module->id;
        $db->setQuery($query);
        if (!$db->execute()) {
            JFactory::getApplication()->enqueueMessage($db->getError(), 'error');

            return;
        }

        $query = 'INSERT INTO `#__modules_menu` VALUES ( ' . (int)$module->id . ', 0 )';
        $db->setQuery($query);
        if (!$db->execute()) {
            JFactory::getApplication()->enqueueMessage($db->getError(), 'error');

            return;
        }

        // Add Menu Items
        if (count($this->menu_list)) {
            //remove all menu items

            foreach ($this->menu_list as $k => $menuitem) {
                $menuitem->setLocation(1, 'last-child');
                $menuitem->component_id = $this->componentid;
                $menuitem->menutype = $this->menutype;
                $menuitem->store();
            }
        }
    }

    /**
     * _getMenuModule_ID
     */
    protected function _getMenuModule_ID()
    {
        $module = JTable::getInstance('module');
        // Joomla 1.6 will fail this
        $module->set("_tbl_key", "title");
        $module->load($this->title);
        $this->module_id = $module->id;
    }

    /**
     * AddMenuItem
     *
     * @param      $title
     * @param      $alias
     * @param      $link
     * @param      $ordering
     * @param int $access
     * @param null $params
     */
    public function AddMenuItem($title, $alias, $link, $ordering, $access = 0, $params = NULL)
    {
        $menu = JTable::getInstance('menu');
        $menu->set("_tbl_key", "title");
        $menu->load($title);
        $menu->set("_tbl_key", "id");
        $menu->title = $title;
        $menu->alias = $alias;
        $menu->link = $link;
        $menu->type = "component";
        $menu->access = $access;
        $menu->published = 1;
        $menu->parent_id = 1;
        $menu->level = 1;
        $menu->client_id = 0;
        $this->menu_list[$title] = $menu;
    }
}
