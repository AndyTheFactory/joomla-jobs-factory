<?php


// Access the file from Joomla environment


/**
 * Class JTheFactoryEventAddHelpingButton
 */
class JTheFactoryEventAddHelpingButton extends JTheFactoryEvents
{

    /**
     * onAfterExecuteTask
     *
     * @param $controller
     */
    public function onAfterExecuteTask($controller)
    {
        $app = JTheFactoryApplication::getInstance();

        $baseHelpingPath = 'http://wiki.thefactory.ro/doku.php?id=joomla30:' . 'jobsfactory' . ':';

        $task = JFactory::getApplication()->input->get('task', 'jobs');
        $helpingPage = $baseHelpingPath . $task;
        $curl = JTheFactoryHelper::remote_read_url($helpingPage);

        // In case to not exist a helping page for related task then
        // Add a helping button which open the wiki entry point for this component
        if (!(FALSE === strpos($curl, 'This topic does not exist yet'))) {
            $helpingPage = $baseHelpingPath . 'jobsfactory';
        }
        // Add helping button for current task
        JToolbarHelper::help(NULL, FALSE, $helpingPage);
    }
}
