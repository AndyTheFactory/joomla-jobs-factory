<?php /* Smarty version 2.6.28, created on 2016-12-15 15:17:05
         compiled from t_listlocations.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'set_css', 't_listlocations.tpl', 2, false),array('function', 'starttab', 't_listlocations.tpl', 6, false),array('function', 'endtab', 't_listlocations.tpl', 113, false),array('modifier', 'translate', 't_listlocations.tpl', 10, false),array('modifier', 'count', 't_listlocations.tpl', 16, false),)), $this); ?>
<?php echo $this->_plugins['function']['set_css'][0][0]->smarty_set_css(array(), $this);?>

<h2><strong><?php echo $this->_tpl_vars['page_title']; ?>
</strong></h2>

<?php $_smarty_tpl_vars = $this->_tpl_vars;
$this->_smarty_include(array('smarty_include_tpl_file' => 'elements/category/t_categories_tabs.tpl', 'smarty_include_vars' => array()));
$this->_tpl_vars = $_smarty_tpl_vars;
unset($_smarty_tpl_vars);
 ?>
<?php echo $this->_plugins['function']['starttab'][0][0]->smarty_starttab(array('name' => 'job_tabmenu','id' => 'tab3'), $this);?>


<?php if ($this->_tpl_vars['current_location']): ?>
	<div class="job_cat_breadcrumb">
    	<a href="<?php echo $this->_tpl_vars['links']->getLocationRoute(); ?>
"><?php echo ((is_array($_tmp='COM_JOBS_ALL')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</a>
		<strong><?php echo $this->_tpl_vars['current_location']->locname; ?>
</strong>
	</div>
<?php endif; ?>

<table class="job_categories" cellspacing="0" cellpadding="3">
<?php if (count($this->_tpl_vars['countryId_arr']) == 0): ?>
	<tr>
		<td><?php echo ((is_array($_tmp='COM_JOBS_THERE_ARE_NO_SUBCATEGORIES')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
</td>
	</tr>
<?php else: ?>
    <?php $_from = $this->_tpl_vars['countryId_arr']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['mykey'] => $this->_tpl_vars['countryId_arr_item']):
?>

      <?php if (is_array ( $this->_tpl_vars['countryId_arr_item'] ) && ! empty ( $this->_tpl_vars['countryId_arr_item'] )): ?>

        <?php if (count($this->_tpl_vars['countryId_arr']) > 1): ?>
          <?php if ((1 & $this->_foreach['countryId_arr_item']['rownum'])): ?>
            <tr>
            <?php endif; ?>
                <td width="20%" valign="top"><div class="form_bg0">
                        <?php if ($this->_tpl_vars['mykey'] != 0): ?>
                            <?php echo $this->_tpl_vars['countries'][$this->_tpl_vars['mykey']]->country; ?>

                        <?php else: ?>
                            <?php echo ((is_array($_tmp='COM_JOBS_NO_COUNTRY_ASSIGNED')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>

                        <?php endif; ?>
                    </div>
                </td>
            <?php if (!((1 & $this->_foreach['countryId_arr_item']['rownum']))): ?>
            </tr>
          <?php endif; ?>
        <?php endif; ?>
        <?php $_from = $this->_tpl_vars['countryId_arr_item']; if (!is_array($_from) && !is_object($_from)) { settype($_from, 'array'); }if (count($_from)):
    foreach ($_from as $this->_tpl_vars['countryId_arr_item2']):
?>
            <?php if ((1 & $this->_foreach['countryId_arr_item2']['rownum'])): ?>
            <tr>
            <?php endif; ?>
                <td width="40%" valign="top">
                    <div class="job_maincat">
                        <a href="<?php echo $this->_tpl_vars['countryId_arr_item2']->link; ?>
"><?php echo $this->_tpl_vars['countryId_arr_item2']->locname; ?>
</a><span style="font-weight: normal;font-size: 12px">(<?php echo $this->_tpl_vars['countryId_arr_item2']->nr_a; ?>
)</span>
                        <?php if ($this->_tpl_vars['countryId_arr_item2']->nr_a > 0): ?>
                        <a href="<?php echo $this->_tpl_vars['countryId_arr_item2']->view; ?>
">
                            <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
document-text-image.png" border="0" alt="" /></a>
                        <?php endif; ?>
                        <?php if ($this->_tpl_vars['is_logged_in']): ?>
                            <a href="<?php echo $this->_tpl_vars['countryId_arr_item2']->link_watchlist; ?>
">
                                <?php if ($this->_tpl_vars['countryId_arr_item2']->watchListed_flag): ?>
                                    <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
f_watchlist_0.png" border="0" alt="" width="16" title="<?php echo ((is_array($_tmp='COM_JOBS_REMOVE_FROM_WATCHLIST_LOC')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
"/>
                                <?php else: ?>
                                    <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
f_watchlist_1.png" border="0" alt="" width="16" title="<?php echo ((is_array($_tmp='COM_JOBS_ADD_TO_WATCHLIST_LOC')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
"/>
                                <?php endif; ?>
                            </a>
                        <?php endif; ?>
                    </div>

                    <div class="job_subcat_container">
                      <?php if (count($this->_tpl_vars['countryId_arr_item2']->cityids)): ?>
                        <?php unset($this->_sections['city']);
$this->_sections['city']['name'] = 'city';
$this->_sections['city']['loop'] = is_array($_loop=$this->_tpl_vars['countryId_arr_item2']->cityid_arr) ? count($_loop) : max(0, (int)$_loop); unset($_loop);
$this->_sections['city']['show'] = true;
$this->_sections['city']['max'] = $this->_sections['city']['loop'];
$this->_sections['city']['step'] = 1;
$this->_sections['city']['start'] = $this->_sections['city']['step'] > 0 ? 0 : $this->_sections['city']['loop']-1;
if ($this->_sections['city']['show']) {
    $this->_sections['city']['total'] = $this->_sections['city']['loop'];
    if ($this->_sections['city']['total'] == 0)
        $this->_sections['city']['show'] = false;
} else
    $this->_sections['city']['total'] = 0;
if ($this->_sections['city']['show']):

            for ($this->_sections['city']['index'] = $this->_sections['city']['start'], $this->_sections['city']['iteration'] = 1;
                 $this->_sections['city']['iteration'] <= $this->_sections['city']['total'];
                 $this->_sections['city']['index'] += $this->_sections['city']['step'], $this->_sections['city']['iteration']++):
$this->_sections['city']['rownum'] = $this->_sections['city']['iteration'];
$this->_sections['city']['index_prev'] = $this->_sections['city']['index'] - $this->_sections['city']['step'];
$this->_sections['city']['index_next'] = $this->_sections['city']['index'] + $this->_sections['city']['step'];
$this->_sections['city']['first']      = ($this->_sections['city']['iteration'] == 1);
$this->_sections['city']['last']       = ($this->_sections['city']['iteration'] == $this->_sections['city']['total']);
?>
                            <?php $this->assign('cityID', $this->_tpl_vars['countryId_arr_item2']->cityid_arr[$this->_sections['city']['index']]); ?>

                            <?php if ($this->_tpl_vars['countryId_arr_item2']->cityname_arr != null): ?>
                                <div>
                                    <?php if ($this->_tpl_vars['is_logged_in']): ?>
                                        <a href="<?php echo $this->_tpl_vars['countryId_arr_item2']->link_watchlist_city[$this->_tpl_vars['cityID']]; ?>
">
                                            <?php if ($this->_tpl_vars['cities'][$this->_tpl_vars['cityID']]->watchListed_city_flag): ?>
                                                <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
f_watchlist_0.png" border="0" alt=""  width="16" title="<?php echo ((is_array($_tmp='COM_JOBS_REMOVE_FROM_WATCHLIST_CITY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
"/>
                                            <?php else: ?>
                                                <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
f_watchlist_1.png" border="0" alt="" width="16" title="<?php echo ((is_array($_tmp='COM_JOBS_ADD_TO_WATCHLIST_CITY')) ? $this->_run_mod_handler('translate', true, $_tmp) : $this->_plugins['modifier']['translate'][0][0]->smarty_translate($_tmp)); ?>
" />
                                            <?php endif; ?>
                                        </a>
                                    <?php endif; ?>
                                    <a href="<?php echo $this->_tpl_vars['countryId_arr_item2']->view_arr[$this->_tpl_vars['cityID']]; ?>
"><?php echo $this->_tpl_vars['countryId_arr_item2']->cityname_arr[$this->_tpl_vars['cityID']]; ?>
 (<?php echo $this->_tpl_vars['countryId_arr_item2']->jobs_no[$this->_tpl_vars['cityID']]; ?>
)</a>
                                    <?php if ($this->_tpl_vars['countryId_arr_item2']->nr_subloc > 0): ?>
                                        <a href="<?php echo $this->_tpl_vars['countryId_arr_item2']->view_arr[$this->_tpl_vars['cityID']]; ?>
">
                                            <img src="<?php echo $this->_tpl_vars['IMAGE_ROOT']; ?>
product.gif" border="0" alt="" />
                                        </a>
                                    <?php endif; ?>
                                </div>
                            <?php endif; ?>
                        <?php endfor; endif; ?>
                      <?php endif; ?>
                    </div>

                </td>
            <?php if (!((1 & $this->_foreach['countryId_arr_item2']['rownum']))): ?>
            </tr>
            <?php endif; ?>

        <?php endforeach; endif; unset($_from); ?>
      <?php else: ?>
        <?php if (count($this->_tpl_vars['countryId_arr']) > 1): ?>
            <?php if ((1 & $this->_foreach['countryId_arr_item']['rownum'])): ?>
            <tr>
            <?php endif; ?>
              <td width="20%" valign="top"><div class="form_bg0">
                <?php echo $this->_tpl_vars['countries'][$this->_tpl_vars['mykey']]->country; ?>
 (0)</div>
            <?php if (!((1 & $this->_foreach['countryId_arr_item']['rownum']))): ?>
            </tr>
            <?php endif; ?>
        <?php endif; ?>
      <?php endif; ?>
    <?php endforeach; endif; unset($_from); ?>

<?php endif; ?>
</table>
<?php echo $this->_plugins['function']['endtab'][0][0]->smarty_endtab(array(), $this);?>
