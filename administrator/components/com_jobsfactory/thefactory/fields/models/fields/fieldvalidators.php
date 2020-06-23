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
