function submitbutton(action) {
    if (typeof tinyMCE != 'undefined') tinyMCE.execCommand('mceFocus', false, 'mailbody');
    frm = document.adminForm;
    Joomla.submitbutton(action);

}

function toggleMail(chk) {

    if (jQuery(chk).prop('checked')) {
        jQuery('#mailbody').show();
        jQuery('#mailsubject input').prop('disabled', false);
    }
    else {
        jQuery('#mailbody').hide();
        jQuery('#mailsubject input').prop('disabled', true);
    }
}

function ClickShortcut(shortcut) {
    if (typeof tinyMCE == 'undefined') return;
    if (shortcut.indexOf('LINK%') > 0)
        shortcut = '<a href="' + shortcut + '">' + shortcut + '</a>';
    tinyMCE.execCommand("mceInsertContent", false, shortcut);
    return false;
}
