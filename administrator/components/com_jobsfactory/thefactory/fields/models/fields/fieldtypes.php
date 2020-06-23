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
