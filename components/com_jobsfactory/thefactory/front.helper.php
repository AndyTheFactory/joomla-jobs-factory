<?php
/**------------------------------------------------------------------------
 * thefactory - The Factory Class Library - v 3.0.0
 * ------------------------------------------------------------------------
 *
 * @author    thePHPfactory
 * @copyright Copyright (C) 2011-2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 *            Websites: http://www.thePHPfactory.com
 *            Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @build     : 01/04/2012
 * @package   : thefactory
 * @subpackage:
 *            -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

if (class_exists('JTheFactoryHelper')) return;

/**
 * Class JTheFactoryHelper
 */
class JTheFactoryHelper extends JObject
{
    /**
     * getConfig
     *
     * @static
     * @return mixed
     */
    public static function getConfig()
    {
        static $config;

        if ($config) return $config;

        $MyApp = JTheFactoryApplication::getInstance();
        $configfile = $MyApp->getIniValue('option_file');
        $classname = ucfirst(APP_PREFIX) . "Config";
        require_once(JPATH_SITE . '/components/' . APP_EXTENSION . '/' . $configfile);

        $config = new $classname();

        return $config;
    }

    /**
     * str_clean
     *
     * @static
     *
     * @param $string
     *
     * @return mixed|string
     */
    public static function str_clean(&$string)
    {
        $string = strtolower($string);

        $customToReplace = [];
        $customReplacements = [];
        $string = str_replace($customToReplace, $customReplacements, $string);

        $aToReplace = [" ", "/", "&", "�", "�", "�", "!", "$", "%", "@", "?", "#", "(", ")", "+", "*", ":", ";", "'", "\""];
        $aReplacements = ["-", "-", "and", ""];
        $string = str_replace($aToReplace, $aReplacements, $string);

        $string = preg_replace('/[^\x{032}-\x{07F}]/', '-', $string);

        return $string;
    }

    /**
     * modelIncludePath
     *
     * @static
     *
     * @param $framework_module
     */
    public static function modelIncludePath($framework_module)
    {
        $MyApp = JTheFactoryApplication::getInstance();
        JModelLegacy::addIncludePath($MyApp->app_path_admin . strtolower($framework_module) . '/models');
    }

    /**
     * tableIncludePath
     *
     * @static
     *
     * @param $framework_module
     */
    public static function tableIncludePath($framework_module)
    {
        $MyApp = JTheFactoryApplication::getInstance();
        JTable::addIncludePath($MyApp->app_path_admin . strtolower($framework_module) . '/tables');
    }

    /**
     * loadController
     *
     * @static
     *
     * @param $task
     *
     * @return bool
     */
    public static function loadController($task)
    {
        //atentie la Integration sunt mai multe controllere
        if (strpos($task, '.') !== FALSE) //task=controller.task?
        {
            $task = explode('.', $task);
            $module = $task[0];
            $controllerName = 'JTheFactory' . ucfirst($module) . 'Controller';

            if (class_exists($controllerName)) {
                $controller = new $controllerName;

                return $controller;
            }

            $MyApp = JTheFactoryApplication::getInstance();
            if ($MyApp->frontpage) {
                $controllerfile = $MyApp->app_path_front . strtolower($module) . '/controllers/' . strtolower($module) . '.php';
            }
            else {
                $controllerfile = $MyApp->app_path_admin . strtolower($module) . '/controllers/' . strtolower($module) . '.php';
            }

            if (file_exists($controllerfile)) {
                require_once($controllerfile);
                if (class_exists($controllerName)) {
                    $controller = new $controllerName;

                    return $controller;
                }
            }
        }

        return FALSE;
    }

    /**
     * Reads a Remote HTTP file using Curl or fopen
     * Retruns a string containg the URL content
     * or false if an error occured
     *
     * @static
     *
     * @param string $uri the url that needs to be read
     * @param int $timeout timeout for the connect operation
     *
     * @return mixed returns the string read or false if failed
     */
    public static function remote_read_url($uri, $timeout = 30)
    {
        if (function_exists('curl_init')) {
            $handle = curl_init();

            curl_setopt($handle, CURLOPT_URL, $uri);
            curl_setopt($handle, CURLOPT_MAXREDIRS, 5);
            curl_setopt($handle, CURLOPT_AUTOREFERER, 1);
            @curl_setopt($handle, CURLOPT_FOLLOWLOCATION, 1); //not in safe mode
            curl_setopt($handle, CURLOPT_CONNECTTIMEOUT, 10);
            curl_setopt($handle, CURLOPT_RETURNTRANSFER, 1);
            curl_setopt($handle, CURLOPT_TIMEOUT, $timeout);

            $buffer = @curl_exec($handle);

            curl_close($handle);

            return $buffer;
        }
        else if (ini_get('allow_url_fopen')) {
            $fp = @fopen($uri, 'r');
            if (!$fp) return FALSE;
            stream_set_timeout($fp, $timeout);
            $linea = '';
            while ($remote_read = fread($fp, 4096)) $linea .= $remote_read;
            $info = stream_get_meta_data($fp);
            fclose($fp);
            if ($info['timed_out']) return FALSE;

            return $linea;
        }
        else {
            return FALSE;
        }
    }

    /**
     * loadModuleLanguage
     *
     * @param $modulename
     */
    public static function loadModuleLanguage($modulename)
    {
        $lang = JFactory::getLanguage();
        $lang->load('thefactory.' . strtolower($modulename), JPATH_ADMINISTRATOR . '/components/' . APP_EXTENSION . '/thefactory');
    }

    /**
     * getRequestArray
     *
     * @param string $hash
     * @param string $filter
     *
     * @return array
     */
    public static function getRequestArray($hash = 'request', $filter = 'string')
    {
        if ($hash == 'post') {
            $input = JFactory::getApplication()->input->post;
            $arr =& $_POST;
        }
        elseif ($hash == 'get') {
            $input = JFactory::getApplication()->input->get;
            $arr =& $_GET;
        }
        else {
            $input = JFactory::getApplication()->input->request;
            $arr =& $_REQUEST;
        }
        $results = [];
        $f = new  JFilterInput([], [], 1, 1);

        foreach ($arr as $k => $v) {
            if (is_array($v)) {
                $results[$k] = $input->getArray($v, $arr[$k]);
            }
            elseif (!is_object($v)) {
                $results[$k] = $f->clean($v, $filter);
            }
        }

        return $results;
    }

} // End Class
