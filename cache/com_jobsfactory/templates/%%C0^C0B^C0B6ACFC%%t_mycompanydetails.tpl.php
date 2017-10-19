<?php /* Smarty version 2.6.28, created on 2017-10-09 21:39:31
         compiled from t_mycompanydetails.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_mycompanydetails.tpl', 3, false),array('modifier', 'translate', 't_mycompanydetails.tpl', 4, false),)), $this); ?>
<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'js/t_javascript_language.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array(), $this);?>

<h1><?php echo ((is_array($_tmp='COM_JOBS_COMPANY_PROFILE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
&nbsp;<?php echo $this->_tpl_vars['user']->name; ?>
</h1>

<div class="jobs_userprofile">
<form action="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=com_jobsfactory&controller=user&task=savecompanydetails" method="post" name="rJobForm" id="rJobForm" enctype="multipart/form-data" >
	<input type="hidden" name="Itemid" value="<?php echo $this->_tpl_vars['Itemid']; ?>
" />
	<input type="hidden" name="option" value="<?php echo $this->_tpl_vars['option']; ?>
" />
    <input type="hidden" name="userid" value="<?php echo $this->_tpl_vars['companyId']; ?>
" />
    <?php if ($this->_tpl_vars['jobsUserId']): ?>
        <input type="hidden" name="id" value="<?php echo $this->_tpl_vars['jobsUserId']; ?>
" />
    <?php endif; ?>
    <input type="hidden" name="useruniqueid" value="<?php echo $this->_tpl_vars['user']->useruniqueid; ?>
" />
    <input type="hidden" name="isCompany" value="1" />
	<input type="hidden" name="task" value="saveCompanyDetails" />
	<input type="hidden" name="controller" value="user" />

    <span class="v_spacer_15"></span>
    <?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 't_companyprofile.tpl', 'smarty_include_vars' => array('label' => ((is_array($_tmp='COM_JOBS_COMPANY_PROFILE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)))));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>

</form>
</div>