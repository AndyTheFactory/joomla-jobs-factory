<?php
/**------------------------------------------------------------------------
 * com_jobsfactory - Jobs Factory 1.6.5
 * ------------------------------------------------------------------------
 * @author thePHPfactory
 * @copyright Copyright (C) 2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 * Websites: http://www.thePHPfactory.com
 * Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @package: Jobs
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access'); ?>

<h1>Setting up CRON for Jobs Factory</h1>

<form action="index.php?option=<?php echo APP_EXTENSION; ?>" name="adminForm" id="adminForm" method="post">
    <input type="hidden" name="task" value="">

    <h3>Why do you need a Cron Job?</h3>
    <p style="font-size: 110%;">
        Cron jobs are tasks that are run at specific time from your hosting provider. These tasks ensure that specific
        job task run at specific times. This way you make sure that for instance
        your users get the notifications about upcoming expiring jobs or information regarding their watchlists.
    </p>

    <h3>Where do i set up my Cron Jobs?</h3>

    <p style="font-size: 110%;">
        This depends on your hosting. Please <a href="http://wiki.thephpfactory.com/doku.php?id=cronjob"> check our
            documentation page for some examples</a>
    </p>

    <h3>What tasks do i set up in my Cron Jobs?</h3>
    <p style="font-size: 110%;">
        There are two tasks that must run - a common task that may run every 5-15 minutes, and a daily task that runs
        once a day.<br/>
        The common task closes current expiring jobs and notifies candidates/employers. <br/>
        The daily task takes care of cleanups, updates the exchange rate for currencies and notifies users of upcoming
        jobs (in the next 24 hours) <br/>
        Our recommendation is to set up the common at a 5 minutes pace and the daily at midnight.<br/>
        The links you must set up to be accessed in cron are:
    <ul style="font-size: 130%;">
        <li>Common task:<strong><?php echo JUri::root(); ?>index.php?option=<?php echo APP_EXTENSION; ?>
                &controller=crontask&pass=<?php echo $this->cfg->cron_password; ?></strong></li>
        <li>Daily task: <strong><?php echo JUri::root(); ?>index.php?option=<?php echo APP_EXTENSION; ?>
                &controller=crontask&daily=1&pass=<?php echo $this->cfg->cron_password; ?></strong></li>
    </ul>
    You can set up / change the password for the Cron jobs in <a
            href="index.php?option=<?php echo APP_EXTENSION; ?>&task=config.display">General Settings , first tab -
        Global settings area</a>.
    </p>
    <h2>The last time a Cron Job run on Jobs Factory:
        <?php echo ($this->cronlog) ? (JHtml::date($this->cronlog->logtime, $this->cfg->date_format . ' ' . $this->cfg->date_time_format)) : (JText::_("COM_JOBS_NEVER")); ?>
    </h2>
    <h3>More info and resources</h3>
    <ul>
        <li><a href="http://wiki.thephpfactory.com/doku.php?id=reverse:reverse_cron">ThePHPFactory Documentation</a>
        </li>
        <li><a href="http://www.siteground.com/tutorials/cpanel/cron_jobs.htm">Cron jobs in CPANEL Hostings</a></li>
        <li><a href="http://help.godaddy.com/article/3547">Cron Jobs in Godaddy Hostings</a></li>
        <li><a href="http://wiki.dreamhost.com/Cron_Jobs">Cron jobs in Dreamhost panel</a></li>
    </ul>
</form>
