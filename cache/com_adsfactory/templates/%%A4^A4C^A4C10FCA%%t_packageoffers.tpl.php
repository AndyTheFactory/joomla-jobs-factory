<?php /* Smarty version 2.6.28, created on 2017-03-14 13:54:49
         compiled from t_packageoffers.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_packageoffers.tpl', 1, false),array('modifier', 't', 't_packageoffers.tpl', 4, false),array('modifier', 'count', 't_packageoffers.tpl', 8, false),)), $this); ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array('file' => "user.css"), $this);?>


<span class="v_spacer_15"></span>
<div class="componentheading"><?php echo ((is_array($_tmp='COM_ADS_PACKAGES_OFFERS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</div>

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/userprofile/t_profile_tabs.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>

<?php if (count($this->_tpl_vars['lists']['packages'])): ?>
    <div class="ads-packagecontainer container-fluid">

        <?php $_from = $this->_tpl_vars['lists']['packages']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['key'] => $this->_tpl_vars['package']):
?>
            <div class="pull-left text-center ads-package">
                <form action="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php" method="post" name="paymentform" id="paymentform">
                    <input name="option" type="hidden" value="<?php echo $this->_tpl_vars['option']; ?>
" />
                    <input name="task" type="hidden" value="packagesbalance.checkout" />
                    <input name="controller" type="hidden" value="packagesbalance" />
                    <input name = "returnToTask" type = "hidden" value = "user.packageoffers"/>
                    <input name="amount" type="hidden" value="<?php echo $this->_tpl_vars['package']->price; ?>
" />
                    <input name="package_currency" type="hidden" value="<?php echo $this->_tpl_vars['package']->currency; ?>
" />
                    <input name="days_availability" type="hidden" value="<?php echo $this->_tpl_vars['package']->days_availability; ?>
" />
                    <input name="packageid" type="hidden" value="<?php echo $this->_tpl_vars['package']->id; ?>
" />
                    <input name="Itemid" type="hidden" value="<?php echo $this->_tpl_vars['Itemid']; ?>
" />
                    <div class="span12 ads-addtocart">
                        <?php if ($this->_tpl_vars['package']->price): ?>
                            <input type="submit" name="submit" value="<?php echo $this->_tpl_vars['purchaselink']; ?>
" class="btn btn-success" />
                        <?php else: ?>
                            <a class="ads_packages_link btn btn-info" href="index.php?option=<?php echo $this->_tpl_vars['option']; ?>
&controller=packagesbalance&task=free_credit&credit=<?php echo $this->_tpl_vars['package']->id; ?>
&amp;Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
" ><?php echo ((is_array($_tmp='COM_ADS_GET_FREE_PACKAGE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</a>
                        <?php endif; ?>
                    </div>
                    <div class="span12 ads-packagetitle">
                        <?php echo $this->_tpl_vars['package']->name; ?>

                    </div>
                    <div class="span12 ads-price">
                        <span><?php echo $this->_tpl_vars['package']->price; ?>
 <?php echo $this->_tpl_vars['package']->currency; ?>
</span>
                    </div>
                    <div class="span12 ads-packageinfo">
                       <div class="span12">
                        <?php if ($this->_tpl_vars['package']->listings_allowedno): ?>
                           <?php echo $this->_tpl_vars['package']->listings_allowedno; ?>
 <?php echo ((is_array($_tmp='COM_ADS_PACKAGES_LISTINGS_ALLOWED_NO')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>

                        <?php elseif ($this->_tpl_vars['package']->listings_allowedno === 0): ?>
                           <?php echo ((is_array($_tmp='COM_ADS_UNLIMITED_LISTINGS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
 
                        <?php endif; ?>
                       </div>
                       <div class="span12">
                        <?php if ($this->_tpl_vars['package']->images_allowedno): ?>
                            <?php echo $this->_tpl_vars['package']->images_allowedno; ?>
 <?php echo ((is_array($_tmp='COM_ADS_PACKAGES_IMAGES_ALLOWED_NO')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>

                        <?php elseif ($this->_tpl_vars['package']->images_allowedno === 0): ?>
                            <?php echo ((is_array($_tmp='COM_ADS_UNLIMITED_IMAGES')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>

                        <?php endif; ?>
                       </div>
                       <div class="span12">
                        <?php if ($this->_tpl_vars['package']->contacts_allowedno): ?>
                           <?php echo $this->_tpl_vars['package']->contacts_allowedno; ?>
 <?php echo ((is_array($_tmp='COM_ADS_PACKAGES_CONTACTS_ALLOWED_NO')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>

                        <?php elseif ($this->_tpl_vars['package']->contacts_allowedno === 0): ?>
                           <?php echo ((is_array($_tmp='COM_ADS_UNLIMITED_CONTACTS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>

                        <?php endif; ?>
                       </div>
                       <div class="span12">
                           <?php echo ((is_array($_tmp='COM_ADS_DEFAULT_PACKAGE_DAYS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
: <?php if ($this->_tpl_vars['package']->days_availability == -1): ?> <?php echo ((is_array($_tmp='COM_ADS_UNLIMITED')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
 <?php else: ?> <?php echo $this->_tpl_vars['package']->days_availability; ?>
  <?php endif; ?>
                       </div>
                    </div>
                </form>
            </div>
        <?php endforeach; endif; unset($_from); ?>
    </div>
<?php endif; ?>