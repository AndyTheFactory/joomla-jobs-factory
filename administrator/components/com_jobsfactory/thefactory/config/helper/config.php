<?php




class JTheFactoryConfigHelper
{
    /**
     * getFieldGroups
     *
     * @static
     *
     * @param string $filename
     *
     * @return array
     */
    public static function getFieldGroups($filename)
    {
        $xml = simplexml_load_file($filename);
        $groups = [];
        if (isset($xml->groups) && count($xml->groups)) {
            foreach ($xml->groups as $fields) {
                $g = new stdClass();
                $g->name = (string)$fields->attributes()->name;
                $g->title = (string)$fields->attributes()->label;
                $groups[] = $g;
            }
        }

        return $groups;
    }

    /**
     * getFieldsets
     *
     * @static
     *
     * @param string $filename
     * @param string $group groupname
     *
     * @return array
     */
    public static function getFieldsets($filename, $group)
    {
        $xml = simplexml_load_file($filename);
        $elements = $xml->xpath('//groups[@name="' . (string)$group . '"]');
        $sets = [];
        foreach ($elements as $element) {
            if ($tmp = $element->xpath('descendant::fieldset[@name] | descendant::field[@fieldset]/@fieldset')) {
                $sets = array_merge($sets, (array)$tmp);
            }
        }

        return $sets;
    }
}


