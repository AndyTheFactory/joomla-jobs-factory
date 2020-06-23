jQuery(document).ready(function () {

    /**
     * Cart info box
     * */
        // Display cart info box (cart items)
    var $boxCartInfo = jQuery('#box-cart-info');

    $boxCartInfo.on('mouseenter', function () {
        var $boxCartContentSummary = jQuery('.box-cart-content-summary');

        $boxCartContentSummary.slideDown('fast');
        $boxCartContentSummary.css('display', 'inline-table');

    });

    $boxCartInfo.on('mouseleave', function () {
        jQuery('.box-cart-content-summary').slideUp('fast');

    });

    /**
     * Main cart
     * */

        // Delete item from cart
    var $deleteCartItemTrigger = jQuery('.delete-cart-item');

    $deleteCartItemTrigger.on('click', function () {

        var $itemIndex = jQuery(this).parents().closest('tr').attr('data-item-index');
        var $submitData = {
            url: 'index.php?option=' + jQuery('.table_cart_box').attr('data-cart-extension') + '&task=cart.removeitem&tmpl=component',
            data: { itemIndex: $itemIndex },
            responseFormat: 'json'
        };

        jQuery.post($submitData.url, $submitData.data, function (result) {
            jQuery('.row_item_' + $itemIndex).remove();

            // Renumber cart rows
            jQuery('.item-row').each(function (i) {
                jQuery(this).children('td:first-child').text(i + 1 + '.');
            });

            if (!result.sessionCart.quantity) {
                jQuery('.cart-no-items').removeClass('hide-js-no-items-info');
                jQuery('.balance-row').hide();
            }

            // Update cart total price
            jQuery('.cart-total-value').text(result.sessionCart.cartTotal);

        }, $submitData.responseFormat);

    });

    // Change item quantity
    var $itemQuantityInput = jQuery('.item-quantity');

    $itemQuantityInput.on('keyup', function () {

        var $itemIndex = jQuery(this).parents().closest('tr').attr('data-item-index');
        var $itemQuantity = parseInt(jQuery(this).val());
        var $itemTotalPrice = jQuery(this).parents().closest('td').siblings('.item-total').children('.item-total-price');

        // Ignore any session update in case of quantity is null|0|isNaN
        if (isNaN($itemQuantity) || 0 == $itemQuantity) {
            return;
        }
        // Restrict to positive quantity
        if (-1 >= $itemQuantity) {
            $itemQuantity = -$itemQuantity;
        }

        var $submitData = {
            url: 'index.php?option=' + jQuery('.table_cart_box').attr('data-cart-extension') + '&task=cart.changeitemquantity&tmpl=component',
            data: { itemIndex: $itemIndex, itemNewQuantity: $itemQuantity },
            responseFormat: 'json'
        };

        jQuery.post($submitData.url, $submitData.data, function (result) {
            // Update item total price
            $itemTotalPrice.text(result.sessionCart.itemTotalPrice);

            // Update cart total price
            jQuery('.cart-total-value').text(result.sessionCart.cartTotal);

        }, $submitData.responseFormat);

    });

    // Change cart total amount by amount retained from balance
    var $balanceAmountInput = jQuery('.balance-amount');
    var $btnCartCheckout = jQuery('.btn-cart-checkout');
    var $balanceInfo = jQuery('.balance-info');
    var $cartTotalBox = jQuery('.cart-total-box span');
    var $cartTotal = jQuery('.cart-total-value');

    $balanceAmountInput.on('keyup', function () {
        var $balanceAmount = jQuery(this).val();

        var $submitData = {
            url: 'index.php?option=' + jQuery('.table_cart_box').attr('data-cart-extension') + '&task=cart.payfrombalance&tmpl=component',
            data: { balanceAmount: $balanceAmount },
            responseFormat: 'json'
        };

        jQuery.post($submitData.url, $submitData.data, function (result) {

            if (result.exceedBalance) {
                $balanceAmountInput.css({ "background-color": "#ffe", "border": "1px solid #faa" });
                $balanceInfo.css({ "color": '#faa', "font-weight": "bold" });
                $cartTotalBox.css({ "color": '#000' });
                $btnCartCheckout.prop("disabled", true);

            }
            else if (result.negativeCart) {
                $balanceAmountInput.css({ "background-color": "#ffe", "border": "1px solid #faa" });
                $balanceInfo.css({ "color": '#000', "font-weight": "normal" });
                $cartTotalBox.css({ "color": '#faa' });
                $btnCartCheckout.prop("disabled", true);
            }
            else {
                $balanceAmountInput.css({ "background-color": "#fff", "border": "1px solid #ccc" });
                // Update cart total price
                $cartTotal.text(result.sessionCart.cartTotal);
                $cartTotalBox.css({ "color": '#000' });

                $btnCartCheckout.prop("disabled", false);
            }

        }, $submitData.responseFormat);

    });

});
