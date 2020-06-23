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

JHtml::_('behavior.tooltip');
JTheFactoryAdminHelper::renderSidebar();
?>

<div id="j-main-container" class="span10">
    <h2><?php echo JText::_("FACTORY_PAYMENT_GATEWAYS_LIST"); ?></h2>

    <form action="index.php" method="get" name="adminForm" id="adminForm">
        <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
        <input type="hidden" name="task" value="gateways.listing"/>
        <input type="hidden" name="boxchecked" value="0"/>

        <div id="j-main-container" class="span10">
            <table class="adminlist table table-striped table-condensed" cellspacing="1">
                <thead>
                <tr>
                    <th width="60" class="center hidden-phone title">#</th>
                    <th width="80" class="center hidden-phone title">
                        <a href="javascript:Joomla.submitbutton('gateways.reorder')" class="saveorder hasTooltip"
                           title="<?php echo JText::_('FACTORY_SAVE_ORDERING'); ?>">
                            </span>
                        </a>
                    </th>
                    <th class="title"><?php echo JText::_("FACTORY_PAYMENT_SYSTEM"); ?></th>
                    <th class="hidden-phone title nowrap" width="30%"><?php echo JText::_("FACTORY_CLASS_NAME"); ?></th>
                    <th class="center hidden-phone title"
                        width="80"><?php echo JText::_("FACTORY_IS_DEFAULT_GATEWAY"); ?></th>
                    <th class="center hidden-phone title" width="80"><?php echo JText::_("FACTORY_ENABLED"); ?></th>
                </tr>
                </thead>
                <tbody>
                <?php
                $k = 0;
                for ($i = 0, $n = count($this->gateways); $i < $n; $i++) {
                    $row = &$this->gateways[$i];
                    $link = 'index.php?option=' . APP_EXTENSION . '&task=gateways.edit&id=' . $row->id;
                    $link_enable = 'index.php?option=' . APP_EXTENSION . '&task=gateways.toggle&id=' . $row->id;
                    $link_default = 'index.php?option=' . APP_EXTENSION . '&task=gateways.setdefault&id=' . $row->id;
                    $img_enabled = $row->enabled ? "tick.png" : "publish_r.png";
                    $img_default = $row->isdefault ? "featured.png" : "disabled.png";
                    $alt_enabled = $row->enabled ? JText::_('FACTORY_ENABLED') : JText::_('FACTORY_DISABLED');
                    $alt_default = $row->isdefault ? JText::_('FACTORY_IS_DEFAULT_GATEWAY') : JText::_('FACTORY_SET_DEFAULT');

                    $states = [
                        0 => ['toggle', 'JUNPUBLISHED', 'FACTORY_UNPUBLISHED__PUBLISH', 'JUNPUBLISHED', true, 'unpublish', 'unpublish'],
                        1 => ['toggle', 'JPUBLISHED', 'FACTORY_PUBLISHED__UNPUBLISH', 'JPUBLISHED', true, 'publish', 'publish'],
                    ];

                    ?>
                    <tr class="<?php echo "row$k"; ?>">
                        <td align="center"><?php echo $i + 1, '. ', JHtml::_('grid.id', $i + 1, $row->id, FALSE, 'id'); ?></td>
                        <td align="center">
                            <input type="text" size="3" name="order_<?php echo $row->id; ?>"
                                   value="<?php echo $row->ordering; ?>"
                                   class="text_area input-mini" style="text-align: center"/>
                        </td>
                        <td align="left"><a href="<?php echo $link; ?>"><?php echo $row->paysystem; ?></a></td>
                        <td align="center"><?php echo $row->classname; ?></td>
                        <td align="center">
                            <?php if ($row->isdefault): ?>
                                <span class="icon-default btn btn-active btn-micro hasTooltip"
                                      title='<?php echo JText::_('FACTORY_IS_DEFAULT_GATEWAY'); ?>'></span>
                            <?php else: ?>
                                <a href="<?php echo $link_default; ?>">
                                <span class="icon-unfeatured btn btn-micro hasTooltip"
                                      title='<?php echo JText::_('FACTORY_SET_DEFAULT'); ?>'></span>
                                </a>
                            <?php endif; ?>
                        </td>
                        <td align="center">
                            <?php echo JHtml::_('jgrid.state', $states, $row->enabled, $i + 1, 'gateways.'); ?>
                        </td>

                    </tr>
                    <?php
                    $k = 1 - $k;
                }
                ?>
                </tbody>
            </table>
        </div>
    </form>
</div>
