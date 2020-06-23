<?php




class JTheFactoryFieldsHelper
{
    /**
     * createHTMLObjectsForField
     *
     * @static
     *
     * @param $field
     *
     * @return JObject
     */
    public static function createHTMLObjectsForField($field)
    {
        $lists = new JObject();
        $cfg = CustomFieldsFactory::getConfig();
        $lists->curent_type = NULL;
        $lists->field_options = [];
        $lists->field_pages_categories = $cfg['has_category'];

        if ($field->ftype) {
            $lists->curent_type = CustomFieldsFactory::getFieldType($field->ftype);
            if ($lists->curent_type->has_options) $lists->field_options = $field->getOptions();
            $lists->curent_type_params = $lists->curent_type->get('_params');
        }

        return $lists;
    }

    /**
     * addJSLanguageStrings
     *
     * @static
     *
     */
    public static function addJSLanguageStrings()
    {
        /* @var JDocument $doc */
        $doc = JFactory::getDocument();
        $doc->addScriptDeclaration("
            var js_lang_fields=Array();
            js_lang_fields['field_must_be_saved']='" . JText::_('FACTORY_YOU_MUST_SAVE_THE_FIELD_FIRST') . "';
        ");
    }

} // End Class
