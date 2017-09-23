<?php /* Smarty version 2.6.28, created on 2017-09-24 00:18:47
         compiled from elements/jobdetail/t_details_job_social.tpl */ ?>
<?php require_once(SMARTY_CORE_DIR . 'core.load_plugins.php');
smarty_core_load_plugins(array('plugins' => array(array('function', 'jtext', 'elements/jobdetail/t_details_job_social.tpl', 10, false),)), $this); ?>
<span class="job_detail_socialtoolbar pull-right">
    <a href="https://twitter.com/share" class="twitter-share-button" data-count="none"><?php echo $this->_tpl_vars['job']->get('links.tweeter'); ?>
</a>
    <?php echo '
        <script>!function(d,s,id){var js,fjs=d.getElementsByTagName(s)[0],p=/^http:/.test(d.location)?\'http\':\'https\';if(!d.getElementById(id)){js=d.createElement(s);js.id=id;js.src=p+\'://platform.twitter.com/widgets.js\';fjs.parentNode.insertBefore(js,fjs);}}(document, \'script\', \'twitter-wjs\');</script>
    '; ?>

    </span>

<span class="job_detail_socialtoolbar pull-right">
    <a href="http://delicious.com/save" title="<?php echo $this->_plugins['function']['jtext'][0][0]->smarty_function_jtext(array('text' => 'COM_JOBS_DELICIOUS'), $this);?>
" onclick="window.open('http://delicious.com/save?v=5&amp;noui&amp;jump=close&amp;url='+encodeURIComponent(location.href)+'&amp;title='+encodeURIComponent(document.title), 'delicious','toolbar=no,width=550,height=550'); return false;">
        <img src="<?php echo $this->_tpl_vars['ROOT_HOST']; ?>
components/com_jobsfactory/images/Social_Delicious.png" class="detail_img_social" alt="<?php echo $this->_plugins['function']['jtext'][0][0]->smarty_function_jtext(array('text' => 'COM_JOBS_DELICIOUS'), $this);?>
" /></a>
</span>

<div id="fb-root" class="pull-right"></div>
<?php echo '
<script>(function(d, s, id) {
  var js, fjs = d.getElementsByTagName(s)[0];
  if (d.getElementById(id)) return;
  js = d.createElement(s); js.id = id;
  js.src = "//connect.facebook.net/en_US/all.js#xfbml=1";
  fjs.parentNode.insertBefore(js, fjs);
}(document, \'script\', \'facebook-jssdk\'));</script>
'; ?>


<div style="float: right;" class="fb-share-button job_detail_socialtoolbar" data-href="<?php echo $this->_tpl_vars['lists']['location_url']; ?>
" data-type="button"></div>


<div class="job_detail_socialtoolbar pull-right">
<?php echo '
  <script type="text/javascript" src="http://platform.linkedin.com/in.js"></script>
  <script type="in/share" data-counter="right"></script>
'; ?>

</div>
