<?php




JFormHelper::loadFieldClass('list');

class JFormFieldFieldPages extends JFormFieldList
{
    protected $type = 'FieldPages';

    protected function getOptions()
    {
        $cfg = CustomFieldsFactory::getConfig();

        $options = [];
        foreach ($cfg['pages'] as $k => $v) $options[] = JHTML::_('select.option', $k, $v);

        reset($options);

        return $options;
    }
}
