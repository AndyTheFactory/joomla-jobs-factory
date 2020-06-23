<?php
/**------------------------------------------------------------------------
 * thefactory - The Factory Class Library - v 3.0.0
 * ------------------------------------------------------------------------
 * @author    thePHPfactory
 * @copyright Copyright (C) 2011-2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 * Websites: http://www.thePHPfactory.com
 * Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @build     : 01/04/2012
 * @package   : thefactory
 * @subpackage: themes
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');
JHtml::_('behavior.tooltip');
JHtml::_('formbehavior.chosen', 'select');
JHtml::_('behavior.framework');
JTheFactoryAdminHelper::renderSidebar();

$doc = JFactory::getDocument();
$doc->addStyleDeclaration("
    #adminForm label{
        font-weight:bold;
    }
");

?>
<div id="j-main-container" class="span10">
    <form action="index.php" method="post" name="adminForm" id="adminForm" class="form-horizontal">
        <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
        <input type="hidden" name="task" value="themes.doclone"/>
        <input type="hidden" name="themename" value="<?php echo $this->themename; ?>"/>

        <div class="info_header">
            <h2><?php echo JText::_("FACTORY_CLONE_THEME"), " - ", $this->themename; ?></h2>
        </div>
        <div class="row-fluid control-group">
            <div class="span12">
                <label for="themefolder"><?php echo JText::_("FACTORY_NEW_THEME_FOLDER"); ?>: </label>
                <input type="text" name="themefolder" class="form-control input-xxlarge input-large-text required"
                       value="" placeholder="<?php echo JText::_("FACTORY_NEW_THEME_FOLDER"); ?>"/>
            </div>
        </div>
        <div class="row-fluid control-group">
            <div class="span12">
                <label for="name"><?php echo JText::_("FACTORY_NEW_THEME_NAME"); ?>: </label>
                <input type="text" name="name" class="form-control input-xxlarge input-large-text required"
                       value="<?php echo $this->theme->name; ?>"
                       placeholder="<?php echo JText::_("FACTORY_NEW_THEME_FOLDER"); ?>"/>
            </div>
        </div>
        <div class="row-fluid control-group">
            <div class="span12">
                <label for="description"><?php echo JText::_("FACTORY_NEW_THEME_DESCRIPTION"); ?>: </label>
                <textarea name="description" rows="5" cols="40"
                          class="span5"><?php echo $this->theme->description; ?></textarea>
            </div>
        </div>
    </form>
</div>
