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

abstract class JHTMLEmployervisibility
{
    static function selectlist($name = 'employer_visibility', $attributes = '', $defaultvalue = null)
    {
        $opts = [];
        $opts[] = JHTML::_('select.option', '', JText::_("COM_JOBS__SELECT_EMPLOYER_VISIBILITY"));
        $opts[] = JHTML::_('select.option', EMPLOYER_TYPE_PUBLIC, "Public");
        $opts[] = JHTML::_('select.option', EMPLOYER_TYPE_CONFIDENTIAL, "Confidential");

        return JHTML::_('select.genericlist', $opts, $name, $attributes, 'value', 'text', $defaultvalue);
    }

}
