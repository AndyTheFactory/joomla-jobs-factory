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
 * @subpackage: category
 *            -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');

$doc = JFactory::getDocument();

$doc->addStyleDeclaration("
	#quickadd textarea{
		width:100%;
		-moz-box-sizing: border-box;
		-webkit-box-sizing: border-box;
		box-sizing: border-box;
	}
");

$doc->addScriptDeclaration("
        function showQuickAdd()
        {
            jQuery('#quickaddbutton').hide();
            jQuery('#quickadd').show('fast');
        }
     ");

JTheFactoryAdminHelper::renderSidebar();
?>

<form action="index.php" method="post" name="adminForm" id="adminForm">
    <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
    <input type="hidden" name="task" value=""/>
    <input type="hidden" name="boxchecked" value="0"/>

    <div id="j-main-container" class="span10">
        <table class="table adminlist table-condensed table-striped">
            <thead>
            <tr>
                <th width="30" class="nowrap center hidden-phone"><input type="checkbox" name="toggle" value=""
                                                                         onclick="Joomla.checkAll(this);"/></th>
                <th width="40" class="nowrap center hidden-phone">
                    <a href="javascript:Joomla.submitbutton('category.savecatorder')" class="saveorder"
                       title="<?php echo JText::_('FACTORY_SAVE_ORDERING'); ?>"></a>
                </th>
                <th width="25%"><?php echo JText::_('FACTORY_CATEGORIES'); ?></th>
                <th width="*%" class="hidden-phone"><?php echo JText::_('FACTORY_DESCRIPTION'); ?></th>
                <th width="5%"><?php echo JText::_('FACTORY_STATUS'); ?></th>
            </tr>
            </thead>
            <tbody>
            <?php foreach ($this->categories as $i => $row): ?>
                <tr class="row<?php echo $i % 2; ?>">
                    <td class="nowrap center hidden-phone"><?php echo JHTML::_('grid.id', $i, $row->id); ?></td>
                    <td class="nowrap center hidden-phone"><input name='order_<?php echo $row->id; ?>' type='text'
                                                                  class='inputbox  input-mini' size='1'
                                                                  value='<?php echo $row->ordering; ?>'/></td>
                    <td>
                        <span style="padding-left: <?php echo $row->depth * 20 ?>px;">
                            <sup>|<span style="text-decoration:underline;">&nbsp;&nbsp;&nbsp;</span></sup>
                            <a href='index.php?option=<?php echo APP_EXTENSION; ?>&task=category.editcat&cid=<?php echo $row->id; ?>'><?php echo $row->catname; ?></a>
                        </span>
                    </td>
                    <td class="hidden-phone"><?php echo $row->description; ?></td>
                    <td><?php
                        $states = [
                            0 => ['publish_cat', 'JUNPUBLISHED', 'FACTORY_UNPUBLISHED__PUBLISH', 'JUNPUBLISHED', true, 'unpublish', 'unpublish'],
                            1 => ['unpublish_cat', 'JPUBLISHED', 'FACTORY_PUBLISHED__UNPUBLISH', 'JPUBLISHED', true, 'publish', 'publish'],
                        ];
                        echo JHtml::_('jgrid.state', $states, $row->status, $i, 'category.');
                        ?>
                    </td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
        <div class="row-fluid" id="quickaddbutton">
            <div class="span3">
                <button class="button btn" onclick="showQuickAdd();"
                        type="button"><?php echo JText::_('FACTORY_QUICKADD'); ?></button>
            </div>
            <div class="span9"></div>
        </div>
        <div style="display:none;" class="container span12" id="quickadd">
            <div class="row-fluid">
                <div class="span7">
                    <h3><?php echo JText::_('FACTORY_TO_QUICK_ADD_CATEGORIES'); ?></h3>
                </div>
                <div class="span5"></div>
            </div>
            <div class="row-fluid">
                <div class="span7">
                    <textarea name="quickadd" cols="40" rows="10"></textarea><br/>
                </div>
                <div class="span5"></div>
            </div>
            <div class="row-fluid">
                <div class="span7">
                    <button class="btn btn-large"
                            onclick="Joomla.submitform('category.quickaddcat');"><?php echo JText::_('FACTORY_QUICKADD'); ?></button>
                </div>
                <div class="span5"></div>
            </div>
        </div>
    </div>
</form>
