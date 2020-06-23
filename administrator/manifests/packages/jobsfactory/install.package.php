<?php



class pkg_jobsfactoryInstallerScript
{

    function postflight($route, $adapter)
    {
        $session = JFactory::getSession();

        echo $session->get('com_jobsfactory_install_msg');
        $session->set('com_jobsfactory_install_msg', null);
    }
}
