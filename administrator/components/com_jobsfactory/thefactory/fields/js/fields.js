jQuery.ajaxSetup({ 'global': true });
jQuery(document).ready(function () {

    jQuery('#categoryfilter').click(CustomFields.toggleCategory);
    jQuery('#db_name').change(function () {
        val = this.value;
        val = val.replace(/\s+/g, '_');
        val = val.replace(/[^a-zA-Z0-9_\-]+/g, '');
        val = val.toLowerCase();
        this.value = val;
    }).blur(function () {
        this.fireEvent('change')
    });
    jQuery('#page').change(function () {
        CustomFields.pageChanged(this.value);
    });
    jQuery('#compulsory').change(function () {
        if (jQuery('[name=compulsory]:checked').val() == 1)
            CustomFields.setFieldInfo(lng_info_yes);
        else
            CustomFields.setFieldInfo(lng_info_no);
    });

    jQuery('#add_option_link').click(CustomFields.addOptionLink);
    jQuery('#save_options_link').click(CustomFields.saveNewOptionLink);
    jQuery('#field-reload-options').click(CustomFields.reloadOptionLink);
    jQuery('.fields-delete-button').click(CustomFields.delOptionLink);
    jQuery('.fields-edit-button').click(CustomFields.editOptionLink);
    jQuery('#ftype').change(CustomFields.changeFieldType);
    jQuery('#button_select_all').click(CustomFields.selectAllCategories);
    jQuery('#button_select_none').click(CustomFields.selectNoneCategories);

    // Make Readonly the database name if the field already exists.
    if (document.getElementsByName('id')[0].value >= 1) {
        document.getElementById('db_name').setAttribute('readonly', 'true');
    }

    var form = jQuery('[name=adminForm]');
    CustomFields.adminForm = form[0];
    CustomFields.extension = form[0].option.value;
}).ajaxStart(function () {
    var $myImgLoading = jQuery("<img>", {
        src: 'components/' + CustomFields.extension + '/thefactory/fields/images/ajax_loading.gif',
        border: '0', height: '16',
        'class': 'ajax-loading'
    });
    jQuery('.ajax-loading-container').append($myImgLoading);
})
    .ajaxStop(function () {
        jQuery('.ajax-loading').remove();
        jQuery('.ajax-loading-container').removeClass('ajax-loading-container');
    });

