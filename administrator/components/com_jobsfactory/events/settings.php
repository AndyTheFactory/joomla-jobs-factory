<?php




class JTheFactoryEventSettings extends JTheFactoryEvents
{
    function onDisplaySettings($form, $groups, $data)
    {
        JHtml::_('behavior.framework');
        $doc = JFactory::getDocument();
        $doc->addScript(JURI::base() . 'components/' . APP_EXTENSION . '/js/jobsfactory_settings.js');
    }

    function onBeforeSaveSettings()
    {
    }

    function onAfterSaveSettings()
    {
    }
}

