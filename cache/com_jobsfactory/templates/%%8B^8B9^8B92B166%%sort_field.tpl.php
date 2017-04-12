<?php /* Smarty version 2.6.28, created on 2016-12-15 15:16:30
         compiled from elements/sort_field.tpl */ ?>
<?php if ($this->_tpl_vars['filter_order'] == $this->_tpl_vars['key']): ?>
    <a href="javascript:void(0);" onclick="jobObject.submitListForm('<?php echo $this->_tpl_vars['key']; ?>
','!<?php echo $this->_tpl_vars['filter_order_Dir']; ?>
');"><?php echo $this->_tpl_vars['label']; ?>

	<?php if ($this->_tpl_vars['filter_order_Dir'] == 'DESC'): ?>
		<img src="<?php echo $this->_tpl_vars['TEMPLATE_IMAGES']; ?>
sort-arrow-down.gif" style="border:none;" alt="Desc" />
	<?php else: ?>
		<img src="<?php echo $this->_tpl_vars['TEMPLATE_IMAGES']; ?>
sort-arrow-up.gif" style="border:none;" alt="Asc" />
	<?php endif; ?>
    </a>
<?php else: ?>
    <a href="javascript:void(0);" onclick="jobObject.submitListForm('<?php echo $this->_tpl_vars['key']; ?>
','<?php echo $this->_tpl_vars['filter_order_Dir']; ?>
');"><?php echo $this->_tpl_vars['label']; ?>
</a>
<?php endif; ?>