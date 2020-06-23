<?php




$pathSegments = explode(DIRECTORY_SEPARATOR, __DIR__);
$compName = '';
foreach ($pathSegments as $k => $dir) {
    if (preg_match('/^com_(\w+)$/', $dir)) {
        $compName = $dir;
    }
}

require_once(JPATH_ADMINISTRATOR . '/components/' . $compName . '/thefactory/' . basename(dirname(__FILE__)) . '/register.php');

