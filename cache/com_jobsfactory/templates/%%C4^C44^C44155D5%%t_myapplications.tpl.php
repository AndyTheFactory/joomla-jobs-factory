<?php /* Smarty version 2.6.28, created on 2016-12-15 15:17:16
         compiled from t_myapplications.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_myapplications.tpl', 1, false),array('function', 'import_js_file', 't_myapplications.tpl', 4, false),array('modifier', 'translate', 't_myapplications.tpl', 7, false),)), $this); ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array(), $this);?>

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'js/t_javascript_language.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'js/t_javascript_countdown.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<?php echo $this->_plugins['function']['import_js_file'][0][0]->smarty_import_js_file(array('url' => "jobs.js"), $this);?>


<?php if ($this->_tpl_vars['isCandidate']): ?>
<h2><?php echo ((is_array($_tmp='COM_JOBS_MY_APPLICATIONS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
 (<?php echo $this->_tpl_vars['user']->name; ?>
&nbsp;<?php echo $this->_tpl_vars['user']->surname; ?>
)</h2>
<?php else: ?>
<h2><?php echo ((is_array($_tmp='COM_JOBS_APPLICATIONS_TO_MY_JOB_OPENINGS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</h2>
<?php endif; ?>


<form action="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php" method="get" name="jobsForm">
<input type="hidden" name="option" value="<?php echo $this->_tpl_vars['option']; ?>
">
<input type="hidden" name="task" value="<?php echo $this->_tpl_vars['task']; ?>
">
<input type="hidden" name="Itemid" value="<?php echo $this->_tpl_vars['Itemid']; ?>
">


<table align="center" cellpadding="0" cellspacing="0" width="100%" id="job_list_container">
    <tr style="height: 30px;">
    	<th style="width: auto; text-align: left;">
            <?php echo ((is_array($_tmp='COM_JOBS_POSITION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
 / <?php echo ((is_array($_tmp='COM_JOBS_CATEGORY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

       </th>
    	<th style="width: 190px; text-align: left;"><?php echo ((is_array($_tmp='COM_JOBS_APPLIED_DATE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

        </th>
    </tr>

<?php unset($this->_sections['jobsloop']);
$this->_sections['jobsloop']['name'] = 'jobsloop';
$this->_sections['jobsloop']['loop'] = is_array($_loop=$this->_tpl_vars['job_rows']) ? count($_loop) : max(0, (int)$_loop); unset($_loop);
$this->_sections['jobsloop']['show'] = true;
$this->_sections['jobsloop']['max'] = $this->_sections['jobsloop']['loop'];
$this->_sections['jobsloop']['step'] = 1;
$this->_sections['jobsloop']['start'] = $this->_sections['jobsloop']['step'] > 0 ? 0 : $this->_sections['jobsloop']['loop']-1;
if ($this->_sections['jobsloop']['show']) {
    $this->_sections['jobsloop']['total'] = $this->_sections['jobsloop']['loop'];
    if ($this->_sections['jobsloop']['total'] == 0)
        $this->_sections['jobsloop']['show'] = false;
} else
    $this->_sections['jobsloop']['total'] = 0;
if ($this->_sections['jobsloop']['show']):

            for ($this->_sections['jobsloop']['index'] = $this->_sections['jobsloop']['start'], $this->_sections['jobsloop']['iteration'] = 1;
                 $this->_sections['jobsloop']['iteration'] <= $this->_sections['jobsloop']['total'];
                 $this->_sections['jobsloop']['index'] += $this->_sections['jobsloop']['step'], $this->_sections['jobsloop']['iteration']++):
$this->_sections['jobsloop']['rownum'] = $this->_sections['jobsloop']['iteration'];
$this->_sections['jobsloop']['index_prev'] = $this->_sections['jobsloop']['index'] - $this->_sections['jobsloop']['step'];
$this->_sections['jobsloop']['index_next'] = $this->_sections['jobsloop']['index'] + $this->_sections['jobsloop']['step'];
$this->_sections['jobsloop']['first']      = ($this->_sections['jobsloop']['iteration'] == 1);
$this->_sections['jobsloop']['last']       = ($this->_sections['jobsloop']['iteration'] == $this->_sections['jobsloop']['total']);
?>
		<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/lists/t_listapplications_cell.tpl', 'smarty_include_vars' => array('application' => ($this->_tpl_vars['job_rows'][$this->_sections['jobsloop']['index']]),'index' => ($this->_sections['jobsloop']['rownum']))));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
	<?php endfor; endif; ?>
</table>
    <?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/t_listfooter.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>

</form>
<div style="clear: both;"></div>