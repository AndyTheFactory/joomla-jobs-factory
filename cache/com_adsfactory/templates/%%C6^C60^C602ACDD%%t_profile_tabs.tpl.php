<?php /* Smarty version 2.6.28, created on 2017-03-14 13:54:43
         compiled from elements/userprofile/t_profile_tabs.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('modifier', 't', 'elements/userprofile/t_profile_tabs.tpl', 4, false),)), $this); ?>
<!-- Begin Content -->
<ul class="nav nav-tabs" id="ads_profile">
    <li class="<?php if (( 'userdetails' == $this->_tpl_vars['task'] )): ?>active<?php else: ?>inactive<?php endif; ?>">
       <a href="<?php echo $this->_tpl_vars['links']->getUserdetailsRoute(); ?>
"><?php echo ((is_array($_tmp='COM_ADS_MY_PROFILE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</a>
   <li>

    <?php if ($this->_tpl_vars['paymentItems']): ?>
        <li class = "<?php if (( 'payments.history' == $this->_tpl_vars['task'] )): ?>active<?php else: ?>inactive<?php endif; ?>">
            <a href="<?php echo $this->_tpl_vars['links']->getPaymentsHistoryRoute(); ?>
"><?php echo ((is_array($_tmp='COM_ADS_PAYMENT_BALANCE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</a>
        </li>
        <?php if ($this->_tpl_vars['creditEnabled']): ?>
            <li class="<?php if (( 'user.creditoffers' == $this->_tpl_vars['task'] )): ?>active<?php else: ?>inactive<?php endif; ?>">
                <a href="<?php echo $this->_tpl_vars['links']->getCreditOffersRoute(); ?>
"><?php echo ((is_array($_tmp='COM_ADS_TAB_CREDITS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</a>
            </li>
        <?php endif; ?>
        <?php if ($this->_tpl_vars['packageEnabled']): ?>
            <li class="<?php if (( 'user.packageoffers' == $this->_tpl_vars['task'] )): ?>active<?php else: ?>inactive<?php endif; ?>">
                <a href="<?php echo $this->_tpl_vars['links']->getPackagesRoute(); ?>
"><?php echo ((is_array($_tmp='COM_ADS_TAB_PACKAGES')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</a>
            </li>
        <?php endif; ?>
    <?php endif; ?>
</ul>
<!-- End Content -->
