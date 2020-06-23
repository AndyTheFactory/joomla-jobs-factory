<?php




/**
 * Class JTheFactoryViewPaymentsBalance
 */
class JTheFactoryViewPaymentsBalance extends JTheFactoryView
{
    /**
     * display
     *
     * @param null $tpl
     */
    public function display($tpl = NULL)
    {
        JFactory::getDocument()->addStyleSheet($img_link = JURI::base() . "components/" . APP_EXTENSION . "/thefactory/payments/css/payments.css");
        self::addTemplatePath(realpath(dirname(__FILE__) . '/../header/tmpl'));
        parent::display('header');
        parent::display($tpl);
    }

}
