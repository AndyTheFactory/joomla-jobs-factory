<?php
/**-----------------------------------------------------------------------------
 * com_auctionfactory - Auction Factory 4.4.6
 * -----------------------------------------------------------------------------
 *
 * @author    thePHPfactory
 * @copyright Copyright (C) 2011 SKEPSIS Consult SRL. All Rights Reserved.
 * @license   - http://www.gnu.org/licenses/gpl-2.0.html GNU/GPL
 *            Websites: http://www.thePHPfactory.com
 *            Technical Support: Forum - http://www.thePHPfactory.com/forum/
 * @build     : 01/11/2013
 * @package   : Auction Factory
 * @subpackage: Gallery
 **----------------------------------------------------------------------------*/
defined('_JEXEC') or die('Restricted access');

require_once(dirname(__FILE__) . "/gallery.php");

/**
 * Class gl_lytebox
 */
class gl_vitgallery extends TheFactoryGalleryObject
{
    /**
     * getGallery
     *
     * @return string
     */
    public function getGallery()
    {
        $img = "";
        if (count($this->imagelist) > 1) {
            $this->writeJS();
            $nr = count($this->imagelist);

            $doc = JFactory::getDocument();
            $doc->addStyleDeclaration("
				.gallery__block{
					height:{$this->thumb_height}px;
				}
			");

            $doc->addScriptDeclaration("
                jQuery(document).ready(function() {
                    var gallery = jQuery('.gallery');
                    gallery.vitGallery({thumnailWidth:60,thumnailHeight:30});
                    gallery.trigger('resize');                
                });
            ");
            $img .= '<div class="gallery">';
            for ($i = 0; $i < count($this->imagelist); $i++) {
                $img .= "
						 <div class='gallery__img-block'>
						 	<a href='" . $this->imageUrl . '/' . $this->imagelist[$i] . "' class='modal'>
					            <img src='" . $this->imageUrl . '/' . $this->imagelist[$i] . "' thumb-url='" . $this->imageUrl . '/' . $this->imagelist[$i] . "'/>
					        </a>
					    </div>				
				";
            }
            $img .= '
		            <div class="gallery__controls">
		
		            </div>
		       </div>';
        }
        elseif (count($this->imagelist) == 1) {
            JHTML::_('behavior.modal');
            $img = '<a href="' . $this->imageUrl . '/' . $this->imagelist[0] . '" class="modal">
                        <img src="' . $this->imageUrl . '/middle_' . $this->imagelist[0] . '" border=0 />
                    </a>';
        }
        else {
            $img = '<div class = "no-image img-rounded hasTooltip" title="' . JText::_("COM_AUCTIONFACTORY_NO_IMAGE") . '" >' . JText::_("COM_AUCTIONFACTORY_NO_IMAGE") . '</div>';
        }

        return $img;
    }

    /**
     * writeJS
     */
    public function writeJS()
    {
        JHtml::_('jquery.framework');
        JHtml::_('behavior.modal');

        JHtml::script(JURI::root() . 'components/' . APP_EXTENSION . '/gallery/js/vit-gallery.js');
        JHtml::stylesheet(JURI::root() . 'components/' . APP_EXTENSION . '/gallery/js/vit-gallery.css');
    }

}
