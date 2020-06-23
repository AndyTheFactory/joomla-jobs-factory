<?php

// Access the file from Joomla environment


JTheFactoryAdminHelper::renderSidebar();
?>

<div id="j-main-container" class="span10">
    <div class="payment_withdraw">
        <div class="info_payment">
            <?php

            $amountToPay = JTheFactoryFiltersHelper::trigger('filterPriceToDisplay', $this->userbalance->req_withdraw);
            echo sprintf(JText::_('FACTORY_WITHDRAW_PAYMENT_INFO'), $amountToPay, trim($this->userbalance->currency), "<span class='username'>" . trim($this->user->username) . "</span>", JHtml::date($this->userbalance->last_withdraw_date, $this->cfg->date_format));
            ?>
        </div>
        <?php
        // Display PayPal payment form
        echo $this->withdrawForm;
        ?>
    </div>
</div>
