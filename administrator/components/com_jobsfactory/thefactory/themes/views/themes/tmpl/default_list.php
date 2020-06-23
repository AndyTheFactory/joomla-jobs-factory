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
 * @subpackage: themes
 *            -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');
JTheFactoryAdminHelper::renderSidebar();
JHtml::_("behavior.tooltip");

?>
<div id="j-main-container" class="span10">
    <form action="index.php" method="post" name="adminForm" id="adminForm">
        <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
        <input type="hidden" name="task" value="themes.setdefault"/>
        <input type="hidden" name="boxchecked" value="0"/>

        <table class="adminlist table table-condensed">
            <thead>
            <tr>
                <th class="title" width="10" colspan="2">
                    <?php echo JText::_('FACTORY_NR'); ?>
                </th>
                <th class="title">
                    <?php echo JText::_('FACTORY_THEME_NAME'); ?>
                </th>
                <th class="title hidden-phone">
                    <?php echo JText::_('FACTORY_DESCRIPTION'); ?>
                </th>
                <th class="title hidden-phone">
                    <?php echo JText::_('FACTORY_FOLDER'); ?>
                </th>
                <th class="title hidden-phone">
                    <?php echo JText::_('FACTORY_AUTHOR'); ?>
                </th>
                <th class="title hidden-phone">
                    <?php echo JText::_('FACTORY_VERSION'); ?>
                </th>
                <th class="title">
                    &nbsp;
                </th>
            </tr>
            </thead>
            <?php $i = 1; ?>
            <?php foreach ($this->themes as $theme): ?>
                <tr>
                    <td width="10"><?php echo $i++; ?></td>
                    <td width="10"><?php echo JHtml::_('grid.id', $i, basename(dirname($theme->manifest_file)), FALSE, 'theme'); ?> </td>
                    <td><?php echo $theme->name; ?></td>
                    <td class="title hidden-phone"><?php echo $theme->description; ?></td>
                    <td class="title hidden-phone"><?php echo basename(dirname($theme->manifest_file)); ?></td>
                    <td class="title hidden-phone"><?php echo $theme->author; ?></td>
                    <td class="title hidden-phone"><?php echo $theme->version; ?></td>
                    <td class="title hidden-phone">
                        <?php if (JTheFactoryThemesHelper::isCurrentTheme($theme->manifest_file)):; ?>
                            <span class="icon-checkmark-2 btn btn-primary hasTooltip"
                                  title='<?php echo JText::_('FACTORY_CURRENT_THEME'); ?>'></span>
                        <?php else: ?>
                            <a href="#" onclick="return listItemTask('cb<?php echo $i; ?>','themes.setdefault');">
                                    <span class="icon-minus-circle btn btn-active hasTooltip"
                                          title='<?php echo JText::_('FACTORY_USE_THIS_THEME'); ?>'></span>
                            </a>
                        <?php endif; ?>
                    </td>
                </tr>
            <?php endforeach; ?>
        </table>
    </form>
</div>
