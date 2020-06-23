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
 * @subpackage: category
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');

JTheFactoryAdminHelper::renderSidebar();
?>

<form action="index.php" method="post" name="adminForm" id="adminForm" class="form-validate">
    <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
    <input type="hidden" name="task" value="category.savecat"/>
    <input type="hidden" name="id" value="<?php echo $this->row->id; ?>"/>
    <input type="hidden" name="ordering" value="<?php echo $this->row->ordering; ?>"/>
    <div id="j-main-container" class="span10">
        <div class="span11 offset1">
            <div class="form-inline">
                <div class="span6">
                    <label for="catname"><?php echo JText::_('FACTORY_CATEGORY_NAME'); ?>: </label>
                    <input type="text" name="catname" class="form-control input-xxlarge input-large-text required"
                           value="<?php echo $this->row->catname; ?>"/>
                </div>
                <div class="span6">
                    <label for="catname"><?php echo JText::_('FACTORY_PARENT'); ?></label>
                    <?php echo JHtml::_('factorycategory.select', 'parent', 'class="form-control"', $this->row->parent, TRUE, FALSE, TRUE, JText::_('FACTORY_ROOT_CATEGORY')); ?>
                </div>
            </div>
            <div class="span12">
                <label for="description"><?php echo JText::_('FACTORY_DESCRIPTION'); ?></label>
                <textarea name="description" cols="30" rows="10"
                          class="form-control span6"><?php echo $this->row->description; ?></textarea>
            </div>
        </div>
    </div>
</form>

