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
 * @subpackage: payments
 *            -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');

JTheFactoryAdminHelper::renderSidebar();
?>

<div id="j-main-container" class="span10">
    <form action="index.php" method="get" name="adminForm" id="adminForm">
        <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
        <input type="hidden" name="id" value="<?php echo $this->paylog->id; ?>"/>
        <input type="hidden" name="task" value="payments.listing"/>
        <input type="hidden" name="boxchecked" value="0"/>

        <legend><?php echo JText::_('FACTORY_PAYMENT_NUMBER'), ' <span>', $this->paylog->id, '</span>'; ?></legend>
        <div class="row-fluid">
            <div class="span2"><label><?php echo JText::_("FACTORY_PAYMENT_DATE"); ?></label></div>
            <div class="span10 left"><?php echo JHtml::_('date', $this->paylog->date, $this->cfg->date_format . ' ' . $this->cfg->date_time_format); ?></div>
        </div>
        <div class="row-fluid">
            <div class="span2"><label><?php echo JText::_("FACTORY_USERNAME"); ?></label></div>
            <div class="span10 left"><?php echo $this->user->username; ?></div>
        </div>
        <div class="row-fluid">
            <div class="span2"><label><?php echo JText::_("FACTORY_ORDER_TOTAL"); ?></label></div>
            <div class="span10 left"><?php echo JTheFactoryFiltersHelper::trigger('filterPriceToDisplay', $this->paylog->amount), " ", $this->paylog->currency; ?></div>
        </div>
        <div class="row-fluid">
            <div class="span2"><label><?php echo JText::_("FACTORY_STATUS"); ?></label></div>
            <div class="span10 left"><span
                        class="payment-status-<?php echo strtolower($this->paylog->status); ?>"><?php echo $this->paylog->status; ?></span>
            </div>
        </div>
        <div class="row-fluid">
            <div class="span2"><label><?php echo JText::_("FACTORY_ORDER_ID"); ?></label></div>
            <div class="span10 left">
                <a href="index.php?option=<?php echo APP_EXTENSION; ?>&task=orders.viewdetails&id=<?php echo $this->paylog->orderid; ?>">
                    <?php echo $this->paylog->orderid; ?>
                </a>
            </div>
        </div>
        <div class="row-fluid">
            <div class="span2"><label><?php echo JText::_("FACTORY_REF_NR"); ?></label></div>
            <div class="span10 left"><?php echo $this->paylog->refnumber; ?></div>
        </div>
        <div class="row-fluid">
            <div class="span2"><label><?php echo JText::_("FACTORY_IPN_IP"); ?></label></div>
            <div class="span10 left"><?php echo $this->paylog->ipn_ip; ?></div>
        </div>
        <div class="row-fluid">
            <div class="span2"><label><?php echo JText::_("FACTORY_PAYMENT_METHOD"); ?></label></div>
            <div class="span10 left"><?php echo $this->paylog->payment_method; ?></div>
        </div>
        <div class="row-fluid">
            <div class="span12">
                <legend><?php echo JText::_('FACTORY_RAW_IPN_CONTENTS') ?></legend>
                <pre style="padding-left: 20px;"><?php echo $this->paylog->ipn_response; ?></pre>
            </div>
        </div>
    </form>
</div>
