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

jimport('joomla.application.component.view');

class JJobsfactoryAdminViewDashboard extends JViewLegacy
{
    function display($tpl = null)
    {
        JHtml::_('behavior.framework');
        JHtml::_('bootstrap.tooltip');

        $doc = JFactory::getDocument();
        $doc->addStyleSheet(JURI::base() . 'components/com_jobsfactory/css/jobsfactory.css');
        JobsHelper::addSubmenu('dashboard');

        $this->sidebar = JHtmlSidebar::render();
        parent::display($tpl);
    }

}

?>
