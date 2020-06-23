<?php




class JobsACL
{
    /* Unmapped tasks are considered Allowed for all */
    var $taskmapping = [
        /* Seller tasks */
        "myjobs"             => "seller",
        "newjob"             => "seller",
        "form"               => "seller",
        "accept"             => "seller",
        "save"               => "seller",
        "canceljob"          => "seller",
        "editjob"            => "seller",
        "republish"          => "seller",
        "set_featured"       => "seller",
        "buy_listing"        => "seller",

        /* Candidate tasks */
        "editExperience"     => "candidate",
        "editEducation"      => "candidate",
        "saveExperience"     => "candidate",
        "saveEducation"      => "candidate",
        "sendjobapplication" => "candidate",
        "setUserGroup"       => "registereduser",

    ];

    var $publicTasks = [
        "ipn",
        "searchBookmarks",
        "viewapplications",
        "listjobs",
        "listcompanies",
        "search",
        'show_search',
        "showsearchresults",
        "showSearchResults",
        "categories",
        "tree",
        "googlemap",
        "listlocations",
        "searchusers",
        "showusers",
        "googlemaps",
        "showusers",
        "searchbookmarks",
        "showbookmarks",
        "showBookmarks",
        "profile",
        "displayprofile",
        "watchlist",
        "tags",
    ];

    var $anonTasks = [
        "userdetails",
        "UserDetails",
        "myapplications",
        "saveuserdetails",
        "saveUserDetails",
        "googlemap_tool",
        "userprofile",
        "UserProfile",
        "paymentbalance",
        "cron",
    ];

    var $profileTasks = [
        "setUserGroup" => "registereduser",
    ];

    function __construct()
    {
        $cfg = JTheFactoryHelper::getConfig();
        if ($cfg->allow_guest_messaging == 1) {
            array_push($this->publicTasks, "savemessage");
        }
    }

}

