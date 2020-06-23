<?php




jimport('joomla.event.dispatcher');

/**
 * Class JTheFactoryDispatcher
 */
class JTheFactoryDispatcher extends JTheFactoryDispatcherBridge
{
    /**
     * getInstance
     *
     * @return JTheFactoryDispatcher
     */
    public static function getInstance()
    {
        static $instance;

        if (!is_object($instance)) {
            $instance = new JTheFactoryDispatcher;
        }

        return $instance;
    }

}
