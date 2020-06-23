<?php



require_once(dirname(__FILE__) . DS . "gallery.php");

class gl_slider extends TheFactoryGalleryObject
{
    function getGallery()
    {
        $img = "";
        if (count($this->imagelist) > 1) {
            $this->writeJS();
            $nr = count($this->imagelist);
            $doc = JFactory::getDocument();//$thumb_width
            $img = '<div id="picture-slider" style="width: ' . $this->thumb_width . 'px; height: ' . $this->thumb_height . 'px;"></div>';
            $script = "window.addEvent('domready', function() {
                    if($('picture-slider'))
                        var ps = new PictureSlider($('picture-slider'), [
                ";
            for ($i = 0; $i < $nr; $i++) {
                $script .= "{src:'$this->imageUrl/resize_{$this->imagelist[$i]}'}" . (($i < $nr - 1) ? ',' : '') . "\n";
            }

            $script .= "]);\n});";

            $doc->addScriptDeclaration($script);
        }
        elseif (count($this->imagelist) == 1) {
            JHTML::_('behavior.modal');

            $img = '<a href="' . $this->imageUrl . '/' . $this->imagelist[0] . '" class="modal">
                                                <img src="' . $this->imageUrl . '/resize_' . $this->imagelist[0] . '" border=0 />
                                            </a>';
        }
        else {
            $img = '<img src="' . $this->imageUrl . '/no_image.png" border="0" />';
        }

        return $img;
    }

    function writeJS()
    {
        $jsUrl = JURI::root() . 'components/com_jobsfactory/gallery/js';
        $doc = JFactory::getDocument();
        $doc->addScript($jsUrl . "/picture-slider.js");
        $doc->addStyleSheet($jsUrl . "/picture-slider.css");
    }

}

?>
