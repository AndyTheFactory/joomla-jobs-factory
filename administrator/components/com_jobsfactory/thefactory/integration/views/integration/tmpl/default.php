<?php


?>

<div id="cpanel">
    <?php
    foreach ($this->links as $k => $link) {
        JTheFactoryAdminHelper::quickiconButton($link, $k . '_integration.png', $this->lables[$k]);
    }
    ?>
</div>
