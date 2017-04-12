<?php /* Smarty version 2.6.28, created on 2016-12-15 15:29:51
         compiled from t_complistcandidates.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_complistcandidates.tpl', 1, false),array('function', 'import_js_file', 't_complistcandidates.tpl', 3, false),array('modifier', 'translate', 't_complistcandidates.tpl', 6, false),)), $this); ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array(), $this);?>

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'js/t_javascript_language.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<?php echo $this->_plugins['function']['import_js_file'][0][0]->smarty_import_js_file(array('url' => "jobs.js"), $this);?>


<h2>
<?php echo ((is_array($_tmp='COM_JOBS_CANDIDATES_LIST')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

	<a href="index.php?option=com_jobsfactory&task=<?php echo $this->_tpl_vars['task']; ?>
&format=feed&limitstart=" target="_blank">
		<img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
f_rss.jpg" width="14" border="0" alt="RSS" />
	</a>
</h2>

<div align="right" style="text-align:right;">
<ul id="job_tabmenu">
    <li>
    	<a class="<?php if (( ! $this->_tpl_vars['filter_candidates'] )): ?>active<?php else: ?>inactive<?php endif; ?>" href="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=com_jobsfactory&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
&task=<?php echo $this->_tpl_vars['task']; ?>
&id=<?php echo $this->_tpl_vars['job_id']; ?>
&filter_candidates=">
    	    <?php echo ((is_array($_tmp='COM_JOBS_VIEW_ACTIVE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
    </li>
    <li>
        <a class="<?php if (( $this->_tpl_vars['filter_candidates'] == 'call' )): ?>active<?php else: ?>inactive<?php endif; ?>" href="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=com_jobsfactory&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
&task=<?php echo $this->_tpl_vars['task']; ?>
&id=<?php echo $this->_tpl_vars['job_id']; ?>
&filter_candidates=call">
            <?php echo ((is_array($_tmp='COM_JOBS_VIEW_CALL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
    </li>
    <li>
        <a class="<?php if (( $this->_tpl_vars['filter_candidates'] == 'analyze' )): ?>active<?php else: ?>inactive<?php endif; ?>" href="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=com_jobsfactory&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
&task=<?php echo $this->_tpl_vars['task']; ?>
&id=<?php echo $this->_tpl_vars['job_id']; ?>
&filter_candidates=analyze">
            <?php echo ((is_array($_tmp='COM_JOBS_VIEW_ANALYZE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
    </li>
    <li>
        <a class="<?php if (( $this->_tpl_vars['filter_candidates'] == 'rejected' )): ?>active<?php else: ?>inactive<?php endif; ?>" href="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=com_jobsfactory&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
&task=<?php echo $this->_tpl_vars['task']; ?>
&id=<?php echo $this->_tpl_vars['job_id']; ?>
&filter_candidates=rejected">
            <?php echo ((is_array($_tmp='COM_JOBS_VIEW_REJECTED')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
    </li>
</ul>
</div>


<form action="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
" method="post" name="jobsForm" id="jobsForm">
<input type="hidden" name="option" value="<?php echo $this->_tpl_vars['option']; ?>
" />
<input type="hidden" name="task" value="saveactions" />
<input type="hidden" name="jobid" value="<?php echo $this->_tpl_vars['job_id']; ?>
" />
<input type="hidden" name="Itemid" value="<?php echo $this->_tpl_vars['Itemid']; ?>
" />

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/t_header_filter.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>

<table align="center" cellpadding="0" cellspacing="0" border="0" width="100%" class="job_list_container">
<tr>
	<th style="width: auto; text-align: left;"><span class="title_grey"><?php echo ((is_array($_tmp='COM_JOBS_POSITION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
 /<?php echo ((is_array($_tmp='COM_JOBS_SALARY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</span></th>
	<th style="width: 80px; text-align: left;"><span class="title_grey"><?php echo ((is_array($_tmp='COM_JOBS_AGE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
 / <?php echo ((is_array($_tmp='COM_JOBS_GENDER')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</span></th>
	<th style="width: 120px; text-align: left;"><span class="title_grey"><?php echo ((is_array($_tmp='COM_JOBS_DETAILS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</span></th>
    <th style="width: 170px; text-align: left;"><span class="title_grey"><?php echo ((is_array($_tmp='COM_JOBS_VIEW_ACTIONS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</span>
        <input name="save" value="<?php echo ((is_array($_tmp='COM_JOBS_SAVE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" class="buttons" type="submit" />
    </th>
</tr>
	<?php unset($this->_sections['candidatesloop']);
$this->_sections['candidatesloop']['name'] = 'candidatesloop';
$this->_sections['candidatesloop']['loop'] = is_array($_loop=$this->_tpl_vars['candidates_rows']) ? count($_loop) : max(0, (int)$_loop); unset($_loop);
$this->_sections['candidatesloop']['show'] = true;
$this->_sections['candidatesloop']['max'] = $this->_sections['candidatesloop']['loop'];
$this->_sections['candidatesloop']['step'] = 1;
$this->_sections['candidatesloop']['start'] = $this->_sections['candidatesloop']['step'] > 0 ? 0 : $this->_sections['candidatesloop']['loop']-1;
if ($this->_sections['candidatesloop']['show']) {
    $this->_sections['candidatesloop']['total'] = $this->_sections['candidatesloop']['loop'];
    if ($this->_sections['candidatesloop']['total'] == 0)
        $this->_sections['candidatesloop']['show'] = false;
} else
    $this->_sections['candidatesloop']['total'] = 0;
if ($this->_sections['candidatesloop']['show']):

            for ($this->_sections['candidatesloop']['index'] = $this->_sections['candidatesloop']['start'], $this->_sections['candidatesloop']['iteration'] = 1;
                 $this->_sections['candidatesloop']['iteration'] <= $this->_sections['candidatesloop']['total'];
                 $this->_sections['candidatesloop']['index'] += $this->_sections['candidatesloop']['step'], $this->_sections['candidatesloop']['iteration']++):
$this->_sections['candidatesloop']['rownum'] = $this->_sections['candidatesloop']['iteration'];
$this->_sections['candidatesloop']['index_prev'] = $this->_sections['candidatesloop']['index'] - $this->_sections['candidatesloop']['step'];
$this->_sections['candidatesloop']['index_next'] = $this->_sections['candidatesloop']['index'] + $this->_sections['candidatesloop']['step'];
$this->_sections['candidatesloop']['first']      = ($this->_sections['candidatesloop']['iteration'] == 1);
$this->_sections['candidatesloop']['last']       = ($this->_sections['candidatesloop']['iteration'] == $this->_sections['candidatesloop']['total']);
?>
		<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/lists/t_complistcandidates_cell.tpl', 'smarty_include_vars' => array('candidate' => ($this->_tpl_vars['candidates_rows'][$this->_sections['candidatesloop']['index']]),'index' => ($this->_sections['candidatesloop']['rownum']))));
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