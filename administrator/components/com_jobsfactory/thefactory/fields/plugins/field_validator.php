<?php




/**
 * Class FactoryFieldValidator
 */
abstract class FactoryFieldValidator
{
    /**
     * name
     *
     * @var string
     */
    public $name = '';

    /**
     * classname
     *
     * @var string
     */
    public $classname = '';

    /**
     * errormessages
     *
     * @var array
     */
    public $errormessages = [];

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

    /**
     * getParams
     *
     * @return null
     */
    public function getParams()
    {
        return NULL;
    }

}

