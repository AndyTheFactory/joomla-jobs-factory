<?php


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
        <fieldset class="adminform form-horizontal">
            <legend><?php echo JText::_('FACTORY_CATEGORY_AVAILABILITY'); ?></legend>
            <div id="categories_overlay" <?php echo $this->category_selection_style; ?>>
                <?php echo JText::_("FACTORY_THIS_FIELD_PAGE_HAS_NO_CATEGORY_SELECTION"); ?>
            </div>
            <?php echo $this->form->renderFieldset('category'); ?>
        </fieldset>
    </div>
</div>
