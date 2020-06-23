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
 * @subpackage: fields
 *            -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');

JHtml::_('formbehavior.chosen', 'select');
JHtmlSidebar::addFilter(JText::_("FACTORY_SHOW_ONLY_FIELDS_FOR_PAGE"), 'filter_page', $this->filter_html['page_options']);
?>
<form action="index.php" xmlns="http://www.w3.org/1999/html" method="get" name="adminForm" id="adminForm">
    <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
    <input type="hidden" name="task" value="fields.listfields"/>
    <input type="hidden" name="boxchecked" value="0"/>
    <?php JTheFactoryAdminHelper::renderSidebar(); ?>

    <div id="j-main-container" class="span10">
        <table class="table adminlist table-condensed" cellspacing="1">
            <thead>
            <tr>
                <th width="10" class="nowrap center hidden-phone"><input type="checkbox" name="toggle" value=""
                                                                         onclick="Joomla.checkAll(this);"/></th>
                <th width="80" class="nowrap center hidden-phone">
                    <a href="javascript:Joomla.submitbutton('fields.reorder')" class="saveorder"
                       title="<?php echo JText::_('FACTORY_SAVE_ORDERING'); ?>"></a>
                </th>
                <th class="title" width="10%" class="nowrap"><?php echo JText::_("FACTORY_SECTION"); ?></th>
                <th class="title"><?php echo JText::_("FACTORY_FIELD_NAME"); ?></th>
                <th class="title hidden-phone" width="10%"
                    nowrap="nowrap"><?php echo JText::_("FACTORY_FIELD_TYPE"); ?></th>
                <th class="title hidden-phone" width="3%"><?php echo JText::_("FACTORY_ENABLED"); ?></th>
                <th class="title hidden-phone" width="3%"><?php echo JText::_("FACTORY_COMPULSORY"); ?></th>
                <th class="title hidden-phone" width="3%"><?php echo JText::_("FACTORY_SEARCHABLE"); ?></th>
                <th class="title hidden-phone" width="3%"><?php echo JText::_("FACTORY_CATEGORY_FILTER"); ?></th>
                <th class="title hidden-phone" width="3%"><?php echo JText::_("FACTORY_HTML_ID"); ?></th>
            </tr>
            </thead>
            <tbody>
            <?php
            for ($i = 0, $n = count($this->rows); $i < $n; $i++) {
                $row = &$this->rows[$i];
                $link = 'index.php?option=' . APP_EXTENSION . '&task=fields.edit&id=' . $row->id;
                $link_page = 'index.php?option=' . APP_EXTENSION . '&task=fields.listfields&filter_page=' . $row->page;
                ?>
                <tr class="row<?php echo $i % 2; ?>">
                    <td class="nowrap center hidden-phone"><?php echo JHtml::_('grid.id', $i, $row->id); ?></td>
                    <td class="nowrap center hidden-phone">
                        <input type="text" size="5" name="order_<?php echo $row->id; ?>"
                               value="<?php echo $row->ordering; ?>"
                               class="text_area input-mini" style="text-align: center"/>
                    </td>
                    <td><a href="<?php echo $link_page; ?>"><?php echo $row->page; ?></a></td>
                    <td><a href="<?php echo $link; ?>"><?php echo htmlspecialchars($row->name, ENT_QUOTES); ?></a></td>
                    <td class="nowrap center hidden-phone"><?php echo $row->ftype; ?></td>
                    <td class="nowrap center hidden-phone"><span
                                class="icon-<?php echo ($row->status) ? 'publish' : 'unpublish'; ?> btn btn-micro active"></span>
                    </td>
                    <td class="nowrap center hidden-phone"><span
                                class="icon-<?php echo ($row->compulsory) ? 'publish' : 'unpublish'; ?> btn btn-micro active">
                    </td>
                    <td class="nowrap center hidden-phone"><span
                                class="icon-<?php echo ($row->search) ? 'publish' : 'unpublish'; ?> btn btn-micro active">
                    </td>
                    <td class="nowrap center hidden-phone"><span
                                class="icon-<?php echo ($row->categoryfilter) ? 'publish' : 'unpublish'; ?> btn btn-micro active">
                    </td>
                    <td class="nowrap center hidden-phone"><?php echo $row->id; ?></td>

                </tr>
                <?php
            }
            ?>
            </tbody>
            <tfoot>
            <tr>
                <td colspan="10">
                    <?php echo $this->pagination->getListFooter(); ?>
                </td>
            </tr>
            </tfoot>
        </table>
    </div>
</form>
