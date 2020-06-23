<?php


$fieldsets = JTheFactoryConfigHelper::getFieldsets($this->formxml, $this->currentgroup->name);
//fieldsets are XML Elements , not JFieldsets
?>
<div class="row-fluid">
    <div class="span6">
        <?php
        $i = 1;
        foreach ($fieldsets as $fieldset) {
            echo "<div class='fltlft'><fieldset class='adminform form-horizontal'>
	                <legend>" . $fieldset->attributes()->label . "</legend>";
            $this->currentfieldset = $fieldset;
            echo $this->loadTemplate("fieldset");
            echo "</fieldset></div>";
            if ($i == ceil(count($fieldsets) / 2)) echo "</div><div class='span6'>";
            $i++;
        }
        ?>
    </div>
</div>
