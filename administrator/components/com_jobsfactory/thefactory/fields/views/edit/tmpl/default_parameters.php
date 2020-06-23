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
 * @subpackage: fields
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');
?>

<div id="cfield_parameters">
    <?php
    echo JHtml::_('customfields.fieldtype_params', $this->lists->get("curent_type_params"), $this->field->params);
    ?>
</div>
<div id="cfield_option_list" class='span12'>
    <?php if (($this->lists->get("curent_type")) && ($this->lists->get("curent_type")->has_options)): ?>
        <fieldset class="adminform">
            <legend><?php echo JText::_('FACTORY_CUSTOM_FIELD_OPTIONS_VALUES'); ?>&nbsp;
                <img src="<?php echo JURI::root(); ?>/administrator/components/<?php echo APP_EXTENSION; ?>/thefactory/fields/images/reload.gif"
                     width="16" border="0"
                     id="field-reload-options"/></legend>
            <div class="row-fluid title span12">
                <div class="span6"><?php echo JText::_("FACTORY_OPTION_VALUE"); ?></div>
                <div class="span3"><?php echo JText::_("FACTORY_EDIT"); ?></div>
                <div class="span3"><?php echo JText::_("FACTORY_DELETE"); ?></div>
            </div>
            <div id="cfield_option_list_table" class="span12">
                <?php $k = 1; ?>
                <?php foreach ($this->lists->get("field_options") as $option): ?>
                    <div class="row-fluid" id="opt-row-<?php echo $option->id; ?>">
                        <div class="span6"><span
                                    id="cfield_opt_<?php echo $option->id; ?>"><?php echo $option->option_name; ?></span>
                        </div>
                        <div class="span3">
                            <img src="<?php echo JURI::root(); ?>/administrator/components/<?php echo APP_EXTENSION; ?>/thefactory/fields/images/edit.png"
                                 width="15" border="0"
                                 class="fields-edit-button" row-id="<?php echo $option->id; ?>"/>
                        </div>
                        <div class="span3">
                            <img src="<?php echo JURI::root(); ?>/administrator/components/<?php echo APP_EXTENSION; ?>/thefactory/fields/images/delete.png"
                                 border="0"
                                 class="fields-delete-button" row-id="<?php echo $option->id; ?>"/>
                        </div>
                    </div>
                    <?php $k = 1 - $k; ?>
                <?php endforeach; ?>
            </div>
            <div class="row-fluid span12">
                <a href="#" id="add_option_link" class="btn"><?php echo JText::_("FACTORY_ADD_FIELD_OPTION"); ?></a>
                <?php if ($this->field->id): ?>
                    &nbsp;&nbsp;
                    <a href="#" id="save_options_link" class="btn"><?php echo JText::_("FACTORY_SAVE_OPTIONS"); ?></a>
                <?php endif; ?>
            </div>
        </fieldset>
    <?php endif; ?>
</div>
