<?php




/**
 * Class JTheFactoryIntegrationRegister
 */
class JTheFactoryIntegrationRegister
{
    /**
     * registerModule
     *
     * @param null $app
     */
    static function registerModule($app = NULL)
    {
        if (!$app) $app = JTheFactoryApplication::getInstance();
        if ($app->getIniValue('use_integration')) {
            JLoader::register('JTheFactoryIntegration', $app->app_path_admin . 'integration/integration.php');
            JTheFactoryHelper::loadModuleLanguage('integration');
        }
    }
}
