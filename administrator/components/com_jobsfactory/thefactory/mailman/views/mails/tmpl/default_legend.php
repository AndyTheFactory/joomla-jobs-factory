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
 * @subpackage: mailman
 * -------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');
?>

<table cellspacing="8">
    <?php foreach ($this->shortcuts as $shortcut => $description): ?>
        <tr class="legend-item-row">
            <td><a href="#" onclick="return ClickShortcut('<?php echo $shortcut; ?>')"><span
                            class="mailman_shortcut"><?php echo $shortcut; ?></span></a></td>
            <td>&nbsp; - &nbsp;</td>
            <td style="white-space: nowrap;"><b><?php echo JText::_($description); ?></b>&nbsp;</td>
        </tr>
    <?php endforeach; ?>
</table>
