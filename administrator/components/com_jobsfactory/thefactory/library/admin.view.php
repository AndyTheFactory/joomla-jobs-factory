<?php


jimport('joomla.application.component.view');

/**
 * JTheFactoryView - ancestor for framework Views
 *
 *      View class to use in framework module views
 *
 */
class JTheFactoryView extends JViewLegacy
{
    /**
     * @param array $config
     */
    public function __construct($config = [])
    {
        $MyApp = JTheFactoryApplication::getInstance();
        $this->set('assets_url', $MyApp->assets_url);

        parent::__construct($config);
    }
}
