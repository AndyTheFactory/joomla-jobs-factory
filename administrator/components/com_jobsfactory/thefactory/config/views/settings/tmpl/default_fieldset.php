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
 * @subpackage: config
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');
JHtml::_('behavior.tooltip');

$fields = $this->form->getFieldset((string)$this->currentfieldset->attributes()->name);
?>
<?php foreach ($fields as $field): ?>
    <div class="control-group">
        <?php if (!(string)$this->currentfieldset->attributes()->hidelabel): ?>
            <div class="control-label">
                <label title="" class="hasTooltip required" for="<?php echo $field->name; ?>">
                    <?php echo $field->label; ?>
                </label>
            </div>
        <?php endif; ?>
        <div class="controls"><?php echo $field->input; ?></div>
    </div>
<?php endforeach; ?>
