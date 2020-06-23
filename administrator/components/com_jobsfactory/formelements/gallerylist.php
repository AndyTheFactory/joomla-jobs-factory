<?php




jimport('joomla.form.formfield');

class JFormFieldGalleryList extends JFormField
{
    protected $type = 'GalleryList';

    protected function getInput()
    {
        $galleries_plugins[] = JHtml::_('select.option', 'lytebox', 'Lytebox');
        $galleries_plugins[] = JHtml::_('select.option', 'scrollgallery', 'Scroll Gallery');
        $galleries_plugins[] = JHtml::_('select.option', 'slider', 'Picture Slider');
        $galleries_plugins[] = JHtml::_('select.option', 'vitgallery', 'Vit Gallery');

        return JHtml::_("select.genericlist", $galleries_plugins, $this->name, "class='selectlist'", 'value', 'text', $this->value);
    }
}
