<?php

 ?>

<div class="bidsCloudModule">
    <?php
    if (count($tags) > 0)
        foreach ($tags as $k => $tag) {
            $link = JRoute::_("index.php?option=com_jobsfactory&task=tags&Itemid={$force_itemid}&tag=" . urldecode($tag->tagname));
            ?>
            <a href="<?php echo $link; ?>"><span
                        style="font-size: <?php echo $tag->fontsize; ?>px ;"><?php echo $tag->tagname; ?></span></a>&nbsp;
            <?php
        }
    ?>
</div>
