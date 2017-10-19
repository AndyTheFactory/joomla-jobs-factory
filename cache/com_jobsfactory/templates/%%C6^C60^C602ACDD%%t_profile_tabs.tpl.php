<?php /* Smarty version 2.6.28, created on 2017-10-09 21:39:31
         compiled from elements/userprofile/t_profile_tabs.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('modifier', 'translate', 'elements/userprofile/t_profile_tabs.tpl', 15, false),)), $this); ?>
<?php echo '
<script type="text/javascript">
    jQuery(document).ready( function ($) {
        $(document).on("click", "#job_tabmenu li a", function(event){
           location.href = this.rel;
        });
    });
</script>
'; ?>


<!-- Begin Content -->
<div>
    <ul class="nav nav-tabs" id="job_tabmenu">
        <li class="<?php if (( 'userdetails' == $this->_tpl_vars['task'] )): ?>active<?php else: ?>inactive<?php endif; ?>">
           <a data-toggle="tab" href="#tab1" rel="<?php echo $this->_tpl_vars['links']->getUserdetailsRoute(); ?>
"><?php echo ((is_array($_tmp='COM_JOBS_MY_PROFILE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
        <li>

        <?php if ($this->_tpl_vars['paymentItems']): ?>
            <li class = "<?php if (( 'payments.history' == $this->_tpl_vars['task'] )): ?>active<?php else: ?>inactive<?php endif; ?>">
                <a data-toggle="tab" href="#tab2" rel="<?php echo $this->_tpl_vars['links']->getPaymentsHistoryRoute(); ?>
"><?php echo ((is_array($_tmp='COM_JOBS_PAYMENT_BALANCE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
            </li>
        <?php endif; ?>
    </ul>

    <div id="config-document" class="tab-content">
        <div id="tab1" class="tab-pane <?php if (( 'userdetails' == $this->_tpl_vars['task'] )): ?>active<?php else: ?>inactive<?php endif; ?>">
            <div class="row-fluid">
                <div class="span12">&nbsp;</div>
            </div>
        </div>
        <?php if ($this->_tpl_vars['paymentItems']): ?>
            <div id="tab2" class="tab-pane <?php if (( 'payments.history' == $this->_tpl_vars['task'] )): ?>active<?php else: ?>inactive<?php endif; ?>">
                <div class="row-fluid">
                    <div class="span12">&nbsp;</div>
                </div>
            </div>
        <?php endif; ?>
    </div>
    </div>
<!-- End Content -->
<div style="clear: both;"></div>