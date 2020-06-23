<?php



class JTheFactoryExperiencelevelHelper
{
    function addJSLanguageStrings()
    {
        /* @var JDocument $doc */
        $doc = JFactory::getDocument();
        $doc->addScriptDeclaration(
            "
            var js_lang_fields=Array();
            js_lang_fields['field_must_be_saved']='" . JText::_('You must save the field first!') . "';
        "
        );
    }
}
