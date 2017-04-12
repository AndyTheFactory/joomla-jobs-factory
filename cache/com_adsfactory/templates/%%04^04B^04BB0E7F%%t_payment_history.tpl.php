<?php /* Smarty version 2.6.28, created on 2017-03-14 13:54:46
         compiled from t_payment_history.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_payment_history.tpl', 1, false),array('function', 'printprice', 't_payment_history.tpl', 12, false),array('function', 'cycle', 't_payment_history.tpl', 89, false),array('function', 'printdate', 't_payment_history.tpl', 99, false),array('modifier', 't', 't_payment_history.tpl', 3, false),array('modifier', 'count', 't_payment_history.tpl', 91, false),array('modifier', 'string_format', 't_payment_history.tpl', 94, false),)), $this); ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array('file' => "user.css"), $this);?>


<div class="componentheading"><?php echo ((is_array($_tmp='COM_ADS_CURRENT_BALANCE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</div>
<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/userprofile/t_profile_tabs.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<div class="v_spacer_30"></div>
<div class="ads-paymentcontainer container-fluid">
    <div class="row-fluid">
        <div class="span6 ads-balance-box">
            <div class="row-fluid">
                <div class="pull-left"><?php echo ((is_array($_tmp='FACTORY_LEGEND_TOTAL_EARNINGS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</div>
                <?php $this->assign('totalprice', $this->_tpl_vars['balance']->balance+$this->_tpl_vars['balance']->withdrawn_until_now); ?>
                <div class="pull-right"><?php echo $this->_plugins['function']['printprice'][0][0]->smarty_print_price(array('price' => $this->_tpl_vars['totalprice'],'currency' => $this->_tpl_vars['balance']->currency), $this);?>
</div>
            </div>
            <?php if ($this->_tpl_vars['withdraw_enabled']): ?>
            <div class="row-fluid">
                <div class="pull-left"><?php echo ((is_array($_tmp='FACTORY_LEGEND_REQ_WITHDRAWAL')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</div>
                <div class="pull-right"><?php echo $this->_plugins['function']['printprice'][0][0]->smarty_print_price(array('price' => $this->_tpl_vars['balance']->req_withdraw,'currency' => $this->_tpl_vars['balance']->currency), $this);?>
</div>
            </div>
            <div class="row-fluid">
                <div class="pull-left"><?php echo ((is_array($_tmp='FACTORY_LEGEND_WITHDRAWN')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</div>
                <div class="pull-right"><?php echo $this->_plugins['function']['printprice'][0][0]->smarty_print_price(array('price' => $this->_tpl_vars['balance']->withdrawn_until_now,'currency' => $this->_tpl_vars['balance']->currency), $this);?>
</div>
            </div>
            <?php endif; ?>            
            <div class="row-fluid">
                <div class="pull-left"><?php echo ((is_array($_tmp='FACTORY_YOUR_CURRENT_BALANCE_IS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</div>
                <div class="pull-right"><span class = "badge badge-success balance_box"><?php echo $this->_plugins['function']['printprice'][0][0]->smarty_print_price(array('price' => $this->_tpl_vars['balance']->balance,'currency' => $this->_tpl_vars['balance']->currency), $this);?>
</span></div>
            </div>
        </div>
        <div class="span6 ads-balance-actions">
            <form action = "<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php" method = "post" name = "paymentform">
                <input name = "option" type = "hidden" value = "<?php echo $this->_tpl_vars['option']; ?>
"/>
                <input name = "task" type = "hidden" value = "balance.checkout"/>
                <input name = "returnToTask" type = "hidden" value = "payments.history"/>
                <input name = "Itemid" type = "hidden" value = "<?php echo $this->_tpl_vars['Itemid']; ?>
"/>
            	<div class="control-group">
                    <label class="control-label" for="name"><?php echo ((is_array($_tmp='FACTORY_ADD_FUNDS_TO_YOUR_SITE_BALANCE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</label>
                    <div class="controls">
                        <input name = "amount" value = "" size = "6" type = "text" class = "inputbox" placeholder = "100 <?php echo $this->_tpl_vars['currency']; ?>
" />
                    </div>
                </div>
                <div class="btn-toolbar">
                    <div class="btn-group controls">
                        <input type="submit" name="submit" class="btn btn-primary" value="<?php echo ((is_array($_tmp='FACTORY_BUTTON_PURCHASE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
" />
                    </div>
                </div>                
            </form>
        </div>
    </div>
    <?php if ($this->_tpl_vars['packagebalance']): ?>
    <div class="row-fluid">
        <div class="span12"><div class="pull-left componentheading"><?php echo ((is_array($_tmp='FACTORY_YOUR_CURRENT_PACKAGES_ARE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</div></div>
    </div>
    <div class="row-fluid">
        <div class="span12 ads-packagebalance">
        <?php $_from = $this->_tpl_vars['packagebalance']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['key'] => $this->_tpl_vars['item']):
?>
            <div class="span4"><?php echo $this->_tpl_vars['rec']->current_count; ?>
&nbsp;<?php echo $this->_tpl_vars['rec']->packageitem; ?>
</div>
            <div class="span8"><?php echo ((is_array($_tmp='COM_ADS_VALIDITY')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
&nbsp;
                <?php if ($this->_tpl_vars['rec']->days_availability == -1): ?>
                    <?php echo ((is_array($_tmp='COM_ADS_UNLIMITED')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>

                <?php else: ?>
                    <?php echo $this->_tpl_vars['rec']->days_availability; ?>
&nbsp;<?php echo ((is_array($_tmp='COM_ADS_DEFAULT_PACKAGE_DAYS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>

                <?php endif; ?>
            </div>
        <?php endforeach; endif; unset($_from); ?>
        </div>
    </div>
    <?php endif; ?>
    <div class="row-fluid">
        <div class="span12"><h3><?php echo ((is_array($_tmp='FACTORY_PAYMENTS_HISTORY')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</h3></div>
    </div>    
    <div class="row-fluid">
        <div class="span4"><?php echo ((is_array($_tmp='FACTORY_FILTER_TYPE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
&nbsp;<?php echo $this->_tpl_vars['lists']['type']; ?>
</div>
        <div class="span4"><?php echo ((is_array($_tmp='FACTORY_FILTER_STATUS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
&nbsp;<?php echo $this->_tpl_vars['lists']['status']; ?>
</div>
    </div>    
    <div class="row-fluid">
        <div class="span12">
            <table class="ads-paymentshistory">
            <thead>
            <tr>
                <th class="left"><?php echo ((is_array($_tmp='FACTORY_ORDER')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</th>
                <th class="left hidden-phone" width = "180"><?php echo ((is_array($_tmp='FACTORY_DATE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</th>
                <th class="left hidden-phone"><?php echo ((is_array($_tmp='FACTORY_ORDER_DETAILS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</th>
                <th class="left" width="100"><?php echo ((is_array($_tmp='FACTORY_AMOUNT')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</th>
                <th class="rigth" width="70"><?php echo ((is_array($_tmp='FACTORY_STATUS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</th>
            </tr>
            </thead>
            <?php $_from = $this->_tpl_vars['orders']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['key'] => $this->_tpl_vars['order']):
?>
            <?php $this->assign('orderItems', $this->_tpl_vars['modelOrders']->getOrderItems($this->_tpl_vars['order']->id,'withdraw')); ?>            
            <tr class="<?php echo smarty_function_cycle(array('values' => 'odd,even'), $this);?>
">
                <td class = "left">
                    <?php if (((is_array($_tmp=$this->_tpl_vars['orderItems'])) ? $this->_run_mod_handler('count', true, $_tmp) : count($_tmp))): ?>
                        <a href="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=<?php echo $this->_tpl_vars['option']; ?>
&task=orderprocessor.details&orderid=<?php echo $this->_tpl_vars['order']->id; ?>
&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
" title="<?php echo ((is_array($_tmp='FACTORY_REQ_WITHDRAWAL')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
">
                    <?php endif; ?>
                    <?php echo ((is_array($_tmp=$this->_tpl_vars['order']->id)) ? $this->_run_mod_handler('string_format', true, $_tmp, "%.09d") : smarty_modifier_string_format($_tmp, "%.09d")); ?>

                    <?php if (((is_array($_tmp=$this->_tpl_vars['orderItems'])) ? $this->_run_mod_handler('count', true, $_tmp) : count($_tmp))): ?>
                        </a>
                    <?php endif; ?>
                </td>
                <td class="hidden-phone"><?php echo $this->_plugins['function']['printdate'][0][0]->smarty_printdate(array('date' => $this->_tpl_vars['order']->orderdate,'use_hour' => 1), $this);?>
</td>
                <td class="hidden-phone"><?php if ($this->_tpl_vars['orderItems']): ?><?php echo $this->_tpl_vars['orderItems'][0]->itemdetails; ?>
<?php endif; ?></td>
                <td class="left"><?php echo $this->_plugins['function']['printprice'][0][0]->smarty_print_price(array('price' => $this->_tpl_vars['order']->order_total,'currency' => $this->_tpl_vars['order']->order_currency), $this);?>
</td>
                <td class="right">
                    <div class="ads-order-status status-<?php echo $this->_tpl_vars['order']->status; ?>
">
                    <?php if (((is_array($_tmp=$this->_tpl_vars['orderItems'])) ? $this->_run_mod_handler('count', true, $_tmp) : count($_tmp))): ?>
                        <?php if ($this->_tpl_vars['order']->status == 'P'): ?><?php echo ((is_array($_tmp='FACTORY_PENDING')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?>
                        <?php if ($this->_tpl_vars['order']->status == 'C'): ?><?php echo ((is_array($_tmp='FACTORY_COMPLETED')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?>
                        <?php if ($this->_tpl_vars['order']->status == 'X'): ?><?php echo ((is_array($_tmp='FACTORY_CANCEL')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?>
                    <?php else: ?>
                        <a href = "<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=<?php echo $this->_tpl_vars['option']; ?>
&task=orderprocessor.details&orderid=<?php echo $this->_tpl_vars['order']->id; ?>
&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
">
                        <?php if ($this->_tpl_vars['order']->status == 'P'): ?><?php echo ((is_array($_tmp='FACTORY_PENDING')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?>
                        <?php if ($this->_tpl_vars['order']->status == 'C'): ?><?php echo ((is_array($_tmp='FACTORY_COMPLETED')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?>
                        <?php if ($this->_tpl_vars['order']->status == 'X'): ?><?php echo ((is_array($_tmp='FACTORY_CANCEL')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?>
                        </a>
                    <?php endif; ?>
                    </div>
                </td>
            </tr>
            <?php endforeach; endif; unset($_from); ?>
            </table>
            <tfoot>
                <td colspan="5"><?php echo $this->_tpl_vars['pagination']->getPagesLinks(); ?>
</td>
            </tfoot>
        </div>
    </div>    
    
</div>