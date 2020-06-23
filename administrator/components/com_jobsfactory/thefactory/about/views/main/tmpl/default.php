<?php
/**------------------------------------------------------------------------
 * thefactory - The Factory Class Library - v 3.0.0
 * ------------------------------------------------------------------------
 * @author    thePHPfactory
 * @copyright Copyright (C) 2011-2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 * Websites: http://www.thePHPfactory.com
 * Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @build     : 01/04/2012
 * @package   : thefactory
 * @subpackage: about
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');

$document = JFactory::getDocument();
$js = '(function(d, s, id) {
          var js, fjs = d.getElementsByTagName(s)[0];
          if (d.getElementById(id)) return;
          js = d.createElement(s); js.id = id;
          js.src = "//connect.facebook.net/en_US/all.js#xfbml=1";
          fjs.parentNode.insertBefore(js, fjs);
        }(document, \'script\', \'facebook - jssdk\'));';
$document->addScriptDeclaration($js);

JTheFactoryAdminHelper::renderSidebar();
?>
<div id="j-main-container" class="span10">
    <div class="row-fluid">
        <div class="span12">
            <h2><a href="#" style="text-decoration: none;"><?php echo JText::_("FACTORY_LATEST_RELEASE_NOTE"); ?></a>
            </h2>
        </div>
    </div>
    <?php if ($this->isnew_version): ?>
        <div class="row-fluid">
            <div class="span12">
                <h2><span style="color:red"><?php echo JText::_("FACTORY_NEW_VERSION_AVAILABLE"); ?></span></h2>
            </div>
        </div>
    <?php endif; ?>
    <div class="row-fluid">
        <div class="span3">
            <?php echo JText::_('FACTORY_YOUR_INSTALLED_VERSION'); ?>
            <strong><?php echo COMPONENT_VERSION; ?></strong><br/>
            <?php echo JText::_('FACTORY_LATEST_VERSION_AVAILABLE'); ?>
            <strong><?php echo $this->latestversion; ?></strong><br/><br/>
            <?php echo $this->versionhistory; ?>
        </div>
        <div class="span9">
            <div class="fb-like" data-href="https://www.facebook.com/theFactoryJoomla" data-send="false"
                 data-layout="box_count" data-width="450" data-show-faces="false"></div>
        </div>
    </div>
    <div class="row-fluid">
        <div class="span12">
            <h2><a href="#"
                   style="text-decoration: none;"><?php echo JText::_("FACTORY_ABOUT_SUPPORT_AND_UPDATE"); ?></a></h2>
        </div>
    </div>
    <?php if ($this->downloadlink): ?>
        <div class="row-fluid">
            <div class="span12">
                <?php echo $this->downloadlink; ?>
            </div>
        </div>
    <?php endif; ?>

    <div class="row-fluid">
        <div class="span12">
            <h2><a href="#" style="text-decoration: none;"><?php echo JText::_("FACTORY_ABOUT_OTHER_PRODUCTS"); ?></a>
            </h2>
        </div>
    </div>
    <?php if ($this->otherproducts): ?>
        <div class="row-fluid">
            <div class="span12">
                <?php echo $this->otherproducts; ?>
            </div>
        </div>
    <?php endif; ?>


    <div class="row-fluid">
        <div class="span12">
            <h2><a href="#" style="text-decoration: none;"><?php echo JText::_("FACTORY_ABOUT_THEPHPFACTORY"); ?></a>
            </h2>
        </div>
    </div>

    <?php if ($this->aboutfactory): ?>
        <div class="row-fluid">
            <div class="span12">
                <?php echo $this->aboutfactory; ?>
            </div>
        </div>
    <?php endif; ?>
</div>
<form action="index.php" method="post" name="adminForm" id="adminForm">
    <input type="hidden" name="option" value="<?php echo APP_EXTENSION ?>"/>
    <input type="hidden" name="task" value="about.main"/>
</form>
