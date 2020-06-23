<?php




class JTheFactoryDatabase
{
    /**
     * @return JTheFactoryDatabaseQuery
     */
    public static function getQuery()
    {
        JLoader::register('JTheFactoryDatabaseQuery', dirname(__FILE__) . '/helper/query.php');

        return new JTheFactoryDatabaseQuery;
    }
}
