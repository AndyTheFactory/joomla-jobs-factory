<?php


JTheFactoryAdminHelper::renderSidebar();
?>

<div id="j-main-container" class="span10">
    <h1><?php echo JText::_("FACTORY_REFRESHING__CURRENCY_CONVERSION_RATES"); ?></h1>
    <div>
        <h2><?php echo JText::_("FACTORY_USING_YAHOO_CONVERSION"); ?></h2>
        <span class="check-currency"><?php echo JHtml::_('link', 'http://finance.yahoo.com/currency-investing', JText::_('FACTORY_SEE_CURRENCIES_IN_YAHOO'), ['target' => '_blank']); ?></span>
    </div>
    <div><h3><?php echo JText::_("FACTORY_DEFAULT_CURRENCY"), ": $this->default_currency"; ?></h3></div>

    <ul>
        <?php foreach ($this->results as $res): ?>
            <li><?php echo $res; ?></li>
        <?php endforeach; ?>
    </ul>
    <form name="adminForm" id="adminForm" action="index.php" method="get">
        <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
        <input type="hidden" name="task" value="currencies.listing"/>
        <input type="hidden" name="boxchecked" value=""/>
    </form>
</div>
