<?php




jimport('joomla.event.event');

/**
 * Class JTheFactoryEvents
 */
class JTheFactoryEvents extends JEvent
{
    /**
     *
     */
    public function __construct()
    {
        $dispatcher = JTheFactoryDispatcher::getInstance();
        parent::__construct($dispatcher);
    }
}
