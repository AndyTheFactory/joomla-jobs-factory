<?php




jimport('joomla.application.component.view');

/**
 * Class JTheFactoryViewPaymentsCurrency
 */
class JTheFactoryViewPaymentsCurrency extends JTheFactoryView
{
    /**
     * display
     *
     * @param null $tpl
     */
    public function display($tpl = NULL)
    {
        JFactory::getDocument()->addStyleSheet($img_link = JURI::base() . "components/" . APP_EXTENSION . "/thefactory/payments/css/payments.css");
        parent::display($tpl);
    }

}


