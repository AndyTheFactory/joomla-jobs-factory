<?php
	/**-----------------------------------------------------------------------------
	 * com_auctionfactory - Auction Factory
	 * -----------------------------------------------------------------------------
	 *
	 * @author    thePHPfactory
	 * @copyright Copyright (C) 2011 SKEPSIS Consult SRL. All Rights Reserved.
	 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
	 *            Websites: http://www.thePHPfactory.com
	 *            Technical Support: Forum - http://www.thePHPfactory.com/forum/
	 * @package   : Auction Factory
	 * @subpackage: Installer
	 **----------------------------------------------------------------------------*/
	defined('_JEXEC') or die('Restricted access');

	/**
	 * Class pkg_auctionfactoryInstallerScript
	 */
	class pkg_auctionfactoryInstallerScript
	{

		/**
		 * postflight
		 *
		 * @param $route
		 * @param $adapter
		 */
		public function postflight($route, $adapter)
		{

			$session = JFactory::getSession();
			echo $session->get('com_auctionfactory_install_msg');
			$session->set('com_auctionfactory_install_msg', NULL);

		}
	}
