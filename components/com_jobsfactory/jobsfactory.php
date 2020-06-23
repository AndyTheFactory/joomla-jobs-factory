<?php




jimport('joomla.application.component.controller');
require_once('defines.php');

//Load Framework
require_once(JPATH_COMPONENT_ADMINISTRATOR . DS . 'thefactory' . DS . 'application' . DS . 'application.class.php');
$MyApp = JTheFactoryApplication::getInstance(null, true);
$MyApp->Initialize();

require_once(JPATH_COMPONENT_SITE . DS . 'options.php');
//Load Classes
require_once JPATH_COMPONENT_SITE . DS . 'classes' . DS . 'jobs_smarty.php';
require_once JPATH_COMPONENT_SITE . DS . 'classes' . DS . 'jobs_smartyview.php';
require_once JPATH_COMPONENT_SITE . DS . 'classes' . DS . 'jobs_model.php';

// Load optional rtl Bootstrap css and Bootstrap bugfixes
JHtmlBootstrap::loadCss(true, JFactory::getDocument()->direction);
if (!JFolder::exists(JOB_TEMPLATE_CACHE)) JFolder::create(JOB_TEMPLATE_CACHE);

$MyApp->dispatch();
