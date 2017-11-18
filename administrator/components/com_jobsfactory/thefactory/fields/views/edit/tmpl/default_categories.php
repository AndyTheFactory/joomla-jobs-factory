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
$doc = JFactory::getDocument();
$doc->addScriptDeclaration("
    jQuery('#button_select_all').click(
        function() {
            CustomFields.selectAllCategories();   
        }
    );
    jQuery('#button_select_none').click(
        function() {
            CustomFields.selectNoneCategories();   
        }
    );
");
?>
<div class="row-fluid">
    <div class="span12">
    	<fieldset class = "adminform form-horizontal">
    		<legend><?php echo JText::_('FACTORY_CATEGORY_AVAILABILITY'); ?></legend>
            <div id = "categories_overlay" <?php echo $this->category_selection_style; ?>>
            	<?php echo JText::_("FACTORY_THIS_FIELD_PAGE_HAS_NO_CATEGORY_SELECTION"); ?>
            </div>            
            <?php echo $this->form->renderFieldset('category');?>
        </fieldset>    
    </div>
</div>
