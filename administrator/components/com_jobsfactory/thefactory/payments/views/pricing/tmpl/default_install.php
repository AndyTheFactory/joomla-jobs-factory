<?php


$doc = JFactory::getDocument();
JHtml::_('jquery.framework');

$doc->addScript('components/' . APP_EXTENSION . '/thefactory/assets/js/upload-file.js');
$doc->addStyleSheet('components/' . APP_EXTENSION . '/thefactory/assets/css/upload-file.css');
JTheFactoryAdminHelper::renderSidebar();
?>

<form action="index.php" method="post" name="adminForm" id="adminForm" enctype="multipart/form-data"
      class="form-inline">
    <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
    <input type="hidden" name="task" value="pricing.doupload"/>

    <div id="j-main-container" class="span10">
        <div class="info_header">
            <h2><?php echo JText::_("FACTORY_UPLOAD_PRICING_ITEM_ZIP_PACK") ?></h2>
        </div>
        <div class="span6">
            <div class="input-group">   
                <span class="btn btn-primary btn-file">
                    <?php echo JText::_("FACTORY_NEW_PRICING_ZIP"); ?><input type="file" name="pack"/>
                </span>
                <input type="text" class="form-control txt-file" readonly/>
            </div>
        </div>
    </div>
</form>
