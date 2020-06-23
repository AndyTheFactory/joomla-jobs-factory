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
        <input type="hidden" name="task" value="payments.listing"/>
        <input type="hidden" name="boxchecked" value="0"/>
        <input type="hidden" name="filter_order" value="<?php echo $this->sortColumn; ?>"/>
        <input type="hidden" name="filter_order_Dir" value="<?php echo $this->sortDirection; ?>"/>

        <legend><?php echo JText::_('FACTORY_RECEIVED_PAYMENTS_LIST'); ?></legend>
        <div id="filter-bar" class="btn-toolbar">
            <div class="filter-search btn-group pull-left">
                <input type="text" name="filter_username" id="filter_username" size="30"
                       placeholder="<?php echo JText::_('FACTORY_USERNAME_FILTER'); ?>"
                       value="<?php echo $this->filter_username; ?>" class="text_area" style="font-size: 12px;"/>
            </div>
            <div class="btn-group">
                <button onclick="this.form.submit();" class="btn tip hasTooltip"><i class="icon-search"></i></button>
                <button onclick="this.form.filter_username.value='';this.form.submit();" class="btn tip hasTooltip"><i
                            class="icon-remove"></i></button>
            </div>
        </div>

        <table class="adminlist table table-condensed">
            <caption>
                <strong>ok</strong> - <?php echo JText::_('FACTORY_PAYMENT_OK_HELP'); ?> |
                <strong>error</strong> - <?php echo JText::_('FACTORY_PAYMENT_ERROR_HELP'); ?> |
                <strong>manual_check</strong> - <?php echo JText::_('FACTORY_PAYMENT_MANUAL_CHECK_HELP'); ?> <br/>
                <strong>cancelled</strong> - <?php echo JText::_('FACTORY_PAYMENT_CANCELLED_HELP'); ?> |
                <strong>refunded</strong> - <?php echo JText::_('FACTORY_PAYMENT_REFUNDED_HELP'); ?>
            </caption>
            <thead>
            <tr>
                <th width="60"
                    class="title left hidden-phone"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_PAYMENTID"), 'p.id', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="150"
                    class="title left hidden-phone"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_PAYMENT_DATE"), 'p.date', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="120"
                    class="title left"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_PAYMENT_STATUS"), 'p.status', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="100"
                    class="title left"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_USERNAME"), 'u.username', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="150"
                    class="title left nowrap"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_PAYMENT_AMOUNT"), 'p.amount', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="100"
                    class="title left hidden-phone"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_ORDER_NUMBER"), 'p.orderid', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="150"
                    class="title left hidden-phone"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_REF_NUMBER"), 'p.refnumber', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="*%"
                    class="title left hidden-phone"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_PAYMENT_METHOD"), 'p.payment_method', $this->sortDirection, $this->sortColumn); ?></th>
            </tr>
            </thead>
            <tbody>
            <?php
            $k = 0;
            for ($i = 0, $n = count($this->payments); $i < $n; $i++) {
                $row = &$this->payments[$i];
                $link_orderdetails = 'index.php?option=' . APP_EXTENSION . '&task=orders.viewdetails&id=' . $row->orderid;
                $link_paymentdetails = 'index.php?option=' . APP_EXTENSION . '&task=payments.viewdetails&id=' . $row->id;
                ?>
                <tr class="<?php echo "row$k"; ?>">
                    <td class="left hidden-phone"><a href="<?php echo $link_paymentdetails; ?>" class="hasTooltip"
                                                     title="<?php echo JText::_("FACTORY_VIEW_PAYMENT_DETAILS"); ?>">
                            <?php echo JHtml::_('grid.id', $i, $row->id, FALSE, 'id'), " ", $row->id; ?></a></td>
                    <td class="left hidden-phone"><?php echo JHtml::_('date', $row->date, $this->cfg->date_format . ' ' . $this->cfg->date_time_format); ?></td>
                    <td class="left"><span
                                class="payment-status-<?php echo strtolower($row->status); ?>"><?php echo $row->status; ?></span>
                    </td>
                    <td class="left"><?php echo JHtml::_('link', 'index.php?option=' . APP_EXTENSION . '&task=detailUser&cid[]=' . $row->userid, $row->username); ?></td>
                    <td class="left">
                        <a href="<?php echo $link_paymentdetails; ?>" class="hasTooltip"
                           title="<?php echo JText::_("FACTORY_VIEW_PAYMENT_DETAILS"); ?>">
                            <?php echo JTheFactoryFiltersHelper::trigger('filterPriceToDisplay', $row->amount), " ", $row->currency; ?>
                        </a>
                    </td>
                    <td class="left hidden-phone">
                        <a href="<?php echo $link_orderdetails; ?>"
                           title="<?php echo JText::_("FACTORY_VIEW_ORDER_DETAILS"); ?>">
                            <?php echo $row->orderid; ?>
                        </a>
                    </td>
                    <td class="left hidden-phone"><?php echo $row->refnumber; ?></td>
                    <td class="left hidden-phone"><?php echo $row->payment_method; ?></td>

                </tr>
                <?php
                $k = 1 - $k;
            }
            ?>
            </tbody>
            <tfoot>
            <tr>
                <td colspan="15">
                    <?php echo $this->pagination->getListFooter(); ?>
                </td>
            </tr>
            </tfoot>
        </table>
    </form>
</div>
