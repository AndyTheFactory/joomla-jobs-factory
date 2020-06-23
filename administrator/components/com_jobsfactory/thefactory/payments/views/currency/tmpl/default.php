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
    <div class="span12">
        <form name="adminForm" id="adminForm" action="index.php" method="get">
            <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
            <input type="hidden" name="task" value="currencies.listing"/>
            <input type="hidden" name="boxchecked" value=""/>
            <table class="table adminlist table-condensed">
                <thead>
                <tr>
                    <th width="5" class="title hidden-phone"><input type="checkbox" name="toggle" value=""
                                                                    onclick="Joomla.checkAll(this);"/></th>
                    <th width="80" class="title"><?php echo JText::_("FACTORY_CURRENCY"); ?></th>
                    <th width="80" class="title"><?php echo JText::_("FACTORY_CURRENCY_SYMBOL"); ?></th>
                    <th width="80" class="title"><?php echo JText::_("FACTORY_CURRENCY_ICON"); ?></th>
                    <th width="80" class="title"><?php echo JText::_("FACTORY_CURRENCY_FORMAT"); ?></th>
                    <th width="150" class="title"><?php echo JText::_("FACTORY_DEFAULT_CURRENCY"); ?></th>
                    <th width="150" class="title hidden-phone"><?php echo JText::_("FACTORY_CONVERSION_RATE"); ?></th>
                    <th width="150" class="title hidden-phone center">
                        <a class="saveorder" href="javascript:Joomla.submitbutton('currencies.reorder');"></a>
                    </th>
                    <th align="left" class="title hidden-phone"><?php echo JText::_("FACTORY_DELETE"); ?></th>
                </tr>
                </thead>
                <?php
                $odd = 0;
                foreach ($this->currencies as $k => $currency) {
                    ?>
                    <tr>
                        <td align="center" class="hidden-phone">
                            <?php echo JHTML::_('grid.id', $k, $currency->id); ?>
                        </td>
                        <td>
                            <a href="index.php?option=<?php echo APP_EXTENSION; ?>&task=currencies.edit&cid[]=<?php echo $currency->id; ?>"><?php echo $currency->name; ?></a>
                        </td>
                        <td><?php echo $currency->symbol; ?></td>
                        <td><?php echo JHTML::_('currency.icon', $currency, 24); ?></td>
                        <td><?php echo JHTML::_('currency.printvalue', $currency, 100); ?></td>
                        <td>
                            <?php if ($currency->default): ?>
                            <?php echo JTheFactoryAdminHelper::imageAdmin('featured.png', JText::_('FACTORY_DEFAULT_CURRENCY'), 'class="btn hasTooltip" title="' . JText::_('FACTORY_DEFAULT_CURRENCY') . '"'); ?></td>
                        <?php else: ?>
                            <a href="index.php?option=<?php echo APP_EXTENSION; ?>&task=currencies.setdefault&cid=<?php echo $currency->id; ?>">
                                <?php echo JTheFactoryAdminHelper::imageAdmin('disabled.png', JText::_('FACTORY_SET_DEFAULT_CURRENCY'), 'class="btn hasTooltip" title="' . JText::_('FACTORY_SET_DEFAULT_CURRENCY') . '"'); ?>
                            </a>
                        <?php endif; ?>
                        </td>
                        <td class="hidden-phone"><?php echo number_format($currency->convert, 4); ?></td>
                        <td class="hidden-phone"><input type="text" size="5" name="order_<?php echo $currency->id; ?>"
                                                        value="<?php echo $currency->ordering; ?>"
                                                        class="text_area input-mini" style="text-align: center"/></td>
                        <td align="center" class="hidden-phone">
                            <a href="index.php?option=<?php echo APP_EXTENSION; ?>&task=currencies.delete&cid[]=<?php echo $currency->id; ?>">
                                <span class="icon-delete btn hasTooltip"
                                      title="<?php echo JText::_('FACTORY_DELETE_CURRENCY'), " ", $currency->name; ?>"></span>
                            </a>
                        </td>
                    </tr>
                <?php } ?>
            </table>
        </form>
    </div>
</div>
