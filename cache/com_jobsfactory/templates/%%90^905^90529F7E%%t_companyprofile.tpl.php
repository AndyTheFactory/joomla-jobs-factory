<?php /* Smarty version 2.6.28, created on 2016-12-15 15:22:49
         compiled from t_companyprofile.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'import_js_file', 't_companyprofile.tpl', 3, false),array('function', 'infobullet', 't_companyprofile.tpl', 43, false),array('function', 'jtext', 't_companyprofile.tpl', 235, false),array('modifier', 'translate', 't_companyprofile.tpl', 11, false),array('modifier', 'default', 't_companyprofile.tpl', 184, false),)), $this); ?>
<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/userprofile/t_profile_tabs.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>

<?php echo $this->_plugins['function']['import_js_file'][0][0]->smarty_import_js_file(array('url' => "Stickman.MultiUpload.js"), $this);?>

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/userprofile/t_profile_validate.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<?php $this->assign('fieldRequired', $this->_tpl_vars['lists']['fieldRequiredlink']); ?>

<div class="user_edit_header">
    <table width="100%" cellpadding="0" cellspacing="0">
        <tr >
            <td align="left">
                <?php echo ((is_array($_tmp='COM_JOBS_EDIT_COMPANY_DETAILS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

            </td>
            <td align="right">
                <input name="save" value="<?php echo ((is_array($_tmp='COM_JOBS_SAVE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" class="btn btn-primary validate" type="submit" />
            </td>
        </tr>
    </table>
</div>

<span class="v_spacer_15"></span>
<div class="last_dates">
    <span><?php echo ((is_array($_tmp='COM_JOBS_LAST_MODIFIED_ON')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php if ($this->_tpl_vars['user']->last_modified != NULL): ?><?php echo $this->_tpl_vars['user']->last_modified; ?>
<?php else: ?>
          <?php echo ((is_array($_tmp='COM_JOBS_NEW')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?></span>
    <span style="float:right;"><?php echo ((is_array($_tmp='COM_JOBS_LAST_LOGGED_ON')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php if ($this->_tpl_vars['user']->last_loggedon != NULL): ?><?php echo $this->_tpl_vars['user']->last_loggedon; ?>
<?php else: ?>
          <?php echo ((is_array($_tmp='COM_JOBS_NO_RESULTS_FOUND')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?></span>
</div>
    <div class="form-horizontal jobs_top_align" id="profesionalprofile" style="border:solid 1px #DDDDDD;">

        <div class="control-group">
			<label class="control-label job_lables" for="name"><?php echo ((is_array($_tmp='COM_JOBS_COMPANYNAME')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php echo $this->_tpl_vars['fieldRequired']; ?>
</label>
            <div class="controls">
                <?php if ($this->_tpl_vars['user']->name == '' && $this->_tpl_vars['user']->username): ?>
                    <input class="inputbox required" type="text" name="name" value="<?php echo $this->_tpl_vars['user']->username; ?>
" size="40" />
                <?php else: ?>
                    <input class="inputbox required" type="text" name="name" value="<?php echo $this->_tpl_vars['user']->name; ?>
" size="40" />
                <?php endif; ?>
			</div>
		</div>
        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_COMPANY_WEBSITE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" name="website" value="<?php echo $this->_tpl_vars['user']->website; ?>
" size="40" />
                &nbsp;<?php echo $this->_plugins['function']['infobullet'][0][0]->smarty_infobullet(array('text' => ((is_array($_tmp='user_website_help')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

            </div>
        </div>

        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_COMPANY_SHORT_DESCRIPTION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <textarea name="shortdescription" cols="40" rows="5"><?php echo $this->_tpl_vars['user']->shortdescription; ?>
</textarea>
            </div>
        </div>

        <?php if ($this->_tpl_vars['cfg']->enable_images): ?>
                                    <?php if ($this->_tpl_vars['user']->picture): ?>
                <div class="control-group">
                    <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_LOGO')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php if ($this->_tpl_vars['cfg']->main_picture_require): ?><?php echo $this->_tpl_vars['fieldRequired']; ?>
<?php endif; ?></label>
                    <div class="controls">

                        <img src="<?php echo $this->_tpl_vars['COMPANY_PICTURES']; ?>
/resize_<?php echo $this->_tpl_vars['user']->picture; ?>
"/>

                        <span style = "float: left;">
                                                        <?php if ($this->_tpl_vars['cfg']->main_picture_require): ?>
                                <input type = "checkbox" name = "replace_my_file_element" value = "1" checked="checked" />
                                <?php echo ((is_array($_tmp='COM_JOBS_REPLACE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

                                <br />
                                <input class="inputbox" id="my_file_element" type="file" name="picture" />
                            <?php else: ?>
                                <input type = "checkbox" name = "delete_main_picture" id = "my_file_element" value = "1"/><?php echo ((is_array($_tmp='COM_JOBS_DELETE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

                            <?php endif; ?>
                        </span>
                        
                    </div>
                </div>
            <?php else: ?>
                <div class="control-group">
                        <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_ATTACH_LOGO')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php if ($this->_tpl_vars['cfg']->main_picture_require): ?><?php echo $this->_tpl_vars['fieldRequired']; ?>
<?php endif; ?></label>
                    <div class="controls">
                        <small style="color: Grey;"><?php echo ((is_array($_tmp='COM_JOBS_PICTURE_MAX_SIZE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
:<?php echo $this->_tpl_vars['cfg']->max_picture_size; ?>
k</small>
                        <input class="inputbox<?php if ($this->_tpl_vars['cfg']->main_picture_require): ?> required<?php endif; ?>" id="my_file_element" type="file" name="picture" />
                    </div>
                </div>
            <?php endif; ?>
        <?php endif; ?>

        <div><span>&nbsp;</span></div>

        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_ACTIVITY_DOMAIN')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <?php echo $this->_tpl_vars['lists']['activityDomains']; ?>

            </div>
        </div>
        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_CONTACT_USERNAME')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" name="contactname" value="<?php echo $this->_tpl_vars['user']->contactname; ?>
" size="40" />
            </div>
        </div>
        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_POSITION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" name="contactposition" value="<?php echo $this->_tpl_vars['user']->contactposition; ?>
" size="40" />
            </div>
        </div>
        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_CONTACT_PHONE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" name="contactphone" value="<?php echo $this->_tpl_vars['user']->contactphone; ?>
" size="40" />
            </div>
        </div>
        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_CONTACT_EMAIL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" name="contactemail" value="<?php echo $this->_tpl_vars['user']->contactemail; ?>
" size="40" />
            </div>
        </div>
        <div class="control-group">
            <td class="job_dbk_c form_bg0" align="center" colspan="2">&nbsp;</td>
        </div>
        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_ABOUT_US')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <?php echo $this->_tpl_vars['lists']['about_us']; ?>

            </div>
        </div>

        <div><span>&nbsp;</span></div>

        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_ADRESS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" name="address" value="<?php echo $this->_tpl_vars['user']->address; ?>
" size="40" />
            </div>
        </div>
        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_CITY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" name="city" value="<?php echo $this->_tpl_vars['user']->city; ?>
" size="40" />
            </div>
        </div>
        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_COUNTRY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <?php echo $this->_tpl_vars['lists']['country']; ?>

            </div>
        </div>
        <?php if ($this->_tpl_vars['cfg']->google_key != ""): ?>
            <div class="control-group">
                <div class="controls">
                    <a href="#" onclick="window.open('index.php?option=com_jobsfactory&amp;controller=maps&amp;tmpl=component&amp;task=googlemap_tool','SelectGoogleMap','width=650,height=500');return false;"><?php echo ((is_array($_tmp='COM_JOBS_SELECT_COORDINATES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
                </div>
            </div>
            <div class="control-group">
                <label class="control-label job_lables" for="googleX"><?php echo ((is_array($_tmp='COM_JOBS_COORDINATE_X')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                <div class="controls">
                    <input class="inputbox" type="text" id="googleX" name="googleMaps_x" value="<?php echo $this->_tpl_vars['user']->googleMaps_x; ?>
" size="20" />
                </div>
            </div>
            <div class="control-group">
                <label class="control-label job_lables" for="googleY"><?php echo ((is_array($_tmp='COM_JOBS_COORDINATE_Y')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                <div class="controls">
                    <input class="inputbox" type="text" id="googleY" name="googleMaps_y" value="<?php echo $this->_tpl_vars['user']->googleMaps_y; ?>
" size="20" />
                </div>
            </div>
            <div class="control-group">
                <div class="controls1">
                    <br />
                    <?php if ($this->_tpl_vars['user']->googleMaps_x != "" && $this->_tpl_vars['user']->googleMaps_y != ""): ?>
                        <iframe src="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=com_jobsfactory&controller=maps&amp;tmpl=component&amp;task=googlemap&amp;x=<?php echo $this->_tpl_vars['user']->googleMaps_x; ?>
&amp;y=<?php echo $this->_tpl_vars['user']->googleMaps_y; ?>
"
                                style="margin: 0 5px; height: 100%; width: 98%; max-width: <?php echo ((is_array($_tmp=@$this->_tpl_vars['cfg']->googlemap_gx+25)) ? $this->_run_mod_handler('default', true, $_tmp, '600') : smarty_modifier_default($_tmp, '600')); ?>
px; min-height: 350px !important; max-height: <?php echo ((is_array($_tmp=@$this->_tpl_vars['cfg']->googlemap_gy+20)) ? $this->_run_mod_handler('default', true, $_tmp, '350') : smarty_modifier_default($_tmp, '350')); ?>
px;"></iframe>
                    <?php endif; ?>
                </div>
            </div>
        <?php endif; ?>

        <div><span>&nbsp;</span></div>

        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_COMPANY_IDENTIFICATION_NO')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <?php echo $this->_tpl_vars['user']->useruniqueid; ?>

            </div>
        </div>
        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_FACEBOOK')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" name="facebook" value="<?php echo $this->_tpl_vars['user']->facebook; ?>
" size="40" />
                &nbsp;<?php echo $this->_plugins['function']['infobullet'][0][0]->smarty_infobullet(array('text' => ((is_array($_tmp='user_facebook_help')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

            </div>
        </div>
        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_TWITTER')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" name="twitter" value="<?php echo $this->_tpl_vars['user']->twitter; ?>
" size="40" />
                &nbsp;<?php echo $this->_plugins['function']['infobullet'][0][0]->smarty_infobullet(array('text' => ((is_array($_tmp='user_twitter_help')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

            </div>
        </div>
        <div class="control-group">
            <label class="control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_EMPLOYER_VISIBILITY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <?php if ($this->_tpl_vars['cfg']->employervisibility_enable): ?>
                        <?php echo $this->_tpl_vars['lists']['isVisible']; ?>

                 &nbsp;<?php echo $this->_plugins['function']['infobullet'][0][0]->smarty_infobullet(array('text' => ((is_array($_tmp='employer_visibility_help')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

                <?php else: ?>
                    <strong><?php if ($this->_tpl_vars['cfg']->employervisibility_val == $this->_tpl_vars['EMPLOYER_VISIBILITIES']['EMPLOYER_TYPE_CONFIDENTIAL']): ?><?php echo ((is_array($_tmp='COM_JOBS_CONFIDENTIAL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php else: ?><?php echo ((is_array($_tmp='COM_JOBS_PUBLIC')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?></strong>
                <?php endif; ?>
            </div>
        </div>
        <div><span>&nbsp;</span></div>

        <div>
            <div class="width100left">
                 <?php echo $this->_tpl_vars['custom_fields_html']; ?>

            </div>
        </div>
	</div>
    <div style="clear:both;" ></div>
    <br />
	<div class="btn-toolbar form-horizontal user_edit_section">
    	<div class="btn-group controls">
        	<input name="save" value="<?php echo $this->_plugins['function']['jtext'][0][0]->smarty_function_jtext(array('text' => 'COM_JOBS_SAVE'), $this);?>
" class="validate btn btn-primary" type="submit" />&nbsp;&nbsp;
		</div>
		<div class="btn-group controls">
        	<input name = "cancel" value = "<?php echo ((is_array($_tmp='COM_JOBS_CANCEL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" class = "btn" type = "submit" />
    	</div>
	</div>

    <div style="clear:both;" ></div>