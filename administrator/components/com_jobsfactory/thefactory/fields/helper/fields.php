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
