<?php
/**------------------------------------------------------------------------
 * com_jobsfactory - Jobs Factory 1.8.0
 * ------------------------------------------------------------------------
 * @author thePHPfactory
 * @copyright Copyright (C) 2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 * Websites: http://www.thePHPfactory.com
 * Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @package: Jobs
 * -------------------------------------------------------------------------*/

defined('_JEXEC') or die('Restricted access');
defined('DS') || define('DS', DIRECTORY_SEPARATOR);

class com_jobsfactoryInstallerScript
{
    public $installer;

    public function install($adapter)
    {
    }

    public function update($adapter)
    {
        if (!is_object($this->installer)) {
            $this->installer = new TheFactoryJobsfactoryInstaller('com_jobsfactory', $adapter);
        }

        $this->installer->AddMessage("<h1>Your upgrade from Jobs Factory v. " . $this->installer->versionprevious . " to v. " . $this->installer->version . " has finished</h1>");
        $this->installer->AddMessage($this->installer->askTemplateOverwrite());
    }

    public function uninstall($adapter)
    {
    }

    public function preflight($route, $adapter)
    {
        require_once($adapter->getParent()->getPath('source') . '/administrator/components/com_jobsfactory/thefactory/installer/installer.php');
        require_once($adapter->getParent()->getPath('source') . '/components/com_jobsfactory/installer/jobsfactory_installer.php');
        $this->installer = new TheFactoryJobsfactoryInstaller('com_jobsfactory', $adapter);

        if (!$this->installer->versionprevious) { //new install
            $this->installer->AddMenuItem("Jobs MainMenu", "Jobs", "show-jobs", "index.php?option=com_jobsfactory&task=listjobs", 1);
            $this->installer->AddMenuItem("Jobs MainMenu", "Categories", "categories", "index.php?option=com_jobsfactory&task=categories", 1);
            $this->installer->AddMenuItem("Jobs MainMenu", "Search", "search-jobs", "index.php?option=com_jobsfactory&task=show_search", 1);
            $this->installer->AddMenuItem("Jobs MainMenu", "Companies List", "all-companies-list", "index.php?option=com_jobsfactory&view=companies&task=listcompanies", 2);
            $this->installer->AddMenuItem("Jobs MainMenu", "Candidates List", "all-candidates-list", "index.php?option=com_jobsfactory&view=candidates&task=listcandidates", 2);
            $this->installer->AddMenuItem("Jobs MainMenu", "My Jobs Openings", "my-jobs", "index.php?option=com_jobsfactory&task=myjobs", 2);
            $this->installer->AddMenuItem("Jobs MainMenu", "Add New Job", "add-new-job", "index.php?option=com_jobsfactory&task=form", 2);
            $this->installer->AddMenuItem("Jobs MainMenu", "Applications", "my-applications", "index.php?option=com_jobsfactory&controller=applications&task=myapplications", 2);
            $this->installer->AddMenuItem("Jobs MainMenu", "Watchlist", "my-watchlist", "index.php?option=com_jobsfactory&controller=watchlist&task=watchlist", 2);
            $this->installer->AddMenuItem("Jobs MainMenu", "Profile", "jobsfactory-profile", "index.php?option=com_jobsfactory&task=userdetails&controller=user", 2);

            $this->installer->AddSQLFromFile('install.jobsfactory.inserts.sql');
        }

        $this->installer->AddCBPlugin('Jobs Factory - Google Map', 'Google Map', 'jobs_googlemap', 'getjobsmymap');
        $this->installer->AddCBPlugin('Jobs Factory - My Applications', 'My Applications', 'jobs_my_applications', 'getmyapplicationsTab');
        $this->installer->AddCBPlugin('Jobs Factory - My Jobs', 'My Jobs', 'jobs_my_jobs', 'getmyjobsTab');
        $this->installer->AddCBPlugin('Jobs Factory - My TaskPad', 'Jobs Taskpad', 'jobs_my_taskpad', 'myjobsTaskPad');
        $this->installer->AddCBPlugin('Jobs Factory - My Watchlist', 'My Watchlist', 'jobs_my_watchlist', 'getmyjobswatchlistTab');

        $this->installer->AddMessage("Thank you for purchasing <strong>Jobs Factory</strong>");
        $this->installer->AddMessage("Please set up your <strong>Jobs Factory</strong> in the <a href='" . JURI::root() . "/administrator/index.php?option=com_jobsfactory&task=settingsmanager'>admin panel</a></p>");
        $this->installer->AddMessage("Visit us at <a target='_blank' href='http://www.thePHPfactory.com'>thePHPfactory.com</a> to learn  about new versions and/or to give us feedback<br>");
        $this->installer->AddMessage("(c) 2006 - " . date('Y') . " thePHPfactory.com");
    }

    public function postflight($route, $adapter)
    {
        if ($this->installer->versionprevious) {
            $this->installer->upgrade();
            //$adapter->getParent()->set('redirect_url',"index.php?option=com_jobsfactory&task=postupgrade");
        }
        else {
            $this->installer->install();
            JFolder::move(JPATH_SITE . '/components/com_jobsfactory/templates-dist',
                JPATH_SITE . '/components/com_jobsfactory/templates');
            JFile::copy(
                JPATH_SITE . '/components/com_jobsfactory/options-dist.php',
                JPATH_SITE . '/components/com_jobsfactory/options.php'
            );
        }

        $this->installer->AddMessageFromFile('install.notes.txt');

        if (!JFolder::exists(JPATH_SITE . '/media/com_jobsfactory/files'))
            JFolder::create(JPATH_SITE . '/media/com_jobsfactory/files');
        if (!JFolder::exists(JPATH_SITE . '/media/com_jobsfactory/images'))
            JFolder::create(JPATH_SITE . '/media/com_jobsfactory/images');
        if (!JFolder::exists(JPATH_ROOT . '/cache/com_jobsfactory/templates'))
            JFolder::create(JPATH_ROOT . '/cache/com_jobsfactory/templates');

        $error = is_array($this->installer->errors) ? implode("<br/>", $this->installer->errors) : $this->installer->errors;
        $warning = is_array($this->installer->warnings) ? implode("<br/>", $this->installer->warnings) : $this->installer->warnings;
        $message = is_array($this->installer->message) ? implode("\r\n", $this->installer->message) : $this->installer->message;

        if ($error) JFactory::getApplication()->enqueueMessage($error, 'error');
        if ($warning) JFactory::getApplication()->enqueueMessage($warning, 'warning');
        $adapter->getParent()->set('extension_message', $message);

        $session = JFactory::getSession();
        $session->set('com_jobsfactory_install_msg', $message);
    }
}
