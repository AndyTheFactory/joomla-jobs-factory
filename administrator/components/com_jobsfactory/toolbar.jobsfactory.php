<?php




if (strpos($task, '.')) {
    $c = substr($task, 0, strpos($task, '.'));
    if (in_array($c, ['themes', 'fields', 'positions', 'mailman', 'pricing', 'gateways', 'currencies', 'location', 'city', 'category', 'integration']))
        JHtmlSidebar::addEntry(
            JText::_('COM_JOBS_SETTINGS'),
            'index.php?option=' . APP_EXTENSION . '&task=settingsmanager',
            $vName == 'settingsmanager'
        );
    if (in_array($c, ['orders', 'payments', 'balances']))
        JHtmlSidebar::addEntry(
            JText::_('COM_JOBS_PAYMENTS'),
            'index.php?option=' . APP_EXTENSION . '&task=payments.listing',
            $vName == 'payments.listing'
        );

    return;
}

