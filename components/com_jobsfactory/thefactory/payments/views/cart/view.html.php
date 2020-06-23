<?php




jimport('joomla.application.component.view');

/**
 * Class JTheFactoryViewCart
 */
class JTheFactoryViewCartCart extends JViewLegacy
{
    /**
     * display
     *
     * @param null $tpl
     *
     * @return mixed|void
     */
    public function display($tpl = NULL)
    {
        JHtml::_('jquery.framework');
        $doc = JFactory::getDocument();
        $doc->addScript(JUri::root() . 'components/' . APP_EXTENSION . '/thefactory/payments/assets/js/cart.js');

        parent::display($tpl);
    }

}

