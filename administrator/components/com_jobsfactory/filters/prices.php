<?php


// Access the file from Joomla environment

// Include front price filter definition
// in order preventing duplicate since is used the same behaviour

if (file_exists(JPATH_SITE . '/components/' . APP_EXTENSION . '/filters/prices.php')) {
    require_once JPATH_SITE . '/components/' . APP_EXTENSION . '/filters/prices.php';
}

