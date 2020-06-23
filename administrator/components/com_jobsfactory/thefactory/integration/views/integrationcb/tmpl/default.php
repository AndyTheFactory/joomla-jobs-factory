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
 * @subpackage: integration
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');
JTheFactoryAdminHelper::renderSidebar();
?>
<div id="j-main-container" class="span10">

    <h2><?php echo JText::_('FACTORY_CHOOSE_THE_FIELD_MAPPINGS'); ?></h2>
    <?php if (!$this->cb_detected): ?>
        <div style="" id="system-message-container">
            <div class="alert alert-error">
                <h2><?php echo JText::_('FACTORY_CB_NOT_DETECTED'); ?></h2>
            </div>
        </div>
        <?php
        $doc = JFactory::getDocument();
        $doc->addScriptDeclaration("
                jQuery(document).ready(function($)
                {
                    jQuery('#toolbar-save button').prop('disabled',true);
                    jQuery('#toolbar-upload button').prop('disabled',true);
                });
            ")
        ?>
    <?php endif; ?>

    <form action="index.php" method="post" name="adminForm" id="adminForm">
        <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
        <input type="hidden" name="task" value="integrationcb.save"/>
        <?php foreach ($this->integrationFields as $k => $field): ?>
            <div class="row-fluid control-group">
                <div class="span2 control-label">
                    <label for="<?php echo $field; ?>"><?php echo defined(APP_PREFIX . "_cbfield_" . strtolower($field)) ? constant(APP_PREFIX . "_cbfield_" . strtolower($field)) : ucfirst($field); ?></label>
                </div>
                <div class="span10">
                    <?php
                    $selected = isset($this->integrationArray[$field]) ? ($this->integrationArray[$field]) : NULL;
                    $disabled = ($this->cb_detected) ? "" : "disabled";
                    echo JHTML::_("select.genericlist", $this->cbfields, $field, "class='inputbox' $disabled", 'value', 'text', $selected);
                    ?>
                </div>
            </div>
        <?php endforeach; ?>
    </form>
</div>
