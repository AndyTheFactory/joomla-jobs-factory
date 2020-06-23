<?php
/**------------------------------------------------------------------------
 * thefactory - The Factory Class Library - v 3.0.0
 * ------------------------------------------------------------------------
 * @author    thePHPfactory
 * @copyright Copyright (C) 2011-2014 SKEPSIS Consult SRL. All Rights Reserved.
 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 * Websites: http://www.thePHPfactory.com
 * Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @build     : 01/04/2012
 * @package   : thefactory
 * @subpackage: fields
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');

class JFormFieldFieldCategories extends JFormField
{
    protected $type = 'FieldCategories';

    protected function getInput()
    {
        /** @var $model  JTheFactoryModelFields */
        $fld = $this->form->getField('categoryfilter');
        if ($this->form->field_id && $fld->value) {
            $model = JModelLegacy::getInstance('Fields', 'JTheFactoryModel');
            $assigned = $model->getAssignedCats($this->form->field_id);
        }
        else { //select all by default
            $assigned = "all";
        }

        return "<span class='btn' id='button_select_all'>" . JText::_("FACTORY_SELECT_ALL") . "</span>" .
            "<span class='btn' id='button_select_none'>" . JText::_("FACTORY_SELECT_NONE") . "</span><br/><br/>" .
            JHtml::_('factorycategory.select', 'parent[]', 'style="width:200px" multiple size=10' . (($fld->value) ? '' : ' disabled'), $assigned, TRUE);
    }
}
