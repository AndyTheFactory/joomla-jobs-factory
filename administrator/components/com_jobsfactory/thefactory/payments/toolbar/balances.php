<?php




class JTheFactoryBalancesToolbar
{
    /**
     * display
     *
     * @static
     *
     * @param $task
     */
    public static function display($task)
    {
        $appname = JTheFactoryApplication::getInstance()->getApplicationName();
        JToolBarHelper::title(JText::_('FACTORY_USER_BALANCES') . ' - ' . $appname, 'thefactory-balances');
        switch ($task) {
            default:
            case 'listing':
                JToolBarHelper::custom('payments.newpayment', 'new', 'new', JText::_('FACTORY_ADD_FUNDS'), FALSE);
                break;
            case 'withdrawForm':
                JToolBarHelper::title(JText::_('FACTORY_USER_BALANCES') . ': <span style=" color: #146295;font-size:12px;">[' . JText::_('FACTORY_PAY_REQUESTED_WITHDRAW_AMOUNT') . ']</span>');
                break;
        }
    }
}
