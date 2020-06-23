<?php




/**
 * Class JTheFactoryPositionsSubmenu
 */
class JTheFactoryPositionsSubmenu
{
    /**
     * subMenuListPages
     *
     * @static
     *
     */
    public static function subMenuListPages()
    {
        $task = JFactory::getApplication()->input->getCmd('task', '');
        JHtmlSidebar::addEntry(JText::_('FACTORY_FIELD_LIST'), 'index.php?option=' . APP_EXTENSION . '&task=fields.listfields', 'fields.listfields' == $task ? TRUE : FALSE);
        JHtmlSidebar::addEntry(JText::_('FACTORY_PUBLISH_ON_TEMPLATE'), 'index.php?option=' . APP_EXTENSION . '&task=positions.listfields', 'positions.listfields' == $task ? TRUE : FALSE);
    }

}
