<?php
	/**------------------------------------------------------------------------
	 * thefactory - The Factory Class Library - v 3.0.0
	 * ------------------------------------------------------------------------
	 *
	 * @author    thePHPfactory
	 * @copyright Copyright (C) 2011-2014 SKEPSIS Consult SRL. All Rights Reserved.
	 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
	 *            Websites: http://www.thePHPfactory.com
	 *            Technical Support: Forum - http://www.thePHPfactory.com/forum/
	 * @build     : 01/04/2012
	 * @package   : thefactory
	 * @subpackage: payments
	 *            -------------------------------------------------------------------------*/
	defined('_JEXEC') or die('Restricted access');
$doc = JFactory::getDocument();
$doc->addStyleDeclaration("
    #adminForm label{
        font-weight:bold;
    }
");
JTheFactoryAdminHelper::renderSidebar();
?>

<form name = "adminForm" id = "adminForm" action = "index.php" method = "post" class="form-inline">
	<input type = "hidden" name = "option" value = "<?php echo APP_EXTENSION; ?>" />
	<input type = "hidden" name = "task" value = "currencies.save" />

    <div id="j-main-container" class="span10">   
    	<div class = "info_header">
    		<h2><?php echo JText::_("FACTORY_ADD_CURRENCY") ?></h2>
    	</div>
    	<div class = "row-fluid control-group">
		<div class = "span2">
    			<label for="name"><?php echo JText::_("FACTORY_CURRENCY"); ?></label>
		</div>
		<div class = "span10">
    			<input name = "name" value = "" type="text"/>
		</div>
	</div>
    	<div class = "row-fluid control-group">
		<div class = "span2">
    			<label for="convert"><?php echo JText::_("FACTORY_CONVERSION_RATE"); ?></label>
    		</div>
		<div class = "span10">
    			<input name = "convert" value = ""  type="text"/>
    		</div>
		</div>
	</div>
</form>
