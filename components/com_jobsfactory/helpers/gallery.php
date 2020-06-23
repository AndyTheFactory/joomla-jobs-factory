<?php




class JobsHelperGallery
{

    static function getGalleryPlugin()
    {
        static $gallery;
        if (isset($gallery) && is_object($gallery))
            return $gallery;

        $cfg = JTheFactoryHelper::getConfig();
        $gallery_name = "gl_" . $cfg->gallery;
        require_once(JPATH_COMPONENT_SITE . DS . "gallery" . DS . "$gallery_name.php");

        $gallery = new $gallery_name(JOB_PICTURES,
            $cfg->medium_width,
            $cfg->medium_height,
            $cfg->thumb_width,
            $cfg->thumb_height
        );

        return $gallery;
    }

}

