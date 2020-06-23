<?php




JFormHelper::loadFieldClass('list');

class JFormFieldFieldValidators extends JFormFieldList
{
    protected $type = 'FieldValidators';

    protected function getOptions()
    {
        $validators = CustomFieldsFactory::getValidatorsList();
        $options = [JHtml::_('select.option', "", JText::_("FACTORY_NONE"))];
        foreach ($validators as $validator) {
            $validatorObj = CustomFieldsFactory::getFieldValidator($validator);
            $options[] = JHtml::_('select.option', $validatorObj->classname, JText::_($validatorObj->name));
        }

        reset($options);

        return $options;
    }
}
