<?php
/**------------------------------------------------------------------------
 * thefactory - The Factory Class Library - v 3.0.0
 * ------------------------------------------------------------------------
 *
 * @author    thePHPfactory
 * @copyright Copyright (C) 2011-2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 *            Websites: http://www.thePHPfactory.com
 *            Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @build     : 01/04/2012
 * @package   : thefactory
 * @subpackage: custom_fields
 *            -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

/**
 * Class FieldValidator_numeric
 */
class FieldValidator_numeric extends FactoryFieldValidator
{
    /**
     * name
     *
     * @var string
     */
    var $name = 'Numeric Validator';

    /**
     * classname
     *
     * @var string
     */
    var $classname = 'numeric';

    /**
     * errormessages
     *
     * @var array
     */
    var $errormessages = [];

    /**
     * validateValue
     *
     * @param      $value
     * @param null $params
     *
     * @return bool
     */
    public function validateValue($value, $params = NULL)
    {
        $this->errormessages = [];
        $result = is_numeric($value);
        if (!$result) {
            $this->errormessages[] = JText::_("FACTORY_NUMERIC_FIELD_IS_NOT_VALID");

            return FALSE;
        }

        return TRUE;
    }

    /**
     * validateJS
     *
     * @return string
     */
    public function validateJS()
    {
        return '';
    }

}
