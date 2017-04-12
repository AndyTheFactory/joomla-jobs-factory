<?php /* Smarty version 2.6.28, created on 2017-03-14 12:50:41
         compiled from elements/lists/t_listcandidates_cell.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('modifier', 'cat', 'elements/lists/t_listcandidates_cell.tpl', 7, false),array('modifier', 'translate', 'elements/lists/t_listcandidates_cell.tpl', 23, false),array('function', 'positions', 'elements/lists/t_listcandidates_cell.tpl', 34, false),)), $this); ?>
<?php if ((1 & $this->_tpl_vars['index'])): ?>
	<?php $this->assign('class', '1'); ?>
<?php else: ?>
	<?php $this->assign('class', '2'); ?>
<?php endif; ?>
<?php if ($this->_tpl_vars['candidate']->featured && $this->_tpl_vars['candidate']->featured != 'none'): ?>
	<?php $this->assign('class_featured', ((is_array($_tmp="listing-")) ? $this->_run_mod_handler('cat', true, $_tmp, $this->_tpl_vars['candidate']->featured) : smarty_modifier_cat($_tmp, $this->_tpl_vars['candidate']->featured))); ?>
<?php else: ?>
	<?php $this->assign('class_featured', ""); ?>
<?php endif; ?>

<tr class="<?php if ($this->_tpl_vars['class_featured']): ?><?php echo $this->_tpl_vars['class_featured']; ?>
<?php else: ?>job_row_<?php echo $this->_tpl_vars['class']; ?>
<?php endif; ?>">
	<td  class="job_dt candidate_title" valign="top">
        <div class="candidate_title">
            <span class="pull-left1">
            <label class="job_lables"> <a href="<?php echo $this->_tpl_vars['candidate']->userlink; ?>
">                <?php echo $this->_tpl_vars['candidate']->fullname; ?>
</a></label>

            </span>
            <br />
            <?php if ($this->_tpl_vars['candidate']->function != ''): ?>
                <span class="job_category pull-left">
                     <?php echo ((is_array($_tmp='COM_JOBS_POSITION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
:
                     <?php echo $this->_tpl_vars['candidate']->function; ?>
<br />
                </span>
            <?php endif; ?>
            <br />

                <span class="job_category  pull-left">
                    <?php echo ((is_array($_tmp='COM_JOBS_SALARY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
:
                    <?php echo $this->_tpl_vars['candidate']->_cache->desired_salary; ?>
 <?php echo $this->_tpl_vars['lists']['default_currency']; ?>
 <br />
                </span>
        </div>
	    <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => "cell-header",'item' => $this->_tpl_vars['candidate'],'page' => 'candidates'), $this);?>

	</td>
    <td class="job_dbk" valign="top" width="100">
            <?php echo $this->_tpl_vars['candidate']->age; ?>
 <br />
            <?php echo $this->_tpl_vars['candidate']->gendername; ?>

    </td>
    <td class="job_dbk" valign="top" width="200">
           <?php echo ((is_array($_tmp='COM_JOBS_MY_EXPERIENCE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
:
               <?php echo $this->_tpl_vars['candidate']->levelname; ?>
<br />
           <?php echo ((is_array($_tmp='COM_JOBS_LOCATION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
:
               <?php echo $this->_tpl_vars['candidate']->_cache->city; ?>
<br />
           <?php echo ((is_array($_tmp='COM_JOBS_LAST_APPLIED_ON')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php echo $this->_tpl_vars['candidate']->last_applied; ?>

    </td>
</tr>

<?php if ($this->_tpl_vars['class_featured']): ?>
<tr>
   <td class="v_spacer_7" colspan="4">&nbsp;</td>
</tr>
<?php endif; ?>