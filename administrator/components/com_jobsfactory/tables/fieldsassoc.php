<?php




class TableFieldsAssoc extends JTable
{
    var $id;

    var $field;

    var $assoc_field;

    function __construct(&$db)
    {
        parent::__construct('#__jobsfactory_fields_assoc', 'field', $db);
    }

}

