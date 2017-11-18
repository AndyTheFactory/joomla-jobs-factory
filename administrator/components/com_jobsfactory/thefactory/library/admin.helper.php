<?php
	/**------------------------------------------------------------------------
	 * thefactory - The Factory Class Library - v 3.0.0
	 * ------------------------------------------------------------------------
	 *
	 * @author    thePHPfactory
	 * @copyright Copyright (C) 2011-2014 SKEPSIS Consult SRL. All Rights Reserved.
	 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
	 *            Websites: http://www.thePHPfactory.com
	 *            Technical Support: Forum - http://www.thePHPfactory.com/forum/
	 * @build     : 01/04/2012
	 * @package   : thefactory
	 * @subpackage: library
	 *            -------------------------------------------------------------------------*/

	defined('_JEXEC') or die('Restricted access');

	/**
	 * JTheFactoryAdminHelper
	 *
	 *      Generic Helper Class
	 */
	class JTheFactoryAdminHelper extends JObject
	{

		/**
		 * quickiconButton
		 *
		 * @param        $link
		 * @param        $image
		 * @param        $text
		 * @param string $attribs
		 */
		public static function quickiconButton($link, $image, $text, $attribs = "")
		{
            $cls='';
            if (preg_match('/(class=["\']([^"\']*)["\'])/',$attribs,$matches)){
                $cls=" ".$matches[2];
                $attribs=preg_replace('/(class=["\']([^"\']*)["\'])/','',$attribs);
            }
			?>
			<div style = "float:left;">
				<div class = "icon" style = "text-align: center;">
					<a href = "<?php echo $link; ?>">
						<?php echo self::imageAdmin($image, $text, "class ='quick_icon_image_button{$cls}' ".$attribs); ?>
						<span style = "clear: both;"><?php echo $text; ?></span>
					</a>
				</div>
			</div>
		<?php
		}

		/**
		 * getConfigFile
		 *
		 * @return string
		 */
		public static function getConfigFile()
		{
			$MyApp      = JTheFactoryApplication::getInstance();
			$configfile = $MyApp->getIniValue('option_file');

			return JPATH_SITE . '/components/' . APP_EXTENSION . '/' . $configfile;
		}

		/**
		 * imageAdmin
		 *
		 * @param      $img
		 * @param null $alt
		 * @param null $attribs
		 *
		 * @return mixed
		 */
		public static function imageAdmin($img, $alt = NULL, $attribs = NULL)
		{
			$MyApp = JTheFactoryApplication::getInstance();

			return JHTML::_('image', $MyApp->assets_url . 'images/' . $img, $alt, $attribs);
		}
        
        static function loadSidebar($filename)
        {
            if (count(JHtmlSidebar::getEntries()) || !JFile::exists($filename)) 
                return; // no addition if sidebar is already set 
    
            $json=file_get_contents($filename);
            $cls=json_decode($json);
    		$task = JFactory::getApplication()->input->getCmd('task');
            
            if (isset($cls->hidefortasks) && in_array($task,$cls->hidefortasks))
                return; // do not display Sidebar for these     
            
    		$lang = JFactory::getLanguage();
    		$lang->load(APP_EXTENSION . '.sys'); //some Items are from System menu
            
            if (isset($cls->entries) && count($cls->entries)){
                //add entries
                foreach($cls->entries as $item)
        			JHtmlSidebar::addEntry(
                        JText::_($item->title),
                         $item->link?$item->link:("index.php?option=".APP_EXTENSION."&task=".$item->task),
                         (!empty($item->task) && $task==$item->task)||(isset($item->highlight)&&is_array($item->highlight)&&in_array($task,$item->highlight))
                    );
            }
            if (isset($cls->filters) && count($cls->filters)){
                //add entries
                foreach($cls->filters as $item)
        			JHtmlSidebar::addFilter(
                        JText::_($item->title),
                        $item->name,
                        $item->options
                    );
            }
        }
        static function renderSidebar($class="span2")
        {
            if(count(JHtmlSidebar::getEntries())){
                ?>
                <div id="j-sidebar-container" class="<?php echo $class;?>">
                    <?php echo JHtmlSidebar::render(); ?>
            	</div>
                <?php
            }
        }
        
        
	}
