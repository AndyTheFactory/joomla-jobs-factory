<?php
	/**
	 * ------------------------------------------------------------------------
	 *   thefactory - The Factory Class Library - v 3.0.0
	 * ------------------------------------------------------------------------
	 *
	 * @author    thePHPfactory
	 * @copyright Copyright (C) 2011-2014 SKEPSIS Consult SRL. All Rights Reserved.
	 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
	 *            Websites: http://www.thePHPfactory.com
	 *            Technical Support: Forum - http://www.thePHPfactory.com/forum/
	 * @build     : 01/04/2012
	 * @package   : thefactory
	 * @subpackage: library
	 * @version   : 2.5.0
	 *            -------------------------------------------------------------------------
	 */

	defined('_JEXEC') or die('Restricted access');
	jimport('joomla.application.component.view');


	/**
	 * JTheFactoryView - ancestor for framework Views
	 *
	 *      View class to use in framework module views
	 *
	 */
	class JTheFactoryView extends JViewLegacy
	{
		/**
		 * @param array $config
		 */
		public function __construct($config = array())
		{
			$MyApp = JTheFactoryApplication::getInstance();
			$this->set('assets_url', $MyApp->assets_url);

			parent::__construct($config);
		}
	}
