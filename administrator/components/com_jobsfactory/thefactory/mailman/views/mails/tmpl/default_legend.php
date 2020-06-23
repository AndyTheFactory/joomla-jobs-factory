<?php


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
