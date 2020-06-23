<?php




/**
 * Class JTheFactoryPaymentsHtmlHelper
 */
class JTheFactoryPaymentsHtmlHelper
{
    /**
     * quickIconButton
     *
     * @param $link
     * @param $image
     * @param $text
     *
     * @return string
     */
    public static function quickIconButton($link, $image, $text)
    {
        $html = "
    	<div style=\"float:left;\">
    		<div class=\"icon\">
    			<a href=\"{$link}\">" . JTheFactoryAdminHelper::imageAdmin($image, $text) . "<span>" . JText::_($text) . "</span></a>
    		</div>
    	</div>";

        return $html;
    }
}
