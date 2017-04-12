<?php /* Smarty version 2.6.28, created on 2017-02-22 10:40:06
         compiled from t_showusers.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_showusers.tpl', 2, false),array('function', 'positions', 't_showusers.tpl', 17, false),array('modifier', 'translate', 't_showusers.tpl', 4, false),array('modifier', 'count', 't_showusers.tpl', 10, false),array('modifier', 'default', 't_showusers.tpl', 26, false),)), $this); ?>
<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'js/t_javascript_language.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array(), $this);?>

<h2><strong><?php echo $this->_tpl_vars['page_title']; ?>
</strong></h2>
<h3><?php if ($this->_tpl_vars['sfilters']->keyword != ''): ?> <?php echo ((is_array($_tmp='COM_JOBS_KEYWORD')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
: <?php echo $this->_tpl_vars['sfilters']->keyword; ?>
<?php endif; ?></h3>
<form action="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
/index.php" method="get" name="jobsForm">
<input type="hidden" name="option" value="<?php echo $this->_tpl_vars['option']; ?>
">
<input type="hidden" name="task" value="<?php echo $this->_tpl_vars['task']; ?>
">
<input type="hidden" name="controller" value="user">
<input type="hidden" name="Itemid" value="<?php echo $this->_tpl_vars['Itemid']; ?>
">
<?php echo ((is_array($_tmp='COM_JOBS_TOTAL_FOUND')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
: <?php echo count($this->_tpl_vars['users']); ?>
 (<?php echo ((is_array($_tmp='COM_JOBS_PAGES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
: <?php echo $this->_tpl_vars['pagination']->pagesTotal; ?>
)
<?php $_from = $this->_tpl_vars['users']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['user']):
?>
<div class="job_user">
	<div class="user_head">
		<a href="<?php echo $this->_tpl_vars['user']->link; ?>
">
			<?php echo $this->_tpl_vars['user']->candidateName; ?>
 <?php echo $this->_tpl_vars['user']->candidateSurname; ?>

		</a>
        <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => 'header','item' => $this->_tpl_vars['user'],'page' => 'user_profile'), $this);?>

	</div>
	<div class="user_info">
		<table width="100%" class="job_search_sub">
			<tr>

				<td>
					<?php if ($this->_tpl_vars['cfg']->show_contact): ?>
                        <div>
                        <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_CITY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>: <span><?php echo ((is_array($_tmp=@$this->_tpl_vars['user']->city)) ? $this->_run_mod_handler('default', true, $_tmp, "--") : smarty_modifier_default($_tmp, "--")); ?>
</span>
                        </div><br />
						<?php if ($this->_tpl_vars['user']->country_name): ?>
							<div>
                                <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_COUNTRY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>: <span><?php echo $this->_tpl_vars['user']->country_name; ?>
</span>
                            </div><br />
						<?php endif; ?>
						<?php if ($this->_tpl_vars['cfg']->allow_messenger == '1'): ?>
                            <div class="pull=left">
						        <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_YM')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>: <span><?php echo ((is_array($_tmp=@$this->_tpl_vars['user']->YM)) ? $this->_run_mod_handler('default', true, $_tmp, "--") : smarty_modifier_default($_tmp, "--")); ?>
</span>
                            </div><br />
					        <div>
                    <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_HOTMAIL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>: <span><?php echo ((is_array($_tmp=@$this->_tpl_vars['user']->Hotmail)) ? $this->_run_mod_handler('default', true, $_tmp, "--") : smarty_modifier_default($_tmp, "--")); ?>
</span>
                            </div><br />
                            <div>
							<label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_SKYPE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>: <span><?php echo ((is_array($_tmp=@$this->_tpl_vars['user']->Skype)) ? $this->_run_mod_handler('default', true, $_tmp, "--") : smarty_modifier_default($_tmp, "--")); ?>
</span>
                            </div><br />
                            <div>
                            <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_LINKEDIN')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>: <span><?php echo ((is_array($_tmp=@$this->_tpl_vars['user']->linkedIN)) ? $this->_run_mod_handler('default', true, $_tmp, "--") : smarty_modifier_default($_tmp, "--")); ?>
</span>
                            </div><br />
                            <div>
                    <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_FACEBOOK')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>: <span><?php echo ((is_array($_tmp=@$this->_tpl_vars['user']->facebook)) ? $this->_run_mod_handler('default', true, $_tmp, "--") : smarty_modifier_default($_tmp, "--")); ?>
</span>
                            </div>
                            <br />
						<?php endif; ?>
					<?php endif; ?>
                    <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => 'details','item' => $this->_tpl_vars['user'],'page' => 'user_profile'), $this);?>

				</td>
                <td>
                    <?php if ($this->_tpl_vars['cfg']->google_key != "" && ( ( $this->_tpl_vars['user']->googleMaps_x != "" && $this->_tpl_vars['user']->googleMaps_y != "" ) )): ?>
                        <a class="modal" <?php echo ' rel="{handler: \'iframe\', size: { '; ?>
 x:<?php echo ((is_array($_tmp=@$this->_tpl_vars['cfg']->googlemap_gx+25)) ? $this->_run_mod_handler('default', true, $_tmp, '260') : smarty_modifier_default($_tmp, '260')); ?>
, y:<?php echo ((is_array($_tmp=@$this->_tpl_vars['cfg']->googlemap_gy+20)) ? $this->_run_mod_handler('default', true, $_tmp, '100') : smarty_modifier_default($_tmp, '100')); ?>
} <?php echo ' } " '; ?>
 href="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=com_jobsfactory&controller=maps&tmpl=component&task=googlemap&x=<?php echo $this->_tpl_vars['user']->googleMaps_x; ?>
&y=<?php echo $this->_tpl_vars['user']->googleMaps_y; ?>
"></a>
                    <?php endif; ?>
                    <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => 'googlemaps','item' => $this->_tpl_vars['user'],'page' => 'user_profile'), $this);?>

                </td>
			</tr>
            <tr>
                <td>
                    <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_COMPANY_IDENTIFICATION_NO')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>: <span><?php echo ((is_array($_tmp=@$this->_tpl_vars['user']->useruniqueid)) ? $this->_run_mod_handler('default', true, $_tmp, "--") : smarty_modifier_default($_tmp, "--")); ?>
</span>
                </td>
            </tr>
		</table>
	</div>
</div>
<?php endforeach; endif; unset($_from); ?>
<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/t_listfooter.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
</form>
<div style="clear: both;"></div>