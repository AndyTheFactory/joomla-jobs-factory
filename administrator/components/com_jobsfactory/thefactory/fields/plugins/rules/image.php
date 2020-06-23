<?php




/**
 * Class Form Validate Rule for Images
 */
class JFormRuleImage extends JFormRule
{
    protected $type = 'Image';

    protected $imageext = ['jpg', 'jpeg', 'png', 'gif'];

    public function test(SimpleXMLElement $element, $value, $group = null, Joomla\Registry\Registry $input = null, JForm $form = null)
    {
        $required = ((string)$element['compulsory'] == 'true' || (string)$element['compulsory'] == 'required');
        $field_name = (string)$element['name'];

        $res = true;

        if (!$required) {
            return $res;
        }
        $app = JFactory::getApplication();
        $files = $app->input->files->get('jform');
        if (isset($files[$field_name]['name'])) {
            $ext = strtolower(JFile::getExt($files[$field_name]['name']));
            $res = $res && in_array($ext, $this->imageext);
        }
        $res = $res && (!empty($files[$field_name]['name']));

        return $res;
    }
}
