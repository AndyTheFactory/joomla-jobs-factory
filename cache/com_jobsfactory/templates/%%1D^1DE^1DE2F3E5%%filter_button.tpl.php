<?php /* Smarty version 2.6.28, created on 2016-12-15 15:17:44
         compiled from elements/filter_button.tpl */ ?>
<?php $this->assign('selected_tab', "filter_link_my_".($this->_tpl_vars['filter'])); ?>
<?php $this->assign('link', $this->_tpl_vars['links'][$this->_tpl_vars['selected_tab']]); ?>

<li class="<?php if (( $this->_tpl_vars['filter'] == $this->_tpl_vars['filter_myjobs'] )): ?>active<?php else: ?>inactive<?php endif; ?>">
	<a data-toggle="tab" href="#tab_<?php echo $this->_tpl_vars['filter']; ?>
" rel="<?php echo $this->_tpl_vars['link']; ?>
"><?php echo $this->_tpl_vars['label']; ?>
</a>
</li>