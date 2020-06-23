<?php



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
