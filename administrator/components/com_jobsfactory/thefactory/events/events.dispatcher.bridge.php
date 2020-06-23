<?php




jimport('joomla.event.dispatcher');

/**
 * Class JTheFactoryDispatcherBridge
 *
 * This class role is to load
 * the correct Joomla Dispatcher
 * depending by Joomla version either 2.5 or 3.x
 */
class JTheFactoryDispatcherBridge
{
    /**
     * dispatcher
     *
     * @var
     */
    protected $dispatcher;

    /**
     *
     */
    public function __construct()
    {
        $this->setDispatcher();
    }

    /**
     * setDispatcher
     *
     * @return JEventDispatcher
     */
    public function setDispatcher()
    {
        $this->dispatcher = JEventDispatcher::getInstance();
    }

    /**
     * __call magic method
     *
     * @param string $name
     * @param array $arguments
     *
     * @return mixed
     * @throws Exception
     * @access public
     */
    public function __call($name, array $arguments)
    {
        if (method_exists($this->dispatcher, $name)) {
            return call_user_func_array([$this->dispatcher, $name], $arguments);
        }

        throw new Exception('No such method to load: ' . $name);
    }

}
