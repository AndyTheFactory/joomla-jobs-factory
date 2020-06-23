<?php




class JTheFactoryEventsHelper
{
    /**
     * registerEvents
     *    registers all Classes in the inputFolder. Classes in the folder must inherit JTheFactoryEvents
     *    name convention JTheFactoryEvent[name] must be in file [name].php
     *
     * @static
     *
     * @param string $eventfiles_path folder containing classes
     */
    public static function registerEvents($eventfiles_path)
    {
        jimport("joomla.filesystem.folder");
        jimport("joomla.filesystem.file");

        $files = JFolder::files($eventfiles_path, '\.php$');
        if (count($files)) foreach ($files as $file) {
            $classname = 'JTheFactoryEvent' . ucfirst(substr($file, 0, strlen($file) - 4));
            require_once "{$eventfiles_path}/{$file}";
            if (class_exists($classname)) new $classname;
        }
    }

    /**
     * triggerEvent
     *
     * @static
     *
     * @param string $event eventName (ex: onBeforeExecuteTask)
     * @param array $args parameters array for Event.
     *
     * @return array
     */
    public static function triggerEvent($event, $args = NULL)
    {
        $dispatcher = JTheFactoryDispatcher::getInstance();

        return $dispatcher->trigger($event, $args);
    }
}
