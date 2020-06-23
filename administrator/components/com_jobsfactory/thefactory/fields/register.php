<?php




class JTheFactoryFieldsRegister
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
        if ($app->getIniValue('use_custom_fields')) {
            JLoader::register('FactoryFieldsTbl', $app->app_path_admin . 'fields/tables/table.class.php');
            JLoader::register('CustomFieldsFactory', $app->app_path_admin . 'fields/helper/factory.class.php');
            JLoader::register('FactoryFieldTypes', $app->app_path_admin . 'fields/plugins/field_types.php');
            JLoader::register('FactoryFieldValidator', $app->app_path_admin . 'fields/plugins/field_validator.php');
            JLoader::register('JTheFactoryListModel', $app->app_path_admin . 'fields/models/listmodel.php');
            JHtml::addIncludePath($app->app_path_admin . 'fields/html');
            JTable::addIncludePath($app->app_path_admin . 'fields/tables');
            JTheFactoryHelper::loadModuleLanguage('fields');
        }
    }
}
