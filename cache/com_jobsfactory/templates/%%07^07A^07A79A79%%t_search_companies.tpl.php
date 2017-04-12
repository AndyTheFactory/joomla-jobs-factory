<?php /* Smarty version 2.6.28, created on 2017-02-22 11:46:34
         compiled from t_search_companies.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_search_companies.tpl', 4, false),array('function', 'starttab', 't_search_companies.tpl', 8, false),array('function', 'jtext', 't_search_companies.tpl', 49, false),array('function', 'endtab', 't_search_companies.tpl', 64, false),array('modifier', 'translate', 't_search_companies.tpl', 22, false),)), $this); ?>
<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'js/t_javascript_language.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>

<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array(), $this);?>


<h2><strong><?php echo $this->_tpl_vars['page_title']; ?>
</strong></h2>
<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 't_search_tabs.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<?php echo $this->_plugins['function']['starttab'][0][0]->smarty_starttab(array('name' => 'job_tabmenu','id' => 'tab3'), $this);?>


<form action="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php" method="post" name="jobForm">
    <input type="hidden" name="task" value="showCompanies"/>
    <input type="hidden" name="controller" value="user"/>
    <input type="hidden" name="option" value="<?php echo $this->_tpl_vars['option']; ?>
"/>
    <input type="hidden" name="reset" value="all"/>
    <input type="hidden" name="Itemid" value="<?php echo $this->_tpl_vars['Itemid']; ?>
"/>

    <div class="jobs_search" style="max-width: 700px;">

        <div class = "jobs_search_inner">
            <div class = "row-fluid">
                <div class = "span2">
			        <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_KEYWORD')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                </div>
                <div class="span10">
        			<input type="text" name="keyword" class="inputbox input-xxlarge" size="30" />
                </div>
		    </div>

            <div class = "row-fluid">
                <div class = "span2">
                    <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_COUNTRY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                </div>
                <div class="span10">
                    <?php echo $this->_tpl_vars['lists']['country']; ?>

                </div>
            </div>
            <div class = "row-fluid">
                <div class = "span2">
                    <label class="job_lables"><?php echo ((is_array($_tmp='COM_JOBS_ACTIVITY_DOMAIN')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</label>
                </div>
                <div class="span10">
                    <?php echo $this->_tpl_vars['lists']['activityDomains']; ?>

                </div>
            </div>

            <?php if ($this->_tpl_vars['lists']['custom_fields'] != ''): ?>
            <div class = "row-fluid form-horizontal">
                <fieldset class="jobs_search">
                    <legend><?php echo $this->_plugins['function']['jtext'][0][0]->smarty_function_jtext(array('text' => 'COM_JOBS_CUSTOM_FIELDS'), $this);?>
</legend>
                    <div class="span12 custom_fields_box">
                      <?php echo $this->_tpl_vars['lists']['custom_fields']; ?>

                    </div>
                </fieldset>
            </div>
            <?php endif; ?>
            <div class = "row-fluid">
                <div class="span3">
                    <input type="submit" name="search" value="<?php echo ((is_array($_tmp='COM_JOBS_SEARCH')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" class="btn btn-primary btn-block btn-medium"/>
                </div>
            </div>
        </div>
    </div>
</form>
<?php echo $this->_plugins['function']['endtab'][0][0]->smarty_endtab(array(), $this);?>