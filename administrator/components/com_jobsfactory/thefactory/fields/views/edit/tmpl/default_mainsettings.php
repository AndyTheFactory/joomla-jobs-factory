<?php


?>
<style>
    label[for=help] {
        max-width: 150px;
    }
</style>
<div class='row-fluid'>
    <div class="span12">
        <fieldset class="adminform form-horizontal">
            <legend>
                <?php echo JText::_('FACTORY_MAIN_SETTINGS'); ?>
                <small><span id="field_info_compulsory">
        		<?php
                if ($this->field->compulsory) echo JText::_('FACTORY_COMPULSORY_FIELD');
                else
                    echo JText::_('FACTORY_OPTIONAL_FIELD');
                ?>
                </span></small>
            </legend>
            <?php echo $this->form->renderFieldset('main'); ?>
        </fieldset>
    </div>
</div>
