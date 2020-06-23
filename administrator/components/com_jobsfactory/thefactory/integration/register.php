<?php




class JTheFactoryIntegrationRegister
{
    /**
     * registerModule
     *
     * @static
     *
     * @param null $app
     */
    public static function registerModule($app = NULL)
    {
        if (!$app) $app = JTheFactoryApplication::getInstance();
        if ($app->getIniValue('use_integration')) {
            JLoader::register('JTheFactoryIntegration', $app->app_path_admin . 'integration/integration.php');
            JLoader::register('JTheFactoryIntegrationCBController', $app->app_path_admin . 'integration/controllers/cb.php');
            JLoader::register('JTheFactoryIntegrationLoveController', $app->app_path_admin . 'integration/controllers/love.php');
            JLoader::register('JTheFactoryIntegrationSocialController', $app->app_path_admin . 'integration/controllers/social.php');
        }
        JTheFactoryHelper::loadModuleLanguage('integration');
    }
}
