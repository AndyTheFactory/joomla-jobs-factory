<?php




class JTheFactoryFiltersRegister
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

        if ($app->getIniValue('use_filters')) {
            JLoader::register('JTheFactoryFilters', $app->app_path_admin . 'filters/filters.class.php');
            JLoader::register('JTheFactoryFiltersHelper', $app->app_path_admin . 'filters/filters.helper.php');

            if ($app->frontpage) {
                JTheFactoryFiltersHelper::registerFilters(JPATH_SITE . '/components/com_' . strtolower($app->getIniValue('name')) . '/filters');
            }
            else {
                JTheFactoryFiltersHelper::registerFilters(JPATH_SITE . '/administrator/components/com_' . strtolower($app->getIniValue('name')) . '/filters');
            }
        }
    }
} // End Class
