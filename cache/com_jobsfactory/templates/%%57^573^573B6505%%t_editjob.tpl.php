<?php /* Smarty version 2.6.28, created on 2016-12-15 15:18:05
         compiled from t_editjob.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_editjob.tpl', 3, false),array('function', 'import_js_file', 't_editjob.tpl', 4, false),array('function', 'infobullet', 't_editjob.tpl', 182, false),array('function', 'printdate', 't_editjob.tpl', 217, false),array('modifier', 'translate', 't_editjob.tpl', 35, false),array('modifier', 'replace', 't_editjob.tpl', 356, false),)), $this); ?>
<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'js/t_javascript_language.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array(), $this);?>

<?php echo $this->_plugins['function']['import_js_file'][0][0]->smarty_import_js_file(array('url' => "jobs.js"), $this);?>


<?php echo $this->_plugins['function']['import_js_file'][0][0]->smarty_import_js_file(array('url' => "Stickman.MultiUpload.js"), $this);?>

<?php echo $this->_plugins['function']['import_js_file'][0][0]->smarty_import_js_file(array('url' => "date.js"), $this);?>

<?php echo $this->_plugins['function']['import_js_file'][0][0]->smarty_import_js_file(array('url' => "job_edit.js"), $this);?>


<?php $this->assign('fieldRequired', $this->_tpl_vars['lists']['fieldRequiredlink']); ?>

<div>
<?php if ($this->_tpl_vars['payment_items_header']): ?>
    <div class="jobs_headerinfo"><?php echo $this->_tpl_vars['payment_items_header']; ?>
</div>
<?php endif; ?>
</div>

<div>
    <form action="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php?option=<?php echo $this->_tpl_vars['option']; ?>
&task=save&id=<?php echo $this->_tpl_vars['job']->id; ?>
" method="post" name="rJobForm" id="rJobForm"  onsubmit="return jobObject.ApplicationFormValidate(this);" enctype="multipart/form-data" >
    <input type="hidden" name="Itemid" value="<?php echo $this->_tpl_vars['Itemid']; ?>
" />
    <input type="hidden" name="option" value="<?php echo $this->_tpl_vars['option']; ?>
" />
    <input type="hidden" name="id" value="<?php echo $this->_tpl_vars['job']->id; ?>
" />
    <input type="hidden" name="task" value="save" />
    <input type="hidden" name="oldid" value="<?php echo $this->_tpl_vars['oldid']; ?>
" />
    <input type="hidden" name="has_custom_fields_with_cat" value="<?php echo $this->_tpl_vars['custom_fields_with_cat']; ?>
" />
    <?php echo $this->_tpl_vars['form_token']; ?>


    <?php if (( $this->_tpl_vars['job']->id && $this->_tpl_vars['job']->featured != 'none' ) || $this->_tpl_vars['listing_enabled']): ?>
        <div class="list_ratings_header"><span style="padding-left: 30px;"><?php echo $this->_tpl_vars['edit_24hours_info']; ?>
</span><br /></div>
    <?php endif; ?>

    <div>
        <div class="pull-left">
            <h3 class="page-header item-title" style="border: none !important;">
            <?php echo ((is_array($_tmp='COM_JOBS_JOB_OPENING')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
: <small><i><?php if ($this->_tpl_vars['job']->id): ?><?php echo ((is_array($_tmp='COM_JOBS_EDIT')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php else: ?><?php echo ((is_array($_tmp='COM_JOBS_NEW')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?></i></small>
            <?php if ($this->_tpl_vars['job']->title): ?><small>[<?php echo $this->_tpl_vars['job']->title; ?>
]</small><?php endif; ?>
            </h3>
        </div>

        <div class="btn-toolbar form-horizontal right">
            <div class="btn-group controls">
                <input type="submit" name="save" value="<?php echo ((is_array($_tmp='COM_JOBS_SAVE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" class="validate btn btn-primary" />&nbsp;&nbsp;
            </div>
            <div class="btn-group controls">
                <input type = "submit" name = "cancel" id="cancel_edit" value = "<?php echo ((is_array($_tmp='COM_JOBS_CANCEL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" class = "btn" />
            </div>
        </div>
    </div>
    <span class="v_spacer_15"></span>

    <div class="form-horizontal jobs_top_align" style="border:solid 1px #DDDDDD; border-top:none; ">

        <div class="job_dbk_c form_bg0">&nbsp;</div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_POSITION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php echo $this->_tpl_vars['fieldRequired']; ?>
</label>
            <div class="controls">
                <div class="job_values">
                    <?php if ($this->_tpl_vars['allow_edit'] == 1): ?>
                        <input class="inputbox required input-large" type="text" size="75" name="title" value="<?php echo $this->_tpl_vars['job']->title; ?>
" />
                    <?php else: ?>
                       <?php if (( $this->_tpl_vars['task'] == 'editjob' && $this->_tpl_vars['job']->published )): ?>
                            <span class="job_edit_value"><?php echo $this->_tpl_vars['job']->title; ?>
</span>
                            <input type="hidden" name="title" value="<?php echo $this->_tpl_vars['job']->title; ?>
">
                       <?php else: ?>
                            <input class="inputbox required input-large" type="text" size="75" name="title" value="<?php echo $this->_tpl_vars['job']->title; ?>
" />
                       <?php endif; ?>
                    <?php endif; ?>
                </div>
            </div>
        </div>
                <div class="control-group">
            <label class = "control-label job_lables" for="shortdescription"><?php echo ((is_array($_tmp='COM_JOBS_SHORT_DESCRIPTION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" name="shortdescription" type="text" size="60" value="<?php echo $this->_tpl_vars['job']->shortdescription; ?>
">
            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_CATEGORY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <div class="job_values">
                <?php if ($this->_tpl_vars['task'] == 'editjob' && $this->_tpl_vars['job']->published): ?>
                    <?php echo $this->_tpl_vars['lists']['catname']; ?>

                    <input type="hidden" name="cat" value="<?php echo $this->_tpl_vars['job']->cat; ?>
">
                <?php else: ?>
                    <?php echo $this->_tpl_vars['lists']['cats']; ?>

                <?php endif; ?>
                </div>
            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_JOB_TYPE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <?php echo $this->_tpl_vars['lists']['jobtypes']; ?>

            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_NO_JOBS_AVAILABLE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <div class="job_values">
                <?php if (( $this->_tpl_vars['task'] == 'editjob' && $this->_tpl_vars['job']->published )): ?>
                    <?php echo $this->_tpl_vars['job']->jobs_available; ?>

                    <input type="hidden" name="jobs_available" value="<?php echo $this->_tpl_vars['job']->jobs_available; ?>
">
                <?php else: ?>
                    <input class="inputbox validate-numeric required" type="text" size="7" name="jobs_available" value="<?php if (! $this->_tpl_vars['job']->jobs_available): ?>1<?php else: ?><?php echo $this->_tpl_vars['job']->jobs_available; ?>
<?php endif; ?>" alt="jobs_available"><?php endif; ?>
                </div>
            </div>
        </div>

        <?php if ($this->_tpl_vars['cfg']->enable_location_management && $this->_tpl_vars['lists']['country'] != '' && $this->_tpl_vars['lists']['use_location'] != ''): ?>
            <div class="control-group">
                <label class = "control-label job_lables">
                    <?php if ($this->_tpl_vars['cfg']->enable_location_management): ?>
                        <?php echo ((is_array($_tmp='COM_JOBS_JOB_USE_COUNTRY_LOCATION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

                    <?php else: ?>
                        <?php echo ((is_array($_tmp='COM_JOBS_JOB_USE_COUNTRY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

                    <?php endif; ?>
                </label>
                <div class="controls1">
                    <?php echo $this->_tpl_vars['lists']['use_location']; ?>

                </div>
            </div>

            <div class="control-group">
                <div id="countrylist">
                    <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_JOB_COUNTRY_LOCATION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<span class="jobs_required">&nbsp;(*)</span></label>
                    <div class="controls">
                        <?php echo $this->_tpl_vars['lists']['country']; ?>

                    </div>
                </div>
            </div>
            <div>
                <div class="job_dbk_c" style="text-align: center;">
                    <span id='countryError' style='color:red'></span>
                </div>
            </div>
        <?php endif; ?>

        <?php if ($this->_tpl_vars['cfg']->enable_location_management && $this->_tpl_vars['lists']['states'] != '' && $this->_tpl_vars['lists']['use_location'] != ''): ?>
            <div class="control-group">
                <div id="statelist">
                    <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_JOB_STATE_LOCATION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                    <div class="controls">
                        <?php if ($this->_tpl_vars['job']->id): ?>
                            <div id="states" name="states">
                                <?php echo $this->_tpl_vars['lists']['states']; ?>

                            </div>
                        <?php else: ?>
                            <div id="states" name="states">
                                <?php echo $this->_tpl_vars['lists']['states']; ?>

                            </div>
                        <?php endif; ?>
                    </div>
                </div>
            </div>
        <?php endif; ?>

        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_JOB_CITY_LOCATION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php if ($this->_tpl_vars['cfg']->enable_location_management == '0' || $this->_tpl_vars['lists']['cities'] == ''): ?><?php echo $this->_tpl_vars['fieldRequired']; ?>
<?php endif; ?></label>
            <div class="controls">
                <?php if ($this->_tpl_vars['cfg']->enable_location_management && $this->_tpl_vars['lists']['cities'] != ''): ?>
                    <div id="cities" name="cities">
                        <?php echo $this->_tpl_vars['lists']['cities']; ?>

                    </div>
                <?php else: ?>
                    <input class="inputbox required" type="text" size="60" name="job_cityname" value="<?php echo $this->_tpl_vars['job']->job_cityname; ?>
" alt="job_cityname">
                <?php endif; ?>
            </div>
        </div>
        <div class="job_dbk_c form_bg0">&nbsp;</div>

        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_EMPLOYER_VISIBILITY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <div class="job_values">
                    <?php if ($this->_tpl_vars['cfg']->employervisibility_enable || $this->_tpl_vars['job']->id): ?>
                        <?php if ($this->_tpl_vars['job']->id && $this->_tpl_vars['allow_edit'] == 0): ?>
                            <strong><?php if ($this->_tpl_vars['job']->employer_visibility == $this->_tpl_vars['EMPLOYER_VISIBILITIES']['EMPLOYER_TYPE_CONFIDENTIAL']): ?><?php echo ((is_array($_tmp='COM_JOBS_CONFIDENTIAL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php else: ?><?php echo ((is_array($_tmp='COM_JOBS_PUBLIC')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?></strong>
                        <?php else: ?>
                            <?php echo $this->_tpl_vars['lists']['employervisibility']; ?>

                        <?php endif; ?>
                        &nbsp;<?php echo $this->_plugins['function']['infobullet'][0][0]->smarty_infobullet(array('text' => ((is_array($_tmp='employer_visibility_help')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

                    <?php else: ?>
                        <strong><?php if ($this->_tpl_vars['cfg']->employervisibility_val == $this->_tpl_vars['EMPLOYER_VISIBILITIES']['EMPLOYER_TYPE_CONFIDENTIAL']): ?><?php echo ((is_array($_tmp='COM_JOBS_CONFIDENTIAL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php else: ?><?php echo ((is_array($_tmp='COM_JOBS_PUBLIC')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?></strong>
                    <?php endif; ?>
                </div>
            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_ABOUT_US_VISIBILITY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <div class="job_values">
               <?php if ($this->_tpl_vars['job']->id && $this->_tpl_vars['allow_edit'] == 0): ?>
                    <strong><?php if ($this->_tpl_vars['job']->about_visibility == 0): ?><?php echo ((is_array($_tmp='COM_JOBS_CONFIDENTIAL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php else: ?><?php echo ((is_array($_tmp='COM_JOBS_PUBLIC')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?></strong>
               <?php else: ?>
                    <?php echo $this->_tpl_vars['lists']['aboutusvisibility']; ?>

               <?php endif; ?>

               <span class="float:left;"> &nbsp;<?php echo $this->_plugins['function']['infobullet'][0][0]->smarty_infobullet(array('text' => ((is_array($_tmp='about_visibility_help')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>
</span>
               </div>
            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_SHOW_CANDIDATES_NUMBER')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <div class="job_values">
                    <input type="radio" name="show_candidate_nr" value="1" <?php if ($this->_tpl_vars['job']->show_candidate_nr !== '0'): ?>checked<?php endif; ?>><?php echo ((is_array($_tmp='COM_JOBS_YES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

                    <input type="radio" name="show_candidate_nr" value="0" <?php if ($this->_tpl_vars['job']->show_candidate_nr === '0'): ?>checked<?php endif; ?>><?php echo ((is_array($_tmp='COM_JOBS_NO')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

                </div>
            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_DATE_POSTED')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <div class="job_values">
                <?php if ($this->_tpl_vars['task'] == 'editjob' && $this->_tpl_vars['allow_edit'] == 0): ?>
                    <?php echo $this->_plugins['function']['printdate'][0][0]->smarty_printdate(array('date' => $this->_tpl_vars['job']->start_date), $this);?>

                    <input class="text_area" type="hidden" name="start_date" id="start_date" value="<?php echo $this->_tpl_vars['job']->start_date; ?>
"/>
                <?php else: ?>
                    <?php echo $this->_tpl_vars['lists']['start_date_html']; ?>

                <?php endif; ?>
                </div>
            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_VALID_UNTIL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <div class="job_values">
                <?php if ($this->_tpl_vars['task'] == 'editjob' && $this->_tpl_vars['allow_edit'] == 0): ?>
                        <?php echo $this->_plugins['function']['printdate'][0][0]->smarty_printdate(array('date' => $this->_tpl_vars['job']->end_date,'use_hour' => 1), $this);?>

                        <input class="text_area" type="hidden" name="end_date" id="end_date" value="<?php echo $this->_tpl_vars['job']->end_date; ?>
" />
                <?php else: ?>
                    <?php echo $this->_tpl_vars['lists']['end_date_html']; ?>
&nbsp;<?php echo $this->_tpl_vars['lists']['tip_max_availability']; ?>

                    <?php if ($this->_tpl_vars['cfg']->enable_hour): ?>
                        <input name="end_hour" size="1" value="<?php echo $this->_tpl_vars['lists']['end_hour']; ?>
" alt="" class="inputbox new_listing" /> :
                        <input name="end_minutes" size="1" value="<?php echo $this->_tpl_vars['lists']['end_minute']; ?>
" alt="" class="inputbox new_listing" />
                    <?php endif; ?>
                <?php endif; ?>
                </div>
            </div>
        </div>
        <div class="job_dbk_c form_bg0">&nbsp;</div>

        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_EXPERIENCE_REQUEST')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <?php echo $this->_tpl_vars['lists']['experience_request']; ?>

            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_STUDIES_REQUEST')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <?php if ($this->_tpl_vars['task'] == 'editjob' || $this->_tpl_vars['task'] == 'form'): ?>
                    <?php echo $this->_tpl_vars['lists']['studies_request']; ?>

                <?php else: ?>
                    <?php echo $this->_tpl_vars['job']->studies_request; ?>

                <?php endif; ?>
            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_LANGUAGES_REQUEST')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" name="languages_request" value="<?php echo $this->_tpl_vars['job']->languages_request; ?>
" size="40" />
            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_PUBLISHED')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <?php if ($this->_tpl_vars['cfg']->jobpublish_enable): ?>
                <?php if ($this->_tpl_vars['task'] == 'editjob' && $this->_tpl_vars['job']->published): ?>
                    <div class="controls">
                        <div class="job_values">
                            <?php echo ((is_array($_tmp='COM_JOBS_YES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

                        </div>
                    </div>
                <?php else: ?>
                        <?php echo $this->_tpl_vars['lists']['published']; ?>

                <?php endif; ?>
            <?php else: ?>
                <div class="job_values">
                    <?php if (( $this->_tpl_vars['job']->id && $this->_tpl_vars['job']->published ) || ( ! $this->_tpl_vars['job']->id && $this->_tpl_vars['cfg']->jobpublish_val )): ?><?php echo ((is_array($_tmp='COM_JOBS_YES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php else: ?><?php echo ((is_array($_tmp='COM_JOBS_NO')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<?php endif; ?>
                </div>
            <?php endif; ?>
        </div>
        <div class="job_dbk_c form_bg0">&nbsp;</div>
    </div>


    <a title="job_description" name="job_description" id="job_description"></a>
    <div class="form-horizontal jobs_top_align" style="border:solid 1px #DDDDDD; border-top:none; ">

        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_DESCRIPTION')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
<span class="jobs_required">&nbsp;(*)</span></label>
            <div class="controls">
                <div class="job_values">
                    <?php echo $this->_tpl_vars['lists']['description']; ?>

                </div>
            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_BENEFITS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <div class="job_values">
                    <?php echo $this->_tpl_vars['lists']['benefits']; ?>

                </div>
            </div>
        </div>

        <?php if ($this->_tpl_vars['cfg']->google_key != ""): ?>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_GOOGLE_MAP')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <div class="job_values">
                    <?php if ($this->_tpl_vars['user']->googleMaps_x != "" && $this->_tpl_vars['user']->googleMaps_y != ""): ?>
                    <a href="#" onclick="document.getElementById('googleX').value='<?php echo $this->_tpl_vars['user']->googleMaps_x; ?>
';document.getElementById('googleY').value='<?php echo $this->_tpl_vars['user']->googleMaps_y; ?>
'; return false;"><?php echo ((is_array($_tmp='COM_JOBS_KEEP_PROFILE_COORDINATES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a> |
                    <?php endif; ?>
                    <a href="#" onclick="window.open('index.php?option=com_jobsfactory&controller=maps&tmpl=component&task=googlemap_tool','SelectGoogleMap','width=650,height=500');return false;"><?php echo ((is_array($_tmp='COM_JOBS_SELECT_COORDINATES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
                </div>
            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_COORDINATE_X')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" id="googleX" name="googlex" value="<?php echo $this->_tpl_vars['job']->googlex; ?>
" size="20" />
            </div>
        </div>
        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_COORDINATE_Y')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox" type="text" id="googleY" name="googley" value="<?php echo $this->_tpl_vars['job']->googley; ?>
" size="20"/>
            </div>
        </div>
        <?php endif; ?>

        <div>
            <?php echo $this->_tpl_vars['custom_fields_html']; ?>

        </div>
    </div>

    <div class="form-horizontal jobs_top_align" style="border:solid 1px #DDDDDD; border-top:none; ">

        <?php if ($this->_tpl_vars['cfg']->enable_attach): ?>
            <div class="job_dbk_c form_bg0">&nbsp;</div>
                        <div class="control-group">
                <?php if ($this->_tpl_vars['job']->file_name): ?>
                    <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_ATTACHMENT')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>&nbsp;<br />
                    <div class="controls">
                        <!--$job->get('links.download_file')//$job->get('links.deletefile_file')-->
                        <strong><a href="<?php echo $this->_tpl_vars['links']->getDownloadFileRoute($this->_tpl_vars['job']->id,'attach'); ?>
" target="_blank" ><?php echo $this->_tpl_vars['job']->file_name; ?>
</a></strong>&nbsp;&nbsp;&nbsp;
                        <a href="<?php echo $this->_tpl_vars['links']->getDeleteFileRoute($this->_tpl_vars['job']->id,'attach'); ?>
"><?php echo ((is_array($_tmp='COM_JOBS_DELETE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
                    </div>
                <?php else: ?>
                    <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_ATTACHMENT')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                    <div class="controls">
                        <input name="attachment" class="inputbox<?php if ($this->_tpl_vars['cfg']->attach_compulsory): ?> required<?php endif; ?>" size="50"  type="file" /><br />
                        <small style="color: Grey;"><?php echo ((is_array($_tmp=((is_array($_tmp='COM_JOBS_MAXIMUM_FILE_SIZE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)))) ? $this->_run_mod_handler('replace', true, $_tmp, "%s", $this->_tpl_vars['cfg']->attach_max_size) : smarty_modifier_replace($_tmp, "%s", $this->_tpl_vars['cfg']->attach_max_size)); ?>
</small>
                        <?php if ($this->_tpl_vars['cfg']->attach_extensions): ?>
                            <br /><small style="color: Grey;"><?php echo ((is_array($_tmp='COM_JOBS_ALLOWED_ATTACHMENT_EXTENSIONS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
 <?php echo $this->_tpl_vars['cfg']->attach_extensions; ?>
</small>
                        <?php endif; ?>
                    </div>
                <?php endif; ?>
            </div>
        <?php endif; ?>

        <div class="job_dbk_c form_bg0">&nbsp;</div>

        <div class="control-group">
            <label class = "control-label job_lables"><?php echo ((is_array($_tmp='COM_JOBS_TAGS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input name="tags" class="inputbox" value="<?php if ($this->_tpl_vars['job']->id): ?><?php echo $this->_tpl_vars['job']->get('tags'); ?>
<?php endif; ?>" size="50" type="text"/> <?php echo $this->_plugins['function']['infobullet'][0][0]->smarty_infobullet(array('text' => ((is_array($_tmp='Insert tags comma separated')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp))), $this);?>

            </div>
        </div>
        <span class="v_spacer_5"></span>

        <div class="control-group">
            <?php if ($this->_tpl_vars['terms_and_conditions']): ?>
                <label class = "control-label job_lables">&nbsp;</label>
                <div class="controls">
                    <small>
                        <input type="checkbox" class="inputbox" name="agreement" value="1" style="margin-bottom: 5px;" />
                    <?php echo ((is_array($_tmp='COM_JOBS_AGREE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

                        <a href="javascript: void(0);" onclick="window.open('<?php echo $this->_tpl_vars['links']->getTermsAndConditionsRoute(); ?>
','messwindow','location=1,status=1,scrollbars=1,width=500,height=500')"
                           id="job_terms">
                    <?php echo ((is_array($_tmp='COM_JOBS_TERMS_AND_CONDITIONS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
                    </small>
                </div>
            <?php endif; ?>
        </div>
    </div>

    <br />
    <div class="btn-toolbar form-horizontal job_edit_section">
        <div class="btn-group controls">
            <input type="submit" name="save" value="<?php echo ((is_array($_tmp='COM_JOBS_SAVE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" class="validate btn btn-primary"  />&nbsp;&nbsp;
        </div>
        <div class="btn-group controls">
            <input type = "submit" name = "cancel" id="cancel_edit1" value = "<?php echo ((is_array($_tmp='COM_JOBS_CANCEL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" class = "btn"  />
        </div>
    </div>

    </form>
</div>
<!-- next row -->
<div style="clear:both;" ></div>

<?php 
    {echo JHtml::_('behavior.keepalive');}
 ?>