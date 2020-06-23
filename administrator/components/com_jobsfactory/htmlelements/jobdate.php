<?php




abstract class JHTMLJobDate
{
    static function calendar($isodate, $name, $attr = [], $idname)
    {
        $cfg = JTheFactoryHelper::getConfig();
        JHtml::_('behavior.calendar');
        if ($name == 'start_date') {
            $result = JHtml::_('calendar', $isodate, $name, $name, JobsHelperDateTime::dateFormatConversion($cfg->date_format . ' H:i:s'), $attr);
        }
        else
            $result = JHtml::_('calendar', $isodate, $name, $name, JobsHelperDateTime::dateFormatConversion($cfg->date_format), $attr);
        //$result = JHTML::_('calendar', $isodate, $name, $idname, JobsHelperDateTime::dateFormatConversion($cfg->date_format), array('class' => 'inputbox validate-date', 'size' => '25', 'maxlength' => '19'));

        if ($isodate) { //ISODATES and JHtml::_('calendar') doesn't take kindly all formats       
            if ($name == 'start_date') {
                $result = str_replace(' value="' . htmlspecialchars($isodate, ENT_COMPAT, 'UTF-8') . '"',
                    ' value="' . htmlspecialchars(JHtml::date($isodate, $cfg->date_format . ' H:i:s', false), ENT_COMPAT, 'UTF-8') . '"',
                    $result
                );
            }
            else {
                $result = str_replace(' value="' . htmlspecialchars($isodate, ENT_COMPAT, 'UTF-8') . '"',
                    ' value="' . htmlspecialchars(JHtml::date($isodate, $cfg->date_format, false), ENT_COMPAT, 'UTF-8') . '"',
                    $result
                );
            }
        }

        return $result;
    }

}
