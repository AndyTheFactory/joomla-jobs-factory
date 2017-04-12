<?php /* Smarty version 2.6.28, created on 2017-02-27 09:49:50
         compiled from t_userdetails.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_userdetails.tpl', 1, false),array('function', 'createtabslist', 't_userdetails.tpl', 6, false),array('function', 'additemtabs', 't_userdetails.tpl', 7, false),array('function', 'endtabslist', 't_userdetails.tpl', 13, false),array('function', 'startpane', 't_userdetails.tpl', 15, false),array('function', 'starttab', 't_userdetails.tpl', 16, false),array('function', 'positions', 't_userdetails.tpl', 21, false),array('function', 'cycle', 't_userdetails.tpl', 137, false),array('function', 'printdate', 't_userdetails.tpl', 142, false),array('function', 'endtab', 't_userdetails.tpl', 156, false),array('function', 'endpane', 't_userdetails.tpl', 332, false),array('modifier', 'translate', 't_userdetails.tpl', 4, false),)), $this); ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array(), $this);?>

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'js/t_javascript_language.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>

<h1><?php echo ((is_array($_tmp='COM_JOBS_USER_PROFILE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
: <?php echo $this->_tpl_vars['user']->name; ?>
 <?php echo $this->_tpl_vars['user']->surname; ?>
</h1>

<?php echo $this->_plugins['function']['createtabslist'][0][0]->smarty_createtabslist(array('name' => "content-pane"), $this);?>

    <?php echo $this->_plugins['function']['additemtabs'][0][0]->smarty_additemtabs(array('id' => 'tab1','name' => "content-pane",'active' => '1','text' => ((is_array($_tmp='COM_JOBS_USER_PROFILE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

  <?php if ($this->_tpl_vars['user']->userid): ?>
    <?php echo $this->_plugins['function']['additemtabs'][0][0]->smarty_additemtabs(array('id' => 'tab2','name' => "content-pane",'active' => '0','text' => ((is_array($_tmp='COM_JOBS_TAB_EDUCATION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

    <?php echo $this->_plugins['function']['additemtabs'][0][0]->smarty_additemtabs(array('id' => 'tab3','name' => "content-pane",'active' => '0','text' => ((is_array($_tmp='COM_JOBS_TAB_EXPERIENCE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

    <?php echo $this->_plugins['function']['additemtabs'][0][0]->smarty_additemtabs(array('id' => 'tab4','name' => "content-pane",'active' => '0','text' => ((is_array($_tmp='COM_JOBS_TAB_OTHER')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

  <?php endif; ?>
<?php echo $this->_plugins['function']['endtabslist'][0][0]->smarty_endtabslist(array(), $this);?>


<?php echo $this->_plugins['function']['startpane'][0][0]->smarty_startpane(array('id' => "content-pane",'name' => "content-pane",'active' => 'tab1','usecookies' => 0), $this);?>

    <?php echo $this->_plugins['function']['starttab'][0][0]->smarty_starttab(array('name' => "content-pane",'id' => 'tab1','text' => ((is_array($_tmp='COM_JOBS_USER_PROFILE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>


<table width="100%" border="0" cellpadding="0" cellspacing="0" class="user_detailstable">
<tr>
    <td colspan="2" class="job_user_label">
        <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => 'header','item' => $this->_tpl_vars['user'],'page' => 'user_profile'), $this);?>

    </td>
</tr>
<tr>
    <td colspan="2" class="job_user_label">
        <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => 'header','item' => $this->_tpl_vars['user'],'page' => 'company_profile'), $this);?>

    </td>
</tr>

<?php if ($this->_tpl_vars['user']->picture): ?>
  <tr>
        <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_PICTURE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
        <td class="job_dbk_c">
            <img src="<?php echo $this->_tpl_vars['RESUME_PICTURES']; ?>
/resize_<?php echo $this->_tpl_vars['user']->picture; ?>
" />
        </td>
  </tr>
<?php endif; ?>
<tr>
    <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_NAME')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
    <td><span class="job_title"><?php echo $this->_tpl_vars['user']->name; ?>
 <?php echo $this->_tpl_vars['user']->surname; ?>
</span></td>
</tr>
<tr>
    <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_SURNAME')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
    <td><?php echo $this->_tpl_vars['user']->surname; ?>
</td>
</tr>
<tr>
   <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_AGE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
   <td><?php echo $this->_tpl_vars['user']->age; ?>
</td>
</tr>
<tr>
   <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_GENDER')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
   <td><?php if ($this->_tpl_vars['user']->gender == 1): ?><?php echo ((is_array($_tmp='COM_JOBS_CANDIDATE_MALE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php else: ?><?php echo ((is_array($_tmp='COM_JOBS_CANDIDATE_FEMALE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?></td>
</tr>
<tr>
   <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_MARITAL_STATUS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
   <td><?php echo $this->_tpl_vars['user']->marital_status; ?>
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
          <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_PHONE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
          <td><?php echo $this->_tpl_vars['user']->phone; ?>
</td>
      </tr>
      <tr>
         <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_EMAIL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
         <td><?php echo $this->_tpl_vars['user']->email; ?>
</td>
      </tr>
      <?php if ($this->_tpl_vars['cfg']->allow_messenger && $this->_tpl_vars['cfg']->show_contact): ?>
          <tr>
              <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_YM')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
              <td><?php echo $this->_tpl_vars['user']->YM; ?>
</td>
          </tr>
          <tr>
              <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_HOTMAIL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
              <td><?php echo $this->_tpl_vars['user']->Hotmail; ?>
</td>
          </tr>
          <tr>
              <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_SKYPE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
              <td><?php echo $this->_tpl_vars['user']->Skype; ?>
</td>
          </tr>
          <tr>
              <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_LINKEDIN')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
              <td><a href="<?php echo $this->_tpl_vars['user']->linkedIN; ?>
"><?php echo $this->_tpl_vars['user']->linkedIN; ?>
</a></td>
          </tr>
          <tr>
              <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_FACEBOOK')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
              <td><a href="<?php echo $this->_tpl_vars['user']->facebook; ?>
" target="_blank"><?php echo $this->_tpl_vars['user']->facebook; ?>
</a></td>
          </tr>
      <?php endif; ?>
      <?php if ($this->_tpl_vars['cfg']->allowpaypal && $this->_tpl_vars['cfg']->show_contact): ?>
          <tr>
              <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_PAYPAL_EMAIL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
              <td><?php echo $this->_tpl_vars['user']->paypalemail; ?>
</td>
          </tr>
      <?php endif; ?>

    <?php if ($this->_tpl_vars['user']->file_name): ?>
        <td width=150 class="job_user_label"><?php echo ((is_array($_tmp='COM_JOBS_ATTACHMENT')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
        <td>
            <strong><a title="userAttachment" href="<?php echo $this->_tpl_vars['userTable']->get('links.download_file'); ?>
" target="_blank" name="show_att" id="show_att" >
                    <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
cv.png" border="0" title="<?php echo ((is_array($_tmp='COM_JOBS_PDF_RESUME')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" /><?php echo $this->_tpl_vars['user']->file_name; ?>
</a>
           </strong>
        </td>
    <?php endif; ?>
<?php endif; ?>
    <tr>
        <td colspan="2" class="job_user_label">
            <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => 'bottom','item' => $this->_tpl_vars['user'],'page' => 'user_profile'), $this);?>

        </td>
    </tr>
    <tr>
        <td colspan="2" class="job_user_label">
            <?php echo $this->_plugins['function']['positions'][0][0]->smarty_positions(array('position' => 'bottom','item' => $this->_tpl_vars['user'],'page' => 'company_profile'), $this);?>

        </td>
    </tr>
    <tr><td height="10px" colspan="2">&nbsp;</td></tr>
  <tr>
  	<td colspan="2">
      <table width="100%">
        	  <tr>
            	<th class="list_ratings_header title_grey left"><span class="pull-left"><?php echo ((is_array($_tmp='COM_JOBS_APPLIED_FOR_JOB')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</span></th>
            	<th class="list_ratings_header title_grey"><span class="pull-right"><?php echo ((is_array($_tmp='COM_JOBS_APPLIED_ON')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</span></th>
        	  </tr>
        	 <?php $_from = $this->_tpl_vars['lists']['applications']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['item']):
?>
        	 	 <tr class="form_bg<?php echo smarty_function_cycle(array('values' => '0,1'), $this);?>
">
        	 		<td width="*%">
        	 			<a href='<?php echo $this->_tpl_vars['links']->getJobDetailRoute($this->_tpl_vars['item']->job_id); ?>
'><?php echo $this->_tpl_vars['item']->title; ?>
</a>
        	 		</td>
        	 		<td width="*%" class="right">
        	 			<?php echo $this->_plugins['function']['printdate'][0][0]->smarty_printdate(array('date' => $this->_tpl_vars['item']->modified,'use_hour' => 0), $this);?>

        	 		</td>
        	 	</tr>
        	 	<tr class="form_bg<?php echo smarty_function_cycle(array('values' => '0,1'), $this);?>
">
        	 		<td colspan="3" >
        	 		      <div class="msg_text"><?php echo $this->_tpl_vars['item']->message; ?>
</div>
        	 		</td>
        		 </tr>
            <?php endforeach; endif; unset($_from); ?>
		</table>
        	  </td>
		  </tr>
	</table>

<?php echo $this->_plugins['function']['endtab'][0][0]->smarty_endtab(array(), $this);?>

<!-- NEW TAB EDUCATION -->

<?php echo $this->_plugins['function']['starttab'][0][0]->smarty_starttab(array('name' => "content-pane",'id' => 'tab2','text' => ((is_array($_tmp='COM_JOBS_TAB_EDUCATION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

<?php if ($this->_tpl_vars['lists']['countedu'] > 0 && ( $this->_tpl_vars['task'] == 'UserProfile' )): ?>
  <?php $_from = $this->_tpl_vars['array_education']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['user_education']):
?>
    <div id="row_edit_education<?php echo $this->_tpl_vars['user_education']->id; ?>
" >
      <table class="no_border user_resume table-striped" width="100%" cellpadding="0" cellspacing="0" style="border:solid 1px #DDDDDD; border-top:none; " >
        <tr>
            <td class="job_dbk" align="right" width="150">
                <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_STUDY_LEVEL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            </td>
            <td class="job_dt job_values">
                <?php echo $this->_tpl_vars['user_education']->levelname; ?>

            </td>
        </tr>
        <tr>
            <td class="job_dbk" align="right" width="150">
                <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_EDU_INSTITUTION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            </td>
            <td class="job_dt job_values">
                <?php echo $this->_tpl_vars['user_education']->edu_institution; ?>

            </td>
        </tr>
        <tr>
            <td class="job_dbk" align="right" width="150">
                <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_COUNTRY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            </td>
            <td class="job_dt job_values">
                <?php echo $this->_tpl_vars['user_education']->country; ?>

            </td>
        </tr>
        <tr>
            <td class="job_dbk" align="right" width="150">
                <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_CITY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            </td>
            <td class="job_dt job_values">
                <?php echo $this->_tpl_vars['user_education']->city; ?>

            </td>
        </tr>
        <tr>
            <td class="job_dbk" align="right" width="150">
                <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_START_DATE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            </td>
            <td class="job_dt job_values">
                <?php if ($this->_tpl_vars['task'] == 'UserProfile'): ?>
                    <?php echo $this->_plugins['function']['printdate'][0][0]->smarty_printdate(array('date' => $this->_tpl_vars['user_education']->start_date), $this);?>

                <?php endif; ?>
            </td>
        </tr>
        <tr>
            <td class="job_dbk" align="right" width="150">
                <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_END_DATE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            </td>
            <td class="job_dt job_values">
                <?php if ($this->_tpl_vars['task'] == 'UserProfile'): ?>
                    <?php echo $this->_plugins['function']['printdate'][0][0]->smarty_printdate(array('date' => $this->_tpl_vars['user_education']->end_date), $this);?>

                <?php endif; ?>
            </td>
        </tr>
        <tr><td colspan="2" class="job_dbk_c form_bg0">&nbsp;</td></tr>
      </table>
    </div>

    <?php endforeach; endif; unset($_from); ?>
<?php endif; ?>
<?php echo $this->_plugins['function']['endtab'][0][0]->smarty_endtab(array(), $this);?>

<!-- NEW TAB EXPERIENCE -->
<?php echo $this->_plugins['function']['starttab'][0][0]->smarty_starttab(array('name' => "content-pane",'id' => 'tab3','text' => ((is_array($_tmp='COM_JOBS_TAB_EXPERIENCE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

  <?php if ($this->_tpl_vars['lists']['countexp'] > 0 && $this->_tpl_vars['task'] == 'UserProfile'): ?>

      <div class="info_user">
         <span><?php echo ((is_array($_tmp='COM_JOBS_TOTAL_EXPERIENCE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
 : <?php echo $this->_tpl_vars['lists']['total_experience']; ?>
</span><br />
          <span><?php echo ((is_array($_tmp='COM_JOBS_SALARY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
: <?php echo $this->_tpl_vars['user']->desired_salary; ?>
 <?php echo $this->_tpl_vars['lists']['default_currency']; ?>
</span>
      </div>
    <div style="clear: both;"></div>

    <?php $_from = $this->_tpl_vars['array_experience']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['user_experience']):
?>
        <div id="row_edit_experience<?php echo $this->_tpl_vars['user_experience']->id; ?>
" >
        <table class="no_border user_resume table-striped" width="100%" cellpadding="0" cellspacing="0" >
            <tr>
               <td class="job_dbk" align="right" width="150">
                   <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_COMPANY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
               </td>
               <td class="job_dt job_values">
                   <?php echo $this->_tpl_vars['user_experience']->company; ?>

               </td>
            </tr>
            <tr>
                <td class="job_dbk" align="right" width="150">
                    <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_POSITION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                </td>
                <td class="job_dt job_values">
                    <?php echo $this->_tpl_vars['user_experience']->position; ?>

                </td>
            </tr>
            <tr>
                <td class="job_dbk" align="right" width="150">
                    <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_EXP_RESPONSIBILITIES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                </td>
                <td class="job_dt job_values">
                    <?php echo $this->_tpl_vars['user_experience']->exp_description; ?>

                </td>
            </tr>
            <tr>
                <td class="job_dbk" align="right" width="150">
                    <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_DOMAIN')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                </td>
                <td class="job_dt job_values">
                    <?php $this->assign('domain', $this->_tpl_vars['user_experience']->domain); ?>
                    <?php echo $this->_tpl_vars['user_experienceTable']->getCatname($this->_tpl_vars['domain']); ?>

                </td>
            </tr>
            <tr>
                <td class="job_dbk" align="right" width="150">
                    <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_START_DATE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                </td>
                <td class="job_dt job_values">
                    <?php if ($this->_tpl_vars['task'] == 'UserProfile'): ?>
                        <?php echo $this->_plugins['function']['printdate'][0][0]->smarty_printdate(array('date' => $this->_tpl_vars['user_experience']->start_date), $this);?>

                    <?php endif; ?>
                </td>
            </tr>
            <tr>
                <td class="job_dbk" align="right" width="150">
                    <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_END_DATE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                </td>
                <td class="job_dt job_values">
                    <?php if ($this->_tpl_vars['task'] == 'UserProfile'): ?>
                        <?php echo $this->_plugins['function']['printdate'][0][0]->smarty_printdate(array('date' => $this->_tpl_vars['user_experience']->end_date), $this);?>

                    <?php endif; ?>
                </td>
            </tr>
            <tr>
                <td class="job_dbk" align="right" width="150">
                    <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_CITY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                </td>
                <td class="job_dt job_values">
                    <?php echo $this->_tpl_vars['user_experience']->city; ?>

                </td>
            </tr>
            <tr><td colspan="2" class="job_dbk_c form_bg0">&nbsp;</td></tr>
            </table>
          </div>
    <?php endforeach; endif; unset($_from); ?>

<?php endif; ?>
<?php echo $this->_plugins['function']['endtab'][0][0]->smarty_endtab(array(), $this);?>


<!-- NEW TAB OTHER -->
<?php echo $this->_plugins['function']['starttab'][0][0]->smarty_starttab(array('name' => "content-pane",'id' => 'tab4','text' => ((is_array($_tmp='COM_JOBS_TAB_OTHER')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>


    <table width="100%" cellpadding="0" cellspacing="0">
        <tr>
           <td class="job_dbk" align="right">
               <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_USER_ACHIEVEMENTS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
           </td>
           <td class="job_dbk_c"><?php echo $this->_tpl_vars['user']->user_achievements; ?>
</td>
        </tr>
        <tr>
           <td class="job_dbk" align="right" width="150">
               <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_USER_GOALS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
           </td>
           <td class="job_dbk"><?php echo $this->_tpl_vars['user']->user_goals; ?>
</td>
       </tr>
       <tr>
           <td class="job_dbk" align="right">
               <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_USER_HOBBIES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
           </td>
           <td class="job_dbk_c"><?php echo $this->_tpl_vars['user']->user_hobbies; ?>
</td>
       </tr>

    </table>
<?php echo $this->_plugins['function']['endtab'][0][0]->smarty_endtab(array(), $this);?>


<?php echo $this->_plugins['function']['endpane'][0][0]->smarty_endpane(array('name' => "content-pane",'id' => "content-pane"), $this);?>
