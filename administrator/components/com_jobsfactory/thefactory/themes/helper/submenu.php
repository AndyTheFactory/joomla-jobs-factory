<?php




/**
 * Class JTheFactoryThemesSubmenu
 */
class JTheFactoryThemesSubmenu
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
        JHtmlSidebar::addEntry(JText::_('FACTORY_THEME_LIST'), 'index.php?option=' . APP_EXTENSION . '&task=themes.listthemes', 'themes.listthemes' == $task ? TRUE : FALSE);
    }

}