var CustomFields = {
    idoptions: 0,
    extension: '',
    adminForm: null,
    pageChanged: function (page) {
        if (typeof this.pages === "undefined" || typeof this.pages[page] === "undefined") return;
        if (this.pages[page].category)
            this.enableCategorySelection();
        else
            this.disableCategorySelection();
    },
    enableCategorySelection: function () {
        jQuery('#categories_overlay').hide();
    },
    disableCategorySelection: function () {
        jQuery('#categories_overlay').show();
    },
    toggleCategory: function () {
        jQuery("select#parent").prop('disabled', (jQuery('[name=categoryfilter]:checked').val() != 1));
        jQuery("select#parent").trigger('liszt:updated');
    },
    selectAllCategories: function () {
        jQuery("select#parent option").prop('selected', 'selected');
        jQuery("select#parent").trigger('liszt:updated');
    },
    selectNoneCategories: function () {
        jQuery("select#parent option").prop('selected', '');
        jQuery("select#parent").trigger('liszt:updated');
    },
    setFieldInfo: function (text) {
        jQuery('field_info_compulsory').innerHTML = text;
    },
    addOptionLink: function () {
        CustomFields.idoptions = CustomFields.idoptions + 1;
        jQuery('#cfield_option_list_table').append(
            jQuery('<div></div>', {
                class: 'row-fluid',
                id: 'newopt-row-' + CustomFields.idoptions
            }).append(
                jQuery('<input/>', { name: 'field_option[]', type: 'text', size: '20' }),
                jQuery('<img/>', {
                    src: 'components/' + CustomFields.extension + '/thefactory/fields/images/delete.png',
                    border: '0', height: '15',
                    'class': 'fields-delete-button',
                    'row-id': CustomFields.idoptions
                }).click(CustomFields.delOptionRowLink)
            )
        );
        return false;
    },
    delOptionRowLink: function (el) {
        i = jQuery(el.target).attr('row-id');
        jQuery('newopt-row-' + i).remove();
        return false;
    },
    showError: function (msgText) {
        jQuery('#system-message-container').html('<button type="button" class="close" data-dismiss="alert">�</button><div class="alert alert-error">' +
            '<h4 class="alert-heading">Error</h4><p class="alert-message">' + msgText + '</p></div>');
    },
    delOptionLink: function (el) {
        i = jQuery(el.target).attr('row-id');
        jQuery('#opt-row-' + i)
            .css('opacity', '.60')
            .css('text-decoration', 'line-through');

        var url = 'index.php?option=' + CustomFields.extension + '&task=fields.deleteoption&format=json';

        jQuery(el.target).parent().addClass('ajax-loading-container');
        jQuery.ajax(url, {
            method: "POST",
            data: { 'fieldid': CustomFields.adminForm.id.value, 'optionid': i },
        })
            .done(function (res) {
                if (!res.result) {
                    CustomFields.showError(res.errorText);
                    return;
                }
                jQuery('#opt-row-' + i).fadeOut('slow').remove();

            })
            .fail(function (jqXHR, textStatus, errorThrown) {
                CustomFields.showError(res.errorText);
            })
            .always(function () {
                jQuery('#field-reload-options').show();
            });

        return false;
    },
    editOptionLink: function (el) {
        i = jQuery(el.target).attr('row-id');
        el.target.set('src', 'components/' + CustomFields.extension + '/thefactory/fields/images/save.png');
        jQuery(el.target).unbind('click', CustomFields.editOptionLink);
        jQuery(el.target).click(CustomFields.saveOptionLink);
        var $span = jQuery('#cfield_opt_' + i);
        opt = $span.text();
        $span.html('').append(
            jQuery('<input>', {
                'name': 'editoption-' + i,
                'value': opt,
                'size': '20',
                'type': 'text'
            })
        ).focus();

        return false;
    },
    clearOptionsTable: function () {
        jQuery('#cfield_option_list_table').html('');
    },
    addOptionsToTable: function (options) {
        var i = 1;
        jQuery.each(options,
            function () {
                jQuery('#cfield_option_list_table').append(
                    jQuery('<div>', {
                        class: 'row-fluid',
                        id: 'opt-row-' + this.id
                    }).append(
                        jQuery('<div class="span6"></div>').append('<span id="cfield_opt_' + this.id + '">' + this.option_name + '</span>'),
                        jQuery('<div class="span3"></div>').append(
                            jQuery('<img>', {
                                src: 'components/' + CustomFields.extension + '/thefactory/fields/images/edit.png',
                                border: '0', height: '15',
                                'class': 'fields-edit-button',
                                'row-id': this.id
                            }).click(CustomFields.editOptionLink)
                        ),
                        jQuery('<div class="span3"></div>').append(
                            jQuery('<img>', {
                                src: 'components/' + CustomFields.extension + '/thefactory/fields/images/delete.png',
                                border: '0', height: '15',
                                'class': 'fields-delete-button',
                                'row-id': this.id,
                            }).click(CustomFields.delOptionLink)
                        )
                    )
                );
                i = 1 - i;
            }
        )

    },
    reloadOptionLink: function () {
        if (!CustomFields.adminForm.id.value) {
            //field not saved yet
            alert(js_lang_fields['field_must_be_saved']);
            return;
        }
        var url = 'index.php?option=' + CustomFields.extension + '&task=fields.getfieldoptions&format=json';

        jQuery('#cfield_option_list legend').addClass('ajax-loading-container');
        jQuery.ajax(url, {
            method: "POST",
            data: { fieldid: CustomFields.adminForm.id.value },
            beforeSend: function () {
                CustomFields.clearOptionsTable();
                jQuery('#field-reload-options').hide();
            }
        })
            .done(CustomFields.addOptionsToTable)
            .fail(function (jqXHR, textStatus, errorThrown) {
                CustomFields.showError(res.errorText);
            })
            .always(function () {
                jQuery('#field-reload-options').show();
            });

        return false;
    },
    saveOptionLink: function (el) {
        if (!CustomFields.adminForm.id.value) {
            //field not saved yet
            alert(js_lang_fields['field_must_be_saved']);
        }
        i = jQuery(el.target).attr('row-id');

        jQuery(el.target).unbind('click', CustomFields.saveOptionLink);
        var url = 'index.php?option=' + CustomFields.extension + '&task=fields.saveoption&format=json';
        var val = CustomFields.adminForm['editoption-' + i].value;
        jQuery(el.target).parent().addClass('ajax-loading-container');

        jQuery.ajax(url, {
            method: "POST",
            data: {
                fieldid: CustomFields.adminForm.id.value,
                'id': i,
                'optionvalue': val
            }
        })
            .done(function () {
                jQuery(el.target).attr('src', 'components/' + CustomFields.extension + '/thefactory/fields/images/edit.png').click(CustomFields.editOptionLink);
                jQuery('#cfield_opt_' + i).text(val);

            })
            .fail(function (jqXHR, textStatus, errorThrown) {
                CustomFields.showError(res.errorText);
            })
            .always(function () {
            });
        return false;
    },
    saveNewOptionLink: function (el) {
        if (!CustomFields.adminForm.id.value) {
            //field not saved yet
            alert(js_lang_fields['field_must_be_saved']);
        }
        vars = new Array();
        jQuery('[name=field_option\\[\\]]').each(function () {
            vars.push(this.value);
        });
        var url = 'index.php?option=' + CustomFields.extension + '&task=fields.saveoptions&format=json';

        jQuery(el.target).parent().addClass('ajax-loading-container');

        jQuery.ajax(url, {
            method: "POST",
            data: {
                fieldid: CustomFields.adminForm.id.value,
                'field_option': vars
            },
            beforeSend: function () {
                jQuery('#add_option_link').unbind('click').bind('click', function (e) {
                    e.preventDefault();
                });
                jQuery('#save_options_link').unbind('click').bind('click', function (e) {
                    e.preventDefault();
                });
                jQuery('#field-reload-options').hide();
            }
        })
            .done(function () {
                CustomFields.reloadOptionLink();

            })
            .fail(function (jqXHR, textStatus, errorThrown) {
                CustomFields.showError(res.errorText);
            })
            .always(function () {
                jQuery('#add_option_link').click(CustomFields.addOptionLink);
                jQuery('#save_options_link').click(CustomFields.saveNewOptionLink);
                jQuery('#field-reload-options').show();
            });

        return false;
    },
    changeFieldType: function (el) {
        ftype = el.target.value;
        var url = 'index.php?option=' + CustomFields.extension + '&task=fields.getfieldtypeparams&format=json';

        jQuery('#cfield_parameters').parent().addClass('ajax-loading-container');

        jQuery.ajax(url, {
            method: "POST",
            data: {
                fieldid: CustomFields.adminForm.id.value,
                'ftype': ftype
            },
            beforeSend: function () {
                jQuery('#cfield_parameters').empty();
                jQuery('#cfield_option_list').empty();
            }
        })
            .done(function (res) {
                jQuery('#cfield_parameters').html(res['params']);

                if (res['hasoptions']) {
                    jQuery('#cfield_option_list').html(res['options']);

                    jQuery('#add_option_link').click(CustomFields.addOptionLink);
                    jQuery('#save_options_link').click(CustomFields.saveNewOptionLink);
                    jQuery('#field-reload-options').click(CustomFields.reloadOptionLink);

                    jQuery('.fields-delete-button').click(CustomFields.delOptionLink);
                    jQuery('.fields-edit-button').click(CustomFields.editOptionLink);
                }
            })
            .fail(function (jqXHR, textStatus, errorThrown) {
                CustomFields.showError(res.errorText);
            })
            .always(function () {
            });

    }

};
