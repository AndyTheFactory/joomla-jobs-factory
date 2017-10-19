<?php /* Smarty version 2.6.28, created on 2017-10-09 21:10:15
         compiled from maps/t_search.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 'maps/t_search.tpl', 1, false),array('function', 'starttab', 'maps/t_search.tpl', 6, false),array('function', 'endtab', 'maps/t_search.tpl', 58, false),array('modifier', 'translate', 'maps/t_search.tpl', 3, false),array('block', 'import_js_block', 'maps/t_search.tpl', 10, false),)), $this); ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array(), $this);?>

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'js/t_javascript_language.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<h1><?php echo ((is_array($_tmp='COM_JOBS_RADIUS_SEARCH')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</h1>

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 't_search_tabs.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<?php echo $this->_plugins['function']['starttab'][0][0]->smarty_starttab(array('name' => 'job_tabmenu','id' => 'tab2'), $this);?>


<?php if (( $this->_tpl_vars['cfg']->google_key != "" )): ?>
    <?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => "js/t_javascript_maps.tpl", 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
    <?php $this->_tag_stack[] = array('import_js_block', array()); $_block_repeat=true;$this->_plugins['block']['import_js_block'][0][0]->smarty_import_js_block($this->_tag_stack[count($this->_tag_stack)-1][1], null, $this, $_block_repeat);while ($_block_repeat) { ob_start(); ?>
        <?php echo '
        window.addEvent(\'domready\', function () {
            load_gmaps();
        });
        '; ?>

    <?php $_block_content = ob_get_contents(); ob_end_clean(); $_block_repeat=false;echo $this->_plugins['block']['import_js_block'][0][0]->smarty_import_js_block($this->_tag_stack[count($this->_tag_stack)-1][1], $_block_content, $this, $_block_repeat); }  array_pop($this->_tag_stack); ?>

    <div class="jobs_search_map_filters">
        <div class="left_detail">
            <span class = "label"><?php echo ((is_array($_tmp='COM_JOBS_ADDRESS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</span>
            <input type = "text" id = "addressInput" />

            <span class = "label"><?php echo ((is_array($_tmp='COM_JOBS_RADIUS')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</span>
            <select id = "radiusSelect" style="width: 70px;">
                <?php $_from = $this->_tpl_vars['lists']['radius_units']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['item']):
?>
                        <option value = "<?php echo $this->_tpl_vars['item']; ?>
"><?php echo $this->_tpl_vars['item']; ?>
</option>
                <?php endforeach; endif; unset($_from); ?>
            </select>
            <?php if ($this->_tpl_vars['cfg']->googlemap_distance == 1): ?>
                <?php echo ((is_array($_tmp='COM_JOBS_KM')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

            <?php else: ?>
                <?php echo ((is_array($_tmp='COM_JOBS_MILES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

            <?php endif; ?>
            &nbsp;
            <span class="pull-right">
                <input type = "button" class = "btn btn-primary" onclick = "gmap_refreshjobs_search()" value = "<?php echo ((is_array($_tmp='COM_JOBS_FIND')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" />
            </span>
        </div>
    </div>

    <br/>    
    <br/>

    <div class="map_search left_detail">
        <div id = "map_canvas" class="maps_t_search"></div>
            <span id = "wait_loader" class="text-center" style = "width:auto; display:none;">
                <img src = "<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
ajax-loader2.gif" style = "width:170px !important;" />
            </span>

        <div id = "search_sidebar"></div>
    </div>
    <br/>
<?php else: ?>
	<?php echo ((is_array($_tmp='COM_JOBS_NO_GOOGLE_MAP_DEFINED')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

<?php endif; ?>

<div style="clear:both;"></div>
<?php echo $this->_plugins['function']['endtab'][0][0]->smarty_endtab(array(), $this);?>
