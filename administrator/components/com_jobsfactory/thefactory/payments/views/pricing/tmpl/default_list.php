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
 * @subpackage: payments
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');
JTheFactoryAdminHelper::renderSidebar();

?>
<div id="j-main-container" class="span10">
    <form name="adminForm" id="adminForm" action="index.php" method="post">
        <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
        <input type="hidden" name="task" value="themes.setdefault"/>
        <div id="cpanel" class="pricing">
            <div class="span6">
                <?php foreach ($this->pricing as $item): ?>
                    <div class="pull-left">

                        <div class="icon">
                            <a href="index.php?option=<?php echo APP_EXTENSION; ?>&task=pricing.config&item=<?php echo $item->itemname; ?>">
                                <?php echo JHtml::_("image", JURI::base() . "components/" . APP_EXTENSION . "/pricing/{$item->itemname}/icon.png", $item->itemname, 'class="center"'); ?>
                                <span><?php echo JText::_($item->name); ?></span>
                            </a>
                            <a href="index.php?option=<?php echo APP_EXTENSION; ?>&task=pricing.toggle&pricingitem=<?php echo $item->itemname; ?>"
                               class="pricing-enable">
                                <?php
                                $img = ($item->enabled) ? "tick.png" : "icon-16-deny.png";
                                $toggle = ($item->enabled) ? "Click to disable" : "Click to enable";
                                echo JTheFactoryAdminHelper::imageAdmin($img, $toggle, 'title="' . JText::_($toggle) . '"');
                                ?>
                            </a>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>
        </div>
    </form>
</div>
