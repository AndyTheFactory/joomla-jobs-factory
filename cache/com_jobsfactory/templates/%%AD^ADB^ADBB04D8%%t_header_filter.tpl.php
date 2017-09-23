<?php /* Smarty version 2.6.28, created on 2017-09-24 00:18:44
         compiled from elements/t_header_filter.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('modifier', 'count', 'elements/t_header_filter.tpl', 2, false),array('modifier', 'translate', 'elements/t_header_filter.tpl', 15, false),)), $this); ?>
<?php echo $this->_tpl_vars['inputsHiddenFilters']; ?>

<?php if (count($this->_tpl_vars['htmlLabelFilters']) > 0): ?>
    <div>
		<?php $_from = $this->_tpl_vars['htmlLabelFilters']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }$this->_foreach['filters'] = array('total' => count($_from), 'iteration' => 0);
if ($this->_foreach['filters']['total'] > 0):
    foreach ($_from as $this->_tpl_vars['key'] => $this->_tpl_vars['item']):
        $this->_foreach['filters']['iteration']++;
?>
		  <?php echo $this->_tpl_vars['key']; ?>
 - <span class="job_filter"><?php echo $this->_tpl_vars['item']; ?>
</span><?php if (! ($this->_foreach['filters']['iteration'] == $this->_foreach['filters']['total'])): ?>,<?php endif; ?>
    	<?php endforeach; endif; unset($_from); ?>
        	<a href="index.php?option=com_jobsfactory&task=<?php if ($this->_tpl_vars['task'] == 'myjobs'): ?>myjobs<?php else: ?>listjobs<?php endif; ?>&reset=all&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
">
                <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
remove_filter1.png" border="0" title="Remove Filters" alt="Remove filter"
                    onmouseover="this.src='<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
remove_filter2.png';"
                    onmouseout="this.src='<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
remove_filter1.png';" /></a>
    	<br /><br />
    </div>
<?php endif; ?>
<?php if ($this->_tpl_vars['task'] == 'showSearchResults'): ?>
    <a href="index.php?option=com_jobsfactory&task=show_search&reload=1&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
"><?php echo ((is_array($_tmp='COM_JOBS_BACK_TO_SEARCH')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
<?php endif; ?>