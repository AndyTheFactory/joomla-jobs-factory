<?php




JHtmlSidebar::addEntry(
    JText::_('COM_JOBS_SETTINGS'),
    'index.php?option=com_jobsfactory&task=settingsmanager',
    'settingsmanager'
);

JToolBarHelper::title(JText::_('COM_JOBS_JOBSFACTORY') . ': <small><small>[ ' . JText::_('COM_JOBS_COUNTRY_MANAGER') . ' ]</small></small>', 'categories.png');
JToolBarHelper::custom('countries.toggle', 'apply', 'apply', JText::_('COM_JOBS_ENABLEDISABLE'));

