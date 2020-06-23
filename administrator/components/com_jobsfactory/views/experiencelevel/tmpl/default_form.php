<?php

 ?>

<?php
JHtml::_('bootstrap.tooltip');
JHtml::_('behavior.multiselect');
JHtml::_('dropdown.init');
JHtml::_('formbehavior.chosen', 'select');
?>
<?php if (!empty($this->sidebar)): ?>
    <div id="j-sidebar-container" class="span2">
        <?php echo $this->sidebar; ?>
    </div>
<?php endif; ?>

<form action="<?php echo JRoute::_('index.php?option=com_jobsfactory'); ?>" method="post" name="adminForm"
      id="adminForm">
    <input type="hidden" name="option" value="<?php echo APP_EXTENSION; ?>"/>
    <input type="hidden" name="task" value="experiencelevel.saveexperiencelevel"/>
    <input type="hidden" name="id" value="<?php echo $this->row->id; ?>"/>

    <table class="adminForm" align="left">
        <tr valign="top">
            <td width="10%"><?php echo JText::_('COM_JOBS_NAME'); ?>:&nbsp;</td>
            <td>
                <input type="text" name="levelname" value="<?php echo $this->row->levelname; ?>"/>
            </td>
        </tr>
        <tr valign="top">
            <td width="10%"><?php echo JText::_('COM_JOBS_ENABLED'); ?>:&nbsp;</td>
            <td><?php echo $this->lists['published']; ?></td>
        </tr>
    </table>
</form>
