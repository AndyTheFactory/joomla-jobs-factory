<?php




jimport('joomla.form.formfield');

class JFormFieldDateFormat extends JFormField
{
    protected $type = 'DateFormat';

    protected function getInput()
    {
        $date_format[] = JHtml::_("select.option", 'Y-m-d', 'Y-m-d');
        $date_format[] = JHtml::_("select.option", 'm/d/Y', 'm/d/Y');
        $date_format[] = JHtml::_("select.option", 'd/m/Y', 'd/m/Y');
        $date_format[] = JHtml::_("select.option", 'd.m.Y', 'd.m.Y');
        $date_format[] = JHtml::_("select.option", 'D, F d Y', 'D, F d Y');

        $html = JHtml::_("select.genericlist", $date_format, $this->name, "", 'value', 'text', $this->value);
        $html .= "&nbsp;<span id='{$this->id}_span'>&nbsp;</span>";

        return $html;
    }
}
