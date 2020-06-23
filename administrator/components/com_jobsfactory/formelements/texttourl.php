<?php


jimport('joomla.form.formfield');

/**
 * Class JFormFieldTextToUrl
 */
class JFormFieldTextToUrl extends JFormField
{
    /**
     * @var string
     */
    protected $type = 'texttourl';

    /**
     * getInput
     *
     * @return string
     */
    protected function getInput()
    {
        $name = $this->name;
        $url = $this->element['url'];
        $url_text = $this->element['url_text'];

        $html = "<input type='text' name='" . $this->name . "' value='" . $this->value . "' />";
        $html .= " <a target='_blank' href=" . $url . ">" . $url_text . "</a>";

        return $html;
    }
}
