<?php


// Access the file from Joomla environment


class JTheFactoryFilterPrices extends JTheFactoryFilters
{

    public function filterPriceToDisplay($price)
    {
        if (!$price) {
            return $price;
        }

        return JobsHelperTools::formatNumberToDisplay($price);
    }
}
