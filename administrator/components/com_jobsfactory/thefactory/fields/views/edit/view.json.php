<?php




/**
 * Class JTheFactoryViewFieldsEdit
 */
class JTheFactoryViewFieldsEdit extends JTheFactoryView
{
    /**
     * display
     *
     * @param null $tpl
     */
    public function display($tpl = NULL)
    {
        $this->setLayout('json');
        parent::display($tpl);
    }

}
