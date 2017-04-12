<?php /* Smarty version 2.6.28, created on 2017-03-14 13:49:51
         compiled from t_listads.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_listads.tpl', 1, false),array('function', 'cycle', 't_listads.tpl', 24, false),array('modifier', 'count', 't_listads.tpl', 11, false),array('modifier', 't', 't_listads.tpl', 13, false),array('modifier', 'cat', 't_listads.tpl', 19, false),)), $this); ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array('file' => "listing.css"), $this);?>

<div class="row-fluid">
    <div class="span12">
        <div class="row-fluid">
            <div class="span12">
                <?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => "elements/list/t_listadds_header.tpl", 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
            </div>
        </div>
        <div class="row-fluid">
            <div class="span12 ads-listcontainer">
                <?php if (( count($this->_tpl_vars['ad_rows']) <= 0 )): ?>
                    <div class="adds_man_item1 span12 row-fluid">
                        <div class="span12"><?php echo ((is_array($_tmp='COM_ADS_NO_ADS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</div>
                    </div>
                <?php endif; ?>

                <?php $_from = $this->_tpl_vars['ad_rows']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['key'] => $this->_tpl_vars['item']):
?>
                    <?php if ($this->_tpl_vars['item']->featured && $this->_tpl_vars['item']->featured != 'none'): ?>
                        <?php $this->assign('class_featured', ((is_array($_tmp="listing-")) ? $this->_run_mod_handler('cat', true, $_tmp, $this->_tpl_vars['item']->featured) : smarty_modifier_cat($_tmp, $this->_tpl_vars['item']->featured))); ?>
                    <?php else: ?>
                        <?php $this->assign('class_featured', ""); ?>
                    <?php endif; ?>

                    <?php echo smarty_function_cycle(array('assign' => 'class_suffix','values' => "odd,even"), $this);?>

                    <?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => "elements/list/t_listadds_cell.tpl", 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
                <?php endforeach; endif; unset($_from); ?>
            </div>
        </div>
        <div class="pagination row-fluid">
            <div class="span12 center">
                <?php echo $this->_tpl_vars['pagination']->getPagesLinks(); ?>

            </div>
        </div>
    </div>
</div>