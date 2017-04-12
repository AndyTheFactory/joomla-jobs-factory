<?php /* Smarty version 2.6.28, created on 2017-03-14 13:54:48
         compiled from t_creditoffers.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_creditoffers.tpl', 1, false),array('modifier', 't', 't_creditoffers.tpl', 4, false),array('modifier', 'count', 't_creditoffers.tpl', 8, false),)), $this); ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array('file' => "user.css"), $this);?>


<span class="v_spacer_15"></span>
<div class="componentheading"><?php echo ((is_array($_tmp='COM_ADS_AVAILABLE_PACKAGE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</div>

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/userprofile/t_profile_tabs.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>

<?php if ($this->_tpl_vars['creditEnabled'] && count($this->_tpl_vars['lists']['credits'])): ?>
    <div class="ads-packagecontainer container-fluid">
        <?php $_from = $this->_tpl_vars['lists']['credits']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['key'] => $this->_tpl_vars['credit']):
?>
            <div class="pull-left text-center ads-package">
                <form action="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php" method="post" name="paymentform" id="paymentform">
                    <input name="option" type="hidden" value="<?php echo $this->_tpl_vars['option']; ?>
" />
                    <input name="task" type="hidden" value="creditsbalance.checkout" />
                    <input name="controller" type="hidden" value="creditsbalance" />
                    <input name="returnToTask" type = "hidden" value = "user.creditoffers"/>
                    <input name="amount" type="hidden" value="<?php echo $this->_tpl_vars['credit']->price; ?>
" />
                    <input name="credits" type="hidden" value="<?php echo $this->_tpl_vars['credit']->credits; ?>
" />
                    <input name="creditid" type="hidden" value="<?php echo $this->_tpl_vars['credit']->id; ?>
" />
                    <input name="Itemid" type="hidden" value="<?php echo $this->_tpl_vars['Itemid']; ?>
" />
                    
                    <div class="span12 ads-addtocart">
                        <?php if ($this->_tpl_vars['credit']->price): ?>
                            <input type="submit" name="submit" value="<?php echo $this->_tpl_vars['purchaselink']; ?>
" class="btn btn-success" />
                        <?php else: ?>
                            <a class="ads_packages_link btn btn-info" href="index.php?option=<?php echo $this->_tpl_vars['option']; ?>
&controller=creditsbalance&task=free_credit&credit=<?php echo $this->_tpl_vars['credit']->id; ?>
&amp;Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
" ><?php echo ((is_array($_tmp='COM_ADS_GET_FREE_CREDITS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</a>
                        <?php endif; ?>
                    </div>
                    <div class="span12 ads-packagetitle">
                        <?php echo $this->_tpl_vars['credit']->name; ?>

                    </div>
                    <div class="span12 ads-price">
                        <span><?php echo $this->_tpl_vars['credit']->price; ?>
 <?php echo $this->_tpl_vars['credit']->currency; ?>
</span>
                    </div>
                    <div class="span12 ads-credits">
                        <span><?php echo $this->_tpl_vars['credit']->credits; ?>
</span> <?php echo ((is_array($_tmp='COM_ADS_CREDITS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>

                    </div>
                </form>
            </div>
        <?php endforeach; endif; unset($_from); ?>
    </div>
<?php endif; ?>