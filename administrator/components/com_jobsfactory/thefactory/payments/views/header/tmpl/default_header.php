<?php


$app = JFactory::getApplication();
$doc = JFactory::getDocument();

$task = $app->input->get('task');
$doc->addScriptDeclaration("
    jQuery(document).ready( function() {
        jQuery('.quick_icon_image_button.selected').parent().css({'border-right-width':'3px','border-bottom-width':'3px'});
    });
    
");

?>
<div id="cpanel" class="span10 pull-right">
    <?php
    $link = 'index.php?option=' . APP_EXTENSION . '&amp;task=orders.listing';
    JTheFactoryAdminHelper::quickIconButton($link, 'payments/orders.png', JText::_("FACTORY_ORDERS_BUTTON"), (strpos($task, 'orders.') !== FALSE) ? 'class="selected"' : '');

    $link = 'index.php?option=' . APP_EXTENSION . '&amp;task=payments.listing';
    JTheFactoryAdminHelper::quickIconButton($link, 'payments/payments.png', JText::_("FACTORY_PAYMENTS_BUTTON"), (strpos($task, 'payments.') !== FALSE) ? 'class="selected"' : '');

    $link = 'index.php?option=' . APP_EXTENSION . '&amp;task=balances.listing';
    JTheFactoryAdminHelper::quickIconButton($link, 'payments/balances.png', JText::_("FACTORY_BALANCES_BUTTON"), (strpos($task, 'balances.') !== FALSE) ? 'class="selected"' : '');
    ?>
</div>
