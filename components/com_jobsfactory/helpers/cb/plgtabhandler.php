<?php
/**
 * Created by PhpStorm.
 * User: SKEPSIS-DEV40
 * Date: 07-Jun-18
 * Time: 11:05
 */

defined('_JEXEC') or die();

class jobsCbTabHandler extends cbTabHandler
{

    /**
     * Constructor
     */
    public function __construct()
    {
        if (!file_exists(JPATH_SITE . '/components/com_jobsfactory/jobsfactory.php')) {
            return "<div>You must First install <a href='http://www.thePHPfactory.com/shop/joomla-components/jobs-factory.html'> Jobs Factory </a></div>";
        }

        //need the whole framework loaded so we can access the price_item classes, in order to get the correct price for current user (verified, powerseller,...)

        JTable::addIncludePath(JPATH_ADMINISTRATOR . '/components/com_jobsfactory/tables');
        JHTML::addIncludePath(JPATH_SITE . '/components/com_jobsfactory/helpers/html');

        require_once(JPATH_ROOT . '/components/com_jobsfactory/options.php');
        require_once(JPATH_ROOT . '/components/com_jobsfactory/defines.php');

        require_once(JPATH_SITE . '/components/com_jobsfactory/helpers/jobsfactory.php');
        JobsfactoryHelper::LoadHelperClasses();

        JFactory::getLanguage()->load('com_jobsfactory');

        require_once(JPATH_ADMINISTRATOR . '/components/com_jobsfactory/thefactory/application/application.class.php');
        $myApp = JTheFactoryApplication::getInstance();

        return parent::__construct();
    }

    /**
     * printDate
     *
     * @param $date
     *
     * @return bool|string
     */
    public function printDate($date)
    {
        $cfg = new JobsfactoryConfig();

        $dateformat = $cfg->date_format;
        if ($cfg->enable_hour)
            $dateformat .= " H:i";

        return date($dateformat, strtotime($date));
    }
}
