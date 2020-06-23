<?php




class JTheFactoryFieldsToolbar
{
    /**
     * display
     *
     * @static
     *
     * @param null $task
     */
    public static function display($task = NULL)
    {
        $appname = JTheFactoryApplication::getInstance()->getApplicationName();
        JToolBarHelper::title(JText::_('FACTORY_CUSTOM_FIELDS') . ' - ' . JText::_('FACTORY_CUSTOM_FIELDS_FIELDS_LIST') . ' - ' . $appname);
        switch ($task) {
            default:
            case 'listfields':
                JToolBarHelper::custom('fields.edit', 'new.png', 'new_f2.png', JText::_('FACTORY_NEW_FIELD'), FALSE);
                JToolBarHelper::custom('fields.edit', 'edit.png', 'edit_f2.png', JText::_('FACTORY_EDIT_FIELD'), TRUE);
                JToolBarHelper::deleteList("", "fields.deletefield", JText::_('FACTORY_DELETE_FIELDS'));
                JToolBarHelper::custom('positions.listfields', 'html', 'html_f2', JText::_('FACTORY_PUBLISH_ON_TEMPLATE'), FALSE);
                JToolBarHelper::custom("settingsmanager", 'back', 'back', JText::_('FACTORY_BACK'), FALSE);

                JTheFactoryFieldsSubmenu::subMenuListFields();
                break;
            case 'edit':
                JToolBarHelper::save("fields.savefield");
                JToolBarHelper::save2new("fields.savefield2new");
                JToolBarHelper::apply("fields.applyfield");
                JToolBarHelper::custom('fields.listfields', 'back', 'back', JText::_('FACTORY_BACK'), FALSE);
                JTheFactoryFieldsSubmenu::subMenuEditField();
                break;
        }
    }
}
