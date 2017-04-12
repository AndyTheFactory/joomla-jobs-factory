<?php /* Smarty version 2.6.28, created on 2016-12-15 15:22:21
         compiled from t_companydetails.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_companydetails.tpl', 1, false),array('function', 'positions', 't_companydetails.tpl', 9, false),array('function', 'jtext', 't_companydetails.tpl', 98, false),array('modifier', 'translate', 't_companydetails.tpl', 4, false),array('modifier', 'count', 't_companydetails.tpl', 112, false),)), $this); ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array(), $this);?>

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'js/t_javascript_language.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>

<h1><?php echo ((is_array($_tmp='COM_JOBS_COMPANY_PROFILE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
: <?php echo $this->_tpl_vars['user']->name; ?>
</h1>

<table width="100%" border="0" cellpadding="0" cellspacing="0" class="user_detailstable">
<tr>
    <td colspan="2">
        <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => 'header','item' => $this->_tpl_vars['user'],'page' => 'company_profile'), $this);?>

    </td>
</tr>
<?php if ($this->_tpl_vars['cfg']->enable_images): ?>
    <tr>
        <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_LOGO')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
        <td>
            <?php if ($this->_tpl_vars['user']->picture): ?>
                <img src="<?php echo $this->_tpl_vars['COMPANY_PICTURES']; ?>
/resize_<?php echo $this->_tpl_vars['user']->picture; ?>
" />
            <?php else: ?>
                <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
/user/logo.png" />
            <?php endif; ?>
        </td>
    </tr>
<?php endif; ?>
<tr>
    <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_NAME')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
    <td><span class="job_title"><?php echo $this->_tpl_vars['user']->name; ?>
</span></td>
</tr>
<tr>
    <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_COMPANY_WEBSITE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
    <td><a href="<?php echo $this->_tpl_vars['user']->website; ?>
"><?php echo $this->_tpl_vars['user']->website; ?>
</a></td>
</tr>
<tr>
    <td class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_COMPANY_SHORT_DESCRIPTION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
    <td><?php echo $this->_tpl_vars['user']->shortdescription; ?>
</td>
</tr>
<tr>
    <td class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_ACTIVITY_DOMAIN')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
    <td><?php echo $this->_tpl_vars['activityDomains']; ?>
</td>
</tr>

<?php if ($this->_tpl_vars['cfg']->show_contact == '1'): ?>
      <tr>
          <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_ADDRESS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
          <td><?php echo $this->_tpl_vars['user']->address; ?>
</td>
      </tr>
      <tr>
          <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_CITY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
          <td><?php echo $this->_tpl_vars['user']->city; ?>
</td>
      </tr>
      <tr>
          <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_COUNTRY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
          <td><?php echo $this->_tpl_vars['user']->country; ?>
</td>
      </tr>
      <tr>
          <td class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_CONTACT_USERNAME')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
          <td><?php echo $this->_tpl_vars['user']->contactname; ?>
</td>
      </tr>
      <tr>
          <td class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_POSITION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
          <td><?php echo $this->_tpl_vars['user']->contactposition; ?>
</td>
      </tr>
      <tr>
          <td class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_CONTACT_PHONE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
          <td><?php echo $this->_tpl_vars['user']->contactphone; ?>
</td>
      </tr>
      <tr>
          <td class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_CONTACT_EMAIL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
          <td><?php echo $this->_tpl_vars['user']->contactemail; ?>
</td>
      </tr>
      <tr>
        <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_FACEBOOK')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
        <td><a href="<?php echo $this->_tpl_vars['user']->facebook; ?>
" target="_blank"><?php echo $this->_tpl_vars['user']->facebook; ?>
</a></td>
      </tr>
      <tr>
        <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_TWITTER')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
        <td><a href="<?php echo $this->_tpl_vars['user']->twitter; ?>
" target="_blank"><?php echo $this->_tpl_vars['user']->twitter; ?>
</a></td>
      </tr>

      <?php if ($this->_tpl_vars['cfg']->allowpaypal && $this->_tpl_vars['cfg']->show_contact): ?>
          <tr>
              <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_PAYPAL_EMAIL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
              <td><?php echo $this->_tpl_vars['user']->paypalemail; ?>
</td>
          </tr>
      <?php endif; ?>
<?php endif; ?>
 <tr>
   <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_ABOUT_US')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
   <td><?php echo $this->_tpl_vars['user']->about_us; ?>
</td>
 </tr>

 <?php if ($this->_tpl_vars['cfg']->jobs_allow_rating): ?>
    <tr>
        <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_RATING')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
        <td>
        <?php if ($this->_tpl_vars['user']->users_count >= 5): ?>
            <i class="ads-icon-star"></i><?php echo $this->_tpl_vars['user']->user_rating; ?>
 <span class="muted">(<?php echo $this->_tpl_vars['user']->users_count; ?>
)</span>
        <?php else: ?>
            <span class="muted small"><?php echo $this->_plugins['function']['jtext'][0][0]->smarty_function_jtext(array('text' => 'COM_JOBS_NOT_ENOUGH_VOTES_RECEIVED'), $this);?>
</span>
        <?php endif; ?>
        </td>
    </tr>
 <?php endif; ?>
    <tr>
        <td colspan="2">
            <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => 'bottom','item' => $this->_tpl_vars['user'],'page' => 'company_profile'), $this);?>

        </td>
    </tr>
  
  <tr><td height="10px" colspan="2">&nbsp;</td></tr>

<?php if (count($this->_tpl_vars['lists']['jobslist']) > 0): ?>
  <tr><td colspan="2"><strong><?php echo ((is_array($_tmp='COM_JOBS_LATEST__JOB_OPENINGS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</strong></td></tr>
  <tr><td colspan="2">&nbsp;</td></tr>
  <tr>
  	<td colspan="2">
      <table class="table-striped">
        	  <tr>
            	<th class="list_ratings_header"><?php echo ((is_array($_tmp='COM_JOBS_TITLE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</th>
            	<th class="list_ratings_header"><?php echo ((is_array($_tmp='COM_JOBS_START_DATE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</th>
            	<th class="list_ratings_header"><?php echo ((is_array($_tmp='COM_JOBS_END_DATE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</th>
                <th class="list_ratings_header"><?php echo ((is_array($_tmp='COM_JOBS_NR_CANDIDATES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</th>
        	  </tr>

        	 <?php $_from = $this->_tpl_vars['lists']['jobslist']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['item']):
?>
                 <tr>
        	 		<td width="35%" >
                         <a href='<?php echo $this->_tpl_vars['links']->getJobDetailRoute($this->_tpl_vars['item']->id); ?>
'><?php echo $this->_tpl_vars['item']->title; ?>
</a>
        	 		</td>
        	 		<td width="*%"><?php echo $this->_tpl_vars['item']->start_date; ?>
</td>
                    <td width="*%"><?php echo $this->_tpl_vars['item']->end_date; ?>
</td>
        	 		<td width="*%" class="right"><?php echo $this->_tpl_vars['item']->nr_applicants; ?>
</td>
        	 	</tr>
            <?php endforeach; endif; unset($_from); ?>
		</table>
        	  </td>
		  </tr>
<?php endif; ?>
	</table>
<?php if (count($this->_tpl_vars['lists']['jobslist']) > 0): ?>
    <div class="user_details_header">
      <a href="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=com_jobsfactory&task=listjobs&reset=all&userid=<?php echo $this->_tpl_vars['user']->userid; ?>
&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
"><?php echo ((is_array($_tmp='COM_JOBS_MORE_JOBS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
    </div>
<?php endif; ?>