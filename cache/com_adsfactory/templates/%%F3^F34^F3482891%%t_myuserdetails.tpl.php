<?php /* Smarty version 2.6.28, created on 2017-03-14 13:54:43
         compiled from t_myuserdetails.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_myuserdetails.tpl', 1, false),array('function', 'import_js_file', 't_myuserdetails.tpl', 3, false),array('modifier', 't', 't_myuserdetails.tpl', 5, false),array('block', 'import_js_block', 't_myuserdetails.tpl', 81, false),)), $this); ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array('file' => "user.css"), $this);?>

<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array('file' => "maps.css"), $this);?>

<?php echo $this->_plugins['function']['import_js_file'][0][0]->smarty_import_js_file(array('url' => "adsedit.js"), $this);?>


<div class="componentheading"><?php echo ((is_array($_tmp='COM_ADS_EDIT_USER_DETAILS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</div>

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/userprofile/t_profile_tabs.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<div class="v_spacer_30"></div>
<form action="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
index.php" method="post" name="adsForm" id="adsForm" enctype="multipart/form-data" class="form-validate form-horizontal">
    <input type="hidden" name="Itemid" value="<?php echo $this->_tpl_vars['Itemid']; ?>
" />
    <input type="hidden" name="option" value="<?php echo $this->_tpl_vars['option']; ?>
" />
    <input type="hidden" name="controller" value="user" />
    <input type="hidden" name="task" value="saveUserDetails" />
    	
    		
	<div class="control-group">
        <label class="control-label" for="name"><?php echo ((is_array($_tmp='COM_ADS_NAME')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</label>
        <div class="controls">
            <input type="text" id="name" name="name" class="inputbox input-large required" size="30" value="<?php echo $this->_tpl_vars['user']->name; ?>
" placeholder="<?php echo ((is_array($_tmp='COM_ADS_NAME')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
" />
        </div>
    </div>
    <div class="control-group">
        <label class="control-label" for="surname"><?php echo ((is_array($_tmp='COM_ADS_SURNAME')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</label>
        <div class="controls">
            <input type="text" id="surname" name="surname" class="inputbox input-large required" value="<?php echo $this->_tpl_vars['user']->surname; ?>
" placeholder="<?php echo ((is_array($_tmp='COM_ADS_SURNAME')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
" size="30" />
        </div>
    </div>
    <div><hr /></div>
    <div class="control-group">
        <label class="control-label" for="address"><?php echo ((is_array($_tmp='COM_ADS_ADDRESS')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</label>
        <div class="controls">
            <textarea id="address" name="address" class="inputbox" rows="4" cols="10"><?php echo $this->_tpl_vars['user']->address; ?>
</textarea>
        </div>
    </div>
    <div class="control-group">
        <label class="control-label" for="city"><?php echo ((is_array($_tmp='COM_ADS_CITY')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</label>
        <div class="controls">
            <input class="inputbox" type="text" id="city" name="city" value="<?php echo $this->_tpl_vars['user']->city; ?>
" size="30" />
        </div>
    </div>
    
    <div class="control-group">
        <label class="control-label" for="state"><?php echo ((is_array($_tmp='COM_ADS_STATE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</label>
        <div class="controls">
            <input class="inputbox" type="text" id="state" name="state" value="<?php echo $this->_tpl_vars['user']->state; ?>
" size="30" />
        </div>
    </div>
    <div class="control-group">
        <label class="control-label" for="country"><?php echo ((is_array($_tmp='COM_ADS_COUNTRY')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</label>
        <div class="controls">
            <?php echo $this->_tpl_vars['lists']['country']; ?>

        </div>
    </div>

    <div class="v_spacer_15">&nbsp;</div>

    <?php if ($this->_tpl_vars['cfg']->google_key): ?>
        <?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'js/t_javascript_language.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
        <?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => "js/t_javascript_maps.tpl", 'smarty_include_vars' => array('googleMapX' => ($this->_tpl_vars['user']->googleMaps_x),'googleMapY' => ($this->_tpl_vars['user']->googleMaps_y))));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
        <div class="control-group">
            <label class="control-label" for="">
                <a class="modal" href="index.php?option=com_adsfactory&controller=maps&task=googlemap_tool&userid=<?php echo $this->_tpl_vars['user']->id; ?>
&tmpl=component" <?php echo ' rel="{handler: \'iframe\', size: {x: 550, y: 550}}" '; ?>
><?php echo ((is_array($_tmp='COM_ADS_SELECT_COORDINATES')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</a>
            </label>
        </div>
        <div class="control-group">
            <label class="control-label" for="googleX"><?php echo ((is_array($_tmp='COM_ADS_COORDINATE_X')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox input-large" type="text" id="googleX" name="googleMaps_x" value="<?php echo $this->_tpl_vars['user']->googleMaps_x; ?>
" size="20" />
            </div>
        </div>
        
        <div class="control-group">
            <label class="control-label" for="googleY"><?php echo ((is_array($_tmp='COM_ADS_COORDINATE_Y')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</label>
            <div class="controls">
                <input class="inputbox input-large" type="text" id="googleY" name="googleMaps_y" value="<?php echo $this->_tpl_vars['user']->googleMaps_y; ?>
" size="20" />
            </div>
        </div>
        <div class="control-group">
            <?php if ($this->_tpl_vars['user']->googleMaps_x != "" && $this->_tpl_vars['user']->googleMaps_y != ""): ?>
                <div id="map-canvas"></div>
                <?php $this->_tag_stack[] = array('import_js_block', array()); $_block_repeat=true;$this->_plugins['block']['import_js_block'][0][0]->smarty_import_js_block($this->_tag_stack[count($this->_tag_stack)-1][1], null, $this, $_block_repeat);while ($_block_repeat) { ob_start(); ?>
                    jQuery( document ).ready(function() <?php echo '{'; ?>

                        adsGmaps.options.mapcenter.x='<?php echo $this->_tpl_vars['user']->googleMaps_x; ?>
';
                        adsGmaps.options.mapcenter.y='<?php echo $this->_tpl_vars['user']->googleMaps_y; ?>
';
                        adsGmaps.show();
                    <?php echo '});'; ?>

                <?php $_block_content = ob_get_contents(); ob_end_clean(); $_block_repeat=false;echo $this->_plugins['block']['import_js_block'][0][0]->smarty_import_js_block($this->_tag_stack[count($this->_tag_stack)-1][1], $_block_content, $this, $_block_repeat); }  array_pop($this->_tag_stack); ?>
            <?php endif; ?>
        </div>
    <?php endif; ?>

    <div><hr /></div>
    <div class="control-group">
        <label class="control-label" for="phone"><?php echo ((is_array($_tmp='COM_ADS_PHONE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</label>
        <div class="controls">
            <input class="inputbox" type="text" id="phone" name="phone" value="<?php echo $this->_tpl_vars['user']->phone; ?>
" size="50" />
        </div>
    </div>
    
    <div class="control-group">
        <label class="control-label" for="email"><?php echo ((is_array($_tmp='COM_ADS_EMAIL')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</label>
        <div class="controls">
            <input class="inputbox validate-email" type="text" id="email" name="email" value="<?php echo $this->_tpl_vars['user']->email; ?>
" size="50" />
        </div>
    </div>

    <?php echo $this->_tpl_vars['custom_fields_html']; ?>


    <div class="btn-toolbar form-horizontal">
        <div class="btn-group controls">
            <input name="save" value="<?php echo ((is_array($_tmp='COM_ADS_SAVE')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
" class="btn btn-primary" type="submit" />
        </div>
        <div class="btn-group controls">
            <a href="<?php echo $this->_tpl_vars['lists']['cancel_form']; ?>
" class="btn"><?php echo ((is_array($_tmp='COM_ADS_CANCEL')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
</a>
        </div>
    </div>

</form>