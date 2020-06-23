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

defined('_JEXEC') or die('Restricted access');

jimport('joomla.form.formfield');

class JFormFieldInfoGDVersion extends JFormField
{
    protected $type = 'InfoGDVersion';

    protected function getLabel()
    {
        if ($this->label) return $this->label;
        else return JText::_("COM_JOBS_GD_VERSION");
    }

    protected function getInput()
    {
        $gd = [];
        ob_start();
        @phpinfo(INFO_MODULES);
        $output = ob_get_contents();
        ob_end_clean();

        if (preg_match("/GD Version[ \t]*(<[^>]+>[ \t]*)+([^<>]+)/s", $output, $matches)) {
            return $matches[2];
        }
        else
            return JText::_("COM_JOBS_GD_NOT_AVAILABLE");
    }
}
