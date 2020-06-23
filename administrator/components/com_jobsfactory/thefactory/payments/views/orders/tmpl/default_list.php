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
        <input type="hidden" name="filter_order" value="<?php echo $this->sortColumn; ?>"/>
        <input type="hidden" name="filter_order_Dir" value="<?php echo $this->sortDirection; ?>"/>

        <legend><?php echo JText::_('FACTORY_CURRENT_ORDERS_LIST'); ?></legend>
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
        <div class="clearfix"></div>

        <table class="adminlist table table-condensed" cellspacing="1">
            <caption>
                <?php echo JText::_('FACTORY_ORDERS_STATUS_X'); ?> |
                <?php echo JText::_('FACTORY_ORDERS_STATUS_P'); ?> |
                <?php echo JText::_('FACTORY_ORDERS_STATUS_C'); ?>
            </caption>
            <thead>
            <tr>
                <th width="20"
                    class="title center hidden-phone"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_ORDER_NR"), 'o.id', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="150"
                    class="title center hidden-phone"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_ORDER_DATE"), 'o.orderdate', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="*%"
                    class="title"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_USERNAME"), 'u.username', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="150"
                    class="title nowrap"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_ORDER_TOTAL"), 'o.order_total', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="10"
                    class="title center hidden-phone"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_PAYMENT_LOG"), 'o.paylogid', $this->sortDirection, $this->sortColumn); ?></th>
                <th width="10"
                    class="title center hidden-phone"><?php echo JHTML::_('grid.sort', JText::_("FACTORY_ORDER_STATUS"), 'o.status', $this->sortDirection, $this->sortColumn); ?></th>
            </tr>
            </thead>
            <tbody>
            <?php
            $k = 0;
            for ($i = 0, $n = count($this->orders); $i < $n; $i++) {
                $row = &$this->orders[$i];

                $link_orderitems = 'index.php?option=' . APP_EXTENSION . '&task=orders.viewdetails&id=' . $row->id;

                $link_paylog = 'index.php?option=' . APP_EXTENSION . '&task=payments.viewdetails&id=' . $row->paylogid;
                $img_paylog = $row->paylogid ? "icon-16-allow.png" : "publish_r.png";
                ?>
                <tr class="<?php echo "row$k"; ?>">
                    <td class="hidden-phone left"><?php echo JHtml::_('grid.id', $i, $row->id, FALSE, 'id'), " ", $row->id; ?></td>
                    <td class="hidden-phone left"><?php echo JHtml::_('date', $row->orderdate, $this->cfg->date_format . ' ' . $this->cfg->date_time_format); ?></td>
                    <td class="left"><?php echo JHtml::_('link', 'index.php?option=' . APP_EXTENSION . '&task=detailUser&cid[]=' . $row->userid, $row->username); ?></td>
                    <td class="left">
                        <a href="<?php echo $link_orderitems; ?>"
                           title="<?php echo JText::_("FACTORY_VIEW_ORDER_ITEMS"); ?>">
                            <?php echo JTheFactoryFiltersHelper::trigger('filterPriceToDisplay', $row->order_total), " ", $row->order_currency; ?>
                        </a>
                    </td>
                    <td class="hidden-phone center">
                        <?php if ($row->paylogid) : ?>
                            <a href="<?php echo $link_paylog; ?>"
                               title="<?php echo JText::_("FACTORY_VIEW_PAYMENT_LOG_DETAILS"); ?>">
                                <span class="icon-search btn btn-primary hasTooltip"
                                      title='<?php echo JText::_('FACTORY_VIEW_PAYMENT_LOG_DETAILS'); ?>'></span>
                            </a>
                        <?php else: ?>
                            <span class="icon-minus-circle btn btn-active hasTooltip"
                                  title='<?php echo JText::_('FACTORY_NO_PAYMENT_LOG'); ?>'></span>
                        <?php endif; ?>
                    </td>
                    <td class="hidden-phone center">
                    <span class="order-status-<?php echo strtolower($row->status); ?> hasTooltip"
                          title="<?php echo JText::_('FACTORY_ORDERS_STATUS_' . strtoupper($row->status)); ?>">
                        <strong style="font-size: 110%"><?php echo $row->status; ?></strong>
                    </span>
                    </td>
                </tr>
                <?php
                $k = 1 - $k;
            }
            ?>
            </tbody>
        </table>
        <div class="row">
            <div class="span12"><?php echo $this->pagination->getListFooter(); ?></div>
        </div>
        <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
        <input type="hidden" name="task" value="orders.listing"/>
        <input type="hidden" name="boxchecked" value="0"/>

    </form>
</div>
