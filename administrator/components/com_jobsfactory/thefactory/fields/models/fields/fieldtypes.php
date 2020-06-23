<?php




JFormHelper::loadFieldClass('list');

class JFormFieldFieldTypes extends JFormFieldList
{
    protected $type = 'FieldTypes';

    protected function getOptions()
    {
        $field_types = CustomFieldsFactory::getFieldTypesList();

        $options = [];
        foreach ($field_types as $typename) {
            $item = CustomFieldsFactory::getFieldType($typename);
            $options[] = JHTML::_('select.option', $item->class_name, $item->type_name);
        }

        reset($options);

        return $options;
    }
}
