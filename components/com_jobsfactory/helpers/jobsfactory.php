<?php




//class JobsHelper
class JobsfactoryHelper
{
    static function LoadHelperClasses()
    {
        $helperfolder = JPATH_COMPONENT_SITE . DS . 'helpers';
        $files = JFolder::files($helperfolder, '\.php$');

        if (count($files))
            foreach ($files as $helperfile) {
                if ($helperfile == basename(__FILE__))
                    continue;
                $class_name = self::FileName2ClassName('JobsHelper', $helperfile, '');
                JLoader::register($class_name, $helperfolder . DS . $helperfile);
            }
    }

    static function FileName2ClassName($prefix, $filename, $suffix)
    {
        jimport('joomla.filesystem.file');
        $class_name = $prefix . ucfirst(strtolower(preg_replace('/\s/', '_', JFile::stripExt($filename)))) . $suffix;

        return $class_name;
    }

}
