<?php

 ?>

<?php if (!empty($this->sidebar)): ?>
    <div id="j-sidebar-container" class="span2">
        <?php echo $this->sidebar; ?>
    </div>
<?php endif; ?>

<div id="cpanel" class="row-fluid">
    <div class='span6'>
        <?php
        $link = 'index.php?option=com_jobsfactory&amp;task=orders.listing';
        JTheFactoryAdminHelper::quickiconButton($link, 'admin/paymentitems.png', JText::_("COM_JOBS_VIEW_ORDERS"));

        $link = 'index.php?option=com_jobsfactory&amp;task=payments.listing';
        JTheFactoryAdminHelper::quickiconButton($link, 'admin/payments.png', JText::_("COM_JOBS_VIEW_PAYMENTS"));

        $link = 'index.php?option=com_jobsfactory&amp;task=balances.listing';
        JTheFactoryAdminHelper::quickiconButton($link, 'admin/payments.png', JText::_("COM_JOBS_USER_PAYMENT_BALANCES"));

        ?>
    </div>
</div>
<div style="height:100px">&nbsp;</div>
<div style="clear:both;"></div>
