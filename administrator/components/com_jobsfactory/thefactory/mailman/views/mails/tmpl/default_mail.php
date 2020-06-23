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
 * @subpackage: mailman
 *            -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');

JHtml::_('behavior.tooltip');
JHtml::_('formbehavior.chosen', 'select');
JHtml::_('behavior.framework');

$doc = JFactory::getDocument();
$doc->addScript(JURI::root() . 'administrator/components/' . APP_EXTENSION . '/thefactory/mailman/js/mailman.js');
$doc->addStyleSheet(JURI::root() . 'administrator/components/' . APP_EXTENSION . '/thefactory/mailman/css/mailman.css');
JTheFactoryAdminHelper::renderSidebar();
?>
<div id="j-main-container" class="span10">
    <form action="index.php" method="post" name="adminForm" id="adminForm" class="form-horizontal">
        <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
        <input type="hidden" name="task" value="mailman.mails"/>
        <div class="row-fluid">
            <div class="span12">
                <?php echo $this->mailtype_select; ?>
                <input type='checkbox' name='enabled' value='1'
                       onclick='toggleMail(this);' <?php echo ($this->current_mail->enabled) ? "checked" : ""; ?> />
                <?php echo JText::_("FACTORY_ENABLED"); ?>
                <?php echo ($this->current_mail->enabled) ? "" : ("<div class='alert alert-warning' style='margin-top:6px;'><h3>" . JText::_("FACTORY_CURRENT_MAILTYPE_NOT_ENABLED") . "</h3></div>"); ?>
            </div>
        </div>
        <div class="row-fluid">
            <div class="span4 hidden-phone">
                <div class="legend-title"><b><?php echo JText::_("FACTORY_SHORTCUTS_LEGEND"); ?></b></div>
            </div>
            <div class="span7 offset1">
                <h2><?php echo $this->title; ?>&nbsp;<?php echo JHTML::_('tooltip', $this->help); ?></h2>
            </div>
        </div>
        <div class="row-fluid">
            <div class="span4 hidden-phone"><?php echo $this->display('legend'); ?></div>
            <div class="span7 offset1">
                <div class="row-fluid">
                    <div id="mailsubject" class="controls span12">
                        <input name="subject" class="input-xxlarge input-large-text"
                               type="text"
                               value="<?php echo $this->current_mail->subject; ?>"
                               size="80"
                               style="width: 99%;"
                            <?php echo $this->current_mail->enabled ? "" : "disabled"; ?>/>
                    </div>
                </div>
                <div class="span11">
                    <?php echo $this->editor->display('mailbody', $this->current_mail->content, '100%', '300', '100', '200', ['article', 'image', 'pagebreak', 'readmore']); ?>
                </div>
            </div>

        </div>
</div>

</form>
</div>
