<?php




/**
 * Class JTheFactoryMailmanTable
 */
class JTheFactoryMailmanTable extends JTable
{
    /**
     * id
     *
     * @var
     */
    public $id;

    /**
     * mail_type
     *
     * @var
     */
    public $mail_type;

    /**
     * content
     *
     * @var
     */
    public $content;

    /**
     * subject
     *
     * @var
     */
    public $subject;

    /**
     * enabled
     *
     * @var
     */
    public $enabled;

    /**
     * @param JDatabaseDriver $db
     */
    public function __construct($db)
    {
        parent::__construct('#__' . APP_PREFIX . '_mails', 'mail_type', $db);
    }

    /**
     * store
     *
     * @param bool $updateNulls
     *
     * @return bool
     */
    public function store($updateNulls = FALSE)
    {
        $k = $this->getKeyName();
        $db = $this->getDbo();
        if ($this->$k) {
            $ret = $db->updateObject($this->getTableName(), $this, $k, $updateNulls);
        }
        else {
            $ret = $db->insertObject($this->getTableName(), $this, $k);
        }

        if (!$ret) {
            $this->setError(strtolower(get_class($this)) . "::store failed <br />" . $db->getErrorMsg());

            return FALSE;
        }
        else {
            return TRUE;
        }
    }

} // End Class
