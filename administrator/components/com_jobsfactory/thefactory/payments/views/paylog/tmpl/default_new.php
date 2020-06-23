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
 * @subpackage: payments
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');

JHtml::_('formbehavior.chosen', 'select');
JTheFactoryAdminHelper::renderSidebar();
?>

<div id="j-main-container" class="span10">
    <form action="index.php" method="get" name="adminForm" id="adminForm" class="form-inline">
        <div class='pull-left' style="width: 100%;clear: both;">
            <h2><?php echo JText::_("FACTORY_ADD_NEW_MANUAL_PAYMENT"); ?></h2>
            <fieldset class="adminFieldList">
                <legend><?php echo JText::_('FACTORY_PAYMENT_DETAILS'); ?></legend>
                <div class="row control-group">
                    <div class="span2 offset1">
                        <label for="amount"><?php echo JText::_('FACTORY_AMOUNT'); ?>: </label>
                    </div>
                    <div class="span6">
                        <input name="amount" size="20" value="" type="text" class="required"/>&nbsp;
                        <span class="btn btn-primary hasTooltip"
                              title="<?php echo JText::_('FACTORY_DEFAULT_CURRENCY'); ?>"><?php echo $this->default_currency; ?></span>
                    </div>
                </div>
                <div class="row control-group">
                    <div class="span2 offset1">
                        <label for="refnumber"><?php echo JText::_('FACTORY_REFERENCE_NUMBER'); ?>: </label>
                    </div>
                    <div class="span6">
                        <input name="refnumber" size="20" value="" type="text"/>
                    </div>
                </div>
                <div class="row control-group">
                    <div class="span2 offset1">
                        <label for="refnumber"><?php echo JText::_('FACTORY_STATUS'); ?>: </label>
                    </div>
                    <div class="span6">
                        <?php echo JHtml::_("payments.statuslist"); ?>
                    </div>
                </div>
                <div class="row control-group">
                    <div class="span2 offset1">
                        <label for="refnumber"><?php echo JText::_('FACTORY_USER'); ?>: </label>
                    </div>
                    <div class="span6">
                        <?php echo JHtml::_("payments.userlist"); ?>
                    </div>
                </div>
                <div class="row control-group">
                    <div class="offset4 span6">
                        <h3><?php echo JText::_('FACTORY_PAYMENT_STATUS'); ?>:</h3>
                        <ul>
                            <li><strong>ok</strong> - <?php echo JText::_('FACTORY_PAYMENT_OK_HELP'); ?></li>
                            <li><strong>error</strong> - <?php echo JText::_('FACTORY_PAYMENT_ERROR_HELP'); ?></li>
                            <li><strong>manual_check</strong>
                                - <?php echo JText::_('FACTORY_PAYMENT_MANUAL_CHECK_HELP'); ?></li>
                            <li><strong>cancelled</strong> - <?php echo JText::_('FACTORY_PAYMENT_CANCELLED_HELP'); ?>
                            </li>
                            <li><strong>refunded</strong> - <?php echo JText::_('FACTORY_PAYMENT_REFUNDED_HELP'); ?>
                            </li>
                        </ul>
                    </div>
                </div>
            </fieldset>
        </div>
        <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
        <input type="hidden" name="task" value="payments.savepayment"/>
    </form>
</div>
