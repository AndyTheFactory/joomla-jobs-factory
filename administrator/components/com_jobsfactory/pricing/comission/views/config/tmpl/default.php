<?php
/**------------------------------------------------------------------------
 * com_jobsfactory - Jobs Factory 1.6.5
 * ------------------------------------------------------------------------
 * @author thePHPfactory
 * @copyright Copyright (C) 2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 * Websites: http://www.thePHPfactory.com
 * Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @package: Jobs
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access'); ?>

<?php
JHtml::_('behavior.framework');
JHtml::_('bootstrap.tooltip');
JHtml::_('behavior.multiselect');
JHtml::_('dropdown.init');
JHtml::_('formbehavior.chosen', 'select');

JHtml::script(JURI::root() . 'administrator/components/' . APP_EXTENSION . '/pricing/listing/js/listing.js');
?>

<div style="float: left;">
    <?php $this->display('menu'); ?>
</div>


<div style="float: left;">
    <form name="adminForm" id="adminForm" action="<?php echo JRoute::_('index.php?option=com_jobsfactory'); ?>"
          method="post">
        <?php if (!empty($this->sidebar)): ?>
            <div id="j-sidebar-container" class="span2">
                <?php echo $this->sidebar; ?>
            </div>
        <?php endif; ?>
        <div class="span10" id="j-main-container">

            <fieldset class="adminform">
                <legend><?php echo JText::_("COM_JOBS_GENERAL_SETTINGS"); ?></legend>
                <table class="table table-striped">
                    <tbody>
                    <tr>
                        <td width="220"
                            class="paramlist key"><?php echo JText::_("COM_JOBS_DEFAULT_COMMISSION_PERCENT"); ?>:
                        </td>
                        <td><input value="<?php echo $this->default_price; ?>" class="inputbox" name="default_price"
                                   size="5">%
                        </td>
                    </tr>
                    </tbody>
                </table>
            </fieldset>
            <fieldset class="adminform">
                <legend><?php echo JText::_("COM_JOBS_SPECIAL_COMMISSIONS"); ?></legend>
                <table class="table table-striped">
                    <tbody>
                    <tr>
                        <td width="220"
                            class="paramlist key"><?php echo JText::_("COM_JOBS_COMMISSION_FOR_POWERSELLERS"); ?>:
                        </td>
                        <td><input value="<?php echo $this->price_powerseller; ?>" class="inputbox"
                                   name="price_powerseller" size="5">%
                        </td>
                    </tr>
                    <tr>
                        <td width="220"
                            class="paramlist key"><?php echo JText::_("COM_JOBS_COMMISSION_FOR_VERIFIED_USERS"); ?>:
                        </td>
                        <td><input value="<?php echo $this->price_verified; ?>" class="inputbox" name="price_verified"
                                   size="5">%
                        </td>
                    </tr>
                    </tbody>
                </table>
            </fieldset>
            <fieldset class="adminform">
                <legend><?php echo JText::_("COM_JOBS_EMAIL_NOTIFICATION_TEXT"); ?></legend>
                <table class="table table-striped">
                    <tbody>
                    <tr>
                        <td width="220" class="paramlist key" valign="top">
                            <?php echo JText::_("COM_JOBS_LEGEND"); ?>:<br/><br/>
                            <strong>%USERNAME%</strong> - <?php echo JText::_("COM_JOBS_USERNAME"); ?><br/>
                            <strong>%NAME%</strong> - <?php echo JText::_("COM_JOBS_NAME"); ?><br/>
                            <strong>%BALANCE%</strong> - <?php echo JText::_("COM_JOBS_BALANCE"); ?><br/>
                            <strong>%LINK%</strong> - <?php echo JText::_("COM_JOBS_PAYMENT_LINK"); ?><br/>


                        </td>
                        <td><?php echo $this->editor->display('email_text', $this->email_text, '530px', '450px', 80, 20) ?></td>
                    </tr>
                    </tbody>
                </table>
            </fieldset>
            <fieldset class="adminform">
                <legend><input type="checkbox" name="category_pricing_enabled"
                               value="1" <?php echo $this->category_pricing_enabled ? 'checked' : ''; ?>> <?php echo JText::_("COM_JOBS_ENABLE_SPECIAL_CATEGORY_COMMISSION"); ?>
                </legend>
                <table width="100%"
                       class="admintable <?php echo $this->category_pricing_enabled ? 'disabled_table' : ''; ?>">
                    <tbody>
                    <tr>
                        <td colspan="2"><span
                                    class="legend"><?php echo JText::_("COM_JOBS_LEAVE_EMPTY_FOR_DEFAULT_COMMISSION"); ?></span>
                        </td>
                    </tr>
                    <tr>
                        <th width="300"><?php echo JText::_("COM_JOBS_CATEGORY_NAME"); ?></th>
                        <th><?php echo JText::_("COM_JOBS_COMMISSION_FOR_CATEGORY"); ?></th>
                    </tr>
                    <?php
                    $k = 0;
                    foreach ($this->category_tree as $catobject):
                        ?>
                        <tr class="row<?php echo $k = 1 - $k; ?>">
                            <td><?php
                                if ($catobject->depth) {
                                    //$lpadding=$catobject['depth']*10;
                                    $lpadding = 0;
                                    for ($i = 0; $i < $catobject->depth; $i++)
                                        echo JHtml::_('image', JUri::root() . 'components/' . APP_EXTENSION . '/images/admin/j_arrow.png', "Subcategory", "Subcategory", true);
                                    echo "<span style='padding-left: {$lpadding}px;font-size: 90%;font-weight: normal;'>", $catobject->catname, "</span>";
                                }
                                else
                                    echo "<span style='font-size: 110%;font-weight: bolder;'>", $catobject->catname, "</span>";
                                ?></td>
                            <td><input name="category_pricing[<?php echo $catobject->id; ?>]" type="text" size="5"
                                       class="category_pricing"
                                    <?php echo $this->category_pricing_enabled ? '' : 'disabled'; ?>
                                       value="<?php echo isset($this->category_pricing[$catobject->id]) ? $this->category_pricing[$catobject->id]['price'] : ""; ?>">%
                            </td>
                        </tr>
                    <?php endforeach; ?>
                    </tbody>
                </table>
            </fieldset>
        </div>
        <input type="hidden" name="task" value="">
        <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>">
        <input type="hidden" name="item" value="<?php echo $this->itemname; ?>">

    </form>
</div>
