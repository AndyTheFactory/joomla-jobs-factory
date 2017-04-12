    jQuery(document).ready( function() {
        jQuery(document).on('change', '.btn-file :file', function() {
              var input = jQuery(this),
              label = input.val().replace(/\\/g, '/').replace(/.*\//, ''),
              span = jQuery(this).parents('.input-group').find(':text');
              span.val(label);
        });
    });
