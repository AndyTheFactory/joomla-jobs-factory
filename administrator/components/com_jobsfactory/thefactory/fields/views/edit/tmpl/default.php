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
JHTML::_('behavior.framework');
JHTML::_('behavior.tooltip');
// Is not used anymore because break the js fields script
//JHtml::_('formbehavior.chosen','select');

JTheFactoryFieldsHelper::addJSLanguageStrings();
$doc = JFactory::getDocument();
$script = "
lng_info_yes='" . JText::_('FACTORY_COMPULSORY_FIELD') . "'; 
lng_info_no='" . JText::_('FACTORY_OPTIONAL_FIELD') . "';
window.addEvent('domready', function () {
    CustomFields.pages=Array();
";
foreach ($this->lists->get('field_pages_categories') as $page => $value) {
    $script .= "CustomFields.pages['$page']={category:" . (int)$value . "};\n";
}
$script .= "});";
if ($script) $doc->addScriptDeclaration($script);

$doc->addStyleDeclaration("
    .form-inline label{
        font-weight:bold;
    }
");

$this->category_selection_style = "style='display:none;'";

if (isset($this->field->page)) if (!$this->lists->field_pages_categories[$this->field->page]) $this->category_selection_style = "";
?>
<form action="index.php" method="post" name="adminForm" id="adminForm" class="form-validate">
    <div class="row-fluid">
        <div class="form-inline">
            <div class="span5 offset1">
                <?php $this->display('mainsettings'); ?>
            </div>
            <div class="span5">
                <?php $this->display('parameters'); ?>
            </div>
        </div>
    </div>
    <div class="row-fluid">
        <div class="form-inline">
            <div class="span10 offset1">
                <?php
                echo JHtml::_('bootstrap.startAccordion', 'customfields-params', ['active' => 'field_behaviour']);
                echo JHtml::_('bootstrap.addSlide', 'customfields-params', JText::_('FACTORY_FIELD_BEHAVIOUR'), "field_behaviour");
                $this->display('behaviour');
                echo JHtml::_('bootstrap.endSlide');
                echo JHtml::_('bootstrap.addSlide', 'customfields-params', JText::_('FACTORY_HTML_CSS_PARAMETERS'), "css_parameters");
                $this->display('html_css');
                echo JHtml::_('bootstrap.endSlide');
                echo JHtml::_('bootstrap.addSlide', 'customfields-params', JText::_('FACTORY_CATEGORY_ASSIGNMENT'), "cat_assignment");
                $this->display('categories');
                echo JHtml::_('bootstrap.endSlide');
                echo JHtml::_('bootstrap.endAccordion');
                ?>

            </div>
        </div>
    </div>

    <input type="hidden" name="id" value="<?php echo $this->field->id; ?>"/>
    <input type="hidden" id="id_opt" name="id_opt" value=""/>
    <input type="hidden" id="fields_aply" name="fields_aply" value="0"/>
    <input type="hidden" id="fields_act" name="act" value="save"/>
    <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
    <input type="hidden" name="task" value="field_administrator"/>
</form>
