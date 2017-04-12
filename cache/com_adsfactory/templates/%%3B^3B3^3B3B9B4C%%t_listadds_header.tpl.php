<?php /* Smarty version 2.6.28, created on 2017-03-14 13:49:51
         compiled from elements/list/t_listadds_header.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('block', 'import_css_block', 'elements/list/t_listadds_header.tpl', 1, false),array('modifier', 'translate', 'elements/list/t_listadds_header.tpl', 29, false),array('modifier', 't', 'elements/list/t_listadds_header.tpl', 38, false),array('modifier', 'count', 'elements/list/t_listadds_header.tpl', 46, false),array('function', 'html_options', 'elements/list/t_listadds_header.tpl', 87, false),)), $this); ?>
<?php $this->_tag_stack[] = array('import_css_block', array()); $_block_repeat=true;$this->_plugins['block']['import_css_block'][0][0]->smarty_import_css_block($this->_tag_stack[count($this->_tag_stack)-1][1], null, $this, $_block_repeat);while ($_block_repeat) { ob_start(); ?>
    <?php echo '
    .ads-thumbnail img ,
    .ads-gridthumbnail img{
        width: 15%; 
        min-width:75px;
    '; ?>

        max-width: <?php echo $this->_tpl_vars['thumb_width']; ?>
px; 
        max-height: <?php echo $this->_tpl_vars['thumb_width']; ?>
px; 
        
    }
<?php $_block_content = ob_get_contents(); ob_end_clean(); $_block_repeat=false;echo $this->_plugins['block']['import_css_block'][0][0]->smarty_import_css_block($this->_tag_stack[count($this->_tag_stack)-1][1], $_block_content, $this, $_block_repeat); }  array_pop($this->_tag_stack); ?>
<form action="<?php echo $this->_tpl_vars['action']; ?>
" method="post" name="adsForm" id="adsForm">
	<input type="hidden" name="Itemid" value="<?php echo $this->_tpl_vars['Itemid']; ?>
" />
	<input type="hidden" name="option" value="<?php echo $this->_tpl_vars['option']; ?>
" />
	<input type="hidden" name="task" value="<?php echo $this->_tpl_vars['task']; ?>
" />
    <?php if ($this->_tpl_vars['task'] == 'watchlist'): ?>
        <input type="hidden" name="controller" value="watchlist" />
    <?php endif; ?>
    <?php if ($this->_tpl_vars['list_view'] == ''): ?>
        <input type="hidden" name="list_view" value="<?php echo $this->_tpl_vars['list_view']; ?>
" />
    <?php endif; ?>

    <?php echo $this->_tpl_vars['inputsHiddenFilters']; ?>

    
    <?php if ($this->_tpl_vars['task'] == 'showSearchResults'): ?>
        <div class="row-fluid">
            <div class="span12">
                <a href="index.php?option=com_adsfactory&task=show_search&reload=1&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
" class="btn"><span class="icon-search"></span><?php echo ((is_array($_tmp='COM_ADS_BACK_TO_SEARCH')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
            </div>
        </div>
    <?php endif; ?>
    
    <?php if ($this->_tpl_vars['category_filter']): ?>
        <div class="row-fluid ads-list-categorynavigation">
            <div class="span12">
                <?php echo $this->_tpl_vars['category_filter']->navigation; ?>
<br />
                <h3 class="ads-categoryheader"><?php echo ((is_array($_tmp='COM_ADS_CATEGORY')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
: <?php echo $this->_tpl_vars['category_filter']->catname; ?>
</h3>
                <?php if ($this->_tpl_vars['category_filter']->description): ?>
                    <span class="ads-categorydescription"><?php echo $this->_tpl_vars['category_filter']->description; ?>
</span><br/>
                <?php endif; ?>
            </div>
        </div>
    <?php endif; ?>
    
    <?php if (count($this->_tpl_vars['htmlLabelFilters']) > 0): ?>
        <div class="row-fluid ads-list-filters">
    		<?php $_from = $this->_tpl_vars['htmlLabelFilters']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }$this->_foreach['filters'] = array('total' => count($_from), 'iteration' => 0);
if ($this->_foreach['filters']['total'] > 0):
    foreach ($_from as $this->_tpl_vars['key'] => $this->_tpl_vars['item']):
        $this->_foreach['filters']['iteration']++;
?>
    		  <?php echo $this->_tpl_vars['key']; ?>
 - <span class="ads-filter"><?php echo $this->_tpl_vars['item']; ?>
</span><?php if (! ($this->_foreach['filters']['iteration'] == $this->_foreach['filters']['total'])): ?>,<?php endif; ?>
        	<?php endforeach; endif; unset($_from); ?>
            	<a href="index.php?option=com_adsfactory&task=<?php if ($this->_tpl_vars['task'] == 'myads'): ?>myads<?php else: ?>listads<?php endif; ?>&reset=all&Itemid=<?php echo $this->_tpl_vars['Itemid']; ?>
">
                    <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
remove_filter1.png" border="0" title="<?php echo ((is_array($_tmp='COM_ADS_REMOVE_FILTER')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
" alt="<?php echo ((is_array($_tmp='COM_ADS_REMOVE_FILTER')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
"
                        onmouseover="this.src='<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
remove_filter2.png';"
                        onmouseout="this.src='<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
remove_filter1.png';" /></a>
        	<br /><br />
        </div>
    <?php endif; ?>
    <?php if ($this->_tpl_vars['task'] == 'myads'): ?>
        <div class="row-fluid ads-list-buttonbar">
            <ul>
                <li class="<?php if (( $this->_tpl_vars['filter_myads'] == 'active' || $this->_tpl_vars['filter_myads'] == '' )): ?>active<?php else: ?>inactive<?php endif; ?>">
                    <?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/filter_button.tpl', 'smarty_include_vars' => array('filter' => 'active','label' => ((is_array($_tmp='COM_ADS_ACTIVE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)))));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
                </li>
                <li class="<?php if (( $this->_tpl_vars['filter_myads'] == 'expired' )): ?>active<?php else: ?>inactive<?php endif; ?>">
                    <?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/filter_button.tpl', 'smarty_include_vars' => array('filter' => 'expired','label' => ((is_array($_tmp='COM_ADS_EXPIRED')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)))));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
                </li>
                <li class="<?php if (( $this->_tpl_vars['filter_myads'] == 'archive' )): ?>active<?php else: ?>inactive<?php endif; ?>">
                    <?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/filter_button.tpl', 'smarty_include_vars' => array('filter' => 'archive','label' => ((is_array($_tmp='COM_ADS_ARCHIVE')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)))));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
                </li>
                <li class="<?php if (( $this->_tpl_vars['filter_myads'] == 'unpublish' )): ?>active<?php else: ?>inactive<?php endif; ?>">
                    <?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/filter_button.tpl', 'smarty_include_vars' => array('filter' => 'unpublish','label' => ((is_array($_tmp='COM_ADS_UNPUBLISHED')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)))));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
                </li>
            </ul>
        </div>
    <?php endif; ?>
    
    <div class="row-fluid ads-listheader">
        <div class="span2 pull-left">
              <a href="javascript:void(0);" onclick="adObject.viewStyleAds('list');">
                      <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
list.png" title = "<?php echo ((is_array($_tmp='COM_ADS_VIEW_LISTVIEW')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
" alt = "<?php echo ((is_array($_tmp='COM_ADS_VIEW_LISTVIEW')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
" class="img32" /></a>
              <a href="javascript:void(0);" onclick="adObject.viewStyleAds('grid');">
                      <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
grid.png" title = "<?php echo ((is_array($_tmp='COM_ADS_VIEW_GRIDVIEW')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
" alt = "<?php echo ((is_array($_tmp='COM_ADS_VIEW_GRIDVIEW')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp)); ?>
" class="img32" /></a>
        </div>
        <div class="span10">
            <div class="pull-right">
        		<select name="filter_order" onchange="adObject.submitListForm(this.value,'<?php echo $this->_tpl_vars['reverseorder_Dir']; ?>
');" class="input-medium">
                    <?php echo smarty_function_html_options(array('values' => $this->_tpl_vars['filter_ids'],'output' => $this->_tpl_vars['filter_names'],'selected' => $this->_tpl_vars['selected_id']), $this);?>

                </select>
                <?php if ($this->_tpl_vars['selected_id'] != ""): ?>
                     <?php if ($this->_tpl_vars['filter_order_Dir'] == 'ASC'): ?>
                        <?php $this->assign('direction', 'DESC'); ?>
                        <?php $this->assign('img', "arrow-up_br.png"); ?>
                        <?php $this->assign('title', ((is_array($_tmp='COM_ADS_ASCENDING')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp))); ?>
                     <?php else: ?>
                        <?php $this->assign('direction', 'ASC'); ?>
                        <?php $this->assign('img', "arrow-down_br.png"); ?>
                        <?php $this->assign('title', ((is_array($_tmp='COM_ADS_DESCENDING')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp))); ?>
                     <?php endif; ?>
                 <?php else: ?>
                        <?php $this->assign('direction', 'ASC'); ?>
                        <?php $this->assign('img', "arrow-up_br.png"); ?>
                        <?php $this->assign('title', ((is_array($_tmp='COM_ADS_ASCENDING')) ? $this->_run_mod_handler('t', true, $_tmp) : $this->_plugins['modifier']['t'][0][0]->smarty_translate($_tmp))); ?>
                 <?php endif; ?>
                 <a href="javascript:void(0);" style="cursor:pointer;" onclick="adObject.submitListForm('<?php echo $this->_tpl_vars['selected_id']; ?>
','<?php echo $this->_tpl_vars['direction']; ?>
');">
                    <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
<?php echo $this->_tpl_vars['img']; ?>
" class="img16" alt="<?php echo $this->_tpl_vars['title']; ?>
" /></a>
                <span class="text_header_small"><?php echo $this->_tpl_vars['pagination']->getLimitBox(); ?>
</span>
            </div>
        </div>
    </div>
</form>