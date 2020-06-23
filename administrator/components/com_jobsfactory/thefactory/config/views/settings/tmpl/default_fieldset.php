<?php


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
