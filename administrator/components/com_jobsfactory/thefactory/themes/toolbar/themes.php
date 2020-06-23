<?php




/**
 * Class JTheFactoryThemesToolbar
 */
class JTheFactoryThemesToolbar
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

        JToolBarHelper::title(JText::_('FACTORY_THEME_MANAGEMENT') . ' - ' . $appname);
        JTheFactoryThemesSubmenu::subMenuListPages();

        switch ($task) {
            default:
            case 'listthemes':
                JToolBarHelper::custom('themes.upload', 'upload.png', 'upload_2.png', JText::_('FACTORY_UPLOAD_THEME_PACK'), FALSE);
                JToolBarHelper::save2copy('themes.clonetheme', JText::_('FACTORY_CLONE_THEME'));
                JToolBarHelper::deleteList('', 'themes.delete', JText::_('FACTORY_DELETE_THEME'));
                JToolBarHelper::custom('settingsmanager', 'back', 'back', JText::_('FACTORY_BACK'), FALSE);
                break;
            case 'clonetheme':
                JToolBarHelper::save('themes.doclone');
                JToolBarHelper::cancel('themes.cancel');
                break;
            case 'upload':
                JToolBarHelper::save('themes.doupload', JText::_('FACTORY_UPLOAD_THEME_PACK'));
                JToolBarHelper::cancel('themes.cancel');
                break;
        }
    }
} // End Class
