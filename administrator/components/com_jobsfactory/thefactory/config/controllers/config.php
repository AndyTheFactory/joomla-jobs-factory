<?php




/**
 * Class JTheFactoryConfigController
 */
class JTheFactoryConfigController extends JTheFactoryController
{
    /**
     * name
     *
     * @var string
     */
    var $name = 'Config';

    /**
     * _name
     *
     * @var string
     */
    var $_name = 'Config';

    /**
     * formxml
     *
     * @var null|string
     */
    var $formxml = NULL;

    /**
     *
     */
    public function __construct()
    {
        $MyApp = JTheFactoryApplication::getInstance();
        $this->formxml = JPATH_ROOT . "/administrator/components/" . APP_EXTENSION . "/" . $MyApp->getIniValue('configxml');

        parent::__construct();
    }

    /**
     * display
     *
     * @param bool $cachable
     * @param array $urlparams
     */
    public function display($cachable = FALSE, $urlparams = [])
    {
        jimport('joomla.form.form');
        $form = JForm::getInstance('thefactory_component_config', $this->formxml);
        $cfg = JTheFactoryHelper::getConfig();
        $data = Joomla\Utilities\ArrayHelper::fromObject($cfg);
        $form->bind($data);
        $groups = JTheFactoryConfigHelper::getFieldGroups($this->formxml);
        JTheFactoryEventsHelper::triggerEvent('onDisplaySettings', [$form, $groups, $data]);

        $view = $this->getView('settings');
        $view->groups = $groups;
        $view->form = $form;
        $view->formxml = $this->formxml;

        $view->display();
    }

    /**
     * SaveSettings
     *
     */
    public function SaveSettings()
    {
        JTheFactoryEventsHelper::triggerEvent('onBeforeSaveSettings');

        $model = JModelLegacy::getInstance('Config', 'JTheFactoryModel', ['formxml' => $this->formxml]);

        $data = $model->getDataFromRequest();
        if ($model->save($data)) JFactory::getApplication()->enqueueMessage(JText::_("FACTORY_SETTINGS_SAVED"));
        else JFactory::getApplication()->enqueueMessage(JText::_("FACTORY_ERROR_SAVE_SETTINGS"), 'error');

        JTheFactoryEventsHelper::triggerEvent('onAfterSaveSettings');

        $this->setRedirect("index.php?option=" . APP_EXTENSION . "&task=config.display");
    }
}
