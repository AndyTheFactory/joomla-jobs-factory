<?php



JTheFactoryAdminHelper::renderSidebar();
?>
<form name="adminForm" id="adminForm" method="post" action="index.php">
    <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
    <input type="hidden" name="task" value="category.doMoveCategories"/>
    <input type="hidden" name="cid" value="<?php echo $this->cid_list; ?>"/>

    <div id="j-main-container" class="span10">
        <div class="row-fluid">
            <div class="span2"><?php echo JText::_("FACTORY_MOVE_CATEGORIES"); ?>:</div>
            <div class="span10">
                <?php foreach ($this->cats as $cat) {
                    echo $cat->catname . "<br />";
                } ?>
            </div>
        </div>
        <div class="row-fluid">
            <div class="span2"><?php echo JText::_("FACTORY_TO_CATEGORY"); ?>:</div>
            <div class="span10">
                <?php echo $this->parent; ?>
            </div>
        </div>
        <div class="row-fluid">
            <div class="span2">
                <a href="javascript:void(0);" class="btn btn-wide" onclick="document.adminForm.submit();">
                    <?php echo JText::_("FACTORY_CATEGORIES_MOVE"); ?>
                </a>
            </div>
            <div class="span10"></div>
        </div>
    </div>
</form>
