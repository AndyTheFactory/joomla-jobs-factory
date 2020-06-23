<?php




class JTheFactoryCategoryRegister
{
    static function registerModule($app = null)
    {
        if (!$app) $app = JTheFactoryApplication::getInstance();
        if ($app->getIniValue('use_category_management')) {
            JLoader::register('JTheFactoryCategoryTable', $app->app_path_admin . 'category/table.category.php');
            JHtml::addIncludePath($app->app_path_admin . 'category/html');
            JModelLegacy::addIncludePath($app->app_path_admin . 'category/models');
            JTheFactoryHelper::loadModuleLanguage('category');
        }
    }
}
