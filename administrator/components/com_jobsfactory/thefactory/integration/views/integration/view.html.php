<?php




/**
 * Class JTheFactoryViewIntegration
 */
class JTheFactoryViewIntegration extends JTheFactoryView
{
    /**
     * display
     *
     * @param null $tpl
     */
    public function display($tpl = NULL)
    {
        $links['cb'] = 'index.php?option=' . APP_EXTENSION . '&task=integrationcb.display';
        $links['lovefactory'] = 'index.php?option=' . APP_EXTENSION . '&task=integrationlovefactory.display';

        $lables['cb'] = 'Community Builder Integration';
        $lables['lovefactory'] = 'Love Factory Integration';

        $this->lables = $lables;
        $this->links = $links;

        parent::display($tpl);
    }

}
