<?php /* Smarty version 2.6.28, created on 2017-02-27 09:50:11
         compiled from elements/lists/t_listapplications_cell.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('modifier', 'cat', 'elements/lists/t_listapplications_cell.tpl', 8, false),array('modifier', 'translate', 'elements/lists/t_listapplications_cell.tpl', 17, false),array('function', 'positions', 'elements/lists/t_listapplications_cell.tpl', 23, false),array('function', 'printdate', 'elements/lists/t_listapplications_cell.tpl', 68, false),)), $this); ?>
<?php if ((1 & $this->_tpl_vars['index'])): ?>
	<?php $this->assign('class', '1'); ?>
<?php else: ?>
	<?php $this->assign('class', '2'); ?>
<?php endif; ?>

<?php if ($this->_tpl_vars['application']->featured && $this->_tpl_vars['application']->featured != 'none'): ?>
	<?php $this->assign('class_featured', ((is_array($_tmp="listing-")) ? $this->_run_mod_handler('cat', true, $_tmp, $this->_tpl_vars['application']->featured) : smarty_modifier_cat($_tmp, $this->_tpl_vars['application']->featured))); ?>
<?php else: ?>
	<?php $this->assign('class_featured', ""); ?>
<?php endif; ?>

<tr class="<?php if ($this->_tpl_vars['class_featured']): ?><?php echo $this->_tpl_vars['class_featured']; ?>
<?php else: ?>job_row_<?php echo $this->_tpl_vars['class']; ?>
<?php endif; ?>">
	<td  class="job_dt" valign="top">
        <div class="job_title">
            <?php if ($this->_tpl_vars['class_featured']): ?>
               <img src="<?php echo $this->_tpl_vars['TEMPLATE_IMAGES']; ?>
f_featured.png" title="<?php echo ((is_array($_tmp='COM_JOBS_NEW_MESSAGES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" alt="<?php echo ((is_array($_tmp='COM_JOBS_NEW_MESSAGES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" class="featured" />
            <?php endif; ?>
            <a href="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=com_jobsfactory&task=viewapplications&id=<?php echo $this->_tpl_vars['application']->job_id; ?>
&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
">
                <?php echo $this->_tpl_vars['application']->title; ?>

            </a>
        </div>
        <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => "cell-header",'item' => $this->_tpl_vars['application'],'page' => 'jobs'), $this);?>

	</td>
    <td class="job_dbk" valign="bottom" align="right">
        <span class="job_uniqueid"><?php echo ((is_array($_tmp='COM_JOBS_ID')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
: <?php echo $this->_tpl_vars['application']->jobuniqueID; ?>
</span>
    </td>
    <?php if ($this->_tpl_vars['isCompany']): ?>
        <td align="center"><?php echo ((is_array($_tmp='COM_JOBS_NR_CANDIDATES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
    <?php endif; ?>
</tr>
<tr class="<?php if ($this->_tpl_vars['class_featured']): ?><?php echo $this->_tpl_vars['class_featured']; ?>
<?php else: ?>job_row_<?php echo $this->_tpl_vars['class']; ?>
<?php endif; ?>">
    <td class="job_dbk" valign="bottom">
        <?php if ($this->_tpl_vars['application']->shortdescription): ?>
            <div style = "float: left;">
                &nbsp;<img src="<?php echo $this->_tpl_vars['TEMPLATE_IMAGES']; ?>
f_expand_01.png" title="<?php echo ((is_array($_tmp='COM_JOBS_SHOW_DESCRIPTION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" class="job_link"
                        alt="<?php echo ((is_array($_tmp='COM_JOBS_SHOW_DESCRIPTION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" onclick="jobObject.toggleDescription('job_short_description_<?php echo $this->_tpl_vars['index']; ?>
',this);"/>
            </div>
            <div id="job_short_description_<?php echo $this->_tpl_vars['index']; ?>
" class="job_short_description">
                <?php echo $this->_tpl_vars['application']->shortdescription; ?>

            </div>
        <?php endif; ?>
        <span class="job_category" style="<?php if (! $this->_tpl_vars['application']->shortdescription): ?>margin-left: 0;<?php endif; ?>">
            <img src = "<?php echo $this->_tpl_vars['TEMPLATE_IMAGES']; ?>
folder.png"
             title = "<?php echo ((is_array($_tmp='COM_JOBS_CATEGORY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
"
             alt = "<?php echo ((is_array($_tmp='COM_JOBS_CATEGORY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
"
             style = "vertical-align: bottom;margin-right: -11px;"
                />
            <?php if ($this->_tpl_vars['application']->catname): ?>
                <span style="margin-left: 10px; font-size: 95%;"><?php echo $this->_tpl_vars['application']->catname; ?>
</span>
            <?php else: ?>
                &nbsp;-&nbsp;
            <?php endif; ?>
        </span>
        <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => "cell-left",'item' => $this->_tpl_vars['application'],'page' => 'jobs'), $this);?>

	</td>
    <td class="job_dbk" valign="top">
        <span class="job_date"><?php echo $this->_tpl_vars['application']->modified; ?>
</span><br/>
        <!-- [+] Time Ending -->
        <?php if ($this->_tpl_vars['application']->close_offer): ?>
            <span class='canceled_on'>
            <?php if ($this->_tpl_vars['application']->end_date > $this->_tpl_vars['application']->closed_date): ?>
                <?php echo ((is_array($_tmp='COM_JOBS_CANCELED_ON')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

            <?php else: ?>
                <?php echo ((is_array($_tmp='COM_JOBS_CLOSED_ON')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

            <?php endif; ?>:
            </span>
            <?php echo $this->_plugins['function']['printdate'][0][0]->smarty_printdate(array('date' => $this->_tpl_vars['application']->closed_date), $this);?>

        <?php endif; ?>
        <!-- [-] Time Ending -->
        <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => "cell-middle",'item' => $this->_tpl_vars['application'],'page' => 'jobs'), $this);?>


    </td>

    <?php if ($this->_tpl_vars['isCompany']): ?>
        <td class="job_dbk" valign="top" align="center">
            <div>
                <?php if ($this->_tpl_vars['application']->show_candidate_nr == 1): ?>
                    <a href="<?php echo $this->_tpl_vars['links']->getJobDetailRoute($this->_tpl_vars['application']->job_id); ?>
">
                        <span class="hasTip" title="<?php echo ((is_array($_tmp='COM_JOBS_NR_CANDIDATES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
">
                            <?php echo $this->_tpl_vars['application']->nr_applicants; ?>

                        </span>
                    </a>
                <?php else: ?>
                    -
                <?php endif; ?>
                <br />

            </div>
        </td>
    <?php endif; ?>
</tr>
<tr class="<?php if ($this->_tpl_vars['class_featured']): ?><?php echo $this->_tpl_vars['class_featured']; ?>
<?php else: ?>job_row_<?php echo $this->_tpl_vars['class']; ?>
<?php endif; ?>">
	<td colspan="3" align="right" class="job_foot">
		<?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => "cell-footer",'item' => $this->_tpl_vars['application'],'page' => 'jobs'), $this);?>

	</td>
</tr>