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
 * @subpackage: smarty
 *            -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');

jimport('joomla.application.component.view');

/**
 * Class JTheFactorySmartyView
 */
class JTheFactorySmartyView extends JViewLegacy
{
    /**
     * smarty
     *
     * @var JTheFactorySmarty|null
     */
    var $smarty = NULL;

    /**
     *
     */
    public function __construct()
    {
        $this->smarty = new JTheFactorySmarty();
        parent::__construct();
    }

    /**
     * __set
     *
     * @param $name
     * @param $value
     */
    public function __set($name, $value)
    {
        $this->{$name} = $value;
        if ($this->smarty)
            $this->assign($name, $value);
    }

    /**
     * assign
     *
     * @return bool
     */
    public function assign()
    {
        // get the arguments; there may be 1 or 2.
        $arg0 = @func_get_arg(0);
        $arg1 = @func_get_arg(1);

        // assign by object
        if (is_object($arg0)) {
            // assign public properties
            foreach (get_object_vars($arg0) as $key => $val) {
                if (substr($key, 0, 1) != '_') {
                    $this->smarty->assign($key, $val);
                }
            }

            return TRUE;
        }

        // assign by associative array
        if (is_array($arg0)) {
            foreach ($arg0 as $key => $val) {
                if (substr($key, 0, 1) != '_') {
                    $this->smarty->assign($key, $val);
                }
            }

            return TRUE;
        }

        // assign by string name and mixed value.

        // we use array_key_exists() instead of isset() becuase isset()
        // fails if the value is set to null.
        if (is_string($arg0) && substr($arg0, 0, 1) != '_' && func_num_args() > 1) {
            $this->smarty->assign($arg0, $arg1);

            return TRUE;
        }

        // $arg0 was not object, array, or string.
        return FALSE;
    }

    /**
     * @param $scripts mixed script file or array of scripts.
     *                 method will automatically prefix the
     *                 file with JUri::root()/components/APP_EXTENSION/js
     */
    public function addScript($scripts)
    {
        $doc = JFactory::getDocument();
        if (is_array($scripts))
            foreach ($scripts as $script)
                $doc->addScript(JUri::root() . 'components/' . APP_EXTENSION . '/js/' . $script);
        else
            $doc->addScript(JUri::root() . 'components/' . APP_EXTENSION . '/js/' . $scripts);
    }

    /**
     * @param $cssfiles mixed script file or array of scripts.
     *                  method will automatically prefix the
     *                  file with JUri::root()/components/APP_EXTENSION/css
     */
    public function addStylesheet($cssfiles)
    {
        $doc = JFactory::getDocument();
        if (is_array($cssfiles))
            foreach ($cssfiles as $css)
                $doc->addStylesheet(JUri::root() . 'components/' . APP_EXTENSION . '/css/' . $css);
        else
            $doc->addStylesheet(JUri::root() . 'components/' . APP_EXTENSION . '/css/' . $cssfiles);
    }

    /**
     * display
     *
     * @param null $tmpl
     */
    public function display($tmpl = NULL)
    {
        $app = JFactory::getApplication();

        $params = $app->getParams();
        if (!$this->smarty->get_template_vars('page_title') && $params->get('show_page_title', 1)) {
            $page_title = $this->escape($params->get('page_title'));
            if ($page_title) $this->smarty->assign("page_title", $page_title);
        }

        //add alternate feed link
        if ($params->get('show_feed_link', 1) && file_exists(dirname(__FILE__) . 'view.feed.php')) {
            $document = JFactory::getDocument();
            $link = '&format=feed&limitstart=';
            $attribs = ['type' => 'application/rss+xml', 'title' => 'RSS 2.0'];
            $document->addHeadLink(JRoute::_($link . '&type=rss'), 'alternate', 'rel', $attribs);
            $attribs = ['type' => 'application/atom+xml', 'title' => 'Atom 1.0'];
            $document->addHeadLink(JRoute::_($link . '&type=atom'), 'alternate', 'rel', $attribs);
        }

        $this->smarty->display($tmpl);
    }

    /**
     * assignRef
     *
     * @param string $key
     * @param mixed $val
     *
     * @return bool
     */
    public function assignRef($key, &$val)
    {
        if (is_string($key) && substr($key, 0, 1) != '_') {
            $this->smarty->assign_by_ref($key, $val);

            return TRUE;
        }

        return FALSE;
    }

}
