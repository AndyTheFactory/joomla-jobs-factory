<?php




/**
 * Utility class for form related behaviors
 * Override for JHtmlFormbehavior defined in Joomla library
 */
class JHtmlFormbehavior
{
    /**
     * Overrider for customizing drop-down lists
     * Just useful for J2.5 compatibility
     *
     * @param string $selector
     *
     * @return null
     */
    public static function chosen($selector = 'select')
    {
        return null;
    }
}
