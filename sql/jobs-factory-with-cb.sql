/*
Navicat MySQL Data Transfer

Source Server         : wamp
Source Server Version : 50714
Source Host           : 127.0.0.1:3306
Source Database       : jobs-factory

Target Server Type    : MYSQL
Target Server Version : 50714
File Encoding         : 65001

Date: 2018-01-09 19:08:19
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for `u1260_assets`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_assets`;
CREATE TABLE `u1260_assets` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `parent_id` int(11) NOT NULL DEFAULT '0' COMMENT 'Nested set parent.',
  `lft` int(11) NOT NULL DEFAULT '0' COMMENT 'Nested set lft.',
  `rgt` int(11) NOT NULL DEFAULT '0' COMMENT 'Nested set rgt.',
  `level` int(10) unsigned NOT NULL COMMENT 'The cached level in the nested tree.',
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The unique name for the asset.\n',
  `title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The descriptive title for the asset.',
  `rules` varchar(5120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'JSON encoded access control.',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_asset_name` (`name`),
  KEY `idx_lft_rgt` (`lft`,`rgt`),
  KEY `idx_parent_id` (`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=273 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_assets
-- ----------------------------
INSERT INTO `u1260_assets` VALUES ('1', '0', '0', '187', '0', 'root.1', 'Root Asset', '{\"core.login.site\":{\"6\":1,\"2\":1},\"core.login.admin\":{\"6\":1},\"core.login.offline\":{\"6\":1},\"core.admin\":{\"8\":1},\"core.manage\":{\"7\":1},\"core.create\":{\"6\":1,\"3\":1},\"core.delete\":{\"6\":1},\"core.edit\":{\"6\":1,\"4\":1},\"core.edit.state\":{\"6\":1,\"5\":1},\"core.edit.own\":{\"6\":1,\"3\":1}}');
INSERT INTO `u1260_assets` VALUES ('2', '1', '1', '2', '1', 'com_admin', 'com_admin', '{}');
INSERT INTO `u1260_assets` VALUES ('3', '1', '3', '6', '1', 'com_banners', 'com_banners', '{\"core.admin\":{\"7\":1},\"core.manage\":{\"6\":1},\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('4', '1', '7', '8', '1', 'com_cache', 'com_cache', '{\"core.admin\":{\"7\":1},\"core.manage\":{\"7\":1}}');
INSERT INTO `u1260_assets` VALUES ('5', '1', '9', '10', '1', 'com_checkin', 'com_checkin', '{\"core.admin\":{\"7\":1},\"core.manage\":{\"7\":1}}');
INSERT INTO `u1260_assets` VALUES ('6', '1', '11', '12', '1', 'com_config', 'com_config', '{}');
INSERT INTO `u1260_assets` VALUES ('7', '1', '13', '16', '1', 'com_contact', 'com_contact', '{\"core.admin\":{\"7\":1},\"core.manage\":{\"6\":1},\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[],\"core.edit.own\":[]}');
INSERT INTO `u1260_assets` VALUES ('8', '1', '17', '20', '1', 'com_content', 'com_content', '{\"core.admin\":{\"7\":1},\"core.manage\":{\"6\":1},\"core.create\":{\"3\":1},\"core.delete\":[],\"core.edit\":{\"4\":1},\"core.edit.state\":{\"5\":1},\"core.edit.own\":[]}');
INSERT INTO `u1260_assets` VALUES ('9', '1', '21', '22', '1', 'com_cpanel', 'com_cpanel', '{}');
INSERT INTO `u1260_assets` VALUES ('10', '1', '23', '24', '1', 'com_installer', 'com_installer', '{\"core.admin\":[],\"core.manage\":{\"7\":0},\"core.delete\":{\"7\":0},\"core.edit.state\":{\"7\":0}}');
INSERT INTO `u1260_assets` VALUES ('11', '1', '25', '26', '1', 'com_languages', 'com_languages', '{\"core.admin\":{\"7\":1},\"core.manage\":[],\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('12', '1', '27', '28', '1', 'com_login', 'com_login', '{}');
INSERT INTO `u1260_assets` VALUES ('13', '1', '29', '30', '1', 'com_mailto', 'com_mailto', '{}');
INSERT INTO `u1260_assets` VALUES ('14', '1', '31', '32', '1', 'com_massmail', 'com_massmail', '{}');
INSERT INTO `u1260_assets` VALUES ('15', '1', '33', '34', '1', 'com_media', 'com_media', '{\"core.admin\":{\"7\":1},\"core.manage\":{\"6\":1},\"core.create\":{\"3\":1},\"core.delete\":{\"5\":1}}');
INSERT INTO `u1260_assets` VALUES ('16', '1', '35', '44', '1', 'com_menus', 'com_menus', '{\"core.admin\":{\"7\":1},\"core.manage\":[],\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('17', '1', '45', '46', '1', 'com_messages', 'com_messages', '{\"core.admin\":{\"7\":1},\"core.manage\":{\"7\":1}}');
INSERT INTO `u1260_assets` VALUES ('18', '1', '47', '146', '1', 'com_modules', 'com_modules', '{\"core.admin\":{\"7\":1},\"core.manage\":[],\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('19', '1', '147', '150', '1', 'com_newsfeeds', 'com_newsfeeds', '{\"core.admin\":{\"7\":1},\"core.manage\":{\"6\":1},\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[],\"core.edit.own\":[]}');
INSERT INTO `u1260_assets` VALUES ('20', '1', '151', '152', '1', 'com_plugins', 'com_plugins', '{\"core.admin\":{\"7\":1},\"core.manage\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('21', '1', '153', '154', '1', 'com_redirect', 'com_redirect', '{\"core.admin\":{\"7\":1},\"core.manage\":[]}');
INSERT INTO `u1260_assets` VALUES ('22', '1', '155', '156', '1', 'com_search', 'com_search', '{\"core.admin\":{\"7\":1},\"core.manage\":{\"6\":1}}');
INSERT INTO `u1260_assets` VALUES ('23', '1', '157', '158', '1', 'com_templates', 'com_templates', '{\"core.admin\":{\"7\":1},\"core.manage\":[],\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('24', '1', '159', '162', '1', 'com_users', 'com_users', '{\"core.admin\":{\"7\":1},\"core.manage\":[],\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('26', '1', '163', '164', '1', 'com_wrapper', 'com_wrapper', '{}');
INSERT INTO `u1260_assets` VALUES ('27', '8', '18', '19', '2', 'com_content.category.2', 'Uncategorised', '{\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[],\"core.edit.own\":[]}');
INSERT INTO `u1260_assets` VALUES ('28', '3', '4', '5', '2', 'com_banners.category.3', 'Uncategorised', '{\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('29', '7', '14', '15', '2', 'com_contact.category.4', 'Uncategorised', '{\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[],\"core.edit.own\":[]}');
INSERT INTO `u1260_assets` VALUES ('30', '19', '148', '149', '2', 'com_newsfeeds.category.5', 'Uncategorised', '{\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[],\"core.edit.own\":[]}');
INSERT INTO `u1260_assets` VALUES ('32', '24', '160', '161', '1', 'com_users.category.7', 'Uncategorised', '{\"core.create\":[],\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('33', '1', '165', '166', '1', 'com_finder', 'com_finder', '{\"core.admin\":{\"7\":1},\"core.manage\":{\"6\":1}}');
INSERT INTO `u1260_assets` VALUES ('34', '1', '167', '168', '1', 'com_joomlaupdate', 'com_joomlaupdate', '{\"core.admin\":[],\"core.manage\":[],\"core.delete\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('35', '1', '169', '170', '1', 'com_tags', 'com_tags', '{\"core.admin\":[],\"core.manage\":[],\"core.manage\":[],\"core.delete\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('36', '1', '171', '172', '1', 'com_contenthistory', 'com_contenthistory', '{}');
INSERT INTO `u1260_assets` VALUES ('37', '1', '173', '174', '1', 'com_ajax', 'com_ajax', '{}');
INSERT INTO `u1260_assets` VALUES ('38', '1', '175', '176', '1', 'com_postinstall', 'com_postinstall', '{}');
INSERT INTO `u1260_assets` VALUES ('39', '18', '48', '49', '2', 'com_modules.module.1', 'Main Menu', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('40', '18', '50', '51', '2', 'com_modules.module.2', 'Login', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('41', '18', '52', '53', '2', 'com_modules.module.3', 'Popular Articles', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('42', '18', '54', '55', '2', 'com_modules.module.4', 'Recently Added Articles', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('43', '18', '56', '57', '2', 'com_modules.module.8', 'Toolbar', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('44', '18', '58', '59', '2', 'com_modules.module.9', 'Quick Icons', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('45', '18', '60', '61', '2', 'com_modules.module.10', 'Logged-in Users', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('46', '18', '62', '63', '2', 'com_modules.module.12', 'Admin Menu', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('47', '18', '64', '65', '2', 'com_modules.module.13', 'Admin Submenu', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('48', '18', '66', '67', '2', 'com_modules.module.14', 'User Status', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('49', '18', '68', '69', '2', 'com_modules.module.15', 'Title', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('50', '18', '70', '71', '2', 'com_modules.module.16', 'Login Form', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('51', '18', '72', '73', '2', 'com_modules.module.17', 'Breadcrumbs', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('52', '18', '74', '75', '2', 'com_modules.module.79', 'Multilanguage status', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('53', '18', '76', '77', '2', 'com_modules.module.86', 'Joomla Version', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[]}');
INSERT INTO `u1260_assets` VALUES ('55', '18', '78', '79', '2', 'com_modules.module.87', 'Jobs MainMenu', '{}');
INSERT INTO `u1260_assets` VALUES ('65', '18', '80', '81', '2', 'com_modules.module.96', 'Reverse Auction Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('66', '18', '82', '83', '2', 'com_modules.module.97', 'Reverse Auction Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('100', '18', '84', '85', '2', 'com_modules.module.128', 'Micro Deal Factory', '{}');
INSERT INTO `u1260_assets` VALUES ('133', '18', '86', '87', '2', 'com_modules.module.145', 'Reverse Auction Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('145', '18', '88', '89', '2', 'com_modules.module.155', 'Reverse Auction Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('147', '18', '90', '91', '2', 'com_modules.module.156', 'Reverse Auction Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('148', '18', '92', '93', '2', 'com_modules.module.157', 'Reverse Auction Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('149', '18', '94', '95', '2', 'com_modules.module.158', 'Penny Auction Factory MENU', '{}');
INSERT INTO `u1260_assets` VALUES ('161', '18', '96', '97', '2', 'com_modules.module.168', 'Dutch Auction Factory MENU', '{}');
INSERT INTO `u1260_assets` VALUES ('174', '18', '98', '99', '2', 'com_modules.module.178', 'Swap Factory Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('184', '18', '100', '101', '2', 'com_modules.module.187', 'Reverse Auction Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('194', '1', '177', '178', '1', 'com_swapfactory', 'Swapfactory', '{}');
INSERT INTO `u1260_assets` VALUES ('195', '18', '102', '103', '2', 'com_modules.module.197', 'Swap Factory Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('205', '18', '104', '105', '2', 'com_modules.module.206', 'Ads Factory Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('216', '18', '106', '107', '2', 'com_modules.module.215', 'Jobs MainMenu', '{}');
INSERT INTO `u1260_assets` VALUES ('227', '18', '108', '109', '2', 'com_modules.module.224', 'Jobs MainMenu', '{}');
INSERT INTO `u1260_assets` VALUES ('236', '1', '179', '180', '1', 'com_jobsfactory', 'JobsFactory', '{}');
INSERT INTO `u1260_assets` VALUES ('237', '16', '36', '37', '2', 'com_menus.menu.24', 'Jobs MainMenu', '{}');
INSERT INTO `u1260_assets` VALUES ('238', '18', '110', '111', '2', 'com_modules.module.233', 'Jobs MainMenu', '{}');
INSERT INTO `u1260_assets` VALUES ('239', '18', '112', '113', '2', 'com_modules.module.234', 'jobsFactory Featured module', '{}');
INSERT INTO `u1260_assets` VALUES ('240', '18', '114', '115', '2', 'com_modules.module.235', 'jobsFactory Filters module', '{}');
INSERT INTO `u1260_assets` VALUES ('241', '18', '116', '117', '2', 'com_modules.module.236', 'jobsFactory Latest Jobs', '{}');
INSERT INTO `u1260_assets` VALUES ('242', '18', '118', '119', '2', 'com_modules.module.237', 'jobsFactory Popular Jobs', '{}');
INSERT INTO `u1260_assets` VALUES ('243', '18', '120', '121', '2', 'com_modules.module.238', 'jobsFactory Random Jobs', '{}');
INSERT INTO `u1260_assets` VALUES ('244', '18', '122', '123', '2', 'com_modules.module.239', 'jobsFactory Search module', '{}');
INSERT INTO `u1260_assets` VALUES ('245', '18', '124', '125', '2', 'com_modules.module.240', 'jobsFactory Tag Cloud', '{}');
INSERT INTO `u1260_assets` VALUES ('246', '18', '126', '127', '2', 'com_modules.module.241', 'jobsFactory Category Tree Module', '{}');
INSERT INTO `u1260_assets` VALUES ('248', '16', '38', '39', '2', 'com_menus.menu.25', 'Ads Factory Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('249', '18', '128', '129', '2', 'com_modules.module.242', 'Ads Factory Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('258', '16', '40', '41', '2', 'com_menus.menu.26', 'Test menu', '{}');
INSERT INTO `u1260_assets` VALUES ('259', '18', '130', '131', '2', 'com_modules.module.251', 'Gunoi Menu', '{\"core.delete\":[],\"core.edit\":[],\"core.edit.state\":[],\"module.edit.frontend\":[]}');
INSERT INTO `u1260_assets` VALUES ('261', '16', '42', '43', '2', 'com_menus.menu.27', 'Community Builder', '{}');
INSERT INTO `u1260_assets` VALUES ('262', '18', '132', '133', '2', 'com_modules.module.252', 'CB Login', '{}');
INSERT INTO `u1260_assets` VALUES ('263', '1', '181', '182', '1', 'com_fields', 'com_fields', '{}');
INSERT INTO `u1260_assets` VALUES ('264', '1', '183', '184', '1', 'com_associations', 'com_associations', '{}');
INSERT INTO `u1260_assets` VALUES ('266', '1', '185', '186', '1', 'com_comprofiler', 'comprofiler', '{}');
INSERT INTO `u1260_assets` VALUES ('267', '18', '134', '135', '2', 'com_modules.module.253', 'CB Online', '{}');
INSERT INTO `u1260_assets` VALUES ('268', '18', '136', '137', '2', 'com_modules.module.254', 'CB Workflows', '{}');
INSERT INTO `u1260_assets` VALUES ('269', '18', '138', '139', '2', 'com_modules.module.255', 'CB Admin Dropdown Menu', '{}');
INSERT INTO `u1260_assets` VALUES ('270', '18', '140', '141', '2', 'com_modules.module.256', 'Community Builder News', '{}');
INSERT INTO `u1260_assets` VALUES ('271', '18', '142', '143', '2', 'com_modules.module.257', 'Community Builder Updates', '{}');
INSERT INTO `u1260_assets` VALUES ('272', '18', '144', '145', '2', 'com_modules.module.258', 'CB Admin Version Checker', '{}');

-- ----------------------------
-- Table structure for `u1260_associations`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_associations`;
CREATE TABLE `u1260_associations` (
  `id` int(11) NOT NULL COMMENT 'A reference to the associated item.',
  `context` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The context of the associated item.',
  `key` char(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The key for the association computed from an md5 on associated ids.',
  PRIMARY KEY (`context`,`id`),
  KEY `idx_key` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_associations
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_banners`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_banners`;
CREATE TABLE `u1260_banners` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cid` int(11) NOT NULL DEFAULT '0',
  `type` int(11) NOT NULL DEFAULT '0',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `alias` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `imptotal` int(11) NOT NULL DEFAULT '0',
  `impmade` int(11) NOT NULL DEFAULT '0',
  `clicks` int(11) NOT NULL DEFAULT '0',
  `clickurl` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `state` tinyint(3) NOT NULL DEFAULT '0',
  `catid` int(10) unsigned NOT NULL DEFAULT '0',
  `description` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `custombannercode` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sticky` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `ordering` int(11) NOT NULL DEFAULT '0',
  `metakey` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `params` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `own_prefix` tinyint(1) NOT NULL DEFAULT '0',
  `metakey_prefix` varchar(400) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `purchase_type` tinyint(4) NOT NULL DEFAULT '-1',
  `track_clicks` tinyint(4) NOT NULL DEFAULT '-1',
  `track_impressions` tinyint(4) NOT NULL DEFAULT '-1',
  `checked_out` int(10) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_up` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_down` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `reset` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `language` char(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_by` int(10) unsigned NOT NULL DEFAULT '0',
  `created_by_alias` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_by` int(10) unsigned NOT NULL DEFAULT '0',
  `version` int(10) unsigned NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `idx_state` (`state`),
  KEY `idx_own_prefix` (`own_prefix`),
  KEY `idx_banner_catid` (`catid`),
  KEY `idx_language` (`language`),
  KEY `idx_metakey_prefix` (`metakey_prefix`(100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_banners
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_banner_clients`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_banner_clients`;
CREATE TABLE `u1260_banner_clients` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `contact` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `extrainfo` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` tinyint(3) NOT NULL DEFAULT '0',
  `checked_out` int(10) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `metakey` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `own_prefix` tinyint(4) NOT NULL DEFAULT '0',
  `metakey_prefix` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `purchase_type` tinyint(4) NOT NULL DEFAULT '-1',
  `track_clicks` tinyint(4) NOT NULL DEFAULT '-1',
  `track_impressions` tinyint(4) NOT NULL DEFAULT '-1',
  PRIMARY KEY (`id`),
  KEY `idx_own_prefix` (`own_prefix`),
  KEY `idx_metakey_prefix` (`metakey_prefix`(100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_banner_clients
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_banner_tracks`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_banner_tracks`;
CREATE TABLE `u1260_banner_tracks` (
  `track_date` datetime NOT NULL,
  `track_type` int(10) unsigned NOT NULL,
  `banner_id` int(10) unsigned NOT NULL,
  `count` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`track_date`,`track_type`,`banner_id`),
  KEY `idx_track_date` (`track_date`),
  KEY `idx_track_type` (`track_type`),
  KEY `idx_banner_id` (`banner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_banner_tracks
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_categories`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_categories`;
CREATE TABLE `u1260_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `asset_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'FK to the #__assets table.',
  `parent_id` int(10) unsigned NOT NULL DEFAULT '0',
  `lft` int(11) NOT NULL DEFAULT '0',
  `rgt` int(11) NOT NULL DEFAULT '0',
  `level` int(10) unsigned NOT NULL DEFAULT '0',
  `path` varchar(400) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `extension` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `alias` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `description` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `published` tinyint(1) NOT NULL DEFAULT '0',
  `checked_out` int(11) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `access` int(10) unsigned NOT NULL DEFAULT '0',
  `params` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadesc` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'The meta description for the page.',
  `metakey` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'The meta keywords for the page.',
  `metadata` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'JSON encoded metadata properties.',
  `created_user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `created_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `modified_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `hits` int(10) unsigned NOT NULL DEFAULT '0',
  `language` char(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `version` int(10) unsigned NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `cat_idx` (`extension`,`published`,`access`),
  KEY `idx_access` (`access`),
  KEY `idx_checkout` (`checked_out`),
  KEY `idx_left_right` (`lft`,`rgt`),
  KEY `idx_language` (`language`),
  KEY `idx_path` (`path`(100)),
  KEY `idx_alias` (`alias`(100))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_categories
-- ----------------------------
INSERT INTO `u1260_categories` VALUES ('1', '0', '0', '0', '11', '0', '', 'system', 'ROOT', 'root', '', '', '1', '0', '0000-00-00 00:00:00', '1', '{}', '', '', '{}', '42', '2011-01-01 00:00:01', '0', '0000-00-00 00:00:00', '0', '*', '1');
INSERT INTO `u1260_categories` VALUES ('2', '27', '1', '1', '2', '1', 'uncategorised', 'com_content', 'Uncategorised', 'uncategorised', '', '', '1', '0', '0000-00-00 00:00:00', '1', '{\"category_layout\":\"\",\"image\":\"\"}', '', '', '{\"author\":\"\",\"robots\":\"\"}', '42', '2011-01-01 00:00:01', '0', '0000-00-00 00:00:00', '0', '*', '1');
INSERT INTO `u1260_categories` VALUES ('3', '28', '1', '3', '4', '1', 'uncategorised', 'com_banners', 'Uncategorised', 'uncategorised', '', '', '1', '0', '0000-00-00 00:00:00', '1', '{\"category_layout\":\"\",\"image\":\"\"}', '', '', '{\"author\":\"\",\"robots\":\"\"}', '42', '2011-01-01 00:00:01', '0', '0000-00-00 00:00:00', '0', '*', '1');
INSERT INTO `u1260_categories` VALUES ('4', '29', '1', '5', '6', '1', 'uncategorised', 'com_contact', 'Uncategorised', 'uncategorised', '', '', '1', '0', '0000-00-00 00:00:00', '1', '{\"category_layout\":\"\",\"image\":\"\"}', '', '', '{\"author\":\"\",\"robots\":\"\"}', '42', '2011-01-01 00:00:01', '0', '0000-00-00 00:00:00', '0', '*', '1');
INSERT INTO `u1260_categories` VALUES ('5', '30', '1', '7', '8', '1', 'uncategorised', 'com_newsfeeds', 'Uncategorised', 'uncategorised', '', '', '1', '0', '0000-00-00 00:00:00', '1', '{\"category_layout\":\"\",\"image\":\"\"}', '', '', '{\"author\":\"\",\"robots\":\"\"}', '42', '2011-01-01 00:00:01', '0', '0000-00-00 00:00:00', '0', '*', '1');
INSERT INTO `u1260_categories` VALUES ('7', '32', '1', '9', '10', '1', 'uncategorised', 'com_users', 'Uncategorised', 'uncategorised', '', '', '1', '0', '0000-00-00 00:00:00', '1', '{\"category_layout\":\"\",\"image\":\"\"}', '', '', '{\"author\":\"\",\"robots\":\"\"}', '42', '2011-01-01 00:00:01', '0', '0000-00-00 00:00:00', '0', '*', '1');

-- ----------------------------
-- Table structure for `u1260_comprofiler`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler`;
CREATE TABLE `u1260_comprofiler` (
  `id` int(11) NOT NULL DEFAULT '0',
  `user_id` int(11) NOT NULL DEFAULT '0',
  `alias` varchar(150) DEFAULT NULL,
  `firstname` varchar(100) DEFAULT NULL,
  `middlename` varchar(100) DEFAULT NULL,
  `lastname` varchar(100) DEFAULT NULL,
  `hits` int(11) NOT NULL DEFAULT '0',
  `message_last_sent` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `message_number_sent` int(11) NOT NULL DEFAULT '0',
  `avatar` text,
  `avatarapproved` tinyint(4) NOT NULL DEFAULT '1',
  `canvas` text,
  `canvasapproved` tinyint(4) NOT NULL DEFAULT '1',
  `canvasposition` tinyint(4) NOT NULL DEFAULT '50',
  `approved` tinyint(4) NOT NULL DEFAULT '1',
  `confirmed` tinyint(4) NOT NULL DEFAULT '1',
  `lastupdatedate` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `registeripaddr` varchar(50) NOT NULL DEFAULT '',
  `cbactivation` varchar(50) NOT NULL DEFAULT '',
  `banned` tinyint(4) NOT NULL DEFAULT '0',
  `banneddate` datetime DEFAULT NULL,
  `unbanneddate` datetime DEFAULT NULL,
  `bannedby` int(11) DEFAULT NULL,
  `unbannedby` int(11) DEFAULT NULL,
  `bannedreason` mediumtext,
  `acceptedterms` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `cb_iscompany` tinyint(3) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `alias` (`alias`),
  KEY `apprconfbanid` (`approved`,`confirmed`,`banned`,`id`),
  KEY `avatappr_apr_conf_ban_avatar` (`avatarapproved`,`approved`,`confirmed`,`banned`,`avatar`(48)),
  KEY `lastupdatedate` (`lastupdatedate`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler
-- ----------------------------
INSERT INTO `u1260_comprofiler` VALUES ('641', '641', null, null, null, null, '0', '0000-00-00 00:00:00', '0', null, '1', null, '1', '50', '1', '1', '0000-00-00 00:00:00', '', '', '0', null, null, null, null, null, '0', null);
INSERT INTO `u1260_comprofiler` VALUES ('642', '642', null, null, null, null, '0', '0000-00-00 00:00:00', '0', null, '1', null, '1', '50', '1', '1', '0000-00-00 00:00:00', '', '', '0', null, null, null, null, null, '0', null);
INSERT INTO `u1260_comprofiler` VALUES ('643', '643', null, null, null, null, '0', '0000-00-00 00:00:00', '0', null, '1', null, '1', '50', '1', '1', '0000-00-00 00:00:00', '', '', '0', null, null, null, null, null, '0', null);
INSERT INTO `u1260_comprofiler` VALUES ('644', '644', null, null, null, null, '0', '0000-00-00 00:00:00', '0', null, '1', null, '1', '50', '1', '1', '0000-00-00 00:00:00', '', '', '0', null, null, null, null, null, '0', null);
INSERT INTO `u1260_comprofiler` VALUES ('645', '645', null, null, null, null, '0', '0000-00-00 00:00:00', '0', null, '1', null, '1', '50', '1', '1', '0000-00-00 00:00:00', '', '', '0', null, null, null, null, null, '0', null);

-- ----------------------------
-- Table structure for `u1260_comprofiler_fields`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler_fields`;
CREATE TABLE `u1260_comprofiler_fields` (
  `fieldid` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL DEFAULT '',
  `tablecolumns` text NOT NULL,
  `table` varchar(50) NOT NULL DEFAULT '#__comprofiler',
  `title` varchar(255) NOT NULL DEFAULT '',
  `description` mediumtext NOT NULL,
  `type` varchar(50) NOT NULL DEFAULT '',
  `maxlength` int(11) DEFAULT NULL,
  `size` int(11) DEFAULT NULL,
  `required` tinyint(4) DEFAULT '0',
  `tabid` int(11) DEFAULT NULL,
  `ordering` int(11) DEFAULT NULL,
  `cols` int(11) DEFAULT NULL,
  `rows` int(11) DEFAULT NULL,
  `value` varchar(50) DEFAULT NULL,
  `default` mediumtext,
  `published` tinyint(1) NOT NULL DEFAULT '1',
  `registration` tinyint(1) NOT NULL DEFAULT '0',
  `edit` tinyint(1) NOT NULL DEFAULT '1',
  `profile` tinyint(1) NOT NULL DEFAULT '1',
  `readonly` tinyint(1) NOT NULL DEFAULT '0',
  `searchable` tinyint(1) NOT NULL DEFAULT '0',
  `calculated` tinyint(1) NOT NULL DEFAULT '0',
  `sys` tinyint(4) NOT NULL DEFAULT '0',
  `pluginid` int(11) NOT NULL DEFAULT '0',
  `cssclass` varchar(255) DEFAULT NULL,
  `params` mediumtext,
  PRIMARY KEY (`fieldid`),
  KEY `tabid_pub_prof_order` (`tabid`,`published`,`profile`,`ordering`),
  KEY `readonly_published_tabid` (`readonly`,`published`,`tabid`),
  KEY `registration_published_order` (`registration`,`published`,`ordering`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler_fields
-- ----------------------------
INSERT INTO `u1260_comprofiler_fields` VALUES ('17', 'canvas', 'canvas,canvasapproved,canvasposition', '#__comprofiler', 'USER_CANVAS_IMAGE_TITLE', '', 'image', null, null, '0', '7', '1', null, null, null, null, '1', '0', '1', '4', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('24', 'connections', '', '#__comprofiler', '_UE_CONNECTION', '', 'connections', null, null, '0', '6', '1', null, null, null, null, '1', '0', '0', '2', '1', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('25', 'hits', 'hits', '#__comprofiler', '_UE_HITS', '_UE_HITS_DESC', 'counter', null, null, '0', '6', '2', null, null, null, null, '1', '0', '0', '2', '1', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('26', 'onlinestatus', '', '#__comprofiler', '_UE_ONLINESTATUS', '', 'status', null, null, '0', '20', '2', null, null, null, null, '1', '0', '0', '4', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('27', 'lastvisitDate', 'lastvisitDate', '#__users', '_UE_LASTONLINE', '', 'datetime', null, null, '0', '21', '2', null, null, null, null, '1', '0', '0', '2', '1', '0', '1', '1', '1', null, 'field_display_by=2');
INSERT INTO `u1260_comprofiler_fields` VALUES ('28', 'registerDate', 'registerDate', '#__users', '_UE_MEMBERSINCE', '', 'datetime', null, null, '0', '21', '1', null, null, null, null, '1', '0', '0', '2', '1', '0', '1', '1', '1', null, 'field_display_by=6');
INSERT INTO `u1260_comprofiler_fields` VALUES ('29', 'avatar', 'avatar,avatarapproved', '#__comprofiler', '_UE_IMAGE', '', 'image', null, null, '0', '20', '1', null, null, null, null, '1', '0', '1', '4', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('41', 'name', 'name', '#__users', '_UE_NAME', '_UE_REGWARN_NAME', 'predefined', null, null, '1', '11', '2', null, null, null, null, '1', '1', '1', '0', '0', '1', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('42', 'username', 'username', '#__users', '_UE_UNAME', '_UE_VALID_UNAME', 'predefined', null, null, '1', '11', '6', null, null, null, null, '1', '1', '1', '0', '0', '1', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('44', 'acceptedterms', 'acceptedterms', '#__comprofiler', 'USER_TERMS_AND_CONDITIONS_TITLE', '', 'terms', null, null, '0', '11', '12', null, null, null, null, '1', '0', '0', '0', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('45', 'formatname', '', '#__comprofiler', '_UE_FORMATNAME', '', 'formatname', null, null, '0', '11', '1', null, null, null, null, '1', '0', '0', '1', '1', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('46', 'firstname', 'firstname', '#__comprofiler', '_UE_YOUR_FNAME', '_UE_REGWARN_FNAME', 'predefined', null, null, '1', '11', '3', null, null, null, null, '0', '1', '1', '0', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('47', 'middlename', 'middlename', '#__comprofiler', '_UE_YOUR_MNAME', '_UE_REGWARN_MNAME', 'predefined', null, null, '0', '11', '4', null, null, null, null, '0', '1', '1', '0', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('48', 'lastname', 'lastname', '#__comprofiler', '_UE_YOUR_LNAME', '_UE_REGWARN_LNAME', 'predefined', null, null, '1', '11', '5', null, null, null, null, '0', '1', '1', '0', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('49', 'lastupdatedate', 'lastupdatedate', '#__comprofiler', '_UE_LASTUPDATEDON', '', 'datetime', null, null, '0', '21', '3', null, null, null, null, '1', '0', '0', '2', '1', '0', '1', '1', '1', null, 'field_display_by=2');
INSERT INTO `u1260_comprofiler_fields` VALUES ('50', 'email', 'email', '#__users', '_UE_EMAIL', '_UE_REGWARN_MAIL', 'primaryemailaddress', null, null, '1', '11', '8', null, null, null, null, '1', '1', '1', '0', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('51', 'password', 'password', '#__users', '_UE_PASS', '_UE_VALID_PASS', 'password', '50', null, '1', '11', '9', null, null, null, null, '1', '1', '1', '0', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('52', 'params', 'params', '#__users', '_UE_USERPARAMS', '', 'userparams', null, null, '0', '11', '10', null, null, null, null, '1', '0', '1', '0', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('53', 'pm', '', '#__comprofiler', '_UE_PM', '', 'pm', null, null, '0', '11', '11', null, null, null, null, '1', '0', '0', '0', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('54', 'alias', 'alias', '#__comprofiler', 'YOUR_PROFILE_URL', 'YOUR_PROFILE_URL_DESC', 'predefined', null, null, '0', '11', '7', null, null, null, null, '1', '0', '0', '0', '0', '0', '1', '1', '1', null, null);
INSERT INTO `u1260_comprofiler_fields` VALUES ('55', 'cb_iscompany', 'cb_iscompany', '#__comprofiler', 'isCompany', '', 'checkbox', null, null, '0', '11', '13', null, null, null, '', '1', '1', '1', '0', '0', '0', '0', '0', '1', '', '{\"fieldLayout\":\"\",\"fieldLayoutEdit\":\"\",\"fieldLayoutList\":\"\",\"fieldLayoutSearch\":\"\",\"fieldLayoutRegister\":\"\",\"fieldLayoutContentPlugins\":\"0\",\"fieldLayoutIcons\":\"\"}');

-- ----------------------------
-- Table structure for `u1260_comprofiler_field_values`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler_field_values`;
CREATE TABLE `u1260_comprofiler_field_values` (
  `fieldvalueid` int(11) NOT NULL AUTO_INCREMENT,
  `fieldid` int(11) NOT NULL DEFAULT '0',
  `fieldtitle` varchar(255) NOT NULL DEFAULT '',
  `fieldlabel` varchar(255) NOT NULL DEFAULT '',
  `fieldgroup` tinyint(1) NOT NULL DEFAULT '0',
  `ordering` int(11) NOT NULL DEFAULT '0',
  `sys` tinyint(4) NOT NULL DEFAULT '0',
  PRIMARY KEY (`fieldvalueid`),
  KEY `fieldid_ordering` (`fieldid`,`ordering`),
  KEY `fieldtitle_id` (`fieldtitle`,`fieldid`),
  KEY `fieldlabel_id` (`fieldlabel`,`fieldid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler_field_values
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_comprofiler_lists`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler_lists`;
CREATE TABLE `u1260_comprofiler_lists` (
  `listid` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '',
  `description` mediumtext,
  `published` tinyint(1) NOT NULL DEFAULT '0',
  `default` tinyint(1) NOT NULL DEFAULT '0',
  `viewaccesslevel` int(10) unsigned NOT NULL DEFAULT '0',
  `usergroupids` text,
  `ordering` int(11) NOT NULL DEFAULT '0',
  `params` mediumtext,
  PRIMARY KEY (`listid`),
  KEY `pub_ordering` (`published`,`ordering`),
  KEY `default_published` (`default`,`published`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler_lists
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_comprofiler_members`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler_members`;
CREATE TABLE `u1260_comprofiler_members` (
  `referenceid` int(11) NOT NULL DEFAULT '0',
  `memberid` int(11) NOT NULL DEFAULT '0',
  `accepted` tinyint(1) NOT NULL DEFAULT '1',
  `pending` tinyint(1) NOT NULL DEFAULT '0',
  `membersince` date NOT NULL DEFAULT '0000-00-00',
  `reason` mediumtext,
  `description` varchar(255) DEFAULT NULL,
  `type` mediumtext,
  PRIMARY KEY (`referenceid`,`memberid`),
  KEY `pamr` (`pending`,`accepted`,`memberid`,`referenceid`),
  KEY `aprm` (`accepted`,`pending`,`referenceid`,`memberid`),
  KEY `membrefid` (`memberid`,`referenceid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler_members
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_comprofiler_plugin`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler_plugin`;
CREATE TABLE `u1260_comprofiler_plugin` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL DEFAULT '',
  `element` varchar(100) NOT NULL DEFAULT '',
  `type` varchar(100) DEFAULT '',
  `folder` varchar(100) DEFAULT '',
  `viewaccesslevel` int(10) unsigned NOT NULL DEFAULT '0',
  `backend_menu` varchar(255) NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT '0',
  `published` tinyint(3) NOT NULL DEFAULT '0',
  `iscore` tinyint(3) NOT NULL DEFAULT '0',
  `client_id` tinyint(3) NOT NULL DEFAULT '0',
  `checked_out` int(11) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `params` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `element` (`element`),
  KEY `folder` (`folder`),
  KEY `idx_folder` (`published`,`client_id`,`viewaccesslevel`,`folder`),
  KEY `type_pub_order` (`type`,`published`,`ordering`)
) ENGINE=InnoDB AUTO_INCREMENT=505 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler_plugin
-- ----------------------------
INSERT INTO `u1260_comprofiler_plugin` VALUES ('1', 'CB Core', 'cb.core', 'user', 'plug_cbcore', '1', '', '1', '1', '1', '0', '0', '0000-00-00 00:00:00', '{\"version\":\"2.1.3\",\"name_style\":\"1\",\"name_format\":\"3\",\"date_format\":\"m\\/d\\/Y\",\"time_format\":\"H:i:s\",\"calendar_type\":\"2\",\"allow_email_display\":\"3\",\"allow_email_public\":\"0\",\"allow_email_replyto\":\"1\",\"allow_email\":\"1\",\"allow_website\":\"1\",\"allow_onlinestatus\":\"1\",\"icons_display\":\"3\",\"login_type\":\"0\",\"reg_admin_allowcbregistration\":\"0\",\"emailpass\":\"0\",\"reg_admin_approval\":\"0\",\"reg_confirmation\":\"1\",\"reg_username_checker\":\"0\",\"reg_ipaddress\":\"1\",\"reg_show_login_on_page\":\"0\",\"reg_email_name\":\"REGISTRATION_EMAIL_FROM_NAME\",\"reg_email_from\":\"\",\"reg_email_replyto\":\"\",\"reg_email_html\":\"0\",\"reg_pend_appr_sub\":\"YOUR_REGISTRATION_IS_PENDING_APPROVAL_SUBJECT\",\"reg_pend_appr_msg\":\"YOUR_REGISTRATION_IS_PENDING_APPROVAL_MESSAGE\",\"reg_welcome_sub\":\"YOUR_REGISTRATION_IS_APPROVED_SUBJECT\",\"reg_welcome_msg\":\"YOUR_REGISTRATION_IS_APPROVED_MESSAGE\",\"reg_layout\":\"flat\",\"reg_show_icons_explain\":\"0\",\"reg_title_img\":\"general\",\"reg_intro_msg\":\"REGISTRATION_GREETING\",\"reg_conclusion_msg\":\"REGISTRATION_CONCLUSION\",\"reg_first_visit_url\":\"index.php?option=com_comprofiler&view=userprofile\",\"usernameedit\":\"1\",\"usernamefallback\":\"name\",\"adminrequiredfields\":\"1\",\"profile_viewaccesslevel\":\"2\",\"maxEmailsPerHr\":\"10\",\"profile_recordviews\":\"1\",\"minHitsInterval\":\"60\",\"templatedir\":\"default\",\"use_divs\":\"1\",\"left2colsWidth\":\"40\",\"left3colsWidth\":\"32\",\"right3colsWidth\":\"32\",\"showEmptyTabs\":\"1\",\"showEmptyFields\":\"1\",\"emptyFieldsText\":\"-\",\"frontend_userparams\":\"1\",\"profile_edit_layout\":\"tabbed\",\"profile_edit_show_icons_explain\":\"0\",\"html_filter_allowed_tags\":\"\",\"conversiontype\":\"0\",\"avatarResizeAlways\":\"1\",\"avatarHeight\":\"500\",\"avatarWidth\":\"200\",\"avatarSize\":\"2000\",\"thumbHeight\":\"86\",\"thumbWidth\":\"60\",\"avatarMaintainRatio\":\"1\",\"moderator_viewaccesslevel\":\"3\",\"allowModUserApproval\":\"1\",\"moderatorEmail\":\"1\",\"allowUserReports\":\"1\",\"avatarUploadApproval\":\"1\",\"allowModeratorsUserEdit\":\"0\",\"allowUserBanning\":\"1\",\"allowConnections\":\"1\",\"connectionDisplay\":\"0\",\"connectionPath\":\"1\",\"useMutualConnections\":\"1\",\"conNotifyType\":\"0\",\"autoAddConnections\":\"1\",\"connection_categories\":\"Friend\\r\\nCo Worker\\r\\nFamily\",\"translations_debug\":\"0\",\"enableSpoofCheck\":\"1\",\"noVersionCheck\":\"0\",\"pluginVersionCheck\":\"1\",\"installFromWeb\":\"1\",\"sendemails\":\"1\",\"templateBootstrap\":\"1\",\"BootstrapOffWarning\":\"\",\"templateFontawesme\":\"1\",\"FontawesomeOffWarning\":\"\",\"jsJquery\":\"1\",\"jQueryOffWarning\":\"\",\"jsJqueryMigrate\":\"1\",\"jQueryMigrateOffWarning\":\"\",\"footerfWarning\":\"\"}');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('2', 'CB Connections', 'cb.connections', 'user', 'plug_cbconnections', '1', '', '3', '1', '1', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('7', 'Default', 'default', 'templates', 'default', '1', '', '1', '1', '1', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('13', 'Default language (English)', 'default_language', 'language', 'default_language', '1', '', '1', '1', '1', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('14', 'CB Menu', 'cb.menu', 'user', 'plug_cbmenu', '1', '', '2', '1', '1', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('15', 'Private Message System', 'pms.mypmspro', 'user', 'plug_pms_mypmspro', '1', '', '8', '0', '1', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('17', 'CB Articles', 'cbarticles', 'user', 'plug_cbarticles', '1', '', '8', '1', '1', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('18', 'CB Forums', 'cbforums', 'user', 'plug_cbforums', '1', '', '9', '1', '1', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('19', 'CB Blogs', 'cbblogs', 'user', 'plug_cbblogs', '1', '', '10', '1', '1', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('500', 'Jobs Factory Plugin - Google Maps', 'jobs_googlemap.plugin', 'user', 'plug_jobs_googlemap', '0', '', '99', '1', '0', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('501', 'Jobs Factory - My Applications', 'jobs_my_applications.plugin', 'user', 'plug_jobs_my_applications', '0', '', '99', '1', '0', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('502', 'Jobs Factory - My Jobs', 'jobs_my_jobs.plugin', 'user', 'plug_jobs_my_jobs', '0', '', '99', '1', '0', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('503', 'Jobs Factory - My TaskPad', 'jobs_my_taskpad.plugin', 'user', 'plug_jobs_my_taskpad', '0', '', '99', '1', '0', '0', '0', '0000-00-00 00:00:00', '');
INSERT INTO `u1260_comprofiler_plugin` VALUES ('504', 'Jobs Factory - My Watchlist', 'jobs_my_watchlist.plugin', 'user', 'plug_jobs_my_watchlist', '0', '', '99', '1', '0', '0', '0', '0000-00-00 00:00:00', '');

-- ----------------------------
-- Table structure for `u1260_comprofiler_plugin_blogs`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler_plugin_blogs`;
CREATE TABLE `u1260_comprofiler_plugin_blogs` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `user` int(11) NOT NULL DEFAULT '0',
  `title` varchar(255) NOT NULL DEFAULT '',
  `blog_intro` text,
  `blog_full` text,
  `category` varchar(255) NOT NULL DEFAULT '',
  `created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `access` int(11) NOT NULL DEFAULT '0',
  `published` tinyint(1) NOT NULL DEFAULT '0',
  `ordering` int(11) NOT NULL DEFAULT '99999',
  PRIMARY KEY (`id`),
  KEY `published` (`published`),
  KEY `user` (`user`),
  KEY `access` (`access`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler_plugin_blogs
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_comprofiler_ratings`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler_ratings`;
CREATE TABLE `u1260_comprofiler_ratings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL DEFAULT '0',
  `type` varchar(255) NOT NULL DEFAULT 'field',
  `item` int(11) NOT NULL DEFAULT '0',
  `target` int(11) NOT NULL DEFAULT '0',
  `rating` float NOT NULL DEFAULT '0',
  `ip_address` varchar(255) DEFAULT NULL,
  `date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler_ratings
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_comprofiler_sessions`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler_sessions`;
CREATE TABLE `u1260_comprofiler_sessions` (
  `username` varchar(50) NOT NULL DEFAULT '',
  `userid` int(11) unsigned NOT NULL DEFAULT '0',
  `ui` tinyint(4) NOT NULL DEFAULT '0',
  `incoming_ip` varchar(39) NOT NULL DEFAULT '',
  `client_ip` varchar(39) NOT NULL DEFAULT '',
  `session_id` varchar(33) NOT NULL DEFAULT '',
  `session_data` mediumtext NOT NULL,
  `expiry_time` int(14) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`session_id`),
  KEY `expiry_time` (`expiry_time`),
  KEY `userid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler_sessions
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_comprofiler_tabs`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler_tabs`;
CREATE TABLE `u1260_comprofiler_tabs` (
  `tabid` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(50) NOT NULL DEFAULT '',
  `description` text,
  `ordering` int(11) NOT NULL DEFAULT '0',
  `ordering_edit` int(11) NOT NULL DEFAULT '10',
  `ordering_register` int(11) NOT NULL DEFAULT '10',
  `width` varchar(10) NOT NULL DEFAULT '.5',
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `pluginclass` varchar(255) DEFAULT NULL,
  `pluginid` int(11) DEFAULT NULL,
  `fields` tinyint(1) NOT NULL DEFAULT '1',
  `params` mediumtext,
  `sys` tinyint(4) NOT NULL DEFAULT '0',
  `displaytype` varchar(255) NOT NULL DEFAULT '',
  `position` varchar(255) NOT NULL DEFAULT '',
  `viewaccesslevel` int(10) unsigned NOT NULL DEFAULT '0',
  `cssclass` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`tabid`),
  KEY `pluginclass` (`pluginclass`),
  KEY `enabled_position_ordering` (`enabled`,`position`,`ordering`),
  KEY `orderedit_enabled_pos_order` (`enabled`,`ordering_edit`,`position`,`ordering`),
  KEY `orderreg_enabled_pos_order` (`enabled`,`ordering_register`,`position`,`ordering`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler_tabs
-- ----------------------------
INSERT INTO `u1260_comprofiler_tabs` VALUES ('6', 'USER_STATISTICS_TITLE', '', '1', '10', '10', '.5', '1', 'getStatsTab', '1', '1', null, '1', 'html', 'canvas_stats', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('7', 'USER_CANVAS_TITLE', '', '3', '11', '11', '1', '1', 'getCanvasTab', '1', '1', null, '1', 'html', 'canvas_background', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('8', 'BLOGS_TITLE', '', '5', '10', '10', '1', '1', 'cbblogsTab', '19', '0', null, '1', 'menu', 'canvas_main_middle', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('9', 'FORUMS_TITLE', '', '6', '10', '10', '1', '0', 'cbforumsTab', '18', '0', null, '1', 'menu', 'canvas_main_middle', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('10', 'ARTICLES_TITLE', '', '4', '10', '10', '1', '1', 'cbarticlesTab', '17', '0', null, '1', 'menu', 'canvas_main_middle', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('11', '_UE_CONTACT_INFO_HEADER', '', '2', '10', '10', '1', '1', 'getContactTab', '1', '1', null, '1', 'menu', 'canvas_main_middle', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('15', '_UE_CONNECTION', '', '8', '10', '10', '1', '1', 'getConnectionTab', '2', '0', null, '1', 'menunested', 'canvas_main_middle', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('17', '_UE_MENU', '', '7', '10', '10', '1', '1', 'getMenuTab', '14', '0', null, '1', 'html', 'canvas_menu', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('18', '_UE_CONNECTIONPATHS', '', '9', '10', '10', '1', '1', 'getConnectionPathsTab', '2', '0', null, '1', 'html', 'cb_head', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('19', '_UE_PROFILE_PAGE_TITLE', '', '10', '10', '10', '1', '1', 'getPageTitleTab', '1', '1', null, '1', 'html', 'canvas_title', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('20', '_UE_PORTRAIT', '', '12', '11', '11', '1', '1', 'getPortraitTab', '1', '1', null, '1', 'html', 'canvas_photo', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('21', '_UE_USER_STATUS', '', '13', '10', '10', '.5', '1', 'getStatusTab', '14', '1', null, '1', 'html', 'canvas_main_right', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('22', '_UE_PMSTAB', '', '11', '10', '10', '.5', '0', 'getmypmsproTab', '15', '0', null, '1', 'menunested', 'canvas_main_middle', '1', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('23', 'Jobs Factory - Google Map', null, '14', '10', '10', '.5', '1', 'getjobsmymap', '500', '0', null, '0', 'tab', 'cb_tabmain', '2', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('24', 'Jobs Factory - My applications', null, '15', '10', '10', '.5', '1', 'getmyapplicationsTab', '501', '0', null, '0', 'tab', 'cb_tabmain', '2', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('25', 'Jobs Factory - My Jobs', null, '16', '10', '10', '.5', '1', 'getmyjobsTab', '502', '0', null, '0', 'tab', 'cb_tabmain', '2', null);
INSERT INTO `u1260_comprofiler_tabs` VALUES ('26', 'Jobs Factory - My TaskPad', '', '18', '10', '10', '.5', '1', 'myjobsTaskPad', '503', '0', null, '0', 'div', 'canvas_main_middle', '2', '');
INSERT INTO `u1260_comprofiler_tabs` VALUES ('27', 'Jobs Factory - My Watchlist', null, '17', '10', '10', '.5', '1', 'getmyjobswatchlistTab', '504', '0', null, '0', 'tab', 'cb_tabmain', '2', null);

-- ----------------------------
-- Table structure for `u1260_comprofiler_userreports`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler_userreports`;
CREATE TABLE `u1260_comprofiler_userreports` (
  `reportid` int(11) NOT NULL AUTO_INCREMENT,
  `reporteduser` int(11) NOT NULL DEFAULT '0',
  `reportedbyuser` int(11) NOT NULL DEFAULT '0',
  `reportedondate` date NOT NULL DEFAULT '0000-00-00',
  `reportexplaination` text NOT NULL,
  `reportedstatus` tinyint(4) NOT NULL DEFAULT '0',
  PRIMARY KEY (`reportid`),
  KEY `status_user_date` (`reportedstatus`,`reporteduser`,`reportedondate`),
  KEY `reportedbyuser_ondate` (`reportedbyuser`,`reportedondate`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler_userreports
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_comprofiler_views`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_comprofiler_views`;
CREATE TABLE `u1260_comprofiler_views` (
  `viewer_id` int(11) NOT NULL DEFAULT '0',
  `profile_id` int(11) NOT NULL DEFAULT '0',
  `lastip` varchar(50) NOT NULL DEFAULT '',
  `lastview` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `viewscount` int(11) NOT NULL DEFAULT '0',
  `vote` tinyint(3) DEFAULT NULL,
  `lastvote` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`viewer_id`,`profile_id`,`lastip`),
  KEY `lastview` (`lastview`),
  KEY `profile_id_lastview` (`profile_id`,`lastview`,`viewer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- ----------------------------
-- Records of u1260_comprofiler_views
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_contact_details`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_contact_details`;
CREATE TABLE `u1260_contact_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alias` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `con_position` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` mediumtext COLLATE utf8mb4_unicode_ci,
  `suburb` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postcode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telephone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fax` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `misc` longtext COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_to` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `default_con` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `published` tinyint(1) NOT NULL DEFAULT '0',
  `checked_out` int(10) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `ordering` int(11) NOT NULL DEFAULT '0',
  `params` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int(11) NOT NULL DEFAULT '0',
  `catid` int(11) NOT NULL DEFAULT '0',
  `access` int(10) unsigned NOT NULL DEFAULT '0',
  `mobile` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `webpage` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sortname1` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sortname2` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sortname3` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `language` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `created_by` int(10) unsigned NOT NULL DEFAULT '0',
  `created_by_alias` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_by` int(10) unsigned NOT NULL DEFAULT '0',
  `metakey` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadesc` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadata` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `featured` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT 'Set if article is featured.',
  `xreference` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'A reference to enable linkages to external data sets.',
  `publish_up` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_down` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `version` int(10) unsigned NOT NULL DEFAULT '1',
  `hits` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_access` (`access`),
  KEY `idx_checkout` (`checked_out`),
  KEY `idx_state` (`published`),
  KEY `idx_catid` (`catid`),
  KEY `idx_createdby` (`created_by`),
  KEY `idx_featured_catid` (`featured`,`catid`),
  KEY `idx_language` (`language`),
  KEY `idx_xreference` (`xreference`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_contact_details
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_content`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_content`;
CREATE TABLE `u1260_content` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `asset_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'FK to the #__assets table.',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `alias` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `introtext` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `fulltext` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` tinyint(3) NOT NULL DEFAULT '0',
  `catid` int(10) unsigned NOT NULL DEFAULT '0',
  `created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `created_by` int(10) unsigned NOT NULL DEFAULT '0',
  `created_by_alias` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_by` int(10) unsigned NOT NULL DEFAULT '0',
  `checked_out` int(10) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_up` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_down` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `images` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `urls` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attribs` varchar(5120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `version` int(10) unsigned NOT NULL DEFAULT '1',
  `ordering` int(11) NOT NULL DEFAULT '0',
  `metakey` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadesc` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `access` int(10) unsigned NOT NULL DEFAULT '0',
  `hits` int(10) unsigned NOT NULL DEFAULT '0',
  `metadata` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `featured` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT 'Set if article is featured.',
  `language` char(7) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The language code for the article.',
  `xreference` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `idx_access` (`access`),
  KEY `idx_checkout` (`checked_out`),
  KEY `idx_state` (`state`),
  KEY `idx_catid` (`catid`),
  KEY `idx_createdby` (`created_by`),
  KEY `idx_featured_catid` (`featured`,`catid`),
  KEY `idx_language` (`language`),
  KEY `idx_xreference` (`xreference`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_content
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_contentitem_tag_map`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_contentitem_tag_map`;
CREATE TABLE `u1260_contentitem_tag_map` (
  `type_alias` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `core_content_id` int(10) unsigned NOT NULL COMMENT 'PK from the core content table',
  `content_item_id` int(11) NOT NULL COMMENT 'PK from the content type table',
  `tag_id` int(10) unsigned NOT NULL COMMENT 'PK from the tag table',
  `tag_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Date of most recent save for this tag-item',
  `type_id` mediumint(8) NOT NULL COMMENT 'PK from the content_type table',
  UNIQUE KEY `uc_ItemnameTagid` (`type_id`,`content_item_id`,`tag_id`),
  KEY `idx_tag_type` (`tag_id`,`type_id`),
  KEY `idx_date_id` (`tag_date`,`tag_id`),
  KEY `idx_core_content_id` (`core_content_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Maps items from content tables to tags';

-- ----------------------------
-- Records of u1260_contentitem_tag_map
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_content_frontpage`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_content_frontpage`;
CREATE TABLE `u1260_content_frontpage` (
  `content_id` int(11) NOT NULL DEFAULT '0',
  `ordering` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`content_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_content_frontpage
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_content_rating`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_content_rating`;
CREATE TABLE `u1260_content_rating` (
  `content_id` int(11) NOT NULL DEFAULT '0',
  `rating_sum` int(10) unsigned NOT NULL DEFAULT '0',
  `rating_count` int(10) unsigned NOT NULL DEFAULT '0',
  `lastip` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`content_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_content_rating
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_content_types`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_content_types`;
CREATE TABLE `u1260_content_types` (
  `type_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `type_alias` varchar(400) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `table` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `rules` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `field_mappings` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `router` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `content_history_options` varchar(5120) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'JSON string for com_contenthistory options',
  PRIMARY KEY (`type_id`),
  KEY `idx_alias` (`type_alias`(100))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_content_types
-- ----------------------------
INSERT INTO `u1260_content_types` VALUES ('1', 'Article', 'com_content.article', '{\"special\":{\"dbtable\":\"#__content\",\"key\":\"id\",\"type\":\"Content\",\"prefix\":\"JTable\",\"config\":\"array()\"},\"common\":{\"dbtable\":\"#__ucm_content\",\"key\":\"ucm_id\",\"type\":\"Corecontent\",\"prefix\":\"JTable\",\"config\":\"array()\"}}', '', '{\"common\":{\"core_content_item_id\":\"id\",\"core_title\":\"title\",\"core_state\":\"state\",\"core_alias\":\"alias\",\"core_created_time\":\"created\",\"core_modified_time\":\"modified\",\"core_body\":\"introtext\", \"core_hits\":\"hits\",\"core_publish_up\":\"publish_up\",\"core_publish_down\":\"publish_down\",\"core_access\":\"access\", \"core_params\":\"attribs\", \"core_featured\":\"featured\", \"core_metadata\":\"metadata\", \"core_language\":\"language\", \"core_images\":\"images\", \"core_urls\":\"urls\", \"core_version\":\"version\", \"core_ordering\":\"ordering\", \"core_metakey\":\"metakey\", \"core_metadesc\":\"metadesc\", \"core_catid\":\"catid\", \"core_xreference\":\"xreference\", \"asset_id\":\"asset_id\"}, \"special\":{\"fulltext\":\"fulltext\"}}', 'ContentHelperRoute::getArticleRoute', '{\"formFile\":\"administrator\\/components\\/com_content\\/models\\/forms\\/article.xml\", \"hideFields\":[\"asset_id\",\"checked_out\",\"checked_out_time\",\"version\"],\"ignoreChanges\":[\"modified_by\", \"modified\", \"checked_out\", \"checked_out_time\", \"version\", \"hits\"],\"convertToInt\":[\"publish_up\", \"publish_down\", \"featured\", \"ordering\"],\"displayLookup\":[{\"sourceColumn\":\"catid\",\"targetTable\":\"#__categories\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"},{\"sourceColumn\":\"created_by\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"access\",\"targetTable\":\"#__viewlevels\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"},{\"sourceColumn\":\"modified_by\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"} ]}');
INSERT INTO `u1260_content_types` VALUES ('2', 'Contact', 'com_contact.contact', '{\"special\":{\"dbtable\":\"#__contact_details\",\"key\":\"id\",\"type\":\"Contact\",\"prefix\":\"ContactTable\",\"config\":\"array()\"},\"common\":{\"dbtable\":\"#__ucm_content\",\"key\":\"ucm_id\",\"type\":\"Corecontent\",\"prefix\":\"JTable\",\"config\":\"array()\"}}', '', '{\"common\":{\"core_content_item_id\":\"id\",\"core_title\":\"name\",\"core_state\":\"published\",\"core_alias\":\"alias\",\"core_created_time\":\"created\",\"core_modified_time\":\"modified\",\"core_body\":\"address\", \"core_hits\":\"hits\",\"core_publish_up\":\"publish_up\",\"core_publish_down\":\"publish_down\",\"core_access\":\"access\", \"core_params\":\"params\", \"core_featured\":\"featured\", \"core_metadata\":\"metadata\", \"core_language\":\"language\", \"core_images\":\"image\", \"core_urls\":\"webpage\", \"core_version\":\"version\", \"core_ordering\":\"ordering\", \"core_metakey\":\"metakey\", \"core_metadesc\":\"metadesc\", \"core_catid\":\"catid\", \"core_xreference\":\"xreference\", \"asset_id\":\"null\"}, \"special\":{\"con_position\":\"con_position\",\"suburb\":\"suburb\",\"state\":\"state\",\"country\":\"country\",\"postcode\":\"postcode\",\"telephone\":\"telephone\",\"fax\":\"fax\",\"misc\":\"misc\",\"email_to\":\"email_to\",\"default_con\":\"default_con\",\"user_id\":\"user_id\",\"mobile\":\"mobile\",\"sortname1\":\"sortname1\",\"sortname2\":\"sortname2\",\"sortname3\":\"sortname3\"}}', 'ContactHelperRoute::getContactRoute', '{\"formFile\":\"administrator\\/components\\/com_contact\\/models\\/forms\\/contact.xml\",\"hideFields\":[\"default_con\",\"checked_out\",\"checked_out_time\",\"version\",\"xreference\"],\"ignoreChanges\":[\"modified_by\", \"modified\", \"checked_out\", \"checked_out_time\", \"version\", \"hits\"],\"convertToInt\":[\"publish_up\", \"publish_down\", \"featured\", \"ordering\"], \"displayLookup\":[ {\"sourceColumn\":\"created_by\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"catid\",\"targetTable\":\"#__categories\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"},{\"sourceColumn\":\"modified_by\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"access\",\"targetTable\":\"#__viewlevels\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"},{\"sourceColumn\":\"user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"} ] }');
INSERT INTO `u1260_content_types` VALUES ('3', 'Newsfeed', 'com_newsfeeds.newsfeed', '{\"special\":{\"dbtable\":\"#__newsfeeds\",\"key\":\"id\",\"type\":\"Newsfeed\",\"prefix\":\"NewsfeedsTable\",\"config\":\"array()\"},\"common\":{\"dbtable\":\"#__ucm_content\",\"key\":\"ucm_id\",\"type\":\"Corecontent\",\"prefix\":\"JTable\",\"config\":\"array()\"}}', '', '{\"common\":{\"core_content_item_id\":\"id\",\"core_title\":\"name\",\"core_state\":\"published\",\"core_alias\":\"alias\",\"core_created_time\":\"created\",\"core_modified_time\":\"modified\",\"core_body\":\"description\", \"core_hits\":\"hits\",\"core_publish_up\":\"publish_up\",\"core_publish_down\":\"publish_down\",\"core_access\":\"access\", \"core_params\":\"params\", \"core_featured\":\"featured\", \"core_metadata\":\"metadata\", \"core_language\":\"language\", \"core_images\":\"images\", \"core_urls\":\"link\", \"core_version\":\"version\", \"core_ordering\":\"ordering\", \"core_metakey\":\"metakey\", \"core_metadesc\":\"metadesc\", \"core_catid\":\"catid\", \"core_xreference\":\"xreference\", \"asset_id\":\"null\"}, \"special\":{\"numarticles\":\"numarticles\",\"cache_time\":\"cache_time\",\"rtl\":\"rtl\"}}', 'NewsfeedsHelperRoute::getNewsfeedRoute', '{\"formFile\":\"administrator\\/components\\/com_newsfeeds\\/models\\/forms\\/newsfeed.xml\",\"hideFields\":[\"asset_id\",\"checked_out\",\"checked_out_time\",\"version\"],\"ignoreChanges\":[\"modified_by\", \"modified\", \"checked_out\", \"checked_out_time\", \"version\", \"hits\"],\"convertToInt\":[\"publish_up\", \"publish_down\", \"featured\", \"ordering\"],\"displayLookup\":[{\"sourceColumn\":\"catid\",\"targetTable\":\"#__categories\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"},{\"sourceColumn\":\"created_by\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"access\",\"targetTable\":\"#__viewlevels\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"},{\"sourceColumn\":\"modified_by\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"} ]}');
INSERT INTO `u1260_content_types` VALUES ('4', 'User', 'com_users.user', '{\"special\":{\"dbtable\":\"#__users\",\"key\":\"id\",\"type\":\"User\",\"prefix\":\"JTable\",\"config\":\"array()\"},\"common\":{\"dbtable\":\"#__ucm_content\",\"key\":\"ucm_id\",\"type\":\"Corecontent\",\"prefix\":\"JTable\",\"config\":\"array()\"}}', '', '{\"common\":{\"core_content_item_id\":\"id\",\"core_title\":\"name\",\"core_state\":\"null\",\"core_alias\":\"username\",\"core_created_time\":\"registerdate\",\"core_modified_time\":\"lastvisitDate\",\"core_body\":\"null\", \"core_hits\":\"null\",\"core_publish_up\":\"null\",\"core_publish_down\":\"null\",\"access\":\"null\", \"core_params\":\"params\", \"core_featured\":\"null\", \"core_metadata\":\"null\", \"core_language\":\"null\", \"core_images\":\"null\", \"core_urls\":\"null\", \"core_version\":\"null\", \"core_ordering\":\"null\", \"core_metakey\":\"null\", \"core_metadesc\":\"null\", \"core_catid\":\"null\", \"core_xreference\":\"null\", \"asset_id\":\"null\"}, \"special\":{}}', 'UsersHelperRoute::getUserRoute', '');
INSERT INTO `u1260_content_types` VALUES ('5', 'Article Category', 'com_content.category', '{\"special\":{\"dbtable\":\"#__categories\",\"key\":\"id\",\"type\":\"Category\",\"prefix\":\"JTable\",\"config\":\"array()\"},\"common\":{\"dbtable\":\"#__ucm_content\",\"key\":\"ucm_id\",\"type\":\"Corecontent\",\"prefix\":\"JTable\",\"config\":\"array()\"}}', '', '{\"common\":{\"core_content_item_id\":\"id\",\"core_title\":\"title\",\"core_state\":\"published\",\"core_alias\":\"alias\",\"core_created_time\":\"created_time\",\"core_modified_time\":\"modified_time\",\"core_body\":\"description\", \"core_hits\":\"hits\",\"core_publish_up\":\"null\",\"core_publish_down\":\"null\",\"core_access\":\"access\", \"core_params\":\"params\", \"core_featured\":\"null\", \"core_metadata\":\"metadata\", \"core_language\":\"language\", \"core_images\":\"null\", \"core_urls\":\"null\", \"core_version\":\"version\", \"core_ordering\":\"null\", \"core_metakey\":\"metakey\", \"core_metadesc\":\"metadesc\", \"core_catid\":\"parent_id\", \"core_xreference\":\"null\", \"asset_id\":\"asset_id\"}, \"special\":{\"parent_id\":\"parent_id\",\"lft\":\"lft\",\"rgt\":\"rgt\",\"level\":\"level\",\"path\":\"path\",\"extension\":\"extension\",\"note\":\"note\"}}', 'ContentHelperRoute::getCategoryRoute', '{\"formFile\":\"administrator\\/components\\/com_categories\\/models\\/forms\\/category.xml\", \"hideFields\":[\"asset_id\",\"checked_out\",\"checked_out_time\",\"version\",\"lft\",\"rgt\",\"level\",\"path\",\"extension\"], \"ignoreChanges\":[\"modified_user_id\", \"modified_time\", \"checked_out\", \"checked_out_time\", \"version\", \"hits\", \"path\"],\"convertToInt\":[\"publish_up\", \"publish_down\"], \"displayLookup\":[{\"sourceColumn\":\"created_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"access\",\"targetTable\":\"#__viewlevels\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"},{\"sourceColumn\":\"modified_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"parent_id\",\"targetTable\":\"#__categories\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"}]}');
INSERT INTO `u1260_content_types` VALUES ('6', 'Contact Category', 'com_contact.category', '{\"special\":{\"dbtable\":\"#__categories\",\"key\":\"id\",\"type\":\"Category\",\"prefix\":\"JTable\",\"config\":\"array()\"},\"common\":{\"dbtable\":\"#__ucm_content\",\"key\":\"ucm_id\",\"type\":\"Corecontent\",\"prefix\":\"JTable\",\"config\":\"array()\"}}', '', '{\"common\":{\"core_content_item_id\":\"id\",\"core_title\":\"title\",\"core_state\":\"published\",\"core_alias\":\"alias\",\"core_created_time\":\"created_time\",\"core_modified_time\":\"modified_time\",\"core_body\":\"description\", \"core_hits\":\"hits\",\"core_publish_up\":\"null\",\"core_publish_down\":\"null\",\"core_access\":\"access\", \"core_params\":\"params\", \"core_featured\":\"null\", \"core_metadata\":\"metadata\", \"core_language\":\"language\", \"core_images\":\"null\", \"core_urls\":\"null\", \"core_version\":\"version\", \"core_ordering\":\"null\", \"core_metakey\":\"metakey\", \"core_metadesc\":\"metadesc\", \"core_catid\":\"parent_id\", \"core_xreference\":\"null\", \"asset_id\":\"asset_id\"}, \"special\":{\"parent_id\":\"parent_id\",\"lft\":\"lft\",\"rgt\":\"rgt\",\"level\":\"level\",\"path\":\"path\",\"extension\":\"extension\",\"note\":\"note\"}}', 'ContactHelperRoute::getCategoryRoute', '{\"formFile\":\"administrator\\/components\\/com_categories\\/models\\/forms\\/category.xml\", \"hideFields\":[\"asset_id\",\"checked_out\",\"checked_out_time\",\"version\",\"lft\",\"rgt\",\"level\",\"path\",\"extension\"], \"ignoreChanges\":[\"modified_user_id\", \"modified_time\", \"checked_out\", \"checked_out_time\", \"version\", \"hits\", \"path\"],\"convertToInt\":[\"publish_up\", \"publish_down\"], \"displayLookup\":[{\"sourceColumn\":\"created_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"access\",\"targetTable\":\"#__viewlevels\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"},{\"sourceColumn\":\"modified_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"parent_id\",\"targetTable\":\"#__categories\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"}]}');
INSERT INTO `u1260_content_types` VALUES ('7', 'Newsfeeds Category', 'com_newsfeeds.category', '{\"special\":{\"dbtable\":\"#__categories\",\"key\":\"id\",\"type\":\"Category\",\"prefix\":\"JTable\",\"config\":\"array()\"},\"common\":{\"dbtable\":\"#__ucm_content\",\"key\":\"ucm_id\",\"type\":\"Corecontent\",\"prefix\":\"JTable\",\"config\":\"array()\"}}', '', '{\"common\":{\"core_content_item_id\":\"id\",\"core_title\":\"title\",\"core_state\":\"published\",\"core_alias\":\"alias\",\"core_created_time\":\"created_time\",\"core_modified_time\":\"modified_time\",\"core_body\":\"description\", \"core_hits\":\"hits\",\"core_publish_up\":\"null\",\"core_publish_down\":\"null\",\"core_access\":\"access\", \"core_params\":\"params\", \"core_featured\":\"null\", \"core_metadata\":\"metadata\", \"core_language\":\"language\", \"core_images\":\"null\", \"core_urls\":\"null\", \"core_version\":\"version\", \"core_ordering\":\"null\", \"core_metakey\":\"metakey\", \"core_metadesc\":\"metadesc\", \"core_catid\":\"parent_id\", \"core_xreference\":\"null\", \"asset_id\":\"asset_id\"}, \"special\":{\"parent_id\":\"parent_id\",\"lft\":\"lft\",\"rgt\":\"rgt\",\"level\":\"level\",\"path\":\"path\",\"extension\":\"extension\",\"note\":\"note\"}}', 'NewsfeedsHelperRoute::getCategoryRoute', '{\"formFile\":\"administrator\\/components\\/com_categories\\/models\\/forms\\/category.xml\", \"hideFields\":[\"asset_id\",\"checked_out\",\"checked_out_time\",\"version\",\"lft\",\"rgt\",\"level\",\"path\",\"extension\"], \"ignoreChanges\":[\"modified_user_id\", \"modified_time\", \"checked_out\", \"checked_out_time\", \"version\", \"hits\", \"path\"],\"convertToInt\":[\"publish_up\", \"publish_down\"], \"displayLookup\":[{\"sourceColumn\":\"created_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"access\",\"targetTable\":\"#__viewlevels\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"},{\"sourceColumn\":\"modified_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"parent_id\",\"targetTable\":\"#__categories\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"}]}');
INSERT INTO `u1260_content_types` VALUES ('8', 'Tag', 'com_tags.tag', '{\"special\":{\"dbtable\":\"#__tags\",\"key\":\"tag_id\",\"type\":\"Tag\",\"prefix\":\"TagsTable\",\"config\":\"array()\"},\"common\":{\"dbtable\":\"#__ucm_content\",\"key\":\"ucm_id\",\"type\":\"Corecontent\",\"prefix\":\"JTable\",\"config\":\"array()\"}}', '', '{\"common\":{\"core_content_item_id\":\"id\",\"core_title\":\"title\",\"core_state\":\"published\",\"core_alias\":\"alias\",\"core_created_time\":\"created_time\",\"core_modified_time\":\"modified_time\",\"core_body\":\"description\", \"core_hits\":\"hits\",\"core_publish_up\":\"null\",\"core_publish_down\":\"null\",\"core_access\":\"access\", \"core_params\":\"params\", \"core_featured\":\"featured\", \"core_metadata\":\"metadata\", \"core_language\":\"language\", \"core_images\":\"images\", \"core_urls\":\"urls\", \"core_version\":\"version\", \"core_ordering\":\"null\", \"core_metakey\":\"metakey\", \"core_metadesc\":\"metadesc\", \"core_catid\":\"null\", \"core_xreference\":\"null\", \"asset_id\":\"null\"}, \"special\":{\"parent_id\":\"parent_id\",\"lft\":\"lft\",\"rgt\":\"rgt\",\"level\":\"level\",\"path\":\"path\"}}', 'TagsHelperRoute::getTagRoute', '{\"formFile\":\"administrator\\/components\\/com_tags\\/models\\/forms\\/tag.xml\", \"hideFields\":[\"checked_out\",\"checked_out_time\",\"version\", \"lft\", \"rgt\", \"level\", \"path\", \"urls\", \"publish_up\", \"publish_down\"],\"ignoreChanges\":[\"modified_user_id\", \"modified_time\", \"checked_out\", \"checked_out_time\", \"version\", \"hits\", \"path\"],\"convertToInt\":[\"publish_up\", \"publish_down\"], \"displayLookup\":[{\"sourceColumn\":\"created_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"}, {\"sourceColumn\":\"access\",\"targetTable\":\"#__viewlevels\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"}, {\"sourceColumn\":\"modified_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"}]}');
INSERT INTO `u1260_content_types` VALUES ('9', 'Banner', 'com_banners.banner', '{\"special\":{\"dbtable\":\"#__banners\",\"key\":\"id\",\"type\":\"Banner\",\"prefix\":\"BannersTable\",\"config\":\"array()\"},\"common\":{\"dbtable\":\"#__ucm_content\",\"key\":\"ucm_id\",\"type\":\"Corecontent\",\"prefix\":\"JTable\",\"config\":\"array()\"}}', '', '{\"common\":{\"core_content_item_id\":\"id\",\"core_title\":\"name\",\"core_state\":\"published\",\"core_alias\":\"alias\",\"core_created_time\":\"created\",\"core_modified_time\":\"modified\",\"core_body\":\"description\", \"core_hits\":\"null\",\"core_publish_up\":\"publish_up\",\"core_publish_down\":\"publish_down\",\"core_access\":\"access\", \"core_params\":\"params\", \"core_featured\":\"null\", \"core_metadata\":\"metadata\", \"core_language\":\"language\", \"core_images\":\"images\", \"core_urls\":\"link\", \"core_version\":\"version\", \"core_ordering\":\"ordering\", \"core_metakey\":\"metakey\", \"core_metadesc\":\"metadesc\", \"core_catid\":\"catid\", \"core_xreference\":\"null\", \"asset_id\":\"null\"}, \"special\":{\"imptotal\":\"imptotal\", \"impmade\":\"impmade\", \"clicks\":\"clicks\", \"clickurl\":\"clickurl\", \"custombannercode\":\"custombannercode\", \"cid\":\"cid\", \"purchase_type\":\"purchase_type\", \"track_impressions\":\"track_impressions\", \"track_clicks\":\"track_clicks\"}}', '', '{\"formFile\":\"administrator\\/components\\/com_banners\\/models\\/forms\\/banner.xml\", \"hideFields\":[\"checked_out\",\"checked_out_time\",\"version\", \"reset\"],\"ignoreChanges\":[\"modified_by\", \"modified\", \"checked_out\", \"checked_out_time\", \"version\", \"imptotal\", \"impmade\", \"reset\"], \"convertToInt\":[\"publish_up\", \"publish_down\", \"ordering\"], \"displayLookup\":[{\"sourceColumn\":\"catid\",\"targetTable\":\"#__categories\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"}, {\"sourceColumn\":\"cid\",\"targetTable\":\"#__banner_clients\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"}, {\"sourceColumn\":\"created_by\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"modified_by\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"} ]}');
INSERT INTO `u1260_content_types` VALUES ('10', 'Banners Category', 'com_banners.category', '{\"special\":{\"dbtable\":\"#__categories\",\"key\":\"id\",\"type\":\"Category\",\"prefix\":\"JTable\",\"config\":\"array()\"},\"common\":{\"dbtable\":\"#__ucm_content\",\"key\":\"ucm_id\",\"type\":\"Corecontent\",\"prefix\":\"JTable\",\"config\":\"array()\"}}', '', '{\"common\":{\"core_content_item_id\":\"id\",\"core_title\":\"title\",\"core_state\":\"published\",\"core_alias\":\"alias\",\"core_created_time\":\"created_time\",\"core_modified_time\":\"modified_time\",\"core_body\":\"description\", \"core_hits\":\"hits\",\"core_publish_up\":\"null\",\"core_publish_down\":\"null\",\"core_access\":\"access\", \"core_params\":\"params\", \"core_featured\":\"null\", \"core_metadata\":\"metadata\", \"core_language\":\"language\", \"core_images\":\"null\", \"core_urls\":\"null\", \"core_version\":\"version\", \"core_ordering\":\"null\", \"core_metakey\":\"metakey\", \"core_metadesc\":\"metadesc\", \"core_catid\":\"parent_id\", \"core_xreference\":\"null\", \"asset_id\":\"asset_id\"}, \"special\": {\"parent_id\":\"parent_id\",\"lft\":\"lft\",\"rgt\":\"rgt\",\"level\":\"level\",\"path\":\"path\",\"extension\":\"extension\",\"note\":\"note\"}}', '', '{\"formFile\":\"administrator\\/components\\/com_categories\\/models\\/forms\\/category.xml\", \"hideFields\":[\"asset_id\",\"checked_out\",\"checked_out_time\",\"version\",\"lft\",\"rgt\",\"level\",\"path\",\"extension\"], \"ignoreChanges\":[\"modified_user_id\", \"modified_time\", \"checked_out\", \"checked_out_time\", \"version\", \"hits\", \"path\"], \"convertToInt\":[\"publish_up\", \"publish_down\"], \"displayLookup\":[{\"sourceColumn\":\"created_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"access\",\"targetTable\":\"#__viewlevels\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"},{\"sourceColumn\":\"modified_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"parent_id\",\"targetTable\":\"#__categories\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"}]}');
INSERT INTO `u1260_content_types` VALUES ('11', 'Banner Client', 'com_banners.client', '{\"special\":{\"dbtable\":\"#__banner_clients\",\"key\":\"id\",\"type\":\"Client\",\"prefix\":\"BannersTable\"}}', '', '', '', '{\"formFile\":\"administrator\\/components\\/com_banners\\/models\\/forms\\/client.xml\", \"hideFields\":[\"checked_out\",\"checked_out_time\"], \"ignoreChanges\":[\"checked_out\", \"checked_out_time\"], \"convertToInt\":[], \"displayLookup\":[]}');
INSERT INTO `u1260_content_types` VALUES ('12', 'User Notes', 'com_users.note', '{\"special\":{\"dbtable\":\"#__user_notes\",\"key\":\"id\",\"type\":\"Note\",\"prefix\":\"UsersTable\"}}', '', '', '', '{\"formFile\":\"administrator\\/components\\/com_users\\/models\\/forms\\/note.xml\", \"hideFields\":[\"checked_out\",\"checked_out_time\", \"publish_up\", \"publish_down\"],\"ignoreChanges\":[\"modified_user_id\", \"modified_time\", \"checked_out\", \"checked_out_time\"], \"convertToInt\":[\"publish_up\", \"publish_down\"],\"displayLookup\":[{\"sourceColumn\":\"catid\",\"targetTable\":\"#__categories\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"}, {\"sourceColumn\":\"created_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"}, {\"sourceColumn\":\"user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"}, {\"sourceColumn\":\"modified_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"}]}');
INSERT INTO `u1260_content_types` VALUES ('13', 'User Notes Category', 'com_users.category', '{\"special\":{\"dbtable\":\"#__categories\",\"key\":\"id\",\"type\":\"Category\",\"prefix\":\"JTable\",\"config\":\"array()\"},\"common\":{\"dbtable\":\"#__ucm_content\",\"key\":\"ucm_id\",\"type\":\"Corecontent\",\"prefix\":\"JTable\",\"config\":\"array()\"}}', '', '{\"common\":{\"core_content_item_id\":\"id\",\"core_title\":\"title\",\"core_state\":\"published\",\"core_alias\":\"alias\",\"core_created_time\":\"created_time\",\"core_modified_time\":\"modified_time\",\"core_body\":\"description\", \"core_hits\":\"hits\",\"core_publish_up\":\"null\",\"core_publish_down\":\"null\",\"core_access\":\"access\", \"core_params\":\"params\", \"core_featured\":\"null\", \"core_metadata\":\"metadata\", \"core_language\":\"language\", \"core_images\":\"null\", \"core_urls\":\"null\", \"core_version\":\"version\", \"core_ordering\":\"null\", \"core_metakey\":\"metakey\", \"core_metadesc\":\"metadesc\", \"core_catid\":\"parent_id\", \"core_xreference\":\"null\", \"asset_id\":\"asset_id\"}, \"special\":{\"parent_id\":\"parent_id\",\"lft\":\"lft\",\"rgt\":\"rgt\",\"level\":\"level\",\"path\":\"path\",\"extension\":\"extension\",\"note\":\"note\"}}', '', '{\"formFile\":\"administrator\\/components\\/com_categories\\/models\\/forms\\/category.xml\", \"hideFields\":[\"checked_out\",\"checked_out_time\",\"version\",\"lft\",\"rgt\",\"level\",\"path\",\"extension\"], \"ignoreChanges\":[\"modified_user_id\", \"modified_time\", \"checked_out\", \"checked_out_time\", \"version\", \"hits\", \"path\"], \"convertToInt\":[\"publish_up\", \"publish_down\"], \"displayLookup\":[{\"sourceColumn\":\"created_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"}, {\"sourceColumn\":\"access\",\"targetTable\":\"#__viewlevels\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"},{\"sourceColumn\":\"modified_user_id\",\"targetTable\":\"#__users\",\"targetColumn\":\"id\",\"displayColumn\":\"name\"},{\"sourceColumn\":\"parent_id\",\"targetTable\":\"#__categories\",\"targetColumn\":\"id\",\"displayColumn\":\"title\"}]}');

-- ----------------------------
-- Table structure for `u1260_core_log_searches`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_core_log_searches`;
CREATE TABLE `u1260_core_log_searches` (
  `search_term` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `hits` int(10) unsigned NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_core_log_searches
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_extensions`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_extensions`;
CREATE TABLE `u1260_extensions` (
  `extension_id` int(11) NOT NULL AUTO_INCREMENT,
  `package_id` int(11) NOT NULL DEFAULT '0' COMMENT 'Parent package ID for extensions installed as a package.',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `element` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `folder` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_id` tinyint(3) NOT NULL,
  `enabled` tinyint(3) NOT NULL DEFAULT '0',
  `access` int(10) unsigned NOT NULL DEFAULT '1',
  `protected` tinyint(3) NOT NULL DEFAULT '0',
  `manifest_cache` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `params` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `custom_data` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `system_data` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `checked_out` int(10) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `ordering` int(11) DEFAULT '0',
  `state` int(11) DEFAULT '0',
  PRIMARY KEY (`extension_id`),
  KEY `element_clientid` (`element`,`client_id`),
  KEY `element_folder_clientid` (`element`,`folder`,`client_id`),
  KEY `extension` (`type`,`element`,`folder`,`client_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10205 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_extensions
-- ----------------------------
INSERT INTO `u1260_extensions` VALUES ('1', '0', 'com_mailto', 'component', 'com_mailto', '', '0', '1', '1', '1', '{\"name\":\"com_mailto\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\\t\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_MAILTO_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mailto\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('2', '0', 'com_wrapper', 'component', 'com_wrapper', '', '0', '1', '1', '1', '{\"name\":\"com_wrapper\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\\n\\t\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_WRAPPER_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"wrapper\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('3', '0', 'com_admin', 'component', 'com_admin', '', '1', '1', '1', '1', '{\"name\":\"com_admin\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_ADMIN_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('4', '0', 'com_banners', 'component', 'com_banners', '', '1', '1', '1', '0', '{\"name\":\"com_banners\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_BANNERS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"banners\"}', '{\"purchase_type\":\"3\",\"track_impressions\":\"0\",\"track_clicks\":\"0\",\"metakey_prefix\":\"\",\"save_history\":\"1\",\"history_limit\":10}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('5', '0', 'com_cache', 'component', 'com_cache', '', '1', '1', '1', '1', '{\"name\":\"com_cache\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_CACHE_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('6', '0', 'com_categories', 'component', 'com_categories', '', '1', '1', '1', '1', '{\"name\":\"com_categories\",\"type\":\"component\",\"creationDate\":\"December 2007\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_CATEGORIES_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('7', '0', 'com_checkin', 'component', 'com_checkin', '', '1', '1', '1', '1', '{\"name\":\"com_checkin\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_CHECKIN_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('8', '0', 'com_contact', 'component', 'com_contact', '', '1', '1', '1', '0', '{\"name\":\"com_contact\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_CONTACT_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"contact\"}', '{\"show_contact_category\":\"hide\",\"save_history\":\"1\",\"history_limit\":10,\"show_contact_list\":\"0\",\"presentation_style\":\"sliders\",\"show_name\":\"1\",\"show_position\":\"1\",\"show_email\":\"0\",\"show_street_address\":\"1\",\"show_suburb\":\"1\",\"show_state\":\"1\",\"show_postcode\":\"1\",\"show_country\":\"1\",\"show_telephone\":\"1\",\"show_mobile\":\"1\",\"show_fax\":\"1\",\"show_webpage\":\"1\",\"show_misc\":\"1\",\"show_image\":\"1\",\"image\":\"\",\"allow_vcard\":\"0\",\"show_articles\":\"0\",\"show_profile\":\"0\",\"show_links\":\"0\",\"linka_name\":\"\",\"linkb_name\":\"\",\"linkc_name\":\"\",\"linkd_name\":\"\",\"linke_name\":\"\",\"contact_icons\":\"0\",\"icon_address\":\"\",\"icon_email\":\"\",\"icon_telephone\":\"\",\"icon_mobile\":\"\",\"icon_fax\":\"\",\"icon_misc\":\"\",\"show_headings\":\"1\",\"show_position_headings\":\"1\",\"show_email_headings\":\"0\",\"show_telephone_headings\":\"1\",\"show_mobile_headings\":\"0\",\"show_fax_headings\":\"0\",\"allow_vcard_headings\":\"0\",\"show_suburb_headings\":\"1\",\"show_state_headings\":\"1\",\"show_country_headings\":\"1\",\"show_email_form\":\"1\",\"show_email_copy\":\"1\",\"banned_email\":\"\",\"banned_subject\":\"\",\"banned_text\":\"\",\"validate_session\":\"1\",\"custom_reply\":\"0\",\"redirect\":\"\",\"show_category_crumb\":\"0\",\"metakey\":\"\",\"metadesc\":\"\",\"robots\":\"\",\"author\":\"\",\"rights\":\"\",\"xreference\":\"\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('9', '0', 'com_cpanel', 'component', 'com_cpanel', '', '1', '1', '1', '1', '{\"name\":\"com_cpanel\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_CPANEL_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10', '0', 'com_installer', 'component', 'com_installer', '', '1', '1', '1', '1', '{\"name\":\"com_installer\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_INSTALLER_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('11', '0', 'com_languages', 'component', 'com_languages', '', '1', '1', '1', '1', '{\"name\":\"com_languages\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_LANGUAGES_XML_DESCRIPTION\",\"group\":\"\"}', '{\"administrator\":\"en-GB\",\"site\":\"en-GB\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('12', '0', 'com_login', 'component', 'com_login', '', '1', '1', '1', '1', '{\"name\":\"com_login\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_LOGIN_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('13', '0', 'com_media', 'component', 'com_media', '', '1', '1', '0', '1', '{\"name\":\"com_media\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_MEDIA_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"media\"}', '{\"upload_extensions\":\"bmp,csv,doc,gif,ico,jpg,jpeg,odg,odp,ods,odt,pdf,png,ppt,swf,txt,xcf,xls,BMP,CSV,DOC,GIF,ICO,JPG,JPEG,ODG,ODP,ODS,ODT,PDF,PNG,PPT,SWF,TXT,XCF,XLS\",\"upload_maxsize\":\"10\",\"file_path\":\"images\",\"image_path\":\"images\",\"restrict_uploads\":\"1\",\"allowed_media_usergroup\":\"3\",\"check_mime\":\"1\",\"image_extensions\":\"bmp,gif,jpg,png\",\"ignore_extensions\":\"\",\"upload_mime\":\"image\\/jpeg,image\\/gif,image\\/png,image\\/bmp,application\\/x-shockwave-flash,application\\/msword,application\\/excel,application\\/pdf,application\\/powerpoint,text\\/plain,application\\/x-zip\",\"upload_mime_illegal\":\"text\\/html\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('14', '0', 'com_menus', 'component', 'com_menus', '', '1', '1', '1', '1', '{\"name\":\"com_menus\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_MENUS_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('15', '0', 'com_messages', 'component', 'com_messages', '', '1', '1', '1', '1', '{\"name\":\"com_messages\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_MESSAGES_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('16', '0', 'com_modules', 'component', 'com_modules', '', '1', '1', '1', '1', '{\"name\":\"com_modules\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_MODULES_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('17', '0', 'com_newsfeeds', 'component', 'com_newsfeeds', '', '1', '1', '1', '0', '{\"name\":\"com_newsfeeds\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_NEWSFEEDS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"newsfeeds\"}', '{\"newsfeed_layout\":\"_:default\",\"save_history\":\"1\",\"history_limit\":5,\"show_feed_image\":\"1\",\"show_feed_description\":\"1\",\"show_item_description\":\"1\",\"feed_character_count\":\"0\",\"feed_display_order\":\"des\",\"float_first\":\"right\",\"float_second\":\"right\",\"show_tags\":\"1\",\"category_layout\":\"_:default\",\"show_category_title\":\"1\",\"show_description\":\"1\",\"show_description_image\":\"1\",\"maxLevel\":\"-1\",\"show_empty_categories\":\"0\",\"show_subcat_desc\":\"1\",\"show_cat_items\":\"1\",\"show_cat_tags\":\"1\",\"show_base_description\":\"1\",\"maxLevelcat\":\"-1\",\"show_empty_categories_cat\":\"0\",\"show_subcat_desc_cat\":\"1\",\"show_cat_items_cat\":\"1\",\"filter_field\":\"1\",\"show_pagination_limit\":\"1\",\"show_headings\":\"1\",\"show_articles\":\"0\",\"show_link\":\"1\",\"show_pagination\":\"1\",\"show_pagination_results\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('18', '0', 'com_plugins', 'component', 'com_plugins', '', '1', '1', '1', '1', '{\"name\":\"com_plugins\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_PLUGINS_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('19', '0', 'com_search', 'component', 'com_search', '', '1', '1', '1', '0', '{\"name\":\"com_search\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_SEARCH_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"search\"}', '{\"enabled\":\"0\",\"show_date\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('20', '0', 'com_templates', 'component', 'com_templates', '', '1', '1', '1', '1', '{\"name\":\"com_templates\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_TEMPLATES_XML_DESCRIPTION\",\"group\":\"\"}', '{\"template_positions_display\":\"0\",\"upload_limit\":\"2\",\"image_formats\":\"gif,bmp,jpg,jpeg,png\",\"source_formats\":\"txt,less,ini,xml,js,php,css\",\"font_formats\":\"woff,ttf,otf\",\"compressed_formats\":\"zip\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('22', '0', 'com_content', 'component', 'com_content', '', '1', '1', '0', '1', '{\"name\":\"com_content\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_CONTENT_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"content\"}', '{\"article_layout\":\"_:default\",\"show_title\":\"1\",\"link_titles\":\"1\",\"show_intro\":\"1\",\"show_category\":\"1\",\"link_category\":\"1\",\"show_parent_category\":\"0\",\"link_parent_category\":\"0\",\"show_author\":\"1\",\"link_author\":\"0\",\"show_create_date\":\"0\",\"show_modify_date\":\"0\",\"show_publish_date\":\"1\",\"show_item_navigation\":\"1\",\"show_vote\":\"0\",\"show_readmore\":\"1\",\"show_readmore_title\":\"1\",\"readmore_limit\":\"100\",\"show_icons\":\"1\",\"show_print_icon\":\"1\",\"show_email_icon\":\"1\",\"show_hits\":\"1\",\"show_noauth\":\"0\",\"show_publishing_options\":\"1\",\"show_article_options\":\"1\",\"save_history\":\"1\",\"history_limit\":10,\"show_urls_images_frontend\":\"0\",\"show_urls_images_backend\":\"1\",\"targeta\":0,\"targetb\":0,\"targetc\":0,\"float_intro\":\"left\",\"float_fulltext\":\"left\",\"category_layout\":\"_:blog\",\"show_category_title\":\"0\",\"show_description\":\"0\",\"show_description_image\":\"0\",\"maxLevel\":\"1\",\"show_empty_categories\":\"0\",\"show_no_articles\":\"1\",\"show_subcat_desc\":\"1\",\"show_cat_num_articles\":\"0\",\"show_base_description\":\"1\",\"maxLevelcat\":\"-1\",\"show_empty_categories_cat\":\"0\",\"show_subcat_desc_cat\":\"1\",\"show_cat_num_articles_cat\":\"1\",\"num_leading_articles\":\"1\",\"num_intro_articles\":\"4\",\"num_columns\":\"2\",\"num_links\":\"4\",\"multi_column_order\":\"0\",\"show_subcategory_content\":\"0\",\"show_pagination_limit\":\"1\",\"filter_field\":\"hide\",\"show_headings\":\"1\",\"list_show_date\":\"0\",\"date_format\":\"\",\"list_show_hits\":\"1\",\"list_show_author\":\"1\",\"orderby_pri\":\"order\",\"orderby_sec\":\"rdate\",\"order_date\":\"published\",\"show_pagination\":\"2\",\"show_pagination_results\":\"1\",\"show_feed_link\":\"1\",\"feed_summary\":\"0\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('23', '0', 'com_config', 'component', 'com_config', '', '1', '1', '0', '1', '{\"name\":\"com_config\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_CONFIG_XML_DESCRIPTION\",\"group\":\"\"}', '{\"filters\":{\"1\":{\"filter_type\":\"NH\",\"filter_tags\":\"\",\"filter_attributes\":\"\"},\"9\":{\"filter_type\":\"BL\",\"filter_tags\":\"\",\"filter_attributes\":\"\"},\"6\":{\"filter_type\":\"BL\",\"filter_tags\":\"\",\"filter_attributes\":\"\"},\"7\":{\"filter_type\":\"NONE\",\"filter_tags\":\"\",\"filter_attributes\":\"\"},\"2\":{\"filter_type\":\"NH\",\"filter_tags\":\"\",\"filter_attributes\":\"\"},\"3\":{\"filter_type\":\"BL\",\"filter_tags\":\"\",\"filter_attributes\":\"\"},\"4\":{\"filter_type\":\"BL\",\"filter_tags\":\"\",\"filter_attributes\":\"\"},\"5\":{\"filter_type\":\"BL\",\"filter_tags\":\"\",\"filter_attributes\":\"\"},\"10\":{\"filter_type\":\"BL\",\"filter_tags\":\"\",\"filter_attributes\":\"\"},\"11\":{\"filter_type\":\"BL\",\"filter_tags\":\"\",\"filter_attributes\":\"\"},\"8\":{\"filter_type\":\"NONE\",\"filter_tags\":\"\",\"filter_attributes\":\"\"}}}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('24', '0', 'com_redirect', 'component', 'com_redirect', '', '1', '1', '0', '1', '{\"name\":\"com_redirect\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_REDIRECT_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('25', '0', 'com_users', 'component', 'com_users', '', '1', '1', '0', '1', '{\"name\":\"com_users\",\"type\":\"component\",\"creationDate\":\"April 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_USERS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"users\"}', '{\"allowUserRegistration\":\"1\",\"new_usertype\":\"2\",\"guest_usergroup\":\"9\",\"sendpassword\":\"1\",\"useractivation\":\"1\",\"mail_to_admin\":\"0\",\"captcha\":\"\",\"frontend_userparams\":\"1\",\"site_language\":\"0\",\"change_login_name\":\"0\",\"reset_count\":\"10\",\"reset_time\":\"1\",\"minimum_length\":\"4\",\"minimum_integers\":\"0\",\"minimum_symbols\":\"0\",\"minimum_uppercase\":\"0\",\"save_history\":\"1\",\"history_limit\":5,\"mailSubjectPrefix\":\"\",\"mailBodySuffix\":\"\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('27', '0', 'com_finder', 'component', 'com_finder', '', '1', '1', '0', '0', '{\"name\":\"com_finder\",\"type\":\"component\",\"creationDate\":\"August 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"COM_FINDER_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"finder\"}', '{\"show_description\":\"1\",\"description_length\":255,\"allow_empty_query\":\"0\",\"show_url\":\"1\",\"show_advanced\":\"1\",\"expand_advanced\":\"0\",\"show_date_filters\":\"0\",\"highlight_terms\":\"1\",\"opensearch_name\":\"\",\"opensearch_description\":\"\",\"batch_size\":\"50\",\"memory_table_limit\":30000,\"title_multiplier\":\"1.7\",\"text_multiplier\":\"0.7\",\"meta_multiplier\":\"1.2\",\"path_multiplier\":\"2.0\",\"misc_multiplier\":\"0.3\",\"stemmer\":\"snowball\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('28', '0', 'com_joomlaupdate', 'component', 'com_joomlaupdate', '', '1', '1', '0', '1', '{\"name\":\"com_joomlaupdate\",\"type\":\"component\",\"creationDate\":\"February 2012\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.6.2\",\"description\":\"COM_JOOMLAUPDATE_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('29', '0', 'com_tags', 'component', 'com_tags', '', '1', '1', '1', '1', '{\"name\":\"com_tags\",\"type\":\"component\",\"creationDate\":\"December 2013\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.1.0\",\"description\":\"COM_TAGS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"tags\"}', '{\"tag_layout\":\"_:default\",\"save_history\":\"1\",\"history_limit\":5,\"show_tag_title\":\"0\",\"tag_list_show_tag_image\":\"0\",\"tag_list_show_tag_description\":\"0\",\"tag_list_image\":\"\",\"show_tag_num_items\":\"0\",\"tag_list_orderby\":\"title\",\"tag_list_orderby_direction\":\"ASC\",\"show_headings\":\"0\",\"tag_list_show_date\":\"0\",\"tag_list_show_item_image\":\"0\",\"tag_list_show_item_description\":\"0\",\"tag_list_item_maximum_characters\":0,\"return_any_or_all\":\"1\",\"include_children\":\"0\",\"maximum\":200,\"tag_list_language_filter\":\"all\",\"tags_layout\":\"_:default\",\"all_tags_orderby\":\"title\",\"all_tags_orderby_direction\":\"ASC\",\"all_tags_show_tag_image\":\"0\",\"all_tags_show_tag_descripion\":\"0\",\"all_tags_tag_maximum_characters\":20,\"all_tags_show_tag_hits\":\"0\",\"filter_field\":\"1\",\"show_pagination_limit\":\"1\",\"show_pagination\":\"2\",\"show_pagination_results\":\"1\",\"tag_field_ajax_mode\":\"1\",\"show_feed_link\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('30', '0', 'com_contenthistory', 'component', 'com_contenthistory', '', '1', '1', '1', '0', '{\"name\":\"com_contenthistory\",\"type\":\"component\",\"creationDate\":\"May 2013\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.2.0\",\"description\":\"COM_CONTENTHISTORY_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"contenthistory\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('31', '0', 'com_ajax', 'component', 'com_ajax', '', '1', '1', '1', '1', '{\"name\":\"com_ajax\",\"type\":\"component\",\"creationDate\":\"August 2013\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.2.0\",\"description\":\"COM_AJAX_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"ajax\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('32', '0', 'com_postinstall', 'component', 'com_postinstall', '', '1', '1', '1', '1', '{\"name\":\"com_postinstall\",\"type\":\"component\",\"creationDate\":\"September 2013\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.2.0\",\"description\":\"COM_POSTINSTALL_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('33', '0', 'com_fields', 'component', 'com_fields', '', '1', '1', '1', '0', '{\"name\":\"com_fields\",\"type\":\"component\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"COM_FIELDS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"fields\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('34', '0', 'com_associations', 'component', 'com_associations', '', '1', '1', '1', '0', '{\"name\":\"com_associations\",\"type\":\"component\",\"creationDate\":\"Januar 2017\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"COM_ASSOCIATIONS_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('102', '0', 'LIB_PHPUTF8', 'library', 'phputf8', '', '0', '1', '1', '1', '{\"name\":\"LIB_PHPUTF8\",\"type\":\"library\",\"creationDate\":\"2006\",\"author\":\"Harry Fuecks\",\"copyright\":\"Copyright various authors\",\"authorEmail\":\"hfuecks@gmail.com\",\"authorUrl\":\"http:\\/\\/sourceforge.net\\/projects\\/phputf8\",\"version\":\"0.5\",\"description\":\"LIB_PHPUTF8_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"phputf8\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('103', '0', 'LIB_JOOMLA', 'library', 'joomla', '', '0', '1', '1', '1', '{\"name\":\"LIB_JOOMLA\",\"type\":\"library\",\"creationDate\":\"2008\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"https:\\/\\/www.joomla.org\",\"version\":\"13.1\",\"description\":\"LIB_JOOMLA_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"joomla\"}', '{\"mediaversion\":\"7d3dc6f0aeb348e9d2fc8185bdf89ced\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('104', '0', 'LIB_IDNA', 'library', 'idna_convert', '', '0', '1', '1', '1', '{\"name\":\"LIB_IDNA\",\"type\":\"library\",\"creationDate\":\"2004\",\"author\":\"phlyLabs\",\"copyright\":\"2004-2011 phlyLabs Berlin, http:\\/\\/phlylabs.de\",\"authorEmail\":\"phlymail@phlylabs.de\",\"authorUrl\":\"http:\\/\\/phlylabs.de\",\"version\":\"0.8.0\",\"description\":\"LIB_IDNA_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"idna_convert\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('105', '0', 'FOF', 'library', 'fof', '', '0', '1', '1', '1', '{\"name\":\"FOF\",\"type\":\"library\",\"creationDate\":\"2015-04-22 13:15:32\",\"author\":\"Nicholas K. Dionysopoulos \\/ Akeeba Ltd\",\"copyright\":\"(C)2011-2015 Nicholas K. Dionysopoulos\",\"authorEmail\":\"nicholas@akeebabackup.com\",\"authorUrl\":\"https:\\/\\/www.akeebabackup.com\",\"version\":\"2.4.3\",\"description\":\"LIB_FOF_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"fof\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('106', '0', 'LIB_PHPASS', 'library', 'phpass', '', '0', '1', '1', '1', '{\"name\":\"LIB_PHPASS\",\"type\":\"library\",\"creationDate\":\"2004-2006\",\"author\":\"Solar Designer\",\"copyright\":\"\",\"authorEmail\":\"solar@openwall.com\",\"authorUrl\":\"http:\\/\\/www.openwall.com\\/phpass\\/\",\"version\":\"0.3\",\"description\":\"LIB_PHPASS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"phpass\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('200', '0', 'mod_articles_archive', 'module', 'mod_articles_archive', '', '0', '1', '1', '0', '{\"name\":\"mod_articles_archive\",\"type\":\"module\",\"creationDate\":\"July 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_ARTICLES_ARCHIVE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_articles_archive\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('201', '0', 'mod_articles_latest', 'module', 'mod_articles_latest', '', '0', '1', '1', '0', '{\"name\":\"mod_articles_latest\",\"type\":\"module\",\"creationDate\":\"July 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_LATEST_NEWS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_articles_latest\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('202', '0', 'mod_articles_popular', 'module', 'mod_articles_popular', '', '0', '1', '1', '0', '{\"name\":\"mod_articles_popular\",\"type\":\"module\",\"creationDate\":\"July 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_POPULAR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_articles_popular\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('203', '0', 'mod_banners', 'module', 'mod_banners', '', '0', '1', '1', '0', '{\"name\":\"mod_banners\",\"type\":\"module\",\"creationDate\":\"July 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_BANNERS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_banners\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('204', '0', 'mod_breadcrumbs', 'module', 'mod_breadcrumbs', '', '0', '1', '1', '1', '{\"name\":\"mod_breadcrumbs\",\"type\":\"module\",\"creationDate\":\"July 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_BREADCRUMBS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_breadcrumbs\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('205', '0', 'mod_custom', 'module', 'mod_custom', '', '0', '1', '1', '1', '{\"name\":\"mod_custom\",\"type\":\"module\",\"creationDate\":\"July 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_CUSTOM_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_custom\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('206', '0', 'mod_feed', 'module', 'mod_feed', '', '0', '1', '1', '0', '{\"name\":\"mod_feed\",\"type\":\"module\",\"creationDate\":\"July 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_FEED_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_feed\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('207', '0', 'mod_footer', 'module', 'mod_footer', '', '0', '1', '1', '0', '{\"name\":\"mod_footer\",\"type\":\"module\",\"creationDate\":\"July 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_FOOTER_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_footer\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('208', '0', 'mod_login', 'module', 'mod_login', '', '0', '1', '1', '1', '{\"name\":\"mod_login\",\"type\":\"module\",\"creationDate\":\"July 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_LOGIN_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_login\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('209', '0', 'mod_menu', 'module', 'mod_menu', '', '0', '1', '1', '1', '{\"name\":\"mod_menu\",\"type\":\"module\",\"creationDate\":\"July 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_MENU_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_menu\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('210', '0', 'mod_articles_news', 'module', 'mod_articles_news', '', '0', '1', '1', '0', '{\"name\":\"mod_articles_news\",\"type\":\"module\",\"creationDate\":\"July 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_ARTICLES_NEWS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_articles_news\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('211', '0', 'mod_random_image', 'module', 'mod_random_image', '', '0', '1', '1', '0', '{\"name\":\"mod_random_image\",\"type\":\"module\",\"creationDate\":\"July 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_RANDOM_IMAGE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_random_image\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('212', '0', 'mod_related_items', 'module', 'mod_related_items', '', '0', '1', '1', '0', '{\"name\":\"mod_related_items\",\"type\":\"module\",\"creationDate\":\"July 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_RELATED_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_related_items\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('213', '0', 'mod_search', 'module', 'mod_search', '', '0', '1', '1', '0', '{\"name\":\"mod_search\",\"type\":\"module\",\"creationDate\":\"July 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_SEARCH_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_search\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('214', '0', 'mod_stats', 'module', 'mod_stats', '', '0', '1', '1', '0', '{\"name\":\"mod_stats\",\"type\":\"module\",\"creationDate\":\"July 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_STATS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_stats\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('215', '0', 'mod_syndicate', 'module', 'mod_syndicate', '', '0', '1', '1', '1', '{\"name\":\"mod_syndicate\",\"type\":\"module\",\"creationDate\":\"May 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_SYNDICATE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_syndicate\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('216', '0', 'mod_users_latest', 'module', 'mod_users_latest', '', '0', '1', '1', '0', '{\"name\":\"mod_users_latest\",\"type\":\"module\",\"creationDate\":\"December 2009\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_USERS_LATEST_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_users_latest\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('218', '0', 'mod_whosonline', 'module', 'mod_whosonline', '', '0', '1', '1', '0', '{\"name\":\"mod_whosonline\",\"type\":\"module\",\"creationDate\":\"July 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_WHOSONLINE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_whosonline\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('219', '0', 'mod_wrapper', 'module', 'mod_wrapper', '', '0', '1', '1', '0', '{\"name\":\"mod_wrapper\",\"type\":\"module\",\"creationDate\":\"October 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_WRAPPER_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_wrapper\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('220', '0', 'mod_articles_category', 'module', 'mod_articles_category', '', '0', '1', '1', '0', '{\"name\":\"mod_articles_category\",\"type\":\"module\",\"creationDate\":\"February 2010\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_ARTICLES_CATEGORY_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_articles_category\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('221', '0', 'mod_articles_categories', 'module', 'mod_articles_categories', '', '0', '1', '1', '0', '{\"name\":\"mod_articles_categories\",\"type\":\"module\",\"creationDate\":\"February 2010\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_ARTICLES_CATEGORIES_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_articles_categories\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('222', '0', 'mod_languages', 'module', 'mod_languages', '', '0', '1', '1', '1', '{\"name\":\"mod_languages\",\"type\":\"module\",\"creationDate\":\"February 2010\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.5.0\",\"description\":\"MOD_LANGUAGES_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_languages\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('223', '0', 'mod_finder', 'module', 'mod_finder', '', '0', '1', '0', '0', '{\"name\":\"mod_finder\",\"type\":\"module\",\"creationDate\":\"August 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_FINDER_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_finder\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('300', '0', 'mod_custom', 'module', 'mod_custom', '', '1', '1', '1', '1', '{\"name\":\"mod_custom\",\"type\":\"module\",\"creationDate\":\"July 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_CUSTOM_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_custom\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('301', '0', 'mod_feed', 'module', 'mod_feed', '', '1', '1', '1', '0', '{\"name\":\"mod_feed\",\"type\":\"module\",\"creationDate\":\"July 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_FEED_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_feed\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('302', '0', 'mod_latest', 'module', 'mod_latest', '', '1', '1', '1', '0', '{\"name\":\"mod_latest\",\"type\":\"module\",\"creationDate\":\"July 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_LATEST_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_latest\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('303', '0', 'mod_logged', 'module', 'mod_logged', '', '1', '1', '1', '0', '{\"name\":\"mod_logged\",\"type\":\"module\",\"creationDate\":\"January 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_LOGGED_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_logged\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('304', '0', 'mod_login', 'module', 'mod_login', '', '1', '1', '1', '1', '{\"name\":\"mod_login\",\"type\":\"module\",\"creationDate\":\"March 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_LOGIN_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_login\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('305', '0', 'mod_menu', 'module', 'mod_menu', '', '1', '1', '1', '0', '{\"name\":\"mod_menu\",\"type\":\"module\",\"creationDate\":\"March 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_MENU_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_menu\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('307', '0', 'mod_popular', 'module', 'mod_popular', '', '1', '1', '1', '0', '{\"name\":\"mod_popular\",\"type\":\"module\",\"creationDate\":\"July 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_POPULAR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_popular\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('308', '0', 'mod_quickicon', 'module', 'mod_quickicon', '', '1', '1', '1', '1', '{\"name\":\"mod_quickicon\",\"type\":\"module\",\"creationDate\":\"Nov 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_QUICKICON_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_quickicon\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('309', '0', 'mod_status', 'module', 'mod_status', '', '1', '1', '1', '0', '{\"name\":\"mod_status\",\"type\":\"module\",\"creationDate\":\"Feb 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_STATUS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_status\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('310', '0', 'mod_submenu', 'module', 'mod_submenu', '', '1', '1', '1', '0', '{\"name\":\"mod_submenu\",\"type\":\"module\",\"creationDate\":\"Feb 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_SUBMENU_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_submenu\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('311', '0', 'mod_title', 'module', 'mod_title', '', '1', '1', '1', '0', '{\"name\":\"mod_title\",\"type\":\"module\",\"creationDate\":\"Nov 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_TITLE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_title\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('312', '0', 'mod_toolbar', 'module', 'mod_toolbar', '', '1', '1', '1', '1', '{\"name\":\"mod_toolbar\",\"type\":\"module\",\"creationDate\":\"Nov 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_TOOLBAR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_toolbar\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('313', '0', 'mod_multilangstatus', 'module', 'mod_multilangstatus', '', '1', '1', '1', '0', '{\"name\":\"mod_multilangstatus\",\"type\":\"module\",\"creationDate\":\"September 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_MULTILANGSTATUS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_multilangstatus\"}', '{\"cache\":\"0\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('314', '0', 'mod_version', 'module', 'mod_version', '', '1', '1', '1', '0', '{\"name\":\"mod_version\",\"type\":\"module\",\"creationDate\":\"January 2012\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_VERSION_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_version\"}', '{\"format\":\"short\",\"product\":\"1\",\"cache\":\"0\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('315', '0', 'mod_stats_admin', 'module', 'mod_stats_admin', '', '1', '1', '1', '0', '{\"name\":\"mod_stats_admin\",\"type\":\"module\",\"creationDate\":\"July 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"MOD_STATS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_stats_admin\"}', '{\"serverinfo\":\"0\",\"siteinfo\":\"0\",\"counter\":\"0\",\"increase\":\"0\",\"cache\":\"1\",\"cache_time\":\"900\",\"cachemode\":\"static\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('316', '0', 'mod_tags_popular', 'module', 'mod_tags_popular', '', '0', '1', '1', '0', '{\"name\":\"mod_tags_popular\",\"type\":\"module\",\"creationDate\":\"January 2013\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.1.0\",\"description\":\"MOD_TAGS_POPULAR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_tags_popular\"}', '{\"maximum\":\"5\",\"timeframe\":\"alltime\",\"owncache\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('317', '0', 'mod_tags_similar', 'module', 'mod_tags_similar', '', '0', '1', '1', '0', '{\"name\":\"mod_tags_similar\",\"type\":\"module\",\"creationDate\":\"January 2013\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.1.0\",\"description\":\"MOD_TAGS_SIMILAR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_tags_similar\"}', '{\"maximum\":\"5\",\"matchtype\":\"any\",\"owncache\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('318', '0', 'mod_sampledata', 'module', 'mod_sampledata', '', '1', '0', '1', '0', '{\"name\":\"mod_sampledata\",\"type\":\"module\",\"creationDate\":\"July 2017\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.8.0\",\"description\":\"MOD_SAMPLEDATA_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"mod_sampledata\"}', '{}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('400', '0', 'plg_authentication_gmail', 'plugin', 'gmail', 'authentication', '0', '0', '1', '0', '{\"name\":\"plg_authentication_gmail\",\"type\":\"plugin\",\"creationDate\":\"February 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_GMAIL_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"gmail\"}', '{\"applysuffix\":\"0\",\"suffix\":\"\",\"verifypeer\":\"1\",\"user_blacklist\":\"\"}', '', '', '0', '0000-00-00 00:00:00', '1', '0');
INSERT INTO `u1260_extensions` VALUES ('401', '0', 'plg_authentication_joomla', 'plugin', 'joomla', 'authentication', '0', '1', '1', '1', '{\"name\":\"plg_authentication_joomla\",\"type\":\"plugin\",\"creationDate\":\"November 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_AUTH_JOOMLA_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"joomla\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('402', '0', 'plg_authentication_ldap', 'plugin', 'ldap', 'authentication', '0', '0', '1', '0', '{\"name\":\"plg_authentication_ldap\",\"type\":\"plugin\",\"creationDate\":\"November 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_LDAP_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"ldap\"}', '{\"host\":\"\",\"port\":\"389\",\"use_ldapV3\":\"0\",\"negotiate_tls\":\"0\",\"no_referrals\":\"0\",\"auth_method\":\"bind\",\"base_dn\":\"\",\"search_string\":\"\",\"users_dn\":\"\",\"username\":\"admin\",\"password\":\"bobby7\",\"ldap_fullname\":\"fullName\",\"ldap_email\":\"mail\",\"ldap_uid\":\"uid\"}', '', '', '0', '0000-00-00 00:00:00', '3', '0');
INSERT INTO `u1260_extensions` VALUES ('403', '0', 'plg_content_contact', 'plugin', 'contact', 'content', '0', '1', '1', '0', '{\"name\":\"plg_content_contact\",\"type\":\"plugin\",\"creationDate\":\"January 2014\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.2.2\",\"description\":\"PLG_CONTENT_CONTACT_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"contact\"}', '', '', '', '0', '0000-00-00 00:00:00', '1', '0');
INSERT INTO `u1260_extensions` VALUES ('404', '0', 'plg_content_emailcloak', 'plugin', 'emailcloak', 'content', '0', '1', '1', '0', '{\"name\":\"plg_content_emailcloak\",\"type\":\"plugin\",\"creationDate\":\"November 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_CONTENT_EMAILCLOAK_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"emailcloak\"}', '{\"mode\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '1', '0');
INSERT INTO `u1260_extensions` VALUES ('406', '0', 'plg_content_loadmodule', 'plugin', 'loadmodule', 'content', '0', '1', '1', '0', '{\"name\":\"plg_content_loadmodule\",\"type\":\"plugin\",\"creationDate\":\"November 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_LOADMODULE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"loadmodule\"}', '{\"style\":\"xhtml\"}', '', '', '0', '2011-09-18 15:22:50', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('407', '0', 'plg_content_pagebreak', 'plugin', 'pagebreak', 'content', '0', '1', '1', '0', '{\"name\":\"plg_content_pagebreak\",\"type\":\"plugin\",\"creationDate\":\"November 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_CONTENT_PAGEBREAK_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"pagebreak\"}', '{\"title\":\"1\",\"multipage_toc\":\"1\",\"showall\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '4', '0');
INSERT INTO `u1260_extensions` VALUES ('408', '0', 'plg_content_pagenavigation', 'plugin', 'pagenavigation', 'content', '0', '1', '1', '0', '{\"name\":\"plg_content_pagenavigation\",\"type\":\"plugin\",\"creationDate\":\"January 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_PAGENAVIGATION_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"pagenavigation\"}', '{\"position\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '5', '0');
INSERT INTO `u1260_extensions` VALUES ('409', '0', 'plg_content_vote', 'plugin', 'vote', 'content', '0', '1', '1', '0', '{\"name\":\"plg_content_vote\",\"type\":\"plugin\",\"creationDate\":\"November 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_VOTE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"vote\"}', '', '', '', '0', '0000-00-00 00:00:00', '6', '0');
INSERT INTO `u1260_extensions` VALUES ('410', '0', 'plg_editors_codemirror', 'plugin', 'codemirror', 'editors', '0', '1', '1', '1', '{\"name\":\"plg_editors_codemirror\",\"type\":\"plugin\",\"creationDate\":\"28 March 2011\",\"author\":\"Marijn Haverbeke\",\"copyright\":\"Copyright (C) 2014 - 2017 by Marijn Haverbeke <marijnh@gmail.com> and others\",\"authorEmail\":\"marijnh@gmail.com\",\"authorUrl\":\"http:\\/\\/codemirror.net\\/\",\"version\":\"5.28\",\"description\":\"PLG_CODEMIRROR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"codemirror\"}', '{\"lineNumbers\":\"1\",\"lineWrapping\":\"1\",\"matchTags\":\"1\",\"matchBrackets\":\"1\",\"marker-gutter\":\"1\",\"autoCloseTags\":\"1\",\"autoCloseBrackets\":\"1\",\"autoFocus\":\"1\",\"theme\":\"default\",\"tabmode\":\"indent\"}', '', '', '0', '0000-00-00 00:00:00', '1', '0');
INSERT INTO `u1260_extensions` VALUES ('411', '0', 'plg_editors_none', 'plugin', 'none', 'editors', '0', '1', '1', '1', '{\"name\":\"plg_editors_none\",\"type\":\"plugin\",\"creationDate\":\"September 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_NONE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"none\"}', '', '', '', '0', '0000-00-00 00:00:00', '2', '0');
INSERT INTO `u1260_extensions` VALUES ('412', '0', 'plg_editors_tinymce', 'plugin', 'tinymce', 'editors', '0', '1', '1', '0', '{\"name\":\"plg_editors_tinymce\",\"type\":\"plugin\",\"creationDate\":\"2005-2017\",\"author\":\"Ephox Corporation\",\"copyright\":\"Ephox Corporation\",\"authorEmail\":\"N\\/A\",\"authorUrl\":\"http:\\/\\/www.tinymce.com\",\"version\":\"4.5.7\",\"description\":\"PLG_TINY_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"tinymce\"}', '{\"mode\":\"1\",\"skin\":\"0\",\"mobile\":\"0\",\"entity_encoding\":\"raw\",\"lang_mode\":\"1\",\"text_direction\":\"ltr\",\"content_css\":\"1\",\"content_css_custom\":\"\",\"relative_urls\":\"1\",\"newlines\":\"0\",\"invalid_elements\":\"script,applet,iframe\",\"extended_elements\":\"\",\"html_height\":\"550\",\"html_width\":\"750\",\"resizing\":\"1\",\"element_path\":\"1\",\"fonts\":\"1\",\"paste\":\"1\",\"searchreplace\":\"1\",\"insertdate\":\"1\",\"colors\":\"1\",\"table\":\"1\",\"smilies\":\"1\",\"hr\":\"1\",\"link\":\"1\",\"media\":\"1\",\"print\":\"1\",\"directionality\":\"1\",\"fullscreen\":\"1\",\"alignment\":\"1\",\"visualchars\":\"1\",\"visualblocks\":\"1\",\"nonbreaking\":\"1\",\"template\":\"1\",\"blockquote\":\"1\",\"wordcount\":\"1\",\"advlist\":\"1\",\"autosave\":\"1\",\"contextmenu\":\"1\",\"inlinepopups\":\"1\",\"custom_plugin\":\"\",\"custom_button\":\"\"}', '', '', '0', '0000-00-00 00:00:00', '3', '0');
INSERT INTO `u1260_extensions` VALUES ('413', '0', 'plg_editors-xtd_article', 'plugin', 'article', 'editors-xtd', '0', '1', '1', '0', '{\"name\":\"plg_editors-xtd_article\",\"type\":\"plugin\",\"creationDate\":\"October 2009\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_ARTICLE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"article\"}', '', '', '', '0', '0000-00-00 00:00:00', '1', '0');
INSERT INTO `u1260_extensions` VALUES ('414', '0', 'plg_editors-xtd_image', 'plugin', 'image', 'editors-xtd', '0', '1', '1', '0', '{\"name\":\"plg_editors-xtd_image\",\"type\":\"plugin\",\"creationDate\":\"August 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_IMAGE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"image\"}', '', '', '', '0', '0000-00-00 00:00:00', '2', '0');
INSERT INTO `u1260_extensions` VALUES ('415', '0', 'plg_editors-xtd_pagebreak', 'plugin', 'pagebreak', 'editors-xtd', '0', '1', '1', '0', '{\"name\":\"plg_editors-xtd_pagebreak\",\"type\":\"plugin\",\"creationDate\":\"August 2004\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_EDITORSXTD_PAGEBREAK_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"pagebreak\"}', '', '', '', '0', '0000-00-00 00:00:00', '3', '0');
INSERT INTO `u1260_extensions` VALUES ('416', '0', 'plg_editors-xtd_readmore', 'plugin', 'readmore', 'editors-xtd', '0', '1', '1', '0', '{\"name\":\"plg_editors-xtd_readmore\",\"type\":\"plugin\",\"creationDate\":\"March 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_READMORE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"readmore\"}', '', '', '', '0', '0000-00-00 00:00:00', '4', '0');
INSERT INTO `u1260_extensions` VALUES ('417', '0', 'plg_search_categories', 'plugin', 'categories', 'search', '0', '1', '1', '0', '{\"name\":\"plg_search_categories\",\"type\":\"plugin\",\"creationDate\":\"November 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_SEARCH_CATEGORIES_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"categories\"}', '{\"search_limit\":\"50\",\"search_content\":\"1\",\"search_archived\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('418', '0', 'plg_search_contacts', 'plugin', 'contacts', 'search', '0', '1', '1', '0', '{\"name\":\"plg_search_contacts\",\"type\":\"plugin\",\"creationDate\":\"November 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_SEARCH_CONTACTS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"contacts\"}', '{\"search_limit\":\"50\",\"search_content\":\"1\",\"search_archived\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('419', '0', 'plg_search_content', 'plugin', 'content', 'search', '0', '1', '1', '0', '{\"name\":\"plg_search_content\",\"type\":\"plugin\",\"creationDate\":\"November 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_SEARCH_CONTENT_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"content\"}', '{\"search_limit\":\"50\",\"search_content\":\"1\",\"search_archived\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('420', '0', 'plg_search_newsfeeds', 'plugin', 'newsfeeds', 'search', '0', '1', '1', '0', '{\"name\":\"plg_search_newsfeeds\",\"type\":\"plugin\",\"creationDate\":\"November 2005\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_SEARCH_NEWSFEEDS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"newsfeeds\"}', '{\"search_limit\":\"50\",\"search_content\":\"1\",\"search_archived\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('422', '0', 'plg_system_languagefilter', 'plugin', 'languagefilter', 'system', '0', '0', '1', '1', '{\"name\":\"plg_system_languagefilter\",\"type\":\"plugin\",\"creationDate\":\"July 2010\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_SYSTEM_LANGUAGEFILTER_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"languagefilter\"}', '', '', '', '0', '0000-00-00 00:00:00', '1', '0');
INSERT INTO `u1260_extensions` VALUES ('423', '0', 'plg_system_p3p', 'plugin', 'p3p', 'system', '0', '0', '1', '0', '{\"name\":\"plg_system_p3p\",\"type\":\"plugin\",\"creationDate\":\"September 2010\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_P3P_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"p3p\"}', '{\"headers\":\"NOI ADM DEV PSAi COM NAV OUR OTRo STP IND DEM\"}', '', '', '0', '0000-00-00 00:00:00', '2', '0');
INSERT INTO `u1260_extensions` VALUES ('424', '0', 'plg_system_cache', 'plugin', 'cache', 'system', '0', '0', '1', '1', '{\"name\":\"plg_system_cache\",\"type\":\"plugin\",\"creationDate\":\"February 2007\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_CACHE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"cache\"}', '{\"browsercache\":\"0\",\"cachetime\":\"15\"}', '', '', '0', '0000-00-00 00:00:00', '9', '0');
INSERT INTO `u1260_extensions` VALUES ('425', '0', 'plg_system_debug', 'plugin', 'debug', 'system', '0', '1', '1', '0', '{\"name\":\"plg_system_debug\",\"type\":\"plugin\",\"creationDate\":\"December 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_DEBUG_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"debug\"}', '{\"profile\":\"1\",\"queries\":\"1\",\"memory\":\"1\",\"language_files\":\"1\",\"language_strings\":\"1\",\"strip-first\":\"1\",\"strip-prefix\":\"\",\"strip-suffix\":\"\"}', '', '', '0', '0000-00-00 00:00:00', '4', '0');
INSERT INTO `u1260_extensions` VALUES ('426', '0', 'plg_system_log', 'plugin', 'log', 'system', '0', '1', '1', '1', '{\"name\":\"plg_system_log\",\"type\":\"plugin\",\"creationDate\":\"April 2007\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_LOG_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"log\"}', '', '', '', '0', '0000-00-00 00:00:00', '5', '0');
INSERT INTO `u1260_extensions` VALUES ('427', '0', 'plg_system_redirect', 'plugin', 'redirect', 'system', '0', '0', '1', '1', '{\"name\":\"plg_system_redirect\",\"type\":\"plugin\",\"creationDate\":\"April 2009\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_SYSTEM_REDIRECT_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"redirect\"}', '', '', '', '0', '0000-00-00 00:00:00', '6', '0');
INSERT INTO `u1260_extensions` VALUES ('428', '0', 'plg_system_remember', 'plugin', 'remember', 'system', '0', '1', '1', '1', '{\"name\":\"plg_system_remember\",\"type\":\"plugin\",\"creationDate\":\"April 2007\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_REMEMBER_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"remember\"}', '', '', '', '0', '0000-00-00 00:00:00', '7', '0');
INSERT INTO `u1260_extensions` VALUES ('429', '0', 'plg_system_sef', 'plugin', 'sef', 'system', '0', '1', '1', '0', '{\"name\":\"plg_system_sef\",\"type\":\"plugin\",\"creationDate\":\"December 2007\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_SEF_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"sef\"}', '', '', '', '0', '0000-00-00 00:00:00', '8', '0');
INSERT INTO `u1260_extensions` VALUES ('430', '0', 'plg_system_logout', 'plugin', 'logout', 'system', '0', '1', '1', '1', '{\"name\":\"plg_system_logout\",\"type\":\"plugin\",\"creationDate\":\"April 2009\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_SYSTEM_LOGOUT_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"logout\"}', '', '', '', '0', '0000-00-00 00:00:00', '3', '0');
INSERT INTO `u1260_extensions` VALUES ('431', '0', 'plg_user_contactcreator', 'plugin', 'contactcreator', 'user', '0', '0', '1', '0', '{\"name\":\"plg_user_contactcreator\",\"type\":\"plugin\",\"creationDate\":\"August 2009\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_CONTACTCREATOR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"contactcreator\"}', '{\"autowebpage\":\"\",\"category\":\"34\",\"autopublish\":\"0\"}', '', '', '0', '0000-00-00 00:00:00', '1', '0');
INSERT INTO `u1260_extensions` VALUES ('432', '0', 'plg_user_joomla', 'plugin', 'joomla', 'user', '0', '1', '1', '0', '{\"name\":\"plg_user_joomla\",\"type\":\"plugin\",\"creationDate\":\"December 2006\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_USER_JOOMLA_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"joomla\"}', '{\"autoregister\":\"1\",\"mail_to_user\":\"1\",\"forceLogout\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '2', '0');
INSERT INTO `u1260_extensions` VALUES ('433', '0', 'plg_user_profile', 'plugin', 'profile', 'user', '0', '0', '1', '0', '{\"name\":\"plg_user_profile\",\"type\":\"plugin\",\"creationDate\":\"January 2008\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_USER_PROFILE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"profile\"}', '{\"register-require_address1\":\"1\",\"register-require_address2\":\"1\",\"register-require_city\":\"1\",\"register-require_region\":\"1\",\"register-require_country\":\"1\",\"register-require_postal_code\":\"1\",\"register-require_phone\":\"1\",\"register-require_website\":\"1\",\"register-require_favoritebook\":\"1\",\"register-require_aboutme\":\"1\",\"register-require_tos\":\"1\",\"register-require_dob\":\"1\",\"profile-require_address1\":\"1\",\"profile-require_address2\":\"1\",\"profile-require_city\":\"1\",\"profile-require_region\":\"1\",\"profile-require_country\":\"1\",\"profile-require_postal_code\":\"1\",\"profile-require_phone\":\"1\",\"profile-require_website\":\"1\",\"profile-require_favoritebook\":\"1\",\"profile-require_aboutme\":\"1\",\"profile-require_tos\":\"1\",\"profile-require_dob\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('434', '0', 'plg_extension_joomla', 'plugin', 'joomla', 'extension', '0', '1', '1', '1', '{\"name\":\"plg_extension_joomla\",\"type\":\"plugin\",\"creationDate\":\"May 2010\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_EXTENSION_JOOMLA_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"joomla\"}', '', '', '', '0', '0000-00-00 00:00:00', '1', '0');
INSERT INTO `u1260_extensions` VALUES ('435', '0', 'plg_content_joomla', 'plugin', 'joomla', 'content', '0', '1', '1', '0', '{\"name\":\"plg_content_joomla\",\"type\":\"plugin\",\"creationDate\":\"November 2010\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_CONTENT_JOOMLA_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"joomla\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('436', '0', 'plg_system_languagecode', 'plugin', 'languagecode', 'system', '0', '0', '1', '0', '{\"name\":\"plg_system_languagecode\",\"type\":\"plugin\",\"creationDate\":\"November 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_SYSTEM_LANGUAGECODE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"languagecode\"}', '', '', '', '0', '0000-00-00 00:00:00', '10', '0');
INSERT INTO `u1260_extensions` VALUES ('437', '0', 'plg_quickicon_joomlaupdate', 'plugin', 'joomlaupdate', 'quickicon', '0', '1', '1', '1', '{\"name\":\"plg_quickicon_joomlaupdate\",\"type\":\"plugin\",\"creationDate\":\"August 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_QUICKICON_JOOMLAUPDATE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"joomlaupdate\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('438', '0', 'plg_quickicon_extensionupdate', 'plugin', 'extensionupdate', 'quickicon', '0', '1', '1', '1', '{\"name\":\"plg_quickicon_extensionupdate\",\"type\":\"plugin\",\"creationDate\":\"August 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_QUICKICON_EXTENSIONUPDATE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"extensionupdate\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('439', '0', 'plg_captcha_recaptcha', 'plugin', 'recaptcha', 'captcha', '0', '0', '1', '0', '{\"name\":\"plg_captcha_recaptcha\",\"type\":\"plugin\",\"creationDate\":\"December 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.4.0\",\"description\":\"PLG_CAPTCHA_RECAPTCHA_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"recaptcha\"}', '{\"public_key\":\"\",\"private_key\":\"\",\"theme\":\"clean\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('440', '0', 'plg_system_highlight', 'plugin', 'highlight', 'system', '0', '1', '1', '0', '{\"name\":\"plg_system_highlight\",\"type\":\"plugin\",\"creationDate\":\"August 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_SYSTEM_HIGHLIGHT_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"highlight\"}', '', '', '', '0', '0000-00-00 00:00:00', '7', '0');
INSERT INTO `u1260_extensions` VALUES ('441', '0', 'plg_content_finder', 'plugin', 'finder', 'content', '0', '0', '1', '0', '{\"name\":\"plg_content_finder\",\"type\":\"plugin\",\"creationDate\":\"December 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_CONTENT_FINDER_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"finder\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('442', '0', 'plg_finder_categories', 'plugin', 'categories', 'finder', '0', '1', '1', '0', '{\"name\":\"plg_finder_categories\",\"type\":\"plugin\",\"creationDate\":\"August 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_FINDER_CATEGORIES_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"categories\"}', '', '', '', '0', '0000-00-00 00:00:00', '1', '0');
INSERT INTO `u1260_extensions` VALUES ('443', '0', 'plg_finder_contacts', 'plugin', 'contacts', 'finder', '0', '1', '1', '0', '{\"name\":\"plg_finder_contacts\",\"type\":\"plugin\",\"creationDate\":\"August 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_FINDER_CONTACTS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"contacts\"}', '', '', '', '0', '0000-00-00 00:00:00', '2', '0');
INSERT INTO `u1260_extensions` VALUES ('444', '0', 'plg_finder_content', 'plugin', 'content', 'finder', '0', '1', '1', '0', '{\"name\":\"plg_finder_content\",\"type\":\"plugin\",\"creationDate\":\"August 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_FINDER_CONTENT_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"content\"}', '', '', '', '0', '0000-00-00 00:00:00', '3', '0');
INSERT INTO `u1260_extensions` VALUES ('445', '0', 'plg_finder_newsfeeds', 'plugin', 'newsfeeds', 'finder', '0', '1', '1', '0', '{\"name\":\"plg_finder_newsfeeds\",\"type\":\"plugin\",\"creationDate\":\"August 2011\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_FINDER_NEWSFEEDS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"newsfeeds\"}', '', '', '', '0', '0000-00-00 00:00:00', '4', '0');
INSERT INTO `u1260_extensions` VALUES ('447', '0', 'plg_finder_tags', 'plugin', 'tags', 'finder', '0', '1', '1', '0', '{\"name\":\"plg_finder_tags\",\"type\":\"plugin\",\"creationDate\":\"February 2013\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_FINDER_TAGS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"tags\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('448', '0', 'plg_twofactorauth_totp', 'plugin', 'totp', 'twofactorauth', '0', '0', '1', '0', '{\"name\":\"plg_twofactorauth_totp\",\"type\":\"plugin\",\"creationDate\":\"August 2013\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.2.0\",\"description\":\"PLG_TWOFACTORAUTH_TOTP_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"totp\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('449', '0', 'plg_authentication_cookie', 'plugin', 'cookie', 'authentication', '0', '1', '1', '0', '{\"name\":\"plg_authentication_cookie\",\"type\":\"plugin\",\"creationDate\":\"July 2013\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_AUTH_COOKIE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"cookie\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('450', '0', 'plg_twofactorauth_yubikey', 'plugin', 'yubikey', 'twofactorauth', '0', '0', '1', '0', '{\"name\":\"plg_twofactorauth_yubikey\",\"type\":\"plugin\",\"creationDate\":\"September 2013\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.2.0\",\"description\":\"PLG_TWOFACTORAUTH_YUBIKEY_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"yubikey\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('451', '0', 'plg_search_tags', 'plugin', 'tags', 'search', '0', '1', '1', '0', '{\"name\":\"plg_search_tags\",\"type\":\"plugin\",\"creationDate\":\"March 2014\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.0.0\",\"description\":\"PLG_SEARCH_TAGS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"tags\"}', '{\"search_limit\":\"50\",\"show_tagged_items\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('452', '0', 'plg_system_updatenotification', 'plugin', 'updatenotification', 'system', '0', '1', '1', '0', '{\"name\":\"plg_system_updatenotification\",\"type\":\"plugin\",\"creationDate\":\"May 2015\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.5.0\",\"description\":\"PLG_SYSTEM_UPDATENOTIFICATION_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"updatenotification\"}', '{\"lastrun\":1515498963}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('453', '0', 'plg_editors-xtd_module', 'plugin', 'module', 'editors-xtd', '0', '1', '1', '0', '{\"name\":\"plg_editors-xtd_module\",\"type\":\"plugin\",\"creationDate\":\"October 2015\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.5.0\",\"description\":\"PLG_MODULE_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"module\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('454', '0', 'plg_system_stats', 'plugin', 'stats', 'system', '0', '1', '1', '0', '{\"name\":\"plg_system_stats\",\"type\":\"plugin\",\"creationDate\":\"November 2013\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.5.0\",\"description\":\"PLG_SYSTEM_STATS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"stats\"}', '{\"mode\":3,\"lastrun\":\"\",\"unique_id\":\"9614ff6e49dbded49c5c85322d31f53412b8852b\",\"interval\":12}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('455', '0', 'plg_installer_packageinstaller', 'plugin', 'packageinstaller', 'installer', '0', '1', '1', '1', '{\"name\":\"plg_installer_packageinstaller\",\"type\":\"plugin\",\"creationDate\":\"May 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.6.0\",\"description\":\"PLG_INSTALLER_PACKAGEINSTALLER_PLUGIN_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"packageinstaller\"}', '', '', '', '0', '0000-00-00 00:00:00', '1', '0');
INSERT INTO `u1260_extensions` VALUES ('456', '0', 'PLG_INSTALLER_FOLDERINSTALLER', 'plugin', 'folderinstaller', 'installer', '0', '1', '1', '1', '{\"name\":\"PLG_INSTALLER_FOLDERINSTALLER\",\"type\":\"plugin\",\"creationDate\":\"May 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.6.0\",\"description\":\"PLG_INSTALLER_FOLDERINSTALLER_PLUGIN_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"folderinstaller\"}', '', '', '', '0', '0000-00-00 00:00:00', '2', '0');
INSERT INTO `u1260_extensions` VALUES ('457', '0', 'PLG_INSTALLER_URLINSTALLER', 'plugin', 'urlinstaller', 'installer', '0', '1', '1', '1', '{\"name\":\"PLG_INSTALLER_URLINSTALLER\",\"type\":\"plugin\",\"creationDate\":\"May 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.6.0\",\"description\":\"PLG_INSTALLER_URLINSTALLER_PLUGIN_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"urlinstaller\"}', '', '', '', '0', '0000-00-00 00:00:00', '3', '0');
INSERT INTO `u1260_extensions` VALUES ('458', '0', 'plg_quickicon_phpversioncheck', 'plugin', 'phpversioncheck', 'quickicon', '0', '1', '1', '1', '{\"name\":\"plg_quickicon_phpversioncheck\",\"type\":\"plugin\",\"creationDate\":\"August 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_QUICKICON_PHPVERSIONCHECK_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"phpversioncheck\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('459', '0', 'plg_editors-xtd_menu', 'plugin', 'menu', 'editors-xtd', '0', '1', '1', '0', '{\"name\":\"plg_editors-xtd_menu\",\"type\":\"plugin\",\"creationDate\":\"August 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_EDITORS-XTD_MENU_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"menu\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('460', '0', 'plg_editors-xtd_contact', 'plugin', 'contact', 'editors-xtd', '0', '1', '1', '0', '{\"name\":\"plg_editors-xtd_contact\",\"type\":\"plugin\",\"creationDate\":\"October 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_EDITORS-XTD_CONTACT_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"contact\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('461', '0', 'plg_system_fields', 'plugin', 'fields', 'system', '0', '1', '1', '0', '{\"name\":\"plg_system_fields\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_SYSTEM_FIELDS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"fields\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('462', '0', 'plg_fields_calendar', 'plugin', 'calendar', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_calendar\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_CALENDAR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"calendar\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('463', '0', 'plg_fields_checkboxes', 'plugin', 'checkboxes', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_checkboxes\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_CHECKBOXES_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"checkboxes\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('464', '0', 'plg_fields_color', 'plugin', 'color', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_color\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_COLOR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"color\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('465', '0', 'plg_fields_editor', 'plugin', 'editor', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_editor\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_EDITOR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"editor\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('466', '0', 'plg_fields_imagelist', 'plugin', 'imagelist', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_imagelist\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_IMAGELIST_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"imagelist\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('467', '0', 'plg_fields_integer', 'plugin', 'integer', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_integer\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_INTEGER_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"integer\"}', '{\"multiple\":\"0\",\"first\":\"1\",\"last\":\"100\",\"step\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('468', '0', 'plg_fields_list', 'plugin', 'list', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_list\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_LIST_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"list\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('469', '0', 'plg_fields_media', 'plugin', 'media', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_media\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_MEDIA_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"media\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('470', '0', 'plg_fields_radio', 'plugin', 'radio', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_radio\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_RADIO_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"radio\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('471', '0', 'plg_fields_sql', 'plugin', 'sql', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_sql\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_SQL_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"sql\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('472', '0', 'plg_fields_text', 'plugin', 'text', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_text\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_TEXT_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"text\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('473', '0', 'plg_fields_textarea', 'plugin', 'textarea', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_textarea\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_TEXTAREA_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"textarea\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('474', '0', 'plg_fields_url', 'plugin', 'url', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_url\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_URL_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"url\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('475', '0', 'plg_fields_user', 'plugin', 'user', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_user\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_USER_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"user\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('476', '0', 'plg_fields_usergrouplist', 'plugin', 'usergrouplist', 'fields', '0', '1', '1', '0', '{\"name\":\"plg_fields_usergrouplist\",\"type\":\"plugin\",\"creationDate\":\"March 2016\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_FIELDS_USERGROUPLIST_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"usergrouplist\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('477', '0', 'plg_content_fields', 'plugin', 'fields', 'content', '0', '1', '1', '0', '{\"name\":\"plg_content_fields\",\"type\":\"plugin\",\"creationDate\":\"February 2017\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_CONTENT_FIELDS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"fields\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('478', '0', 'plg_editors-xtd_fields', 'plugin', 'fields', 'editors-xtd', '0', '1', '1', '0', '{\"name\":\"plg_editors-xtd_fields\",\"type\":\"plugin\",\"creationDate\":\"February 2017\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.7.0\",\"description\":\"PLG_EDITORS-XTD_FIELDS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"fields\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('479', '0', 'plg_sampledata_blog', 'plugin', 'blog', 'sampledata', '0', '0', '1', '0', '{\"name\":\"plg_sampledata_blog\",\"type\":\"plugin\",\"creationDate\":\"July 2017\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.8.0\",\"description\":\"PLG_SAMPLEDATA_BLOG_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"blog\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('503', '0', 'beez3', 'template', 'beez3', '', '0', '1', '1', '0', '{\"name\":\"beez3\",\"type\":\"template\",\"creationDate\":\"25 November 2009\",\"author\":\"Angie Radtke\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters, Inc. All rights reserved.\",\"authorEmail\":\"a.radtke@derauftritt.de\",\"authorUrl\":\"http:\\/\\/www.der-auftritt.de\",\"version\":\"3.1.0\",\"description\":\"TPL_BEEZ3_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"templateDetails\"}', '{\"wrapperSmall\":\"53\",\"wrapperLarge\":\"72\",\"sitetitle\":\"\",\"sitedescription\":\"\",\"navposition\":\"center\",\"templatecolor\":\"nature\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('504', '0', 'hathor', 'template', 'hathor', '', '1', '1', '1', '0', '{\"name\":\"hathor\",\"type\":\"template\",\"creationDate\":\"May 2010\",\"author\":\"Andrea Tarr\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters, Inc. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"\",\"version\":\"3.0.0\",\"description\":\"TPL_HATHOR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"templateDetails\"}', '{\"showSiteName\":\"0\",\"colourChoice\":\"0\",\"boldText\":\"0\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('506', '0', 'protostar', 'template', 'protostar', '', '0', '1', '1', '0', '{\"name\":\"protostar\",\"type\":\"template\",\"creationDate\":\"4\\/30\\/2012\",\"author\":\"Kyle Ledbetter\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters, Inc. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"\",\"version\":\"1.0\",\"description\":\"TPL_PROTOSTAR_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"templateDetails\"}', '{\"templateColor\":\"\",\"logoFile\":\"\",\"googleFont\":\"1\",\"googleFontName\":\"Open+Sans\",\"fluidContainer\":\"0\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('507', '0', 'isis', 'template', 'isis', '', '1', '1', '1', '0', '{\"name\":\"isis\",\"type\":\"template\",\"creationDate\":\"3\\/30\\/2012\",\"author\":\"Kyle Ledbetter\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters, Inc. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"\",\"version\":\"1.0\",\"description\":\"TPL_ISIS_XML_DESCRIPTION\",\"group\":\"\",\"filename\":\"templateDetails\"}', '{\"templateColor\":\"\",\"logoFile\":\"\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('600', '802', 'English (en-GB)', 'language', 'en-GB', '', '0', '1', '1', '1', '{\"name\":\"English (en-GB)\",\"type\":\"language\",\"creationDate\":\"September 2017\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.8.0\",\"description\":\"en-GB site language\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('601', '802', 'English (en-GB)', 'language', 'en-GB', '', '1', '1', '1', '1', '{\"name\":\"English (en-GB)\",\"type\":\"language\",\"creationDate\":\"September 2017\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.8.0\",\"description\":\"en-GB administrator language\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('700', '0', 'files_joomla', 'file', 'joomla', '', '0', '1', '1', '1', '{\"name\":\"files_joomla\",\"type\":\"file\",\"creationDate\":\"September 2017\",\"author\":\"Joomla! Project\",\"copyright\":\"(C) 2005 - 2017 Open Source Matters. All rights reserved\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.8.0\",\"description\":\"FILES_JOOMLA_XML_DESCRIPTION\",\"group\":\"\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('802', '0', 'English (en-GB) Language Pack', 'package', 'pkg_en-GB', '', '0', '1', '1', '1', '{\"name\":\"English (en-GB) Language Pack\",\"type\":\"package\",\"creationDate\":\"September 2017\",\"author\":\"Joomla! Project\",\"copyright\":\"Copyright (C) 2005 - 2017 Open Source Matters, Inc. All rights reserved.\",\"authorEmail\":\"admin@joomla.org\",\"authorUrl\":\"www.joomla.org\",\"version\":\"3.8.0.1\",\"description\":\"en-GB language pack\",\"group\":\"\",\"filename\":\"pkg_en-GB\"}', '', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10011', '10171', 'thePHPfactory Open Graph Plugin', 'plugin', 'factoryopengraph', 'system', '0', '0', '1', '0', '{\"name\":\"thePHPfactory Open Graph Plugin\",\"type\":\"plugin\",\"creationDate\":\"November 2015\",\"author\":\"thePHPfactory\",\"copyright\":\"\",\"authorEmail\":\"contact@thePHPfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.0\",\"description\":\"thePHPfactory - Open Graph plugin\",\"group\":\"\",\"filename\":\"factoryopengraph\"}', '{}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10160', '10171', 'JobsFactory', 'component', 'com_jobsfactory', '', '1', '1', '0', '0', '{\"name\":\"JobsFactory\",\"type\":\"component\",\"creationDate\":\"2017\",\"author\":\"thePHPfactory\",\"copyright\":\"thePHPfactory\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"2.0.2\",\"description\":\"Jobs Factory\",\"group\":\"\",\"filename\":\"jobsfactory\"}', '{}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10161', '10171', 'jobsFactory Featured module', 'module', 'mod_jobsfactory_featured', '', '0', '1', '0', '0', '{\"name\":\"jobsFactory Featured module\",\"type\":\"module\",\"creationDate\":\"December 2014\",\"author\":\"thePHPfactory\",\"copyright\":\"SKEPSIS Consult SRL\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.5.0\",\"description\":\"Module for Jobs Factory\",\"group\":\"\",\"filename\":\"mod_jobsfactory_featured\"}', '{\"force_itemid\":\"\",\"nr_jobs_displayed\":\"5\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10162', '10171', 'jobsFactory Filters module', 'module', 'mod_jobsfactory_filters', '', '0', '1', '0', '0', '{\"name\":\"jobsFactory Filters module\",\"type\":\"module\",\"creationDate\":\"December 2014\",\"author\":\"thePHPfactory\",\"copyright\":\"SKEPSIS Consult SRL\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.5.0\",\"description\":\"Module for Jobs Factory\",\"group\":\"\",\"filename\":\"mod_jobsfactory_filters\"}', '{\"force_itemid\":\"\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10163', '10171', 'jobsFactory Latest Jobs', 'module', 'mod_jobsfactory_latest', '', '0', '1', '0', '0', '{\"name\":\"jobsFactory Latest Jobs\",\"type\":\"module\",\"creationDate\":\"December 2014\",\"author\":\"thePHPfactory\",\"copyright\":\"SKEPSIS Consult SRL\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.5.0\",\"description\":\"Module for Jobs Factory\",\"group\":\"\",\"filename\":\"mod_jobsfactory_latest\"}', '{\"force_itemid\":\"\",\"nr_jobs_displayed\":\"5\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10164', '10171', 'jobsFactory Popular Jobs', 'module', 'mod_jobsfactory_popular', '', '0', '1', '0', '0', '{\"name\":\"jobsFactory Popular Jobs\",\"type\":\"module\",\"creationDate\":\"December 2014\",\"author\":\"thePHPfactory\",\"copyright\":\"SKEPSIS Consult SRL\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.5.0\",\"description\":\"Module for Jobs Factory\",\"group\":\"\",\"filename\":\"mod_jobsfactory_popular\"}', '{\"force_itemid\":\"\",\"nr_jobs_displayed\":\"5\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10165', '10171', 'jobsFactory Random Jobs', 'module', 'mod_jobsfactory_random', '', '0', '1', '0', '0', '{\"name\":\"jobsFactory Random Jobs\",\"type\":\"module\",\"creationDate\":\"December 2014\",\"author\":\"thePHPfactory\",\"copyright\":\"SKEPSIS Consult SRL\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.5.0\",\"description\":\"Module for Jobs Factory Random Jobs\",\"group\":\"\",\"filename\":\"mod_jobsfactory_random\"}', '{\"force_itemid\":\"\",\"nr_jobs_displayed\":\"5\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10166', '10171', 'jobsFactory Search module', 'module', 'mod_jobsfactory_search', '', '0', '1', '0', '0', '{\"name\":\"jobsFactory Search module\",\"type\":\"module\",\"creationDate\":\"December 2014\",\"author\":\"thePHPfactory\",\"copyright\":\"SKEPSIS Consult SRL\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.5.0\",\"description\":\"Module for Jobs Factory\",\"group\":\"\",\"filename\":\"mod_jobsfactory_search\"}', '{\"force_itemid\":\"\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10167', '10171', 'jobsFactory Tag Cloud', 'module', 'mod_jobsfactorycloud', '', '0', '1', '0', '0', '{\"name\":\"jobsFactory Tag Cloud\",\"type\":\"module\",\"creationDate\":\"December 2014\",\"author\":\"thePHPfactory\",\"copyright\":\"SKEPSIS Consult SRL\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.5.0\",\"description\":\"Jobs Tag Clouds generates a Cloud of the most ocurrences jobs tags\",\"group\":\"\",\"filename\":\"mod_jobsfactorycloud\"}', '{\"max_tags\":\"40\",\"force_itemid\":\"\",\"min_font_size\":\"8\",\"max_font_size\":\"20\",\"min_tag_lenght\":\"4\",\"max_tag_lenght\":\"15\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10168', '10171', 'jobsFactory Category Tree Module', 'module', 'mod_jobsfactorytree', '', '0', '1', '0', '0', '{\"name\":\"jobsFactory Category Tree Module\",\"type\":\"module\",\"creationDate\":\"December 2014\",\"author\":\"thePHPfactory\",\"copyright\":\"SKEPSIS Consult SRL\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.5.0\",\"description\":\"Module for Jobs Categories\",\"group\":\"\",\"filename\":\"mod_jobsfactorytree\"}', '{\"category_counter\":\"0\",\"force_itemid\":\"\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10169', '10171', 'plg_search_jobsfactory', 'plugin', 'jobsfactory', 'search', '0', '1', '1', '0', '{\"name\":\"plg_search_jobsfactory\",\"type\":\"plugin\",\"creationDate\":\"December 2014\",\"author\":\"thePHPfactory\",\"copyright\":\"thePHPfactory\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.5.0\",\"description\":\"Allows Searching of Jobs Component\",\"group\":\"\",\"filename\":\"jobsfactory\"}', '{}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10170', '10171', 'Jobs Factory User plugin', 'plugin', 'jobsfactory', 'user', '0', '1', '1', '0', '{\"name\":\"Jobs Factory User plugin\",\"type\":\"plugin\",\"creationDate\":\"October 2015\",\"author\":\"thePHPfactory\",\"copyright\":\"\",\"authorEmail\":\"contact@thePHPfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.0\",\"description\":\"Jobs Factory - User plugin\",\"group\":\"\",\"filename\":\"auctionfactory\"}', '{}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10171', '0', 'JobsFactory', 'package', 'pkg_jobsfactory', '', '0', '1', '1', '0', '{\"name\":\"JobsFactory\",\"type\":\"package\",\"creationDate\":\"2017\",\"author\":\"thePHPfactory\",\"copyright\":\"SKEPSIS Consult SRL\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"2.0.2\",\"description\":\"Jobs Factory Installer\",\"group\":\"\",\"filename\":\"pkg_jobsfactory\"}', '{}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10184', '0', 'Auction Factory Plugin auctions search', 'plugin', 'auctionfactory', 'search', '0', '1', '1', '0', '{\"name\":\"Auction Factory Plugin auctions search\",\"type\":\"plugin\",\"creationDate\":\"January 2014\",\"author\":\"thePHPfactory\",\"copyright\":\"\",\"authorEmail\":\"contact@thePHPfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.5\",\"description\":\"Allows Searching in Auction Component\",\"group\":\"\",\"filename\":\"auctionfactory\"}', '{}', '', '', '0', '0000-00-00 00:00:00', '0', '-1');
INSERT INTO `u1260_extensions` VALUES ('10194', '0', 'plg_search_adsfactory', 'plugin', 'adsfactory', 'search', '0', '0', '1', '0', '{\"name\":\"plg_search_adsfactory\",\"type\":\"plugin\",\"creationDate\":\"Decembrie 2014\",\"author\":\"ThePHPFactory\",\"copyright\":\"SKEPSIS Consult SRL\",\"authorEmail\":\"contact@thephpfactory.com\",\"authorUrl\":\"www.thePHPfactory.com\",\"version\":\"4.2.9\",\"description\":\"Allows Searching of Adsfactory Component\",\"group\":\"\",\"filename\":\"adsfactory\"}', '{\"search_limit\":\"50\",\"search_content\":\"0\",\"search_archived\":\"0\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10195', '0', 'PLG_USER_ADS', 'plugin', 'ads', 'user', '0', '0', '1', '0', '{\"name\":\"PLG_USER_ADS\",\"type\":\"plugin\",\"creationDate\":\"October 2015\",\"author\":\"thePHPfactory\",\"copyright\":\"SKEPSIS Consult SRL\",\"authorEmail\":\"contact@thePHPfactory.com\",\"authorUrl\":\"http:\\/\\/www.thePHPfactory.com\",\"version\":\"1.0\",\"description\":\"Ads Factory - User Plugin\",\"group\":\"\",\"filename\":\"ads\"}', '{\"integrate\":\"0\",\"showpaypalemail\":\"1\",\"showcustomfields\":\"1\",\"showaboutme\":\"1\",\"showaddressfields\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10197', '10204', 'Community Builder Library', 'library', 'CBLib', '', '0', '1', '1', '0', '{\"name\":\"Community Builder Library\",\"type\":\"library\",\"creationDate\":\"2017-11-16\",\"author\":\"CB Team\",\"copyright\":\"(C) 2004-2017 www.joomlapolis.com \\/ Lightning MultiCom SA - and its licensors, all rights reserved\",\"authorEmail\":\"cbteam@joomlapolis.com\",\"authorUrl\":\"http:\\/\\/www.joomlapolis.com\\/\",\"version\":\"2.1.3+build.2017.11.16.20.21.51.1a2f01fa1\",\"description\":\"Community Builder Library\",\"group\":\"\",\"filename\":\"CBLib\"}', '{}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10198', '10204', 'Community Builder System plugin', 'plugin', 'communitybuilder', 'system', '0', '1', '1', '0', '{\"name\":\"Community Builder System plugin\",\"type\":\"plugin\",\"creationDate\":\"2017-11-16\",\"author\":\"CB Team\",\"copyright\":\"Copyright (C) 2004-2017 www.joomlapolis.com \\/ Lightning MultiCom SA - and its licensors, all rights reserved\",\"authorEmail\":\"cbteam@joomlapolis.com\",\"authorUrl\":\"http:\\/\\/www.joomlapolis.com\\/\",\"version\":\"2.1.3+build.2017.11.16.20.21.51.1a2f01fa1\",\"description\":\"Community Builder System Plugin for Joomla!\",\"group\":\"\",\"filename\":\"communitybuilder\"}', '{\"redirect_urls\":\"1\",\"rewrite_urls\":\"1\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10199', '10204', 'comprofiler', 'component', 'com_comprofiler', '', '1', '1', '0', '0', '{\"name\":\"comprofiler\",\"type\":\"component\",\"creationDate\":\"2017-11-16\",\"author\":\"CB Team\",\"copyright\":\"Copyright (C) 2004-2017 www.joomlapolis.com \\/ Lightning MultiCom SA - and its licensors, all rights reserved\",\"authorEmail\":\"cbteam@joomlapolis.com\",\"authorUrl\":\"http:\\/\\/www.joomlapolis.com\\/\",\"version\":\"2.1.3+build.2017.11.16.20.21.51.1a2f01fa1\",\"description\":\"Community Builder for Joomla!\",\"group\":\"\",\"filename\":\"comprofiler\"}', '{}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10200', '10204', 'Community Builder Login module', 'module', 'mod_cblogin', '', '0', '1', '0', '0', '{\"name\":\"Community Builder Login module\",\"type\":\"module\",\"creationDate\":\"2017-11-16\",\"author\":\"CB Team\",\"copyright\":\"(C) 2004-2017 www.joomlapolis.com \\/ Lightning MultiCom SA - and its licensors, all rights reserved2 License\",\"authorEmail\":\"cbteam@joomlapolis.com\",\"authorUrl\":\"http:\\/\\/www.joomlapolis.com\\/\",\"version\":\"2.1.3+build.2017.11.16.20.21.51.1a2f01fa1\",\"description\":\"Login module to be used with Community Builder instead of the Login module.\",\"group\":\"\",\"filename\":\"mod_cblogin\"}', '{\"show_buttons_icons\":\"0\",\"https_post\":\"0\",\"cb_plugins\":\"0\",\"pretext\":\"\",\"posttext\":\"\",\"login\":\"\",\"name_label\":\"5\",\"name_length\":\"14\",\"pass_label\":\"5\",\"pass_length\":\"14\",\"key_label\":\"5\",\"key_length\":\"14\",\"remember_enabled\":\"1\",\"show_lostpass\":\"1\",\"show_newaccount\":\"1\",\"login_message\":\"0\",\"logoutpretext\":\"\",\"logoutposttext\":\"\",\"logout\":\"index.php\",\"greeting\":\"1\",\"show_avatar\":\"1\",\"text_show_profile\":\"\",\"icon_show_profile\":\"0\",\"text_edit_profile\":\"\",\"icon_edit_profile\":\"0\",\"show_pms\":\"0\",\"show_pms_icon\":\"0\",\"show_connection_notifications\":\"0\",\"show_connection_notifications_icon\":\"0\",\"logout_message\":\"0\",\"style_username_cssclass\":\"\",\"style_password_cssclass\":\"\",\"style_secretkey_cssclass\":\"\",\"style_login_cssclass\":\"\",\"style_logout_cssclass\":\"\",\"style_forgotlogin_cssclass\":\"\",\"style_register_cssclass\":\"\",\"style_profile_cssclass\":\"\",\"style_profileedit_cssclass\":\"\",\"style_connrequests_cssclass\":\"\",\"style_privatemsgs_cssclass\":\"\",\"layout\":\"_:bootstrap\",\"cache\":\"0\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10201', '10204', 'Community Builder Online module', 'module', 'mod_comprofileronline', '', '0', '1', '0', '0', '{\"name\":\"Community Builder Online module\",\"type\":\"module\",\"creationDate\":\"2017-11-16\",\"author\":\"CB Team\",\"copyright\":\"(C) 2004-2017 www.joomlapolis.com \\/ Lightning MultiCom SA - and its licensors, all rights reserved2 License\",\"authorEmail\":\"cbteam@joomlapolis.com\",\"authorUrl\":\"http:\\/\\/www.joomlapolis.com\\/\",\"version\":\"2.1.3+build.2017.11.16.20.21.51.1a2f01fa1\",\"description\":\"Displays a list of users logged in with a link to their profile.\",\"group\":\"\",\"filename\":\"mod_comprofileronline\"}', '{\"mode\":\"1\",\"pretext\":\"\",\"posttext\":\"\",\"usertext\":\"\",\"limit\":\"30\",\"exclude\":\"\",\"cb_plugins\":\"0\",\"custom_field\":\"username\",\"custom_direction\":\"ASC\",\"label\":\"1\",\"separator\":\",\",\"layout\":\"_:default\",\"cache\":\"0\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10202', '10204', 'Community Builder Workflows module', 'module', 'mod_comprofilermoderator', '', '0', '1', '0', '0', '{\"name\":\"Community Builder Workflows module\",\"type\":\"module\",\"creationDate\":\"2017-11-16\",\"author\":\"CB Team\",\"copyright\":\"(C) 2004-2017 www.joomlapolis.com \\/ Lightning MultiCom SA - and its licensors, all rights reserved2 License\",\"authorEmail\":\"cbteam@joomlapolis.com\",\"authorUrl\":\"http:\\/\\/www.joomlapolis.com\\/\",\"version\":\"2.1.3+build.2017.11.16.20.21.51.1a2f01fa1\",\"description\":\"Displays Notifications of pending actions for the moderator and connections functionality of Community Builder.\",\"group\":\"\",\"filename\":\"mod_comprofilermoderator\"}', '{\"pretext\":\"\",\"posttext\":\"\",\"show_banned\":\"1\",\"show_image_approval\":\"1\",\"show_user_reports\":\"1\",\"show_uban_requests\":\"1\",\"show_user_approval\":\"1\",\"show_pms\":\"1\",\"show_connections\":\"1\",\"cb_plugins\":\"0\",\"layout\":\"_:default\",\"cache\":\"0\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10203', '10204', 'Community Builder Admin module', 'module', 'mod_cbadmin', '', '1', '1', '2', '0', '{\"name\":\"Community Builder Admin module\",\"type\":\"module\",\"creationDate\":\"2017-11-16\",\"author\":\"CB Team\",\"copyright\":\"Copyright (C) 2004-2017 www.joomlapolis.com \\/ Lightning MultiCom SA - and its licensors, all rights reserved\",\"authorEmail\":\"cbteam@joomlapolis.com\",\"authorUrl\":\"http:\\/\\/www.joomlapolis.com\",\"version\":\"2.1.3+build.2017.11.16.20.21.51.1a2f01fa1\",\"description\":\"Community Builder Admin Module for Joomla!\",\"group\":\"\",\"filename\":\"mod_cbadmin\"}', '{\"mode\":\"1\",\"menu_cb\":\"1\",\"menu_cbsubs\":\"1\",\"menu_cbgj\":\"1\",\"menu_plugins\":\"0\",\"feed_entries\":\"5\",\"feed_duration\":\"12\",\"modal_display\":\"1\",\"modal_width\":\"90%\",\"modal_height\":\"90vh\"}', '', '', '0', '0000-00-00 00:00:00', '0', '0');
INSERT INTO `u1260_extensions` VALUES ('10204', '0', 'Community Builder Package', 'package', 'pkg_communitybuilder', '', '0', '1', '1', '0', '{\"name\":\"Community Builder Package\",\"type\":\"package\",\"creationDate\":\"2017-11-16\",\"author\":\"CB Team\",\"copyright\":\"Copyright (C) 2004-2017 www.joomlapolis.com \\/ Lightning MultiCom SA - and its licensors, all rights reserved\",\"authorEmail\":\"cbteam@joomlapolis.com\",\"authorUrl\":\"http:\\/\\/www.joomlapolis.com\\/\",\"version\":\"2.1.3\",\"description\":\"Community Builder 2.1.3+build.2017.11.16.20.21.51.1a2f01fa1\",\"group\":\"\",\"filename\":\"pkg_communitybuilder\"}', '{}', '', '', '0', '0000-00-00 00:00:00', '0', '0');

-- ----------------------------
-- Table structure for `u1260_fields`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_fields`;
CREATE TABLE `u1260_fields` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `asset_id` int(10) unsigned NOT NULL DEFAULT '0',
  `context` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `group_id` int(10) unsigned NOT NULL DEFAULT '0',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `default_value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` tinyint(1) NOT NULL DEFAULT '0',
  `required` tinyint(1) NOT NULL DEFAULT '0',
  `checked_out` int(11) NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `ordering` int(11) NOT NULL DEFAULT '0',
  `params` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `fieldparams` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `language` char(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `created_user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `modified_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_by` int(10) unsigned NOT NULL DEFAULT '0',
  `access` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `idx_checkout` (`checked_out`),
  KEY `idx_state` (`state`),
  KEY `idx_created_user_id` (`created_user_id`),
  KEY `idx_access` (`access`),
  KEY `idx_context` (`context`(191)),
  KEY `idx_language` (`language`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_fields
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_fields_categories`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_fields_categories`;
CREATE TABLE `u1260_fields_categories` (
  `field_id` int(11) NOT NULL DEFAULT '0',
  `category_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`field_id`,`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_fields_categories
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_fields_groups`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_fields_groups`;
CREATE TABLE `u1260_fields_groups` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `asset_id` int(10) unsigned NOT NULL DEFAULT '0',
  `context` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` tinyint(1) NOT NULL DEFAULT '0',
  `checked_out` int(11) NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `ordering` int(11) NOT NULL DEFAULT '0',
  `params` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `language` char(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `created_by` int(10) unsigned NOT NULL DEFAULT '0',
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_by` int(10) unsigned NOT NULL DEFAULT '0',
  `access` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `idx_checkout` (`checked_out`),
  KEY `idx_state` (`state`),
  KEY `idx_created_by` (`created_by`),
  KEY `idx_access` (`access`),
  KEY `idx_context` (`context`(191)),
  KEY `idx_language` (`language`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_fields_groups
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_fields_values`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_fields_values`;
CREATE TABLE `u1260_fields_values` (
  `field_id` int(10) unsigned NOT NULL,
  `item_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Allow references to items which have strings as ids, eg. none db systems.',
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  KEY `idx_field_id` (`field_id`),
  KEY `idx_item_id` (`item_id`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_fields_values
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_filters`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_filters`;
CREATE TABLE `u1260_finder_filters` (
  `filter_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `alias` varchar(255) NOT NULL,
  `state` tinyint(1) NOT NULL DEFAULT '1',
  `created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `created_by` int(10) unsigned NOT NULL,
  `created_by_alias` varchar(255) NOT NULL,
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_by` int(10) unsigned NOT NULL DEFAULT '0',
  `checked_out` int(10) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `map_count` int(10) unsigned NOT NULL DEFAULT '0',
  `data` mediumtext NOT NULL,
  `params` longtext,
  PRIMARY KEY (`filter_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_filters
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links`;
CREATE TABLE `u1260_finder_links` (
  `link_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(255) NOT NULL,
  `route` varchar(255) NOT NULL,
  `title` varchar(400) DEFAULT NULL,
  `description` text,
  `indexdate` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `md5sum` varchar(32) DEFAULT NULL,
  `published` tinyint(1) NOT NULL DEFAULT '1',
  `state` int(5) DEFAULT '1',
  `access` int(5) DEFAULT '0',
  `language` varchar(8) NOT NULL,
  `publish_start_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_end_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `start_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `end_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `list_price` double unsigned NOT NULL DEFAULT '0',
  `sale_price` double unsigned NOT NULL DEFAULT '0',
  `type_id` int(11) NOT NULL,
  `object` mediumblob NOT NULL,
  PRIMARY KEY (`link_id`),
  KEY `idx_type` (`type_id`),
  KEY `idx_md5` (`md5sum`),
  KEY `idx_url` (`url`(75)),
  KEY `idx_published_list` (`published`,`state`,`access`,`publish_start_date`,`publish_end_date`,`list_price`),
  KEY `idx_published_sale` (`published`,`state`,`access`,`publish_start_date`,`publish_end_date`,`sale_price`),
  KEY `idx_title` (`title`(100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_terms0`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_terms0`;
CREATE TABLE `u1260_finder_links_terms0` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_terms0
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_terms1`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_terms1`;
CREATE TABLE `u1260_finder_links_terms1` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_terms1
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_terms2`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_terms2`;
CREATE TABLE `u1260_finder_links_terms2` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_terms2
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_terms3`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_terms3`;
CREATE TABLE `u1260_finder_links_terms3` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_terms3
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_terms4`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_terms4`;
CREATE TABLE `u1260_finder_links_terms4` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_terms4
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_terms5`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_terms5`;
CREATE TABLE `u1260_finder_links_terms5` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_terms5
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_terms6`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_terms6`;
CREATE TABLE `u1260_finder_links_terms6` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_terms6
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_terms7`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_terms7`;
CREATE TABLE `u1260_finder_links_terms7` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_terms7
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_terms8`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_terms8`;
CREATE TABLE `u1260_finder_links_terms8` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_terms8
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_terms9`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_terms9`;
CREATE TABLE `u1260_finder_links_terms9` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_terms9
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_termsa`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_termsa`;
CREATE TABLE `u1260_finder_links_termsa` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_termsa
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_termsb`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_termsb`;
CREATE TABLE `u1260_finder_links_termsb` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_termsb
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_termsc`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_termsc`;
CREATE TABLE `u1260_finder_links_termsc` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_termsc
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_termsd`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_termsd`;
CREATE TABLE `u1260_finder_links_termsd` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_termsd
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_termse`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_termse`;
CREATE TABLE `u1260_finder_links_termse` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_termse
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_links_termsf`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_links_termsf`;
CREATE TABLE `u1260_finder_links_termsf` (
  `link_id` int(10) unsigned NOT NULL,
  `term_id` int(10) unsigned NOT NULL,
  `weight` float unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`term_id`),
  KEY `idx_term_weight` (`term_id`,`weight`),
  KEY `idx_link_term_weight` (`link_id`,`term_id`,`weight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_links_termsf
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_taxonomy`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_taxonomy`;
CREATE TABLE `u1260_finder_taxonomy` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` int(10) unsigned NOT NULL DEFAULT '0',
  `title` varchar(255) NOT NULL,
  `state` tinyint(1) unsigned NOT NULL DEFAULT '1',
  `access` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `ordering` tinyint(1) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `parent_id` (`parent_id`),
  KEY `state` (`state`),
  KEY `ordering` (`ordering`),
  KEY `access` (`access`),
  KEY `idx_parent_published` (`parent_id`,`state`,`access`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_taxonomy
-- ----------------------------
INSERT INTO `u1260_finder_taxonomy` VALUES ('1', '0', 'ROOT', '0', '0', '0');

-- ----------------------------
-- Table structure for `u1260_finder_taxonomy_map`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_taxonomy_map`;
CREATE TABLE `u1260_finder_taxonomy_map` (
  `link_id` int(10) unsigned NOT NULL,
  `node_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`link_id`,`node_id`),
  KEY `link_id` (`link_id`),
  KEY `node_id` (`node_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_taxonomy_map
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_terms`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_terms`;
CREATE TABLE `u1260_finder_terms` (
  `term_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `term` varchar(75) NOT NULL,
  `stem` varchar(75) NOT NULL,
  `common` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `phrase` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `weight` float unsigned NOT NULL DEFAULT '0',
  `soundex` varchar(75) NOT NULL,
  `links` int(10) NOT NULL DEFAULT '0',
  `language` char(3) NOT NULL DEFAULT '',
  PRIMARY KEY (`term_id`),
  UNIQUE KEY `idx_term` (`term`),
  KEY `idx_term_phrase` (`term`,`phrase`),
  KEY `idx_stem_phrase` (`stem`,`phrase`),
  KEY `idx_soundex_phrase` (`soundex`,`phrase`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_terms
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_terms_common`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_terms_common`;
CREATE TABLE `u1260_finder_terms_common` (
  `term` varchar(75) NOT NULL,
  `language` varchar(3) NOT NULL,
  KEY `idx_word_lang` (`term`,`language`),
  KEY `idx_lang` (`language`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_terms_common
-- ----------------------------
INSERT INTO `u1260_finder_terms_common` VALUES ('a', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('about', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('after', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('ago', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('all', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('am', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('an', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('and', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('ani', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('any', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('are', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('aren\'t', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('as', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('at', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('be', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('but', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('by', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('for', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('from', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('get', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('go', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('how', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('if', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('in', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('into', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('is', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('isn\'t', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('it', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('its', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('me', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('more', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('most', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('must', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('my', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('new', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('no', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('none', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('not', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('noth', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('nothing', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('of', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('off', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('often', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('old', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('on', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('onc', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('once', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('onli', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('only', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('or', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('other', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('our', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('ours', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('out', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('over', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('page', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('she', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('should', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('small', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('so', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('some', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('than', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('thank', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('that', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('the', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('their', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('theirs', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('them', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('then', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('there', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('these', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('they', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('this', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('those', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('thus', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('time', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('times', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('to', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('too', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('true', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('under', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('until', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('up', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('upon', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('use', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('user', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('users', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('veri', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('version', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('very', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('via', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('want', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('was', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('way', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('were', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('what', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('when', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('where', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('whi', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('which', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('who', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('whom', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('whose', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('why', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('wide', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('will', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('with', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('within', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('without', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('would', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('yes', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('yet', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('you', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('your', 'en');
INSERT INTO `u1260_finder_terms_common` VALUES ('yours', 'en');

-- ----------------------------
-- Table structure for `u1260_finder_tokens`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_tokens`;
CREATE TABLE `u1260_finder_tokens` (
  `term` varchar(75) NOT NULL,
  `stem` varchar(75) NOT NULL,
  `common` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `phrase` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `weight` float unsigned NOT NULL DEFAULT '1',
  `context` tinyint(1) unsigned NOT NULL DEFAULT '2',
  `language` char(3) NOT NULL DEFAULT '',
  KEY `idx_word` (`term`),
  KEY `idx_context` (`context`)
) ENGINE=MEMORY DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_tokens
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_tokens_aggregate`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_tokens_aggregate`;
CREATE TABLE `u1260_finder_tokens_aggregate` (
  `term_id` int(10) unsigned NOT NULL,
  `map_suffix` char(1) NOT NULL,
  `term` varchar(75) NOT NULL,
  `stem` varchar(75) NOT NULL,
  `common` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `phrase` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `term_weight` float unsigned NOT NULL,
  `context` tinyint(1) unsigned NOT NULL DEFAULT '2',
  `context_weight` float unsigned NOT NULL,
  `total_weight` float unsigned NOT NULL,
  `language` char(3) NOT NULL DEFAULT '',
  KEY `token` (`term`),
  KEY `keyword_id` (`term_id`)
) ENGINE=MEMORY DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_tokens_aggregate
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_finder_types`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_finder_types`;
CREATE TABLE `u1260_finder_types` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `mime` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `title` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of u1260_finder_types
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_attachments`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_attachments`;
CREATE TABLE `u1260_jobsfactory_attachments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fileName` varchar(255) NOT NULL,
  `fileExt` varchar(10) NOT NULL,
  `fileType` enum('attachment','image') NOT NULL,
  `jobId` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobId` (`jobId`),
  KEY `userid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_attachments
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_candidates`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_candidates`;
CREATE TABLE `u1260_jobsfactory_candidates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_id` int(11) NOT NULL DEFAULT '0',
  `userid` int(11) NOT NULL DEFAULT '0',
  `comments` text NOT NULL,
  `cancel` int(11) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `accept` tinyint(4) NOT NULL DEFAULT '0',
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `message` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_jobid` (`job_id`),
  KEY `ix_userid` (`userid`),
  KEY `ixaccept` (`accept`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_candidates
-- ----------------------------
INSERT INTO `u1260_jobsfactory_candidates` VALUES ('1', '2', '642', '', '0', '', '0', '2017-02-27 09:50:02', '');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_categories`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_categories`;
CREATE TABLE `u1260_jobsfactory_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `catname` varchar(250) NOT NULL,
  `parent` int(11) NOT NULL,
  `hash` varchar(32) NOT NULL,
  `description` text NOT NULL,
  `ordering` int(11) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `iparent` (`parent`),
  KEY `ihash` (`hash`),
  KEY `istatus` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_categories
-- ----------------------------
INSERT INTO `u1260_jobsfactory_categories` VALUES ('1', '1', '0', 'c4ca4238a0b923820dcc509a6f75849b', '', null, '1');
INSERT INTO `u1260_jobsfactory_categories` VALUES ('2', '2', '0', 'c81e728d9d4c2f636f067f89cc14862c', '', '1', '1');
INSERT INTO `u1260_jobsfactory_categories` VALUES ('3', '3', '0', 'eccbc87e4b5ce2fe28308fd9f2a7baf3', '', '2', '1');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_cities`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_cities`;
CREATE TABLE `u1260_jobsfactory_cities` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cityname` varchar(250) NOT NULL,
  `location` varchar(250) NOT NULL,
  `hash` varchar(32) NOT NULL,
  `ordering` int(11) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `ixcityname` (`cityname`),
  KEY `istatus` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_cities
-- ----------------------------
INSERT INTO `u1260_jobsfactory_cities` VALUES ('1', '1', '', 'c4ca4238a0b923820dcc509a6f75849b', null, '1');
INSERT INTO `u1260_jobsfactory_cities` VALUES ('2', '12', '1', 'c20ad4d76fe97759aa27a0c99bff6710', null, '1');
INSERT INTO `u1260_jobsfactory_cities` VALUES ('3', '123', '', '202cb962ac59075b964b07152d234b70', null, '1');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_companies_categories`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_companies_categories`;
CREATE TABLE `u1260_jobsfactory_companies_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `company_id` int(11) NOT NULL,
  `cid` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `company_id` (`company_id`),
  KEY `cid` (`cid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_companies_categories
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_country`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_country`;
CREATE TABLE `u1260_jobsfactory_country` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL DEFAULT '',
  `simbol` char(3) NOT NULL DEFAULT '',
  `active` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `iname` (`name`),
  KEY `iactive` (`active`)
) ENGINE=InnoDB AUTO_INCREMENT=245 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_country
-- ----------------------------
INSERT INTO `u1260_jobsfactory_country` VALUES ('4', 'AFGHANISTAN', 'AF', '1');
INSERT INTO `u1260_jobsfactory_country` VALUES ('5', 'ALAND ISLANDS', 'AX', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('6', 'ALBANIA', 'AL', '1');
INSERT INTO `u1260_jobsfactory_country` VALUES ('7', 'ALGERIA', 'DZ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('8', 'AMERICAN SAMOA', 'AS', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('9', 'ANDORRA', 'AD', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('10', 'ANGOLA', 'AO', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('11', 'ANGUILLA', 'AI', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('12', 'ANTARCTICA', 'AQ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('13', 'ANTIGUA AND BARBUDA', 'AG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('14', 'ARGENTINA', 'AR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('15', 'ARMENIA', 'AM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('16', 'ARUBA', 'AW', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('17', 'AUSTRALIA', 'AU', '1');
INSERT INTO `u1260_jobsfactory_country` VALUES ('18', 'AUSTRIA', 'AT', '1');
INSERT INTO `u1260_jobsfactory_country` VALUES ('19', 'AZERBAIJAN', 'AZ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('20', 'BAHAMAS', 'BS', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('21', 'BAHRAIN', 'BH', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('22', 'BANGLADESH', 'BD', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('23', 'BARBADOS', 'BB', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('24', 'BELARUS', 'BY', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('25', 'BELGIUM', 'BE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('26', 'BELIZE', 'BZ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('27', 'BENIN', 'BJ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('28', 'BERMUDA', 'BM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('29', 'BHUTAN', 'BT', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('30', 'BOLIVIA', 'BO', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('31', 'BOSNIA AND HERZEGOVINA', 'BA', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('32', 'BOTSWANA', 'BW', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('33', 'BOUVET ISLAND', 'BV', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('34', 'BRAZIL', 'BR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('35', 'BRITISH INDIAN OCEAN TERRITORY', 'IO', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('36', 'BRUNEI DARUSSALAM', 'BN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('37', 'BULGARIA', 'BG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('38', 'BURKINA FASO', 'BF', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('39', 'BURUNDI', 'BI', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('40', 'CAMBODIA', 'KH', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('41', 'CAMEROON', 'CM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('42', 'CANADA', 'CA', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('43', 'CAPE VERDE', 'CV', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('44', 'CAYMAN ISLANDS', 'KY', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('45', 'CENTRAL AFRICAN REPUBLIC', 'CF', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('46', 'CHAD', 'TD', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('47', 'CHILE', 'CL', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('48', 'CHINA', 'CN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('49', 'CHRISTMAS ISLAND', 'CX', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('50', 'COCOS (KEELING) ISLANDS', 'CC', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('51', 'COLOMBIA', 'CO', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('52', 'COMOROS', 'KM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('53', 'CONGO', 'CG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('54', 'CONGO,THE DEMOCRATIC REPUBLIC OF THE', 'CD', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('55', 'COOK ISLANDS', 'CK', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('56', 'COSTA RICA', 'CR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('57', 'CROATIA', 'HR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('58', 'CUBA', 'CU', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('59', 'CYPRUS', 'CY', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('60', 'CZECH REPUBLIC', 'CZ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('61', 'DENMARK', 'DK', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('62', 'DJIBOUTI', 'DJ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('63', 'DOMINICA', 'DM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('64', 'DOMINICAN REPUBLIC', 'DO', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('65', 'ECUADOR', 'EC', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('66', 'EGYPT', 'EG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('67', 'EL SALVADOR', 'SV', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('68', 'EQUATORIAL GUINEA', 'GQ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('69', 'ERITREA', 'ER', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('70', 'ESTONIA', 'EE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('71', 'ETHIOPIA', 'ET', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('72', 'FALKLAND ISLANDS (MALVINAS)', 'FK', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('73', 'FAROE ISLANDS', 'FO', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('74', 'FIJI', 'FJ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('75', 'FINLAND', 'FI', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('76', 'FRANCE', 'FR', '1');
INSERT INTO `u1260_jobsfactory_country` VALUES ('77', 'FRENCH GUIANA', 'GF', '1');
INSERT INTO `u1260_jobsfactory_country` VALUES ('78', 'FRENCH POLYNESIA', 'PF', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('79', 'FRENCH SOUTHERN TERRITORIES', 'TF', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('80', 'GABON', 'GA', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('81', 'GAMBIA', 'GM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('82', 'GEORGIA', 'GE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('83', 'GERMANY', 'DE', '1');
INSERT INTO `u1260_jobsfactory_country` VALUES ('84', 'GHANA', 'GH', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('85', 'GIBRALTAR', 'GI', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('86', 'GREECE', 'GR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('87', 'GREENLAND', 'GL', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('88', 'GRENADA', 'GD', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('89', 'GUADELOUPE', 'GP', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('90', 'GUAM', 'GU', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('91', 'GUATEMALA', 'GT', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('92', 'GUERNSEY', 'GG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('93', 'GUINEA', 'GN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('94', 'GUINEA-BISSAU', 'GW', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('95', 'GUYANA', 'GY', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('96', 'HAITI', 'HT', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('97', 'HEARD ISLAND AND MCDONALD ISLANDS', 'HM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('98', 'HONDURAS', 'HN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('99', 'HONG KONG', 'HK', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('100', 'HUNGARY', 'HU', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('101', 'ICELAND', 'IS', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('102', 'INDIA', 'IN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('103', 'INDONESIA', 'ID', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('104', 'IRAN, ISLAMIC REPUBLIC OF', 'IR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('105', 'IRAQ', 'IQ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('106', 'IRELAND', 'IE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('107', 'ISLE OF MAN', 'IM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('108', 'ISRAEL', 'IL', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('109', 'ITALY', 'IT', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('110', 'JAMAICA', 'JM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('111', 'JAPAN', 'JP', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('112', 'JERSEY', 'JE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('113', 'JORDAN', 'JO', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('114', 'KAZAKHSTAN', 'KZ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('115', 'KENYA', 'KE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('116', 'KIRIBATI', 'KI', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('117', 'KOREA, REPUBLIC OF', 'KR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('118', 'KUWAIT', 'KW', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('119', 'KYRGYZSTAN', 'KG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('120', 'LATVIA', 'LV', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('121', 'LEBANON', 'LB', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('122', 'LESOTHO', 'LS', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('123', 'LIBERIA', 'LR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('124', 'LIBYAN ARAB JAMAHIRIYA', 'LY', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('125', 'LIECHTENSTEIN', 'LI', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('126', 'LITHUANIA', 'LT', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('127', 'LUXEMBOURG', 'LU', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('128', 'MACAO', 'MO', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('129', 'MACEDONI, THE FORMER YUGOSLAV REPUBLIC OF', 'MK', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('130', 'MADAGASCAR', 'MG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('131', 'MALAWI', 'MW', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('132', 'MALAYSIA', 'MY', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('133', 'MALDIVES', 'MV', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('134', 'MALI', 'ML', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('135', 'MALTA', 'MT', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('136', 'MARSHALL ISLANDS', 'MH', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('137', 'MARTINIQUE', 'MQ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('138', 'MAURITANIA', 'MR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('139', 'MAURITIUS', 'MU', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('140', 'MAYOTTE', 'YT', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('141', 'MEXICO', 'MX', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('142', 'MICRONESIA, FEDERATED STATES OF', 'FM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('143', 'MOLDOVA, REPUBLIC OF', 'MD', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('144', 'MONACO', 'MC', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('145', 'MONGOLIA', 'MN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('146', 'MONTENEGRO', 'ME', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('147', 'MONTSERRAT', 'MS', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('148', 'MOROCCO', 'MA', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('149', 'MOZAMBIQUE', 'MZ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('150', 'MYANMAR', 'MM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('151', 'NAMIBIA', 'NA', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('152', 'NAURU', 'NR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('153', 'NEPAL', 'NP', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('154', 'NETHERLANDS', 'NL', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('155', 'NETHERLANDS ANTILLES', 'AN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('156', 'NEW CALEDONIA', 'NC', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('157', 'NEW ZEALAND', 'NZ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('158', 'NICARAGUA', 'NI', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('159', 'NIGER', 'NE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('160', 'NIGERIA', 'NG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('161', 'NIUE', 'NU', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('162', 'NORFOLK ISLAND', 'NF', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('163', 'NORTHERN MARIANA ISLANDS', 'MP', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('164', 'NORWAY', 'NO', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('165', 'OMAN', 'OM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('166', 'PAKISTAN', 'PK', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('167', 'PALAU', 'PW', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('168', 'PALESTINIAN TERRITORY, OCCUPIED', 'PS', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('169', 'PANAMA', 'PA', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('170', 'PAPUA NEW GUINEA', 'PG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('171', 'PARAGUAY', 'PY', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('172', 'PERU', 'PE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('173', 'PHILIPPINES', 'PH', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('174', 'PITCAIRN', 'PN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('175', 'POLAND', 'PL', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('176', 'PORTUGAL', 'PT', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('177', 'PUERTO RICO', 'PR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('178', 'QATAR', 'QA', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('179', 'R�UNION', 'RE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('180', 'ROMANIA', 'RO', '1');
INSERT INTO `u1260_jobsfactory_country` VALUES ('181', 'RUSSIAN FEDERATION', 'RU', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('182', 'RWANDA', 'RW', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('183', 'SAINT HELENA', 'SH', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('184', 'SAINT KITTS AND NEVIS', 'KN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('185', 'SAINT LUCIA', 'LC', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('186', 'SAINT PIERRE AND MIQUELON', 'PM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('187', 'SAINT VINCENT AND THE GRENADINES', 'VC', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('188', 'SAMOA', 'WS', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('189', 'SAN MARINO', 'SM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('190', 'SAO TOME AND PRINCIPE', 'ST', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('191', 'SAUDI ARABIA', 'SA', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('192', 'SENEGAL', 'SN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('193', 'SERBIA', 'RS', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('194', 'SEYCHELLES', 'SC', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('195', 'SIERRA LEONE', 'SL', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('196', 'SINGAPORE', 'SG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('197', 'SLOVAKIA', 'SK', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('198', 'SLOVENIA', 'SI', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('199', 'SOLOMON ISLANDS', 'SB', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('200', 'SOMALIA', 'SO', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('201', 'SOUTH AFRICA', 'ZA', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('202', 'SOUTH GEORGIA AND THE SOUTH SANDWICH ISLANDS', 'GS', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('203', 'SPAIN', 'ES', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('204', 'SRI LANKA', 'LK', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('205', 'SUDAN', 'SD', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('206', 'SURINAME', 'SR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('207', 'SVALBARD AND JAN MAYEN', 'SJ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('208', 'SWAZILAND', 'SZ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('209', 'SWEDEN', 'SE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('210', 'SWITZERLAND', 'CH', '1');
INSERT INTO `u1260_jobsfactory_country` VALUES ('211', 'SYRIAN ARAB REPUBLIC', 'SY', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('212', 'TAIWAN, PROVINCE OF CHINA', 'TW', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('213', 'TAJIKISTAN', 'TJ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('214', 'TANZANIA, UNITED REPUBLIC OF', 'TZ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('215', 'THAILAND', 'TH', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('216', 'TIMOR-LESTE', 'TL', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('217', 'TOGO', 'TG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('218', 'TOKELAU', 'TK', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('219', 'TONGA', 'TO', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('220', 'TRINIDAD AND TOBAGO', 'TT', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('221', 'TUNISIA', 'TN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('222', 'TURKEY', 'TR', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('223', 'TURKMENISTAN', 'TM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('224', 'TURKS AND CAICOS ISLANDS', 'TC', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('225', 'TUVALU', 'TV', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('226', 'UGANDA', 'UG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('227', 'UKRAINE', 'UA', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('228', 'UNITED ARAB EMIRATES', 'AE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('229', 'UNITED KINGDOM', 'GB', '1');
INSERT INTO `u1260_jobsfactory_country` VALUES ('230', 'UNITED STATES', 'US', '1');
INSERT INTO `u1260_jobsfactory_country` VALUES ('231', 'UNITED STATES MINOR OUTLYING ISLANDS', 'UM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('232', 'URUGUAY', 'UY', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('233', 'UZBEKISTAN', 'UZ', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('234', 'VANUATU', 'VU', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('235', 'VATICAN CITY STATE (HOLY SEE)', 'VA', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('236', 'VENEZUELA', 'VE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('237', 'VIET NAM', 'VN', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('238', 'VIRGIN ISLANDS, BRITISH', 'VG', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('239', 'VIRGIN ISLANDS, U.S.', 'VI', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('240', 'WALLIS AND FUTUNA', 'WF', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('241', 'WESTERN SAHARA', 'EH', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('242', 'YEMEN', 'YE', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('243', 'ZAMBIA', 'ZM', '0');
INSERT INTO `u1260_jobsfactory_country` VALUES ('244', 'ZIMBABWE', 'ZW', '0');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_currency`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_currency`;
CREATE TABLE `u1260_jobsfactory_currency` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) DEFAULT NULL,
  `ordering` int(11) DEFAULT NULL,
  `convert` decimal(15,5) DEFAULT NULL,
  `default` tinyint(1) DEFAULT NULL,
  `symbol` varchar(20) DEFAULT NULL,
  `picture` varchar(500) DEFAULT NULL,
  `displayformat` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_currency
-- ----------------------------
INSERT INTO `u1260_jobsfactory_currency` VALUES ('1', 'USD', '4', '1.00000', '1', null, null, null);
INSERT INTO `u1260_jobsfactory_currency` VALUES ('2', 'EUR', '5', '1.32401', null, null, null, null);
INSERT INTO `u1260_jobsfactory_currency` VALUES ('5', 'CHF', '2', '1.08342', null, null, null, null);
INSERT INTO `u1260_jobsfactory_currency` VALUES ('8', 'AUD', '3', '0.86178', null, null, null, null);

-- ----------------------------
-- Table structure for `u1260_jobsfactory_education`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_education`;
CREATE TABLE `u1260_jobsfactory_education` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL DEFAULT '0',
  `resume_id` int(11) NOT NULL,
  `study_level` int(4) NOT NULL,
  `edu_institution` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `start_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `end_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id`),
  KEY `ix_userid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_education
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_experiencelevel`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_experiencelevel`;
CREATE TABLE `u1260_jobsfactory_experiencelevel` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `levelname` varchar(150) NOT NULL,
  `published` tinyint(1) NOT NULL,
  `ordering` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_experiencelevel
-- ----------------------------
INSERT INTO `u1260_jobsfactory_experiencelevel` VALUES ('1', 'No experience', '1', null);
INSERT INTO `u1260_jobsfactory_experiencelevel` VALUES ('2', '0-6 months', '1', null);
INSERT INTO `u1260_jobsfactory_experiencelevel` VALUES ('3', '6-12 months', '1', null);
INSERT INTO `u1260_jobsfactory_experiencelevel` VALUES ('4', '1-2 years', '1', null);
INSERT INTO `u1260_jobsfactory_experiencelevel` VALUES ('5', '2-5 years', '1', null);
INSERT INTO `u1260_jobsfactory_experiencelevel` VALUES ('6', '5-10 years', '1', null);
INSERT INTO `u1260_jobsfactory_experiencelevel` VALUES ('7', 'over 10 years', '1', null);

-- ----------------------------
-- Table structure for `u1260_jobsfactory_fields`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_fields`;
CREATE TABLE `u1260_jobsfactory_fields` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `db_name` varchar(50) NOT NULL,
  `page` varchar(100) NOT NULL,
  `ftype` varchar(150) NOT NULL,
  `compulsory` tinyint(1) NOT NULL,
  `categoryfilter` tinyint(1) NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL,
  `own_table` varchar(100) NOT NULL,
  `validate_type` varchar(100) NOT NULL,
  `css_class` varchar(100) NOT NULL,
  `style_attr` text NOT NULL,
  `search` tinyint(1) NOT NULL,
  `params` text NOT NULL,
  `ordering` int(11) NOT NULL DEFAULT '0',
  `help` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `istatus` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_fields
-- ----------------------------
INSERT INTO `u1260_jobsfactory_fields` VALUES ('1', 'Sectors', 'checboxeaza', 'jobs', 'checkBox', '1', '0', '1', '#__jobsfactory_jobs', '', '', '', '1', '', '0', '');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_fields_assoc`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_fields_assoc`;
CREATE TABLE `u1260_jobsfactory_fields_assoc` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `field` varchar(50) DEFAULT NULL,
  `assoc_field` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_fields_assoc
-- ----------------------------
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('1', 'name', 'lastname');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('2', 'surname', 'firstname');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('3', 'address', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('4', 'city', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('5', 'country', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('6', 'phone', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('7', 'paypalemail', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('8', 'birth_date', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('9', 'candidate_email', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('10', 'linkedIN', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('11', 'facebook', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('12', 'isVisible', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('13', 'about_us', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('14', 'modified', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('15', 'website', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('16', 'email', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('17', 'twitter', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('18', 'googleMaps_x', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('19', 'googleMaps_y', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('20', 'YM', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('21', 'Hotmail', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('22', 'Skype', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('23', 'verified', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('24', 'powerseller', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('25', 'useruniqueid', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('26', 'contactname', 'formatname');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('27', 'shortdescription', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('28', 'contactposition', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('29', 'contactphone', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('30', 'contactemail', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('31', 'isCompany', 'cb_iscompany');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('32', 'gender', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('33', 'total_experience', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('34', 'desired_salary', '');
INSERT INTO `u1260_jobsfactory_fields_assoc` VALUES ('35', 'activitydomain', '');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_fields_categories`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_fields_categories`;
CREATE TABLE `u1260_jobsfactory_fields_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fid` int(11) NOT NULL,
  `cid` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fid` (`fid`),
  KEY `cid` (`cid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_fields_categories
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_fields_options`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_fields_options`;
CREATE TABLE `u1260_jobsfactory_fields_options` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fid` int(11) NOT NULL,
  `option_name` varchar(255) NOT NULL,
  `ordering` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ixfid` (`fid`),
  KEY `ixordering` (`ordering`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_fields_options
-- ----------------------------
INSERT INTO `u1260_jobsfactory_fields_options` VALUES ('10', '1', 'Clinici veterinare private', '1');
INSERT INTO `u1260_jobsfactory_fields_options` VALUES ('11', '1', 'Universitate/facultate', '2');
INSERT INTO `u1260_jobsfactory_fields_options` VALUES ('12', '1', 'Ambulanta unei clinici private', '3');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_fields_positions`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_fields_positions`;
CREATE TABLE `u1260_jobsfactory_fields_positions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fieldid` int(11) NOT NULL,
  `templatepage` varchar(100) DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  `ordering` int(11) DEFAULT NULL,
  `params` text,
  PRIMARY KEY (`id`),
  KEY `ixfieldid` (`fieldid`),
  KEY `ixpage` (`templatepage`),
  KEY `ixpageposition` (`templatepage`,`position`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_fields_positions
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_jobs`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_jobs`;
CREATE TABLE `u1260_jobsfactory_jobs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL DEFAULT '0',
  `title` varchar(200) NOT NULL DEFAULT '',
  `published` tinyint(4) NOT NULL DEFAULT '0',
  `job_type` int(11) NOT NULL DEFAULT '0',
  `shortdescription` text,
  `description` text NOT NULL,
  `languages_request` mediumtext NOT NULL,
  `experience_request` text NOT NULL,
  `studies_request` tinyint(1) NOT NULL,
  `benefits` text NOT NULL,
  `job_cityname` varchar(255) NOT NULL,
  `job_cityid` int(11) NOT NULL,
  `job_location_state` int(11) NOT NULL,
  `job_country` int(11) NOT NULL,
  `about_visibility` tinyint(4) NOT NULL,
  `employer_visibility` tinyint(4) NOT NULL DEFAULT '0',
  `jobuniqueID` varchar(255) NOT NULL,
  `start_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `end_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `jobs_available` int(4) NOT NULL DEFAULT '1',
  `closed_date` date NOT NULL DEFAULT '0000-00-00',
  `close_offer` int(11) NOT NULL DEFAULT '0',
  `close_by_admin` int(11) NOT NULL DEFAULT '0',
  `hits` int(11) NOT NULL DEFAULT '0',
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `cat` int(11) NOT NULL DEFAULT '0',
  `has_file` int(11) NOT NULL DEFAULT '0',
  `file_name` varchar(255) NOT NULL,
  `show_candidate_nr` tinyint(2) DEFAULT NULL,
  `featured` enum('featured','none') DEFAULT 'none',
  `cancel_reason` text NOT NULL,
  `googlex` varchar(255) NOT NULL,
  `googley` varchar(255) NOT NULL,
  `approved` tinyint(2) NOT NULL DEFAULT '0',
  `checboxeaza` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `iuserid` (`userid`),
  KEY `ititle` (`title`),
  KEY `icat` (`cat`),
  KEY `idate1` (`start_date`),
  KEY `idate2` (`end_date`),
  KEY `ipublished` (`published`),
  KEY `icloseoffer` (`close_offer`),
  KEY `icloseadmin` (`close_by_admin`),
  KEY `ijobcityid` (`job_cityid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_jobs
-- ----------------------------
INSERT INTO `u1260_jobsfactory_jobs` VALUES ('1', '641', 'test dsadas', '1', '0', 'dasdsa', '<p>dsa dasd asdasdasd asda as</p>', '', '1', '0', '', 'dsadasdas', '2', '1', '4', '1', '0', '57dbba69a8f2c', '2016-09-16 09:24:41', '0000-00-00 00:00:00', '1', '0000-00-00', '0', '0', '0', '2016-12-06 09:34:27', '0', '0', '', '1', 'none', '', '', '', '1', null);
INSERT INTO `u1260_jobsfactory_jobs` VALUES ('2', '641', 'Test jobs apply pls', '1', '1', 'dasda', '<p>dsadasd asd as dasdsa</p>', 'dsad', '1', '0', '<p>dsa das dasd adasda</p>', '', '0', '0', '6', '1', '1', '58b3f5e2b2de5', '2017-02-27 00:00:00', '2017-03-06 00:00:00', '1', '0000-00-00', '0', '0', '6', '2017-02-27 00:00:00', '2', '0', '', '1', 'none', '', '', '', '1', 'Clinici veterinare private');
INSERT INTO `u1260_jobsfactory_jobs` VALUES ('3', '641', 'Test', '1', '5', 'sddsada', '<p>das dasd asdasdas asd asasd as</p>', 'dsada', '1', '0', '<p>dsadasdas</p>', '', '2', '1', '4', '1', '1', '58c7e1696879d', '2017-03-14 00:00:00', '2017-03-21 00:00:00', '1', '0000-00-00', '0', '0', '1', '2017-03-14 00:00:00', '2', '0', '', '1', 'none', '', '', '', '1', 'Universitate/facultate');
INSERT INTO `u1260_jobsfactory_jobs` VALUES ('4', '641', 'Test', '0', '5', 'dada', '<p>das dasd adsada a</p>', '', '1', '0', '', '', '2', '1', '4', '0', '0', '58ca766a69125', '2017-03-16 00:00:00', '2017-03-23 00:00:00', '1', '0000-00-00', '0', '0', '0', '2017-03-16 00:00:00', '1', '0', '', '1', 'none', '', '', '', '1', 'Clinici veterinare private, Ambulanta unei clinici private');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_jobtype`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_jobtype`;
CREATE TABLE `u1260_jobsfactory_jobtype` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `typename` varchar(150) NOT NULL,
  `published` tinyint(1) NOT NULL,
  `ordering` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_jobtype
-- ----------------------------
INSERT INTO `u1260_jobsfactory_jobtype` VALUES ('1', 'Full time', '1', '1');
INSERT INTO `u1260_jobsfactory_jobtype` VALUES ('2', 'Part time', '1', '2');
INSERT INTO `u1260_jobsfactory_jobtype` VALUES ('3', 'Project-based', '0', '3');
INSERT INTO `u1260_jobsfactory_jobtype` VALUES ('4', 'Temporary', '1', null);
INSERT INTO `u1260_jobsfactory_jobtype` VALUES ('5', 'Practice', '1', null);

-- ----------------------------
-- Table structure for `u1260_jobsfactory_locations`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_locations`;
CREATE TABLE `u1260_jobsfactory_locations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `locname` varchar(250) NOT NULL,
  `country` int(11) NOT NULL,
  `hash` varchar(32) NOT NULL,
  `ordering` int(11) DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `ihash` (`hash`),
  KEY `istatus` (`status`),
  KEY `icountry` (`country`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_locations
-- ----------------------------
INSERT INTO `u1260_jobsfactory_locations` VALUES ('1', '4', '4', 'a87ff679a2f3e71d9181a67b7542122c', '1', '1');
INSERT INTO `u1260_jobsfactory_locations` VALUES ('2', '5', '0', 'e4da3b7fbbce2345d7772b0674a318d5', '2', '1');
INSERT INTO `u1260_jobsfactory_locations` VALUES ('3', '6', '0', '1679091c5a880faf6fb5e6087eb1b2dc', '3', '1');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_log`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_log`;
CREATE TABLE `u1260_jobsfactory_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `priority` enum('log','notice','warning','error','system') DEFAULT 'log',
  `event` varchar(50) DEFAULT NULL,
  `logtime` datetime DEFAULT NULL,
  `log` text,
  PRIMARY KEY (`id`),
  KEY `ixeventtype` (`event`),
  KEY `ixdate` (`logtime`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_log
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_mails`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_mails`;
CREATE TABLE `u1260_jobsfactory_mails` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `mail_type` varchar(250) DEFAULT NULL,
  `group` enum('candidate','company','admin','watchlist','job') DEFAULT 'company',
  `content` text,
  `subject` varchar(250) DEFAULT NULL,
  `enabled` int(1) unsigned zerofill DEFAULT '0',
  `ordering` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ixmailtype` (`mail_type`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_mails
-- ----------------------------
INSERT INTO `u1260_jobsfactory_mails` VALUES ('1', 'new_message', 'candidate', 'Dear %NAME%  %SURNAME%,  You received a new reply to your application regarding the Job:  %JOBTITLE%  You can see the message here  %JOBLINK%  You must login to read the message.', 'New message regarding Job %JOBTITLE%', '1', '4');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('2', 'new_application', 'company', 'Dear %NAME% %SURNAME%,  You received a new Application for your job %JOBTITLE%  You can get more details on the webpage  %JOBLINK%', 'New application on your Job %JOBTITLE%', '1', '2');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('3', 'new_resume_created', 'candidate', 'Dear %NAME% %SURNAME%,  Your resume has been created successfully.', 'Your resume has been created successfully', '0', '3');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('4', 'job_application_canceled', 'job', 'One application was cancelled', 'One application was canceled', '0', '20');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('5', 'job_watchlist_canceled', 'watchlist', 'Dear %NAME% %SURNAME%,  The job %JOBTITLE% from your watchlist was canceled!  You can get more details on the webpage  %JOBLINK%', 'Informations about your Watched Job  %JOBTITLE%', '0', '19');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('6', 'job_canceled', 'candidate', 'Dear %NAME% %SURNAME%,  The job %JOBTITLE%  was canceled!  You can get more details on the webpage  %JOBLINK%', 'Informations about job on  %JOBTITLE%', '1', '17');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('7', 'job_watchlist_closed', 'watchlist', 'Dear %NAME% %SURNAME%,  The job %JOBTITLE% from your watchlist was closed !  You can get more details on the webpage  %JOBLINK%', 'Informations about your Watched Job %JOBTITLE%', '0', '18');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('8', 'job_closed', 'candidate', 'Dear %NAME% %SURNAME%,  The job %JOBTITLE% was closed !  You can get more details on the webpage  %JOBLINK%', 'Informations about job on %JOBTITLE%', '1', '16');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('9', 'job_admin_message', 'company', 'Dear %NAME% %SURNAME%,  You received a message from one of the Administrators regarding your job %JOBTITLE%  !  You can get more details on the webpage  %JOBLINK%', 'New Message from an Admin regarding %JOBTITLE%', '1', '5');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('10', 'job_your_will_expire', 'company', 'Dear %NAME% %SURNAME%,  Your Job %JOBTITLE% will soon expire !  You can get more details on the webpage  %JOBLINK%', 'Your Job %JOBTITLE% will soon expire', '1', '10');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('11', 'job_watchlist_will_expire', 'watchlist', 'Dear %NAME% %SURNAME%,  The Job you watched: %JOBTITLE% will soon expire !  You can get more details on the webpage  %JOBLINK%', 'Informations about your watched Job  %JOBTITLE%', '1', '11');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('12', 'new_job_watch', 'watchlist', 'Dear %NAME% %SURNAME%,  There is a new Job in the category you watched: %JOBTITLE%  You can get more details on the webpage  %JOBLINK%', 'Informations about your watched Category  %CATTITLE%', '0', '6');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('13', 'new_job_watch_company', 'watchlist', 'Dear %NAME% %SURNAME%,  There is a new Job from the company you watched: %JOBTITLE%  You can get more details on the webpage  %JOBLINK%', 'Informations about your watched company  %NAME%', '0', '7');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('14', 'new_job_watch_location', 'watchlist', 'Dear %NAME% %SURNAME%,  There is a new Job in the location you watched: %JOBTITLE%  You can get more details on the webpage  %JOBLINK%', 'Informations about your watched location', '0', '8');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('15', 'new_job_watch_city', 'watchlist', 'Dear %NAME% %SURNAME%,  There is a new Job in the city you watched: %JOBTITLE%  You can get more details on the webpage  %JOBLINK%', 'Informations about your watched city', '0', '9');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('16', 'new_job_created', 'company', 'Dear %NAME% %SURNAME%,  Your Job has been created successfully: %JOBTITLE%  You can get more details on the webpage  %JOBLINK%', 'Your Job: %JOBTITLE% has been created successfully', '1', '1');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('17', 'job_admin_close_job', 'company', 'Dear %NAME% %SURNAME%,  Your Job has been closed by admin - %JOBTITLE%  You can get more details on the webpage  %JOBLINK%', 'Your Job: %JOBTITLE% has been closed by Admin', '0', '15');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('18', 'job_admin_approval', 'admin', 'Dear %NAME% %SURNAME%,  A new job was placed  - %JOBTITLE%  and it needs Admin Approval.', 'A new job has been placed: %JOBTITLE%', '1', '12');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('19', 'admin_job_approved', 'admin', 'Dear %NAME% %SURNAME%,  Your job was approved by Admin - %JOBTITLE%.', 'Approved job link: %JOBTITLE%', '1', '13');
INSERT INTO `u1260_jobsfactory_mails` VALUES ('20', 'admin_job_unapproved', 'admin', 'Dear %NAME% %SURNAME%,  Your job was unApproved by Admin - %JOBTITLE% .', 'UnApproved job link: %JOBTITLE%', '1', '14');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_messages`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_messages`;
CREATE TABLE `u1260_jobsfactory_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_id` int(11) NOT NULL DEFAULT '0',
  `userid1` int(11) NOT NULL DEFAULT '0',
  `userid2` int(11) NOT NULL DEFAULT '0',
  `parent_message` int(11) NOT NULL DEFAULT '0',
  `message` text NOT NULL,
  `app_id` int(11) NOT NULL DEFAULT '0',
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `wasread` int(1) DEFAULT '0',
  `published` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `job_id` (`job_id`),
  KEY `iuserid1` (`userid1`),
  KEY `iuserid2` (`userid2`),
  KEY `iparent` (`parent_message`),
  KEY `iapp` (`app_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_messages
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_payment_balance`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_payment_balance`;
CREATE TABLE `u1260_jobsfactory_payment_balance` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) DEFAULT NULL,
  `balance` decimal(11,2) DEFAULT NULL,
  `req_withdraw` decimal(11,0) NOT NULL DEFAULT '0' COMMENT 'Requested withdraw amount',
  `last_withdraw_date` date NOT NULL,
  `paid_withdraw_date` date NOT NULL,
  `withdrawn_until_now` decimal(11,0) NOT NULL DEFAULT '0' COMMENT 'Withdraw until now',
  `currency` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ixuserid` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_payment_balance
-- ----------------------------
INSERT INTO `u1260_jobsfactory_payment_balance` VALUES ('1', '641', '0.00', '0', '0000-00-00', '0000-00-00', '0', 'USD');
INSERT INTO `u1260_jobsfactory_payment_balance` VALUES ('2', '642', '0.00', '0', '0000-00-00', '0000-00-00', '0', 'USD');
INSERT INTO `u1260_jobsfactory_payment_balance` VALUES ('3', '643', '0.00', '0', '0000-00-00', '0000-00-00', '0', 'USD');
INSERT INTO `u1260_jobsfactory_payment_balance` VALUES ('4', '644', '0.00', '0', '0000-00-00', '0000-00-00', '0', 'USD');
INSERT INTO `u1260_jobsfactory_payment_balance` VALUES ('5', '645', '0.00', '0', '0000-00-00', '0000-00-00', '0', 'USD');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_payment_log`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_payment_log`;
CREATE TABLE `u1260_jobsfactory_payment_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `amount` decimal(9,2) DEFAULT NULL,
  `currency` varchar(11) DEFAULT NULL,
  `refnumber` varchar(100) DEFAULT NULL,
  `invoice` varchar(50) DEFAULT NULL,
  `ipn_response` text,
  `ipn_ip` varchar(100) DEFAULT NULL,
  `status` enum('ok','error','manual_check','cancelled','refunded') DEFAULT NULL,
  `userid` int(11) DEFAULT NULL,
  `orderid` int(11) NOT NULL,
  `gatewayid` int(11) DEFAULT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ixdate` (`date`),
  KEY `ixuserid` (`userid`),
  KEY `ixstatus` (`status`),
  KEY `ixref` (`refnumber`),
  KEY `ixinvoice` (`invoice`),
  KEY `ixobjectid` (`orderid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_payment_log
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_payment_orderitems`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_payment_orderitems`;
CREATE TABLE `u1260_jobsfactory_payment_orderitems` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `orderid` int(11) DEFAULT NULL,
  `itemname` varchar(30) DEFAULT NULL,
  `itemdetails` varchar(250) DEFAULT NULL,
  `iteminfo` varchar(150) DEFAULT NULL,
  `price` decimal(11,2) DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `quantity` int(11) DEFAULT '1',
  `params` text,
  PRIMARY KEY (`id`),
  KEY `ixorderid` (`orderid`),
  KEY `ixiteminfo` (`iteminfo`),
  KEY `ixitemname` (`itemname`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_payment_orderitems
-- ----------------------------
INSERT INTO `u1260_jobsfactory_payment_orderitems` VALUES ('1', '1', 'listing', 'Pay per listing', '1', '10.00', 'USD', '1', '');
INSERT INTO `u1260_jobsfactory_payment_orderitems` VALUES ('2', '2', 'listing', 'Pay per listing', '1', '10.00', 'USD', '1', '');
INSERT INTO `u1260_jobsfactory_payment_orderitems` VALUES ('3', '3', 'listing', 'Pay per listing', '2', '10.00', 'USD', '1', '');
INSERT INTO `u1260_jobsfactory_payment_orderitems` VALUES ('4', '4', 'listing', 'Pay per listing', '3', '10.00', 'USD', '1', '');
INSERT INTO `u1260_jobsfactory_payment_orderitems` VALUES ('5', '5', 'listing', 'Pay per listing', '4', '10.00', 'USD', '1', '');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_payment_orders`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_payment_orders`;
CREATE TABLE `u1260_jobsfactory_payment_orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `orderdate` datetime DEFAULT NULL,
  `modifydate` datetime DEFAULT NULL,
  `userid` int(11) DEFAULT NULL,
  `order_total` decimal(11,2) DEFAULT NULL,
  `order_currency` varchar(10) DEFAULT NULL,
  `status` varchar(10) DEFAULT NULL,
  `paylogid` int(11) DEFAULT NULL,
  `params` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_payment_orders
-- ----------------------------
INSERT INTO `u1260_jobsfactory_payment_orders` VALUES ('1', '2016-12-06 09:30:00', null, '641', '10.00', 'USD', 'P', null, null);
INSERT INTO `u1260_jobsfactory_payment_orders` VALUES ('2', '2016-12-06 09:34:28', null, '641', '10.00', 'USD', 'P', null, null);
INSERT INTO `u1260_jobsfactory_payment_orders` VALUES ('3', '2017-02-27 09:48:21', null, '641', '10.00', 'USD', 'P', null, null);
INSERT INTO `u1260_jobsfactory_payment_orders` VALUES ('4', '2017-03-14 12:26:19', null, '641', '10.00', 'USD', 'P', null, null);
INSERT INTO `u1260_jobsfactory_payment_orders` VALUES ('5', '2017-03-16 11:26:36', null, '641', '10.00', 'USD', 'P', null, null);

-- ----------------------------
-- Table structure for `u1260_jobsfactory_paysystems`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_paysystems`;
CREATE TABLE `u1260_jobsfactory_paysystems` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `paysystem` varchar(50) DEFAULT NULL,
  `classname` varchar(50) DEFAULT NULL,
  `enabled` int(1) DEFAULT '1',
  `params` text,
  `ordering` int(11) DEFAULT NULL,
  `isdefault` int(1) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_paysystems
-- ----------------------------
INSERT INTO `u1260_jobsfactory_paysystems` VALUES ('1', 'Paypal', 'pay_paypal', '1', 'paypalemail=\"change@me.com1\"\nuse_sandbox=\"1\"\nauto_accept=\"1\"', '1', '1');
INSERT INTO `u1260_jobsfactory_paysystems` VALUES ('2', 'Moneybookers', 'pay_moneybookers', '1', 'email=\"change@me.com1\"', '2', '0');
INSERT INTO `u1260_jobsfactory_paysystems` VALUES ('3', '2Checkout', 'pay_2checkout', '0', 'x_login=\"change@me.com2\"\ntest_mode=\"1\"', '3', '0');
INSERT INTO `u1260_jobsfactory_paysystems` VALUES ('4', 'BankTransfer', 'pay_banktransfer', '1', 'bank_info=\"<p>Info</p>\"', '4', '0');
INSERT INTO `u1260_jobsfactory_paysystems` VALUES ('5', 'Sagepayments.net', 'pay_sagepayments', '0', 'Terminal_id=\"2131231\"\nLogo_url=\"\"\nB_color=\"\"\nBF_color=\"\"\nM_color=\"\"\nF_color=\"\"', '6', '0');
INSERT INTO `u1260_jobsfactory_paysystems` VALUES ('6', 'Authorize.net', 'pay_authnet', '1', 'loginID=\"\"\r\ntransactionKey=\"\"\r\nsandboxMode=\"\"\r\nheader_html_payment_form=\"\"\r\nfooter_html_payment_form=\"\"\r\nheader2_html_payment_form=\"\"\r\nfooter2_html_payment_form=\"\"\r\ncolor_background=\"\"\r\ncolor_link=\"\"\r\ncolor_text=\"\"\r\nlogo_url=\"\"\r\nbackground_url=\"\"\r\ncancel_url_text=\"\"', null, '0');
INSERT INTO `u1260_jobsfactory_paysystems` VALUES ('7', 'Mollie', 'pay_mollie', '0', null, '7', '0');
INSERT INTO `u1260_jobsfactory_paysystems` VALUES ('8', 'Paytrail', 'pay_paytrail', '0', null, '8', '0');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_pricing`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_pricing`;
CREATE TABLE `u1260_jobsfactory_pricing` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `itemname` varchar(50) DEFAULT NULL,
  `pricetype` enum('percent','fixed') DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `price` decimal(9,2) DEFAULT NULL,
  `currency` varchar(11) DEFAULT NULL,
  `enabled` int(1) DEFAULT NULL,
  `params` text,
  `ordering` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ixitemname` (`itemname`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_pricing
-- ----------------------------
INSERT INTO `u1260_jobsfactory_pricing` VALUES ('1', 'featured', 'fixed', 'Featured Job', '33.00', 'USD', '0', 'price_powerseller=\"22\"\nprice_verified=\"11\"\ncategory_pricing_enabled=', '2');
INSERT INTO `u1260_jobsfactory_pricing` VALUES ('2', 'listing', 'fixed', 'Pay per Listing', '10.00', 'USD', '1', 'price_powerseller=\nprice_verified=\ncategory_pricing_enabled=', '1');
INSERT INTO `u1260_jobsfactory_pricing` VALUES ('4', 'contact', 'fixed', 'Pay per Contact', '44.00', 'USD', '0', 'price_powerseller=\"4\"\nprice_verified=\"2\"\ncategory_pricing_enabled=', '2');

-- ----------------------------
-- Table structure for `u1260_jobsfactory_pricing_categories`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_pricing_categories`;
CREATE TABLE `u1260_jobsfactory_pricing_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category` int(11) NOT NULL,
  `price` decimal(11,2) NOT NULL,
  `itemname` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `icat` (`category`),
  KEY `ipriceitem` (`itemname`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_pricing_categories
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_pricing_comissions`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_pricing_comissions`;
CREATE TABLE `u1260_jobsfactory_pricing_comissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) DEFAULT NULL,
  `job_id` int(11) DEFAULT NULL,
  `app_id` int(11) NOT NULL,
  `comission_date` datetime DEFAULT NULL,
  `amount` decimal(9,2) DEFAULT NULL,
  `currency` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ixuserid` (`userid`),
  KEY `ixjobid` (`job_id`),
  KEY `ixappid` (`app_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_pricing_comissions
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_pricing_contacts`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_pricing_contacts`;
CREATE TABLE `u1260_jobsfactory_pricing_contacts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL,
  `contact_id` int(11) NOT NULL,
  `purchase_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ixuserid` (`userid`),
  KEY `ixcontactid` (`contact_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_pricing_contacts
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_ratings`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_ratings`;
CREATE TABLE `u1260_jobsfactory_ratings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL COMMENT 'gives rating',
  `rated_userid` int(11) NOT NULL,
  `rating_user` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `userid` (`userid`),
  KEY `rated_userid` (`rated_userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_ratings
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_report_jobs`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_report_jobs`;
CREATE TABLE `u1260_jobsfactory_report_jobs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_id` int(11) NOT NULL DEFAULT '0',
  `userid` int(11) NOT NULL DEFAULT '0',
  `message` varchar(200) NOT NULL DEFAULT '',
  `processing` int(11) NOT NULL DEFAULT '0',
  `solved` int(11) NOT NULL DEFAULT '0',
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id`),
  KEY `job_id` (`job_id`),
  KEY `ixuserid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_report_jobs
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_studieslevel`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_studieslevel`;
CREATE TABLE `u1260_jobsfactory_studieslevel` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `levelname` varchar(150) NOT NULL,
  `published` tinyint(1) NOT NULL,
  `ordering` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_studieslevel
-- ----------------------------
INSERT INTO `u1260_jobsfactory_studieslevel` VALUES ('1', 'School', '1', null);
INSERT INTO `u1260_jobsfactory_studieslevel` VALUES ('2', 'Highschool', '1', null);
INSERT INTO `u1260_jobsfactory_studieslevel` VALUES ('3', 'College being', '1', null);
INSERT INTO `u1260_jobsfactory_studieslevel` VALUES ('4', 'College graduate', '1', null);
INSERT INTO `u1260_jobsfactory_studieslevel` VALUES ('5', 'Vocational school', '1', null);
INSERT INTO `u1260_jobsfactory_studieslevel` VALUES ('6', 'University', '0', null);
INSERT INTO `u1260_jobsfactory_studieslevel` VALUES ('7', 'Master', '1', null);

-- ----------------------------
-- Table structure for `u1260_jobsfactory_tags`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_tags`;
CREATE TABLE `u1260_jobsfactory_tags` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_id` int(11) NOT NULL,
  `tagname` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ixjobs` (`job_id`),
  KEY `ixtags` (`tagname`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_tags
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_userexperience`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_userexperience`;
CREATE TABLE `u1260_jobsfactory_userexperience` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL,
  `company` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `salary` int(11) NOT NULL,
  `city` varchar(150) NOT NULL,
  `country` int(11) NOT NULL,
  `domain` varchar(255) NOT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `exp_description` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ixtags` (`company`),
  KEY `ixjobs` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_userexperience
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_users`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_users`;
CREATE TABLE `u1260_jobsfactory_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL DEFAULT '0',
  `isCompany` tinyint(1) NOT NULL DEFAULT '0',
  `name` varchar(50) NOT NULL DEFAULT '',
  `surname` varchar(50) NOT NULL DEFAULT '',
  `birth_date` datetime NOT NULL,
  `gender` tinyint(1) NOT NULL,
  `marital_status` varchar(200) NOT NULL,
  `address` varchar(150) NOT NULL DEFAULT '',
  `city` varchar(50) NOT NULL DEFAULT '',
  `country` varchar(150) NOT NULL DEFAULT '',
  `phone` text NOT NULL,
  `email` varchar(150) NOT NULL,
  `picture` varchar(100) NOT NULL,
  `googleMaps_x` varchar(255) DEFAULT NULL,
  `googleMaps_y` varchar(255) DEFAULT NULL,
  `shortdescription` text NOT NULL,
  `about_us` text NOT NULL,
  `website` varchar(200) DEFAULT NULL,
  `activitydomain` varchar(255) DEFAULT NULL,
  `contactname` varchar(100) NOT NULL,
  `contactposition` varchar(255) NOT NULL,
  `contactphone` text NOT NULL,
  `contactemail` varchar(255) NOT NULL,
  `facebook` text NOT NULL,
  `twitter` text NOT NULL,
  `YM` varchar(255) DEFAULT NULL,
  `Hotmail` varchar(255) DEFAULT NULL,
  `Skype` varchar(255) DEFAULT NULL,
  `linkedIN` text NOT NULL,
  `total_experience` int(4) NOT NULL,
  `desired_salary` int(4) NOT NULL,
  `user_achievements` text NOT NULL,
  `user_goals` text NOT NULL,
  `user_hobbies` text NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `verified` int(1) DEFAULT '0',
  `powerseller` int(1) DEFAULT '0',
  `isVisible` tinyint(1) NOT NULL,
  `useruniqueid` varchar(255) NOT NULL,
  `cv_notified` int(1) DEFAULT '0',
  `cv_date_notified` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `userid` (`userid`),
  KEY `ixname` (`name`),
  KEY `ixsurname` (`surname`),
  KEY `ixcity` (`city`),
  KEY `ixcountry` (`country`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_users
-- ----------------------------
INSERT INTO `u1260_jobsfactory_users` VALUES ('1', '641', '1', 'admin', '', '0000-00-00 00:00:00', '0', '', '', '', '', '', '', '', null, null, 'dsadas', '', 'sasada', null, '', '', '', '', '', '', null, null, null, '', '0', '0', '', '', '', '', '2016-09-16 09:18:39', '0', '0', '0', '57dbb8e96705a', '0', null);
INSERT INTO `u1260_jobsfactory_users` VALUES ('2', '642', '0', 'sdadas', 'dsadasdas', '2002-02-27 00:00:00', '1', 'dasdasdsadsa', 'sadad', 'adsa', '83', 'dsadasd', 'asdasd@edsadsa.com', '', null, null, '', '', null, null, '', '', '', '', '', '', '', '', '', '', '1', '0', '', '', '', '', '2017-02-27 09:49:49', '0', '0', '1', '58b3f63d8e307', '0', null);
INSERT INTO `u1260_jobsfactory_users` VALUES ('3', '644', '0', 'My Name', 'Vorname1', '1992-10-24 00:00:00', '1', 'test', '0033', 'Rud', '180', '00888', 'gigi@mail.com', '', null, null, '', '', null, null, '', '', '', '', '', '', '', '', '', '', '4', '1111', '', '', '', '', '2017-10-24 18:42:11', '0', '0', '1', '59ef8983cc091', '0', null);

-- ----------------------------
-- Table structure for `u1260_jobsfactory_users_rating`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_users_rating`;
CREATE TABLE `u1260_jobsfactory_users_rating` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL COMMENT 'rated user',
  `user_rating` decimal(5,2) NOT NULL,
  `users_count` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `userid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_users_rating
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_watchlist`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_watchlist`;
CREATE TABLE `u1260_jobsfactory_watchlist` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL DEFAULT '0',
  `job_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `ixjobid` (`job_id`),
  KEY `ixuserid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_watchlist
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_watchlist_cats`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_watchlist_cats`;
CREATE TABLE `u1260_jobsfactory_watchlist_cats` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL DEFAULT '0',
  `catid` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `ixcatid` (`catid`),
  KEY `ixuserid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_watchlist_cats
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_watchlist_city`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_watchlist_city`;
CREATE TABLE `u1260_jobsfactory_watchlist_city` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL DEFAULT '0',
  `cityid` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `ixcatid` (`cityid`),
  KEY `ixuserid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_watchlist_city
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_watchlist_companies`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_watchlist_companies`;
CREATE TABLE `u1260_jobsfactory_watchlist_companies` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL DEFAULT '0',
  `companyid` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `ixcatid` (`companyid`),
  KEY `ixuserid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_watchlist_companies
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_jobsfactory_watchlist_loc`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_jobsfactory_watchlist_loc`;
CREATE TABLE `u1260_jobsfactory_watchlist_loc` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) NOT NULL DEFAULT '0',
  `locationid` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `ixcatid` (`locationid`),
  KEY `ixuserid` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of u1260_jobsfactory_watchlist_loc
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_languages`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_languages`;
CREATE TABLE `u1260_languages` (
  `lang_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `asset_id` int(10) unsigned NOT NULL DEFAULT '0',
  `lang_code` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `title` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title_native` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sef` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(512) COLLATE utf8mb4_unicode_ci NOT NULL,
  `metakey` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadesc` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `sitename` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `published` int(11) NOT NULL DEFAULT '0',
  `access` int(10) unsigned NOT NULL DEFAULT '0',
  `ordering` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`lang_id`),
  UNIQUE KEY `idx_sef` (`sef`),
  UNIQUE KEY `idx_langcode` (`lang_code`),
  KEY `idx_access` (`access`),
  KEY `idx_ordering` (`ordering`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_languages
-- ----------------------------
INSERT INTO `u1260_languages` VALUES ('1', '0', 'en-GB', 'English (UK)', 'English (UK)', 'en', 'en', '', '', '', '', '1', '1', '1');

-- ----------------------------
-- Table structure for `u1260_menu`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_menu`;
CREATE TABLE `u1260_menu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `menutype` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The type of menu this item belongs to. FK to #__menu_types.menutype',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The display title of the menu item.',
  `alias` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT 'The SEF alias of the menu item.',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `path` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The computed path of the menu item based on the alias field.',
  `link` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The actually link the menu item refers to.',
  `type` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The type of link: Component, URL, Alias, Separator',
  `published` tinyint(4) NOT NULL DEFAULT '0' COMMENT 'The published state of the menu link.',
  `parent_id` int(10) unsigned NOT NULL DEFAULT '1' COMMENT 'The parent menu item in the menu tree.',
  `level` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'The relative level in the tree.',
  `component_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'FK to #__extensions.id',
  `checked_out` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'FK to #__users.id',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00' COMMENT 'The time the menu item was checked out.',
  `browserNav` tinyint(4) NOT NULL DEFAULT '0' COMMENT 'The click behaviour of the link.',
  `access` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'The access level required to view the menu item.',
  `img` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The image of the menu item.',
  `template_style_id` int(10) unsigned NOT NULL DEFAULT '0',
  `params` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'JSON encoded data for the menu item.',
  `lft` int(11) NOT NULL DEFAULT '0' COMMENT 'Nested set lft.',
  `rgt` int(11) NOT NULL DEFAULT '0' COMMENT 'Nested set rgt.',
  `home` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT 'Indicates if this menu item is the home or default page.',
  `language` char(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `client_id` tinyint(4) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_client_id_parent_id_alias_language` (`client_id`,`parent_id`,`alias`(100),`language`),
  KEY `idx_componentid` (`component_id`,`menutype`,`published`,`access`),
  KEY `idx_menutype` (`menutype`),
  KEY `idx_left_right` (`lft`,`rgt`),
  KEY `idx_language` (`language`),
  KEY `idx_alias` (`alias`(100)),
  KEY `idx_path` (`path`(100))
) ENGINE=InnoDB AUTO_INCREMENT=570 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_menu
-- ----------------------------
INSERT INTO `u1260_menu` VALUES ('1', '', 'Menu_Item_Root', 'root', '', '', '', '', '1', '0', '0', '0', '0', '0000-00-00 00:00:00', '0', '0', '', '0', '', '0', '139', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('2', 'main', 'com_banners', 'Banners', '', 'Banners', 'index.php?option=com_banners', 'component', '1', '1', '1', '4', '0', '0000-00-00 00:00:00', '0', '0', 'class:banners', '0', '', '1', '10', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('3', 'main', 'com_banners', 'Banners', '', 'Banners/Banners', 'index.php?option=com_banners', 'component', '1', '2', '2', '4', '0', '0000-00-00 00:00:00', '0', '0', 'class:banners', '0', '', '2', '3', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('4', 'main', 'com_banners_categories', 'Categories', '', 'Banners/Categories', 'index.php?option=com_categories&extension=com_banners', 'component', '1', '2', '2', '6', '0', '0000-00-00 00:00:00', '0', '0', 'class:banners-cat', '0', '', '4', '5', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('5', 'main', 'com_banners_clients', 'Clients', '', 'Banners/Clients', 'index.php?option=com_banners&view=clients', 'component', '1', '2', '2', '4', '0', '0000-00-00 00:00:00', '0', '0', 'class:banners-clients', '0', '', '6', '7', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('6', 'main', 'com_banners_tracks', 'Tracks', '', 'Banners/Tracks', 'index.php?option=com_banners&view=tracks', 'component', '1', '2', '2', '4', '0', '0000-00-00 00:00:00', '0', '0', 'class:banners-tracks', '0', '', '8', '9', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('7', 'main', 'com_contact', 'Contacts', '', 'Contacts', 'index.php?option=com_contact', 'component', '1', '1', '1', '8', '0', '0000-00-00 00:00:00', '0', '0', 'class:contact', '0', '', '11', '16', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('8', 'main', 'com_contact_contacts', 'Contacts', '', 'Contacts/Contacts', 'index.php?option=com_contact', 'component', '1', '7', '2', '8', '0', '0000-00-00 00:00:00', '0', '0', 'class:contact', '0', '', '12', '13', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('9', 'main', 'com_contact_categories', 'Categories', '', 'Contacts/Categories', 'index.php?option=com_categories&extension=com_contact', 'component', '1', '7', '2', '6', '0', '0000-00-00 00:00:00', '0', '0', 'class:contact-cat', '0', '', '14', '15', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('10', 'main', 'com_messages', 'Messaging', '', 'Messaging', 'index.php?option=com_messages', 'component', '1', '1', '1', '15', '0', '0000-00-00 00:00:00', '0', '0', 'class:messages', '0', '', '17', '20', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('11', 'main', 'com_messages_add', 'New Private Message', '', 'Messaging/New Private Message', 'index.php?option=com_messages&task=message.add', 'component', '1', '10', '2', '15', '0', '0000-00-00 00:00:00', '0', '0', 'class:messages-add', '0', '', '18', '19', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('13', 'main', 'com_newsfeeds', 'News Feeds', '', 'News Feeds', 'index.php?option=com_newsfeeds', 'component', '1', '1', '1', '17', '0', '0000-00-00 00:00:00', '0', '0', 'class:newsfeeds', '0', '', '21', '26', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('14', 'main', 'com_newsfeeds_feeds', 'Feeds', '', 'News Feeds/Feeds', 'index.php?option=com_newsfeeds', 'component', '1', '13', '2', '17', '0', '0000-00-00 00:00:00', '0', '0', 'class:newsfeeds', '0', '', '22', '23', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('15', 'main', 'com_newsfeeds_categories', 'Categories', '', 'News Feeds/Categories', 'index.php?option=com_categories&extension=com_newsfeeds', 'component', '1', '13', '2', '6', '0', '0000-00-00 00:00:00', '0', '0', 'class:newsfeeds-cat', '0', '', '24', '25', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('16', 'main', 'com_redirect', 'Redirect', '', 'Redirect', 'index.php?option=com_redirect', 'component', '1', '1', '1', '24', '0', '0000-00-00 00:00:00', '0', '0', 'class:redirect', '0', '', '27', '28', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('17', 'main', 'com_search', 'Basic Search', '', 'Basic Search', 'index.php?option=com_search', 'component', '1', '1', '1', '19', '0', '0000-00-00 00:00:00', '0', '0', 'class:search', '0', '', '29', '30', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('18', 'main', 'com_finder', 'Smart Search', '', 'Smart Search', 'index.php?option=com_finder', 'component', '1', '1', '1', '27', '0', '0000-00-00 00:00:00', '0', '0', 'class:finder', '0', '', '31', '32', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('20', 'main', 'com_tags', 'Tags', '', 'Tags', 'index.php?option=com_tags', 'component', '1', '1', '1', '29', '0', '0000-00-00 00:00:00', '0', '1', 'class:tags', '0', '', '33', '34', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('21', 'main', 'com_postinstall', 'Post-installation messages', '', 'Post-installation messages', 'index.php?option=com_postinstall', 'component', '1', '1', '1', '32', '0', '0000-00-00 00:00:00', '0', '1', 'class:postinstall', '0', '', '35', '36', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('101', 'mainmenu', 'Home', 'home', '', 'home', 'index.php?option=com_content&view=featured', 'component', '1', '1', '1', '22', '0', '0000-00-00 00:00:00', '0', '1', '', '0', '{\"featured_categories\":[\"\"],\"layout_type\":\"blog\",\"num_leading_articles\":\"1\",\"num_intro_articles\":\"3\",\"num_columns\":\"3\",\"num_links\":\"0\",\"multi_column_order\":\"1\",\"orderby_pri\":\"\",\"orderby_sec\":\"front\",\"order_date\":\"\",\"show_pagination\":\"2\",\"show_pagination_results\":\"1\",\"show_title\":\"\",\"link_titles\":\"\",\"show_intro\":\"\",\"info_block_position\":\"\",\"show_category\":\"\",\"link_category\":\"\",\"show_parent_category\":\"\",\"link_parent_category\":\"\",\"show_author\":\"\",\"link_author\":\"\",\"show_create_date\":\"\",\"show_modify_date\":\"\",\"show_publish_date\":\"\",\"show_item_navigation\":\"\",\"show_vote\":\"\",\"show_readmore\":\"\",\"show_readmore_title\":\"\",\"show_icons\":\"\",\"show_print_icon\":\"\",\"show_email_icon\":\"\",\"show_hits\":\"\",\"show_noauth\":\"\",\"show_feed_link\":\"1\",\"feed_summary\":\"\",\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"page_title\":\"\",\"show_page_heading\":1,\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '37', '38', '1', '*', '0');
INSERT INTO `u1260_menu` VALUES ('401', 'main', 'com_joomlaupdate', 'com-joomlaupdate', '', 'com-joomlaupdate', 'index.php?option=com_joomlaupdate', 'component', '1', '1', '1', '28', '0', '0000-00-00 00:00:00', '0', '1', 'class:joomlaupdate', '0', '{}', '39', '40', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('494', 'JobsMainMenu', 'Jobs', 'show-jobs', '', 'show-jobs', 'index.php?option=com_jobsfactory&task=listjobs', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', '', '0', '', '41', '42', '0', '', '0');
INSERT INTO `u1260_menu` VALUES ('495', 'JobsMainMenu', 'Categories', 'categories', '', 'categories', 'index.php?option=com_jobsfactory&task=categories', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', '', '0', '', '43', '44', '0', '', '0');
INSERT INTO `u1260_menu` VALUES ('496', 'JobsMainMenu', 'Search', 'search-jobs', '', 'search-jobs', 'index.php?option=com_jobsfactory&task=show_search', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', '', '0', '', '45', '46', '0', '', '0');
INSERT INTO `u1260_menu` VALUES ('497', 'JobsMainMenu', 'Companies List', 'all-companies-list', '', 'all-companies-list', 'index.php?option=com_jobsfactory&view=companies&task=listcompanies', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '2', '', '0', '', '47', '48', '0', '', '0');
INSERT INTO `u1260_menu` VALUES ('498', 'JobsMainMenu', 'Candidates List', 'all-candidates-list', '', 'all-candidates-list', 'index.php?option=com_jobsfactory&view=candidates&task=listcandidates', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '2', '', '0', '', '49', '50', '0', '', '0');
INSERT INTO `u1260_menu` VALUES ('499', 'JobsMainMenu', 'My Jobs Openings', 'my-jobs', '', 'my-jobs', 'index.php?option=com_jobsfactory&task=myjobs', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '2', '', '0', '', '51', '52', '0', '', '0');
INSERT INTO `u1260_menu` VALUES ('500', 'JobsMainMenu', 'Add New Job', 'add-new-job', '', 'add-new-job', 'index.php?option=com_jobsfactory&task=form', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '2', '', '0', '', '53', '54', '0', '', '0');
INSERT INTO `u1260_menu` VALUES ('501', 'JobsMainMenu', 'Applications', 'my-applications', '', 'my-applications', 'index.php?option=com_jobsfactory&controller=applications&task=myapplications', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '2', '', '0', '', '55', '56', '0', '', '0');
INSERT INTO `u1260_menu` VALUES ('502', 'JobsMainMenu', 'Watchlist', 'my-watchlist', '', 'my-watchlist', 'index.php?option=com_jobsfactory&controller=watchlist&task=watchlist', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '2', '', '0', '', '57', '58', '0', '', '0');
INSERT INTO `u1260_menu` VALUES ('503', 'JobsMainMenu', 'Profile', 'jobsfactory-profile', '', 'jobsfactory-profile', 'index.php?option=com_jobsfactory&task=userdetails&controller=user', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '2', '', '0', '', '59', '60', '0', '', '0');
INSERT INTO `u1260_menu` VALUES ('519', 'JobsMainMenu', 'Region layout?', 'region-layout', '', 'region-layout', 'index.php?option=com_jobsfactory&view=location&task=listlocations', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '61', '62', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('520', 'gunoi', 'Choose User Group', 'choose-user-group', '', 'choose-user-group', 'index.php?option=com_jobsfactory&view=profile', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '63', '64', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('521', 'gunoi', 'Classic Area/Region layout', 'classic-area-region-layout', '', 'classic-area-region-layout', 'index.php?option=com_jobsfactory&view=location&task=listlocations', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '65', '66', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('522', 'gunoi', 'Classical Category Layout', 'classical-category-layout', '', 'classical-category-layout', 'index.php?option=com_jobsfactory&view=category&task=categories', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '67', '68', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('523', 'gunoi', 'List applications for the current user', 'list-applications-for-the-current-user', '', 'list-applications-for-the-current-user', 'index.php?option=com_jobsfactory&view=applications&task=myapplications&controller=applications', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '69', '70', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('524', 'gunoi', 'list jobs on google maps', 'list-jobs-on-google-maps', '', 'list-jobs-on-google-maps', 'index.php?option=com_jobsfactory&view=maps&task=googlemaps&controller=maps', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '71', '72', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('525', 'gunoi', 'my applications', 'my-caca', '', 'my-caca', 'index.php?option=com_jobsfactory&view=candidates&layout=myapplications&task=myapplications', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '73', '74', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('526', 'gunoi', 'my jobs list', 'my-jobs-list', '', 'my-jobs-list', 'index.php?option=com_jobsfactory&view=jobs&layout=myjobs&task=myjobs', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '75', '76', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('527', 'gunoi', 'my watchlist', 'my-caca2', '', 'my-caca2', 'index.php?option=com_jobsfactory&view=jobs&layout=watchlist&task=watchlist&controller=watchlist', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '77', '78', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('528', 'gunoi', 'new job', 'new-job', '', 'new-job', 'index.php?option=com_jobsfactory&view=job&layout=form&task=form', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '79', '80', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('529', 'gunoi', 'radius search on google maps', 'radius-search-on-google-maps', '', 'radius-search-on-google-maps', 'index.php?option=com_jobsfactory&view=maps&layout=search&task=googlemaps&controller=maps&search=1', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '81', '82', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('530', 'gunoi', 'search for users', 'search-for-users', '', 'search-for-users', 'index.php?option=com_jobsfactory&view=user&layout=searchusers&task=searchusers&controller=user', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '83', '84', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('531', 'gunoi', 'search job form', 'search-job-form', '', 'search-job-form', 'index.php?option=com_jobsfactory&view=search&layout=search&task=show_search', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '85', '86', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('532', 'gunoi', 'show candi list', 'show-candi-list', '', 'show-candi-list', 'index.php?option=com_jobsfactory&view=candidates&layout=listcandidates&task=listcandidates', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '87', '88', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('533', 'gunoi', 'show compi list', 'show-compi-list', '', 'show-compi-list', 'index.php?option=com_jobsfactory&view=companies&layout=listcompanies&task=listcompanies', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '89', '90', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('534', 'gunoi', 'show jobs list', 'show-jobs-list', '', 'show-jobs-list', 'index.php?option=com_jobsfactory&view=jobs&layout=listjobs&task=listjobs', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '91', '92', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('535', 'gunoi', 'specific user profile(cum aleg acel user?)', 'specific-user-profile-cum-aleg-acel-user', '', 'specific-user-profile-cum-aleg-acel-user', 'index.php?option=com_jobsfactory&view=user&layout=userprofile&task=UserProfile&controller=user', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '93', '94', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('536', 'gunoi', 'tree category layout', 'tree-category-layout', '', 'tree-category-layout', 'index.php?option=com_jobsfactory&view=category&layout=tree&task=tree', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '95', '96', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('537', 'gunoi', 'user profile form', 'user-profile-form', '', 'user-profile-form', 'index.php?option=com_jobsfactory&view=user&task=userdetails&controller=user&usergrouptype=2', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '97', '98', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('538', 'gunoi', 'view specific job(ce sens are meniul asta?)', 'view-specific-job-ce-sens-are-meniul-asta', '', 'view-specific-job-ce-sens-are-meniul-asta', 'index.php?option=com_jobsfactory&view=job&layout=details&task=viewapplications&id=1', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{\"menu-anchor_title\":\"\",\"menu-anchor_css\":\"\",\"menu_image\":\"\",\"menu_text\":1,\"menu_show\":1,\"page_title\":\"\",\"show_page_heading\":\"\",\"page_heading\":\"\",\"pageclass_sfx\":\"\",\"menu-meta_description\":\"\",\"menu-meta_keywords\":\"\",\"robots\":\"\",\"secure\":0}', '99', '100', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('539', 'main', 'com_associations', 'multilingual-associations', '', 'multilingual-associations', 'index.php?option=com_associations', 'component', '1', '1', '1', '34', '0', '0000-00-00 00:00:00', '0', '1', 'class:associations', '0', '{}', '101', '102', '0', '*', '1');
INSERT INTO `u1260_menu` VALUES ('540', 'main', 'COM_JOBS', 'com-jobs', '', 'com-jobs', 'index.php?option=com_jobsfactory', 'component', '1', '1', '1', '10160', '0', '0000-00-00 00:00:00', '0', '1', 'class:component', '0', '{}', '103', '120', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('541', 'main', 'COM_JOBS_MENU_LIST', 'com-jobs-menu-list', '', 'com-jobs/com-jobs-menu-list', 'index.php?option=com_jobsfactory&task=jobs', 'component', '1', '540', '2', '10160', '0', '0000-00-00 00:00:00', '0', '1', 'class:component', '0', '{}', '104', '105', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('542', 'main', 'COM_JOBS_MENU_PAYMENTS', 'com-jobs-menu-payments', '', 'com-jobs/com-jobs-menu-payments', 'index.php?option=com_jobsfactory&task=payments.listing', 'component', '1', '540', '2', '10160', '0', '0000-00-00 00:00:00', '0', '1', 'class:component', '0', '{}', '106', '107', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('543', 'main', 'COM_JOBS_MENU_MESSAGES', 'com-jobs-menu-messages', '', 'com-jobs/com-jobs-menu-messages', 'index.php?option=com_jobsfactory&task=comments_administrator', 'component', '1', '540', '2', '10160', '0', '0000-00-00 00:00:00', '0', '1', 'class:component', '0', '{}', '108', '109', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('544', 'main', 'COM_JOBS_MENU_REPORTED', 'com-jobs-menu-reported', '', 'com-jobs/com-jobs-menu-reported', 'index.php?option=com_jobsfactory&task=reported_jobs', 'component', '1', '540', '2', '10160', '0', '0000-00-00 00:00:00', '0', '1', 'class:component', '0', '{}', '110', '111', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('545', 'main', 'COM_JOBS_MENU_USERS', 'com-jobs-menu-users', '', 'com-jobs/com-jobs-menu-users', 'index.php?option=com_jobsfactory&task=users', 'component', '1', '540', '2', '10160', '0', '0000-00-00 00:00:00', '0', '1', 'class:component', '0', '{}', '112', '113', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('546', 'main', 'COM_JOBS_MENU_SETTINGS', 'com-jobs-menu-settings', '', 'com-jobs/com-jobs-menu-settings', 'index.php?option=com_jobsfactory&task=settingsmanager', 'component', '1', '540', '2', '10160', '0', '0000-00-00 00:00:00', '0', '1', 'class:component', '0', '{}', '114', '115', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('547', 'main', 'COM_JOBS_MENU_DASHBOARD', 'com-jobs-menu-dashboard', '', 'com-jobs/com-jobs-menu-dashboard', 'index.php?option=com_jobsfactory&task=dashboard', 'component', '1', '540', '2', '10160', '0', '0000-00-00 00:00:00', '0', '1', 'class:component', '0', '{}', '116', '117', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('548', 'main', 'COM_JOBS_MENU_ABOUT', 'com-jobs-menu-about', '', 'com-jobs/com-jobs-menu-about', 'index.php?option=com_jobsfactory&task=about.main', 'component', '1', '540', '2', '10160', '0', '0000-00-00 00:00:00', '0', '1', 'class:component', '0', '{}', '118', '119', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('549', 'main', 'COM_COMPROFILER', 'com-comprofiler', '', 'com-comprofiler', 'index.php?option=com_comprofiler', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', '../components/com_comprofiler/images/icon-16-cb.png', '0', '{}', '121', '138', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('550', 'main', 'COM_COMPROFILER_CONTROLPANEL', 'com-comprofiler-controlpanel', '', 'com-comprofiler/com-comprofiler-controlpanel', 'index.php?option=com_comprofiler', 'component', '1', '549', '2', '10199', '0', '0000-00-00 00:00:00', '0', '1', 'class:cpanel', '0', '{}', '122', '123', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('551', 'main', 'COM_COMPROFILER_SHOWUSERS', 'com-comprofiler-showusers', '', 'com-comprofiler/com-comprofiler-showusers', 'index.php?option=com_comprofiler&task=showusers&view=showusers', 'component', '1', '549', '2', '10199', '0', '0000-00-00 00:00:00', '0', '1', 'class:user', '0', '{}', '124', '125', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('552', 'main', 'COM_COMPROFILER_SHOWTAB', 'com-comprofiler-showtab', '', 'com-comprofiler/com-comprofiler-showtab', 'index.php?option=com_comprofiler&task=showTab&view=showTab', 'component', '1', '549', '2', '10199', '0', '0000-00-00 00:00:00', '0', '1', 'class:themes', '0', '{}', '126', '127', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('553', 'main', 'COM_COMPROFILER_SHOWFIELD', 'com-comprofiler-showfield', '', 'com-comprofiler/com-comprofiler-showfield', 'index.php?option=com_comprofiler&task=showField&view=showField', 'component', '1', '549', '2', '10199', '0', '0000-00-00 00:00:00', '0', '1', 'class:content', '0', '{}', '128', '129', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('554', 'main', 'COM_COMPROFILER_SHOWLISTS', 'com-comprofiler-showlists', '', 'com-comprofiler/com-comprofiler-showlists', 'index.php?option=com_comprofiler&task=showLists&view=showLists', 'component', '1', '549', '2', '10199', '0', '0000-00-00 00:00:00', '0', '1', 'class:search', '0', '{}', '130', '131', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('555', 'main', 'COM_COMPROFILER_SHOWPLUGINS', 'com-comprofiler-showplugins', '', 'com-comprofiler/com-comprofiler-showplugins', 'index.php?option=com_comprofiler&task=showPlugins&view=showPlugins', 'component', '1', '549', '2', '10199', '0', '0000-00-00 00:00:00', '0', '1', 'class:plugin', '0', '{}', '132', '133', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('556', 'main', 'COM_COMPROFILER_TOOLS', 'com-comprofiler-tools', '', 'com-comprofiler/com-comprofiler-tools', 'index.php?option=com_comprofiler&task=tools&view=tools', 'component', '1', '549', '2', '10199', '0', '0000-00-00 00:00:00', '0', '1', 'class:maintenance', '0', '{}', '134', '135', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('557', 'main', 'COM_COMPROFILER_SHOWCONFIG', 'com-comprofiler-showconfig', '', 'com-comprofiler/com-comprofiler-showconfig', 'index.php?option=com_comprofiler&task=showconfig&view=showconfig', 'component', '1', '549', '2', '10199', '0', '0000-00-00 00:00:00', '0', '1', 'class:config', '0', '{}', '136', '137', '0', '', '1');
INSERT INTO `u1260_menu` VALUES ('558', 'communitybuilder', 'CB Profile', 'cb-profile', '', 'cb-profile', 'index.php?option=com_comprofiler&view=userprofile', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '162', '163', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('559', 'communitybuilder', 'CB Profile Edit', 'cb-profile-edit', '', 'cb-profile-edit', 'index.php?option=com_comprofiler&view=userdetails', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '160', '161', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('560', 'communitybuilder', 'CB Registration', 'cb-registration', '', 'cb-registration', 'index.php?option=com_comprofiler&view=registers', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '158', '159', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('561', 'communitybuilder', 'CB Login', 'cb-login', '', 'cb-login', 'index.php?option=com_comprofiler&view=login', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '156', '157', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('562', 'communitybuilder', 'CB Logout', 'cb-logout', '', 'cb-logout', 'index.php?option=com_comprofiler&view=logout', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '154', '155', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('563', 'communitybuilder', 'CB Forgot Login', 'cb-forgot-login', '', 'cb-forgot-login', 'index.php?option=com_comprofiler&view=lostpassword', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '152', '153', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('564', 'communitybuilder', 'CB Userlist', 'cb-userlist', '', 'cb-userlist', 'index.php?option=com_comprofiler&view=userslist', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '150', '151', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('565', 'communitybuilder', 'CB Manage Connections', 'cb-manage-connections', '', 'cb-manage-connections', 'index.php?option=com_comprofiler&view=manageconnections', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '148', '149', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('566', 'communitybuilder', 'CB Moderate Bans', 'cb-moderate-bans', '', 'cb-moderate-bans', 'index.php?option=com_comprofiler&view=moderatebans', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '146', '147', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('567', 'communitybuilder', 'CB Moderate Images', 'cb-moderate-images', '', 'cb-moderate-images', 'index.php?option=com_comprofiler&view=moderateimages', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '144', '145', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('568', 'communitybuilder', 'CB Moderate Reports', 'cb-moderate-reports', '', 'cb-moderate-reports', 'index.php?option=com_comprofiler&view=moderatereports', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '142', '143', '0', '*', '0');
INSERT INTO `u1260_menu` VALUES ('569', 'communitybuilder', 'CB Moderate User Approvals', 'cb-moderate-user-approvals', '', 'cb-moderate-user-approvals', 'index.php?option=com_comprofiler&view=pendingapprovaluser', 'component', '1', '1', '1', '10199', '0', '0000-00-00 00:00:00', '0', '1', ' ', '0', '{}', '140', '141', '0', '*', '0');

-- ----------------------------
-- Table structure for `u1260_menu_types`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_menu_types`;
CREATE TABLE `u1260_menu_types` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `asset_id` int(10) unsigned NOT NULL DEFAULT '0',
  `menutype` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(48) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `client_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_menutype` (`menutype`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_menu_types
-- ----------------------------
INSERT INTO `u1260_menu_types` VALUES ('1', '0', 'mainmenu', 'Main Menu', 'The main menu for the site', '0');
INSERT INTO `u1260_menu_types` VALUES ('24', '237', 'JobsMainMenu', 'Jobs MainMenu', '', '0');
INSERT INTO `u1260_menu_types` VALUES ('26', '258', 'gunoi', 'Test menu', '', '0');
INSERT INTO `u1260_menu_types` VALUES ('27', '261', 'communitybuilder', 'Community Builder', '', '0');

-- ----------------------------
-- Table structure for `u1260_messages`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_messages`;
CREATE TABLE `u1260_messages` (
  `message_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id_from` int(10) unsigned NOT NULL DEFAULT '0',
  `user_id_to` int(10) unsigned NOT NULL DEFAULT '0',
  `folder_id` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `date_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `state` tinyint(1) NOT NULL DEFAULT '0',
  `priority` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `message` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`message_id`),
  KEY `useridto_state` (`user_id_to`,`state`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_messages
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_messages_cfg`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_messages_cfg`;
CREATE TABLE `u1260_messages_cfg` (
  `user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `cfg_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `cfg_value` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  UNIQUE KEY `idx_user_var_name` (`user_id`,`cfg_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_messages_cfg
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_modules`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_modules`;
CREATE TABLE `u1260_modules` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `asset_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'FK to the #__assets table.',
  `title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `ordering` int(11) NOT NULL DEFAULT '0',
  `position` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `checked_out` int(10) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_up` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_down` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `published` tinyint(1) NOT NULL DEFAULT '0',
  `module` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `access` int(10) unsigned NOT NULL DEFAULT '0',
  `showtitle` tinyint(3) unsigned NOT NULL DEFAULT '1',
  `params` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_id` tinyint(4) NOT NULL DEFAULT '0',
  `language` char(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `published` (`published`,`access`),
  KEY `newsfeeds` (`module`,`published`),
  KEY `idx_language` (`language`)
) ENGINE=InnoDB AUTO_INCREMENT=259 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_modules
-- ----------------------------
INSERT INTO `u1260_modules` VALUES ('1', '39', 'Main Menu', '', '', '8', 'position-7', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_menu', '1', '1', '{\"menutype\":\"mainmenu\",\"startLevel\":\"0\",\"endLevel\":\"0\",\"showAllChildren\":\"0\",\"tag_id\":\"\",\"class_sfx\":\"\",\"window_open\":\"\",\"layout\":\"\",\"moduleclass_sfx\":\"_menu\",\"cache\":\"1\",\"cache_time\":\"900\",\"cachemode\":\"itemid\"}', '0', '*');
INSERT INTO `u1260_modules` VALUES ('2', '40', 'Login', '', '', '1', 'login', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_login', '1', '1', '', '1', '*');
INSERT INTO `u1260_modules` VALUES ('3', '41', 'Popular Articles', '', '', '3', 'cpanel', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_popular', '3', '1', '{\"count\":\"5\",\"catid\":\"\",\"user_id\":\"0\",\"layout\":\"_:default\",\"moduleclass_sfx\":\"\",\"cache\":\"0\"}', '1', '*');
INSERT INTO `u1260_modules` VALUES ('4', '42', 'Recently Added Articles', '', '', '4', 'cpanel', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_latest', '3', '1', '{\"count\":\"5\",\"ordering\":\"c_dsc\",\"catid\":\"\",\"user_id\":\"0\",\"layout\":\"_:default\",\"moduleclass_sfx\":\"\",\"cache\":\"0\"}', '1', '*');
INSERT INTO `u1260_modules` VALUES ('8', '43', 'Toolbar', '', '', '1', 'toolbar', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_toolbar', '3', '1', '', '1', '*');
INSERT INTO `u1260_modules` VALUES ('9', '44', 'Quick Icons', '', '', '1', 'icon', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_quickicon', '3', '1', '', '1', '*');
INSERT INTO `u1260_modules` VALUES ('10', '45', 'Logged-in Users', '', '', '2', 'cpanel', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_logged', '3', '1', '{\"count\":\"5\",\"name\":\"1\",\"layout\":\"_:default\",\"moduleclass_sfx\":\"\",\"cache\":\"0\"}', '1', '*');
INSERT INTO `u1260_modules` VALUES ('12', '46', 'Admin Menu', '', '', '1', 'menu', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_menu', '3', '1', '{\"layout\":\"\",\"moduleclass_sfx\":\"\",\"shownew\":\"1\",\"showhelp\":\"1\",\"cache\":\"0\"}', '1', '*');
INSERT INTO `u1260_modules` VALUES ('13', '47', 'Admin Submenu', '', '', '1', 'submenu', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_submenu', '3', '1', '', '1', '*');
INSERT INTO `u1260_modules` VALUES ('14', '48', 'User Status', '', '', '2', 'status', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_status', '3', '1', '', '1', '*');
INSERT INTO `u1260_modules` VALUES ('15', '49', 'Title', '', '', '1', 'title', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_title', '3', '1', '', '1', '*');
INSERT INTO `u1260_modules` VALUES ('16', '50', 'Login Form', '', '', '9', 'position-7', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_login', '1', '1', '{\"greeting\":\"1\",\"name\":\"0\"}', '0', '*');
INSERT INTO `u1260_modules` VALUES ('17', '51', 'Breadcrumbs', '', '', '1', 'position-2', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_breadcrumbs', '1', '1', '{\"moduleclass_sfx\":\"\",\"showHome\":\"1\",\"homeText\":\"\",\"showComponent\":\"1\",\"separator\":\"\",\"cache\":\"1\",\"cache_time\":\"900\",\"cachemode\":\"itemid\"}', '0', '*');
INSERT INTO `u1260_modules` VALUES ('79', '52', 'Multilanguage status', '', '', '1', 'status', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0', 'mod_multilangstatus', '3', '1', '{\"layout\":\"_:default\",\"moduleclass_sfx\":\"\",\"cache\":\"0\"}', '1', '*');
INSERT INTO `u1260_modules` VALUES ('86', '53', 'Joomla Version', '', '', '1', 'footer', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_version', '3', '1', '{\"format\":\"short\",\"product\":\"1\",\"layout\":\"_:default\",\"moduleclass_sfx\":\"\",\"cache\":\"0\"}', '1', '*');
INSERT INTO `u1260_modules` VALUES ('157', '148', 'Reverse Auction Menu', '', '', '7', 'position-7', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_menu', '1', '1', '{\"menutype\":\"ReverseAuctionMenu\"}', '0', '');
INSERT INTO `u1260_modules` VALUES ('158', '149', 'Penny Auction Factory MENU', '', '', '6', 'position-7', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_menu', '1', '1', '{\"menutype\":\"PennyAuctionFactoryMENU\"}', '0', '');
INSERT INTO `u1260_modules` VALUES ('168', '161', 'Dutch Auction Factory MENU', '', '', '5', 'position-7', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_menu', '1', '1', '{\"menutype\":\"DutchAuctionFactoryMENU\"}', '0', '');
INSERT INTO `u1260_modules` VALUES ('187', '184', 'Reverse Auction Menu', '', '', '4', 'position-7', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0', 'mod_menu', '1', '1', '{\"menutype\":\"ReverseAuctionMenu\"}', '0', '');
INSERT INTO `u1260_modules` VALUES ('233', '238', 'Jobs MainMenu', '', '', '3', 'position-7', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_menu', '1', '1', '{\"menutype\":\"JobsMainMenu\"}', '0', '');
INSERT INTO `u1260_modules` VALUES ('234', '239', 'jobsFactory Featured module', '', '', '0', '', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0', 'mod_jobsfactory_featured', '1', '1', '', '0', '*');
INSERT INTO `u1260_modules` VALUES ('235', '240', 'jobsFactory Filters module', '', '', '0', '', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0', 'mod_jobsfactory_filters', '1', '1', '', '0', '*');
INSERT INTO `u1260_modules` VALUES ('236', '241', 'jobsFactory Latest Jobs', '', '', '0', '', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0', 'mod_jobsfactory_latest', '1', '1', '', '0', '*');
INSERT INTO `u1260_modules` VALUES ('237', '242', 'jobsFactory Popular Jobs', '', '', '0', '', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0', 'mod_jobsfactory_popular', '1', '1', '', '0', '*');
INSERT INTO `u1260_modules` VALUES ('238', '243', 'jobsFactory Random Jobs', '', '', '0', '', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0', 'mod_jobsfactory_random', '1', '1', '', '0', '*');
INSERT INTO `u1260_modules` VALUES ('239', '244', 'jobsFactory Search module', '', '', '1', 'position-3', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_jobsfactory_search', '1', '1', '{\"force_itemid\":\"\",\"moduleclass_sfx\":\"\",\"layout\":\"_:horizontal\",\"module_tag\":\"div\",\"bootstrap_size\":\"0\",\"header_tag\":\"h3\",\"header_class\":\"\",\"style\":\"0\"}', '0', '*');
INSERT INTO `u1260_modules` VALUES ('240', '245', 'jobsFactory Tag Cloud', '', '', '0', '', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0', 'mod_jobsfactorycloud', '1', '1', '', '0', '*');
INSERT INTO `u1260_modules` VALUES ('241', '246', 'jobsFactory Category Tree Module', '', '', '0', '', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0', 'mod_jobsfactorytree', '1', '1', '', '0', '*');
INSERT INTO `u1260_modules` VALUES ('251', '259', 'Gunoi Menu', '', '', '2', 'position-7', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_menu', '1', '1', '{\"menutype\":\"gunoi\",\"base\":\"\",\"startLevel\":\"1\",\"endLevel\":\"0\",\"showAllChildren\":\"1\",\"tag_id\":\"\",\"class_sfx\":\"\",\"window_open\":\"\",\"layout\":\"_:default\",\"moduleclass_sfx\":\"\",\"cache\":\"1\",\"cache_time\":\"900\",\"cachemode\":\"itemid\",\"module_tag\":\"div\",\"bootstrap_size\":\"0\",\"header_tag\":\"h3\",\"header_class\":\"\",\"style\":\"0\"}', '0', '*');
INSERT INTO `u1260_modules` VALUES ('252', '262', 'CB Login', '', '', '1', 'position-7', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_cblogin', '1', '1', '{\"show_buttons_icons\":\"0\",\"https_post\":\"0\",\"cb_plugins\":\"1\",\"pretext\":\"\",\"posttext\":\"\",\"login\":\"\",\"name_label\":\"5\",\"name_length\":\"14\",\"pass_label\":\"5\",\"pass_length\":\"14\",\"key_label\":\"5\",\"key_length\":\"14\",\"remember_enabled\":\"1\",\"show_lostpass\":\"1\",\"show_newaccount\":\"1\",\"login_message\":\"0\",\"logoutpretext\":\"\",\"logoutposttext\":\"\",\"logout\":\"index.php\",\"greeting\":\"1\",\"show_avatar\":\"1\",\"text_show_profile\":\"\",\"icon_show_profile\":\"0\",\"text_edit_profile\":\"\",\"icon_edit_profile\":\"0\",\"show_pms\":\"0\",\"show_pms_icon\":\"0\",\"show_connection_notifications\":\"0\",\"show_connection_notifications_icon\":\"0\",\"logout_message\":\"0\",\"layout\":\"_:bootstrap\",\"moduleclass_sfx\":\"\",\"cache\":\"0\",\"module_tag\":\"div\",\"bootstrap_size\":\"0\",\"header_tag\":\"h3\",\"header_class\":\"\",\"style\":\"0\"}', '0', '*');
INSERT INTO `u1260_modules` VALUES ('253', '267', 'CB Online', '', '', '3', 'position-7', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_comprofileronline', '1', '1', '{\"pretext\":\"\",\"posttext\":\"\",\"cb_plugins\":\"0\",\"layout\":\"_:default\",\"moduleclass_sfx\":\"\",\"cache\":\"0\",\"module_tag\":\"div\",\"bootstrap_size\":\"0\",\"header_tag\":\"h3\",\"header_class\":\"\",\"style\":\"0\"}', '0', '*');
INSERT INTO `u1260_modules` VALUES ('254', '268', 'CB Workflows', '', '', '2', 'position-7', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_comprofilermoderator', '2', '1', '{\"pretext\":\"\",\"posttext\":\"\",\"show_banned\":\"1\",\"show_image_approval\":\"1\",\"show_user_reports\":\"1\",\"show_uban_requests\":\"1\",\"show_user_approval\":\"1\",\"show_pms\":\"1\",\"show_connections\":\"1\",\"cb_plugins\":\"0\",\"layout\":\"_:default\",\"moduleclass_sfx\":\"\",\"cache\":\"0\",\"module_tag\":\"div\",\"bootstrap_size\":\"0\",\"header_tag\":\"h3\",\"header_class\":\"\",\"style\":\"0\"}', '0', '*');
INSERT INTO `u1260_modules` VALUES ('255', '269', 'CB Admin Dropdown Menu', '', '', '99', 'menu', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_cbadmin', '1', '0', '{\"mode\":\"1\",\"menu_cb\":\"1\",\"menu_cbsubs\":\"1\",\"menu_cbgj\":\"1\",\"menu_plugins\":\"0\",\"feed_entries\":\"5\",\"feed_duration\":\"12\",\"module_tag\":\"div\",\"bootstrap_size\":\"0\",\"header_tag\":\"h3\",\"header_class\":\"\",\"style\":\"0\"}', '1', '*');
INSERT INTO `u1260_modules` VALUES ('256', '270', 'Community Builder News', '', '', '99', 'cpanel', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_cbadmin', '1', '1', '{\"mode\":\"3\",\"menu_cb\":\"1\",\"menu_cbsubs\":\"1\",\"menu_cbgj\":\"1\",\"menu_plugins\":\"0\",\"feed_entries\":\"5\",\"feed_duration\":\"12\",\"modal_display\":\"1\",\"modal_width\":\"800\",\"modal_height\":\"500\",\"module_tag\":\"div\",\"bootstrap_size\":\"6\",\"header_tag\":\"h3\",\"header_class\":\"\",\"style\":\"0\"}', '1', '*');
INSERT INTO `u1260_modules` VALUES ('257', '271', 'Community Builder Updates', '', '', '99', 'cpanel', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_cbadmin', '1', '1', '{\"mode\":\"4\",\"menu_cb\":\"1\",\"menu_cbsubs\":\"1\",\"menu_cbgj\":\"1\",\"menu_plugins\":\"0\",\"feed_entries\":\"5\",\"feed_duration\":\"12\",\"modal_display\":\"1\",\"modal_width\":\"800\",\"modal_height\":\"500\",\"module_tag\":\"div\",\"bootstrap_size\":\"6\",\"header_tag\":\"h3\",\"header_class\":\"\",\"style\":\"0\"}', '1', '*');
INSERT INTO `u1260_modules` VALUES ('258', '272', 'CB Admin Version Checker', '', '', '99', 'cpanel', '0', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '0000-00-00 00:00:00', '1', 'mod_cbadmin', '1', '0', '{\"mode\":\"5\",\"menu_cb\":\"1\",\"menu_cbsubs\":\"1\",\"menu_cbgj\":\"1\",\"menu_plugins\":\"0\",\"feed_entries\":\"5\",\"feed_duration\":\"12\",\"modal_display\":\"1\",\"modal_width\":\"800\",\"modal_height\":\"500\",\"module_tag\":\"div\",\"bootstrap_size\":\"6\",\"header_tag\":\"h3\",\"header_class\":\"\",\"style\":\"0\"}', '1', '*');

-- ----------------------------
-- Table structure for `u1260_modules_menu`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_modules_menu`;
CREATE TABLE `u1260_modules_menu` (
  `moduleid` int(11) NOT NULL DEFAULT '0',
  `menuid` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`moduleid`,`menuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_modules_menu
-- ----------------------------
INSERT INTO `u1260_modules_menu` VALUES ('1', '0');
INSERT INTO `u1260_modules_menu` VALUES ('2', '0');
INSERT INTO `u1260_modules_menu` VALUES ('3', '0');
INSERT INTO `u1260_modules_menu` VALUES ('4', '0');
INSERT INTO `u1260_modules_menu` VALUES ('6', '0');
INSERT INTO `u1260_modules_menu` VALUES ('7', '0');
INSERT INTO `u1260_modules_menu` VALUES ('8', '0');
INSERT INTO `u1260_modules_menu` VALUES ('9', '0');
INSERT INTO `u1260_modules_menu` VALUES ('10', '0');
INSERT INTO `u1260_modules_menu` VALUES ('12', '0');
INSERT INTO `u1260_modules_menu` VALUES ('13', '0');
INSERT INTO `u1260_modules_menu` VALUES ('14', '0');
INSERT INTO `u1260_modules_menu` VALUES ('15', '0');
INSERT INTO `u1260_modules_menu` VALUES ('16', '0');
INSERT INTO `u1260_modules_menu` VALUES ('17', '0');
INSERT INTO `u1260_modules_menu` VALUES ('79', '0');
INSERT INTO `u1260_modules_menu` VALUES ('86', '0');
INSERT INTO `u1260_modules_menu` VALUES ('87', '0');
INSERT INTO `u1260_modules_menu` VALUES ('96', '0');
INSERT INTO `u1260_modules_menu` VALUES ('97', '0');
INSERT INTO `u1260_modules_menu` VALUES ('145', '0');
INSERT INTO `u1260_modules_menu` VALUES ('155', '0');
INSERT INTO `u1260_modules_menu` VALUES ('156', '0');
INSERT INTO `u1260_modules_menu` VALUES ('157', '0');
INSERT INTO `u1260_modules_menu` VALUES ('158', '0');
INSERT INTO `u1260_modules_menu` VALUES ('168', '0');
INSERT INTO `u1260_modules_menu` VALUES ('187', '0');
INSERT INTO `u1260_modules_menu` VALUES ('197', '0');
INSERT INTO `u1260_modules_menu` VALUES ('215', '0');
INSERT INTO `u1260_modules_menu` VALUES ('224', '0');
INSERT INTO `u1260_modules_menu` VALUES ('233', '0');
INSERT INTO `u1260_modules_menu` VALUES ('239', '0');
INSERT INTO `u1260_modules_menu` VALUES ('251', '0');
INSERT INTO `u1260_modules_menu` VALUES ('252', '0');
INSERT INTO `u1260_modules_menu` VALUES ('253', '0');
INSERT INTO `u1260_modules_menu` VALUES ('254', '0');
INSERT INTO `u1260_modules_menu` VALUES ('255', '0');
INSERT INTO `u1260_modules_menu` VALUES ('256', '0');
INSERT INTO `u1260_modules_menu` VALUES ('257', '0');
INSERT INTO `u1260_modules_menu` VALUES ('258', '0');

-- ----------------------------
-- Table structure for `u1260_newsfeeds`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_newsfeeds`;
CREATE TABLE `u1260_newsfeeds` (
  `catid` int(11) NOT NULL DEFAULT '0',
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `alias` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `link` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL,
  `published` tinyint(1) NOT NULL DEFAULT '0',
  `numarticles` int(10) unsigned NOT NULL DEFAULT '1',
  `cache_time` int(10) unsigned NOT NULL DEFAULT '3600',
  `checked_out` int(10) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `ordering` int(11) NOT NULL DEFAULT '0',
  `rtl` tinyint(4) NOT NULL DEFAULT '0',
  `access` int(10) unsigned NOT NULL DEFAULT '0',
  `language` char(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `params` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `created_by` int(10) unsigned NOT NULL DEFAULT '0',
  `created_by_alias` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_by` int(10) unsigned NOT NULL DEFAULT '0',
  `metakey` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadesc` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadata` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `xreference` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `publish_up` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_down` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `description` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `version` int(10) unsigned NOT NULL DEFAULT '1',
  `hits` int(10) unsigned NOT NULL DEFAULT '0',
  `images` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_access` (`access`),
  KEY `idx_checkout` (`checked_out`),
  KEY `idx_state` (`published`),
  KEY `idx_catid` (`catid`),
  KEY `idx_createdby` (`created_by`),
  KEY `idx_language` (`language`),
  KEY `idx_xreference` (`xreference`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_newsfeeds
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_overrider`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_overrider`;
CREATE TABLE `u1260_overrider` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `constant` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `string` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `file` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_overrider
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_postinstall_messages`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_postinstall_messages`;
CREATE TABLE `u1260_postinstall_messages` (
  `postinstall_message_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `extension_id` bigint(20) NOT NULL DEFAULT '700' COMMENT 'FK to #__extensions',
  `title_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'Lang key for the title',
  `description_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'Lang key for description',
  `action_key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `language_extension` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'com_postinstall' COMMENT 'Extension holding lang keys',
  `language_client_id` tinyint(3) NOT NULL DEFAULT '1',
  `type` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'link' COMMENT 'Message type - message, link, action',
  `action_file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT 'RAD URI to the PHP file containing action method',
  `action` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT 'Action method name or URL',
  `condition_file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'RAD URI to file holding display condition method',
  `condition_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Display condition method, must return boolean',
  `version_introduced` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '3.2.0' COMMENT 'Version when this message was introduced',
  `enabled` tinyint(3) NOT NULL DEFAULT '1',
  PRIMARY KEY (`postinstall_message_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_postinstall_messages
-- ----------------------------
INSERT INTO `u1260_postinstall_messages` VALUES ('1', '700', 'PLG_TWOFACTORAUTH_TOTP_POSTINSTALL_TITLE', 'PLG_TWOFACTORAUTH_TOTP_POSTINSTALL_BODY', 'PLG_TWOFACTORAUTH_TOTP_POSTINSTALL_ACTION', 'plg_twofactorauth_totp', '1', 'action', 'site://plugins/twofactorauth/totp/postinstall/actions.php', 'twofactorauth_postinstall_action', 'site://plugins/twofactorauth/totp/postinstall/actions.php', 'twofactorauth_postinstall_condition', '3.2.0', '1');
INSERT INTO `u1260_postinstall_messages` VALUES ('2', '700', 'COM_CPANEL_WELCOME_BEGINNERS_TITLE', 'COM_CPANEL_WELCOME_BEGINNERS_MESSAGE', '', 'com_cpanel', '1', 'message', '', '', '', '', '3.2.0', '1');
INSERT INTO `u1260_postinstall_messages` VALUES ('3', '700', 'COM_CPANEL_MSG_STATS_COLLECTION_TITLE', 'COM_CPANEL_MSG_STATS_COLLECTION_BODY', '', 'com_cpanel', '1', 'message', '', '', 'admin://components/com_admin/postinstall/statscollection.php', 'admin_postinstall_statscollection_condition', '3.5.0', '1');
INSERT INTO `u1260_postinstall_messages` VALUES ('4', '700', 'PLG_SYSTEM_UPDATENOTIFICATION_POSTINSTALL_UPDATECACHETIME', 'PLG_SYSTEM_UPDATENOTIFICATION_POSTINSTALL_UPDATECACHETIME_BODY', 'PLG_SYSTEM_UPDATENOTIFICATION_POSTINSTALL_UPDATECACHETIME_ACTION', 'plg_system_updatenotification', '1', 'action', 'site://plugins/system/updatenotification/postinstall/updatecachetime.php', 'updatecachetime_postinstall_action', 'site://plugins/system/updatenotification/postinstall/updatecachetime.php', 'updatecachetime_postinstall_condition', '3.6.3', '1');
INSERT INTO `u1260_postinstall_messages` VALUES ('5', '700', 'COM_CPANEL_MSG_JOOMLA40_PRE_CHECKS_TITLE', 'COM_CPANEL_MSG_JOOMLA40_PRE_CHECKS_BODY', '', 'com_cpanel', '1', 'message', '', '', 'admin://components/com_admin/postinstall/joomla40checks.php', 'admin_postinstall_joomla40checks_condition', '3.7.0', '1');
INSERT INTO `u1260_postinstall_messages` VALUES ('6', '700', 'TPL_HATHOR_MESSAGE_POSTINSTALL_TITLE', 'TPL_HATHOR_MESSAGE_POSTINSTALL_BODY', 'TPL_HATHOR_MESSAGE_POSTINSTALL_ACTION', 'tpl_hathor', '1', 'action', 'admin://templates/hathor/postinstall/hathormessage.php', 'hathormessage_postinstall_action', 'admin://templates/hathor/postinstall/hathormessage.php', 'hathormessage_postinstall_condition', '3.7.0', '1');

-- ----------------------------
-- Table structure for `u1260_redirect_links`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_redirect_links`;
CREATE TABLE `u1260_redirect_links` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `old_url` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL,
  `new_url` varchar(2048) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referer` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL,
  `comment` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `hits` int(10) unsigned NOT NULL DEFAULT '0',
  `published` tinyint(4) NOT NULL,
  `created_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `header` smallint(3) NOT NULL DEFAULT '301',
  PRIMARY KEY (`id`),
  KEY `idx_link_modifed` (`modified_date`),
  KEY `idx_old_url` (`old_url`(100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_redirect_links
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_schemas`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_schemas`;
CREATE TABLE `u1260_schemas` (
  `extension_id` int(11) NOT NULL,
  `version_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`extension_id`,`version_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_schemas
-- ----------------------------
INSERT INTO `u1260_schemas` VALUES ('700', '3.8.0-2017-07-31');

-- ----------------------------
-- Table structure for `u1260_session`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_session`;
CREATE TABLE `u1260_session` (
  `session_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `client_id` tinyint(3) unsigned DEFAULT NULL,
  `guest` tinyint(4) unsigned DEFAULT '1',
  `time` varchar(14) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `data` longtext COLLATE utf8mb4_unicode_ci,
  `userid` int(11) DEFAULT '0',
  `username` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT '',
  PRIMARY KEY (`session_id`),
  KEY `userid` (`userid`),
  KEY `time` (`time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_session
-- ----------------------------
INSERT INTO `u1260_session` VALUES ('2mvs6e7mphlr96rojkcqutn343', '0', '1', '1515247946', 'joomla|s:736:\"TzoyNDoiSm9vbWxhXFJlZ2lzdHJ5XFJlZ2lzdHJ5IjozOntzOjc6IgAqAGRhdGEiO086ODoic3RkQ2xhc3MiOjE6e3M6OToiX19kZWZhdWx0IjtPOjg6InN0ZENsYXNzIjozOntzOjc6InNlc3Npb24iO086ODoic3RkQ2xhc3MiOjM6e3M6NzoiY291bnRlciI7aToxO3M6NToidGltZXIiO086ODoic3RkQ2xhc3MiOjM6e3M6NToic3RhcnQiO2k6MTUxNTI0Nzk0NTtzOjQ6Imxhc3QiO2k6MTUxNTI0Nzk0NTtzOjM6Im5vdyI7aToxNTE1MjQ3OTQ1O31zOjU6InRva2VuIjtzOjMyOiJNejFqNzdUU3R4SDhQYW9zb1BPMXhEaVdUNEt3bnZJMSI7fXM6ODoicmVnaXN0cnkiO086MjQ6Ikpvb21sYVxSZWdpc3RyeVxSZWdpc3RyeSI6Mzp7czo3OiIAKgBkYXRhIjtPOjg6InN0ZENsYXNzIjowOnt9czoxNDoiACoAaW5pdGlhbGl6ZWQiO2I6MDtzOjk6InNlcGFyYXRvciI7czoxOiIuIjt9czo0OiJ1c2VyIjtPOjIwOiJKb29tbGFcQ01TXFVzZXJcVXNlciI6MTp7czoyOiJpZCI7aTowO319fXM6MTQ6IgAqAGluaXRpYWxpemVkIjtiOjA7czo5OiJzZXBhcmF0b3IiO3M6MToiLiI7fQ==\";', '0', '');
INSERT INTO `u1260_session` VALUES ('5mo15qh37cedds928k02u2gt70', '0', '0', '1515509761', 'joomla|s:996:\"TzoyNDoiSm9vbWxhXFJlZ2lzdHJ5XFJlZ2lzdHJ5IjozOntzOjc6IgAqAGRhdGEiO086ODoic3RkQ2xhc3MiOjI6e3M6OToiX19kZWZhdWx0IjtPOjg6InN0ZENsYXNzIjozOntzOjc6InNlc3Npb24iO086ODoic3RkQ2xhc3MiOjM6e3M6NzoiY291bnRlciI7aTo2NztzOjU6InRpbWVyIjtPOjg6InN0ZENsYXNzIjozOntzOjU6InN0YXJ0IjtpOjE1MTUyNDc4MjE7czo0OiJsYXN0IjtpOjE1MTU1MDYxNjE7czozOiJub3ciO2k6MTUxNTUwOTc2MDt9czo1OiJ0b2tlbiI7czozMjoieUFiWnV2b2VWNTVITkZoVkpuWmtCUnV1ajhYVG15RGsiO31zOjg6InJlZ2lzdHJ5IjtPOjI0OiJKb29tbGFcUmVnaXN0cnlcUmVnaXN0cnkiOjM6e3M6NzoiACoAZGF0YSI7Tzo4OiJzdGRDbGFzcyI6MTp7czoxMzoiY29tX2luc3RhbGxlciI7Tzo4OiJzdGRDbGFzcyI6Mjp7czo3OiJtZXNzYWdlIjtzOjA6IiI7czoxNzoiZXh0ZW5zaW9uX21lc3NhZ2UiO3M6MDoiIjt9fXM6MTQ6IgAqAGluaXRpYWxpemVkIjtiOjA7czo5OiJzZXBhcmF0b3IiO3M6MToiLiI7fXM6NDoidXNlciI7TzoyMDoiSm9vbWxhXENNU1xVc2VyXFVzZXIiOjE6e3M6MjoiaWQiO3M6MzoiNjQ0Ijt9fXM6MTM6Il9fam9ic2ZhY3RvcnkiO086ODoic3RkQ2xhc3MiOjE6e3M6NzoibGlzdGluZyI7Tzo4OiJzdGRDbGFzcyI6MTp7czoxNDoiY2hlY2tvdXQtb3JkZXIiO047fX19czoxNDoiACoAaW5pdGlhbGl6ZWQiO2I6MDtzOjk6InNlcGFyYXRvciI7czoxOiIuIjt9\";', '644', 'test1');
INSERT INTO `u1260_session` VALUES ('bb3ejron2p11o4rrhvhsuqcnc5', '1', '1', '1515247951', 'joomla|s:736:\"TzoyNDoiSm9vbWxhXFJlZ2lzdHJ5XFJlZ2lzdHJ5IjozOntzOjc6IgAqAGRhdGEiO086ODoic3RkQ2xhc3MiOjE6e3M6OToiX19kZWZhdWx0IjtPOjg6InN0ZENsYXNzIjozOntzOjc6InNlc3Npb24iO086ODoic3RkQ2xhc3MiOjM6e3M6NzoiY291bnRlciI7aToxO3M6NToidGltZXIiO086ODoic3RkQ2xhc3MiOjM6e3M6NToic3RhcnQiO2k6MTUxNTI0Nzk1MDtzOjQ6Imxhc3QiO2k6MTUxNTI0Nzk1MDtzOjM6Im5vdyI7aToxNTE1MjQ3OTUwO31zOjU6InRva2VuIjtzOjMyOiJxaHg3b1ZzZmxoSTRzY25vQ3VMbkJDenpvZUJyTW50QiI7fXM6ODoicmVnaXN0cnkiO086MjQ6Ikpvb21sYVxSZWdpc3RyeVxSZWdpc3RyeSI6Mzp7czo3OiIAKgBkYXRhIjtPOjg6InN0ZENsYXNzIjowOnt9czoxNDoiACoAaW5pdGlhbGl6ZWQiO2I6MDtzOjk6InNlcGFyYXRvciI7czoxOiIuIjt9czo0OiJ1c2VyIjtPOjIwOiJKb29tbGFcQ01TXFVzZXJcVXNlciI6MTp7czoyOiJpZCI7aTowO319fXM6MTQ6IgAqAGluaXRpYWxpemVkIjtiOjA7czo5OiJzZXBhcmF0b3IiO3M6MToiLiI7fQ==\";', '0', '');
INSERT INTO `u1260_session` VALUES ('bdnkl2f9m6o64osp8h6317dm01', '0', '1', '1515511253', 'joomla|s:736:\"TzoyNDoiSm9vbWxhXFJlZ2lzdHJ5XFJlZ2lzdHJ5IjozOntzOjc6IgAqAGRhdGEiO086ODoic3RkQ2xhc3MiOjE6e3M6OToiX19kZWZhdWx0IjtPOjg6InN0ZENsYXNzIjozOntzOjc6InNlc3Npb24iO086ODoic3RkQ2xhc3MiOjM6e3M6NzoiY291bnRlciI7aToxO3M6NToidGltZXIiO086ODoic3RkQ2xhc3MiOjM6e3M6NToic3RhcnQiO2k6MTUxNTUxMTI1MTtzOjQ6Imxhc3QiO2k6MTUxNTUxMTI1MTtzOjM6Im5vdyI7aToxNTE1NTExMjUxO31zOjU6InRva2VuIjtzOjMyOiJhZ09sb1ljN05TUmREMkJiV05SNzNDcjBwbjk0UURvNSI7fXM6ODoicmVnaXN0cnkiO086MjQ6Ikpvb21sYVxSZWdpc3RyeVxSZWdpc3RyeSI6Mzp7czo3OiIAKgBkYXRhIjtPOjg6InN0ZENsYXNzIjowOnt9czoxNDoiACoAaW5pdGlhbGl6ZWQiO2I6MDtzOjk6InNlcGFyYXRvciI7czoxOiIuIjt9czo0OiJ1c2VyIjtPOjIwOiJKb29tbGFcQ01TXFVzZXJcVXNlciI6MTp7czoyOiJpZCI7aTowO319fXM6MTQ6IgAqAGluaXRpYWxpemVkIjtiOjA7czo5OiJzZXBhcmF0b3IiO3M6MToiLiI7fQ==\";', '0', '');
INSERT INTO `u1260_session` VALUES ('fq4cjmapkpg18eo3lh9hb2pos6', '1', '0', '1515517575', 'joomla|s:872:\"TzoyNDoiSm9vbWxhXFJlZ2lzdHJ5XFJlZ2lzdHJ5IjozOntzOjc6IgAqAGRhdGEiO086ODoic3RkQ2xhc3MiOjI6e3M6OToiX19kZWZhdWx0IjtPOjg6InN0ZENsYXNzIjozOntzOjc6InNlc3Npb24iO086ODoic3RkQ2xhc3MiOjM6e3M6NzoiY291bnRlciI7aToxNDtzOjU6InRpbWVyIjtPOjg6InN0ZENsYXNzIjozOntzOjU6InN0YXJ0IjtpOjE1MTU1MTUwNDk7czo0OiJsYXN0IjtpOjE1MTU1MTc1NDA7czozOiJub3ciO2k6MTUxNTUxNzU3NDt9czo1OiJ0b2tlbiI7czozMjoielR2WkdiOG5aUTgzUWU0bU5RREp6SVNGMnlnNERRVXgiO31zOjg6InJlZ2lzdHJ5IjtPOjI0OiJKb29tbGFcUmVnaXN0cnlcUmVnaXN0cnkiOjM6e3M6NzoiACoAZGF0YSI7Tzo4OiJzdGRDbGFzcyI6MDp7fXM6MTQ6IgAqAGluaXRpYWxpemVkIjtiOjA7czo5OiJzZXBhcmF0b3IiO3M6MToiLiI7fXM6NDoidXNlciI7TzoyMDoiSm9vbWxhXENNU1xVc2VyXFVzZXIiOjE6e3M6MjoiaWQiO3M6MzoiNjQxIjt9fXM6MTM6Il9fam9ic2ZhY3RvcnkiO086ODoic3RkQ2xhc3MiOjE6e3M6NzoibGlzdGluZyI7Tzo4OiJzdGRDbGFzcyI6MTp7czoxNDoiY2hlY2tvdXQtb3JkZXIiO047fX19czoxNDoiACoAaW5pdGlhbGl6ZWQiO2I6MDtzOjk6InNlcGFyYXRvciI7czoxOiIuIjt9\";', '641', 'admin');
INSERT INTO `u1260_session` VALUES ('gav6rnjkgbqf9l8akfaviisf66', '1', '0', '1515452164', 'joomla|s:1072:\"TzoyNDoiSm9vbWxhXFJlZ2lzdHJ5XFJlZ2lzdHJ5IjozOntzOjc6IgAqAGRhdGEiO086ODoic3RkQ2xhc3MiOjI6e3M6OToiX19kZWZhdWx0IjtPOjg6InN0ZENsYXNzIjo0OntzOjc6InNlc3Npb24iO086ODoic3RkQ2xhc3MiOjM6e3M6NzoiY291bnRlciI7aToxNTtzOjU6InRpbWVyIjtPOjg6InN0ZENsYXNzIjozOntzOjU6InN0YXJ0IjtpOjE1MTUyNDc4MzU7czo0OiJsYXN0IjtpOjE1MTUzNTc0Mzg7czozOiJub3ciO2k6MTUxNTQ1MjE1Mjt9czo1OiJ0b2tlbiI7czozMjoia29LbktXaXFOOWNpUmxrdFdYTjNIYVVUYVEzQW9icUIiO31zOjg6InJlZ2lzdHJ5IjtPOjI0OiJKb29tbGFcUmVnaXN0cnlcUmVnaXN0cnkiOjM6e3M6NzoiACoAZGF0YSI7Tzo4OiJzdGRDbGFzcyI6MTp7czoxMzoiY29tX2luc3RhbGxlciI7Tzo4OiJzdGRDbGFzcyI6Mjp7czo3OiJtZXNzYWdlIjtzOjA6IiI7czoxNzoiZXh0ZW5zaW9uX21lc3NhZ2UiO3M6MDoiIjt9fXM6MTQ6IgAqAGluaXRpYWxpemVkIjtiOjA7czo5OiJzZXBhcmF0b3IiO3M6MToiLiI7fXM6NDoidXNlciI7TzoyMDoiSm9vbWxhXENNU1xVc2VyXFVzZXIiOjE6e3M6MjoiaWQiO3M6MzoiNjQxIjt9czoxMToiYXBwbGljYXRpb24iO086ODoic3RkQ2xhc3MiOjE6e3M6NToicXVldWUiO2E6MDp7fX19czoxMzoiX19qb2JzZmFjdG9yeSI7Tzo4OiJzdGRDbGFzcyI6MTp7czo3OiJsaXN0aW5nIjtPOjg6InN0ZENsYXNzIjoxOntzOjE0OiJjaGVja291dC1vcmRlciI7Tjt9fX1zOjE0OiIAKgBpbml0aWFsaXplZCI7YjowO3M6OToic2VwYXJhdG9yIjtzOjE6Ii4iO30=\";', '641', 'admin');
INSERT INTO `u1260_session` VALUES ('i4944rl4rbb6ndkjikqv9ejnh2', '1', '1', '1515511248', 'joomla|s:736:\"TzoyNDoiSm9vbWxhXFJlZ2lzdHJ5XFJlZ2lzdHJ5IjozOntzOjc6IgAqAGRhdGEiO086ODoic3RkQ2xhc3MiOjE6e3M6OToiX19kZWZhdWx0IjtPOjg6InN0ZENsYXNzIjozOntzOjc6InNlc3Npb24iO086ODoic3RkQ2xhc3MiOjM6e3M6NzoiY291bnRlciI7aToxO3M6NToidGltZXIiO086ODoic3RkQ2xhc3MiOjM6e3M6NToic3RhcnQiO2k6MTUxNTUxMTI0NztzOjQ6Imxhc3QiO2k6MTUxNTUxMTI0NztzOjM6Im5vdyI7aToxNTE1NTExMjQ3O31zOjU6InRva2VuIjtzOjMyOiJBS0toRFdBeWI0NzJNNllCU2FGRDI5TlRrZmZxUHBrYSI7fXM6ODoicmVnaXN0cnkiO086MjQ6Ikpvb21sYVxSZWdpc3RyeVxSZWdpc3RyeSI6Mzp7czo3OiIAKgBkYXRhIjtPOjg6InN0ZENsYXNzIjowOnt9czoxNDoiACoAaW5pdGlhbGl6ZWQiO2I6MDtzOjk6InNlcGFyYXRvciI7czoxOiIuIjt9czo0OiJ1c2VyIjtPOjIwOiJKb29tbGFcQ01TXFVzZXJcVXNlciI6MTp7czoyOiJpZCI7aTowO319fXM6MTQ6IgAqAGluaXRpYWxpemVkIjtiOjA7czo5OiJzZXBhcmF0b3IiO3M6MToiLiI7fQ==\";', '0', '');
INSERT INTO `u1260_session` VALUES ('porfs3bl8j2ttnkbol4p68gkt7', '0', '0', '1515514947', 'joomla|s:816:\"TzoyNDoiSm9vbWxhXFJlZ2lzdHJ5XFJlZ2lzdHJ5IjozOntzOjc6IgAqAGRhdGEiO086ODoic3RkQ2xhc3MiOjE6e3M6OToiX19kZWZhdWx0IjtPOjg6InN0ZENsYXNzIjo0OntzOjc6InNlc3Npb24iO086ODoic3RkQ2xhc3MiOjM6e3M6NzoiY291bnRlciI7aTozO3M6NToidGltZXIiO086ODoic3RkQ2xhc3MiOjM6e3M6NToic3RhcnQiO2k6MTUxNTUxMTM1NDtzOjQ6Imxhc3QiO2k6MTUxNTUxMTM1NjtzOjM6Im5vdyI7aToxNTE1NTE0OTQ3O31zOjU6InRva2VuIjtzOjMyOiIwOVMyMEZJSnU3WkI4OFhCcXJzczBDNHhFT2lhQmFLUyI7fXM6ODoicmVnaXN0cnkiO086MjQ6Ikpvb21sYVxSZWdpc3RyeVxSZWdpc3RyeSI6Mzp7czo3OiIAKgBkYXRhIjtPOjg6InN0ZENsYXNzIjowOnt9czoxNDoiACoAaW5pdGlhbGl6ZWQiO2I6MDtzOjk6InNlcGFyYXRvciI7czoxOiIuIjt9czo0OiJ1c2VyIjtPOjIwOiJKb29tbGFcQ01TXFVzZXJcVXNlciI6MTp7czoyOiJpZCI7czozOiI2NDQiO31zOjExOiJhcHBsaWNhdGlvbiI7Tzo4OiJzdGRDbGFzcyI6MTp7czo1OiJxdWV1ZSI7YTowOnt9fX19czoxNDoiACoAaW5pdGlhbGl6ZWQiO2I6MDtzOjk6InNlcGFyYXRvciI7czoxOiIuIjt9\";', '644', 'test1');

-- ----------------------------
-- Table structure for `u1260_tags`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_tags`;
CREATE TABLE `u1260_tags` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` int(10) unsigned NOT NULL DEFAULT '0',
  `lft` int(11) NOT NULL DEFAULT '0',
  `rgt` int(11) NOT NULL DEFAULT '0',
  `level` int(10) unsigned NOT NULL DEFAULT '0',
  `path` varchar(400) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alias` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `published` tinyint(1) NOT NULL DEFAULT '0',
  `checked_out` int(11) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `access` int(10) unsigned NOT NULL DEFAULT '0',
  `params` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `metadesc` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The meta description for the page.',
  `metakey` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'The meta keywords for the page.',
  `metadata` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'JSON encoded metadata properties.',
  `created_user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `created_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `created_by_alias` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `modified_user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `modified_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `images` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `urls` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `hits` int(10) unsigned NOT NULL DEFAULT '0',
  `language` char(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  `version` int(10) unsigned NOT NULL DEFAULT '1',
  `publish_up` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_down` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id`),
  KEY `tag_idx` (`published`,`access`),
  KEY `idx_access` (`access`),
  KEY `idx_checkout` (`checked_out`),
  KEY `idx_left_right` (`lft`,`rgt`),
  KEY `idx_language` (`language`),
  KEY `idx_path` (`path`(100)),
  KEY `idx_alias` (`alias`(100))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_tags
-- ----------------------------
INSERT INTO `u1260_tags` VALUES ('1', '0', '0', '1', '0', '', 'ROOT', 'root', '', '', '1', '0', '0000-00-00 00:00:00', '1', '', '', '', '', '42', '2011-01-01 00:00:01', '', '0', '0000-00-00 00:00:00', '', '', '0', '*', '1', '0000-00-00 00:00:00', '0000-00-00 00:00:00');

-- ----------------------------
-- Table structure for `u1260_template_styles`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_template_styles`;
CREATE TABLE `u1260_template_styles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `template` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `client_id` tinyint(1) unsigned NOT NULL DEFAULT '0',
  `home` char(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `params` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_template` (`template`),
  KEY `idx_home` (`home`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_template_styles
-- ----------------------------
INSERT INTO `u1260_template_styles` VALUES ('4', 'beez3', '0', '0', 'Beez3 - Default', '{\"wrapperSmall\":\"53\",\"wrapperLarge\":\"72\",\"logo\":\"images\\/joomla_black.png\",\"sitetitle\":\"Joomla!\",\"sitedescription\":\"Open Source Content Management\",\"navposition\":\"left\",\"templatecolor\":\"personal\",\"html5\":\"0\"}');
INSERT INTO `u1260_template_styles` VALUES ('5', 'hathor', '1', '0', 'Hathor - Default', '{\"showSiteName\":\"0\",\"colourChoice\":\"\",\"boldText\":\"0\"}');
INSERT INTO `u1260_template_styles` VALUES ('7', 'protostar', '0', '1', 'protostar - Default', '{\"templateColor\":\"\",\"logoFile\":\"\",\"googleFont\":\"1\",\"googleFontName\":\"Open+Sans\",\"fluidContainer\":\"0\"}');
INSERT INTO `u1260_template_styles` VALUES ('8', 'isis', '1', '1', 'isis - Default', '{\"templateColor\":\"\",\"logoFile\":\"\"}');

-- ----------------------------
-- Table structure for `u1260_ucm_base`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_ucm_base`;
CREATE TABLE `u1260_ucm_base` (
  `ucm_id` int(10) unsigned NOT NULL,
  `ucm_item_id` int(10) NOT NULL,
  `ucm_type_id` int(11) NOT NULL,
  `ucm_language_id` int(11) NOT NULL,
  PRIMARY KEY (`ucm_id`),
  KEY `idx_ucm_item_id` (`ucm_item_id`),
  KEY `idx_ucm_type_id` (`ucm_type_id`),
  KEY `idx_ucm_language_id` (`ucm_language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_ucm_base
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_ucm_content`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_ucm_content`;
CREATE TABLE `u1260_ucm_content` (
  `core_content_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `core_type_alias` varchar(400) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'FK to the content types table',
  `core_title` varchar(400) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `core_alias` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `core_body` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `core_state` tinyint(1) NOT NULL DEFAULT '0',
  `core_checked_out_time` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0000-00-00 00:00:00',
  `core_checked_out_user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `core_access` int(10) unsigned NOT NULL DEFAULT '0',
  `core_params` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `core_featured` tinyint(4) unsigned NOT NULL DEFAULT '0',
  `core_metadata` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'JSON encoded metadata properties.',
  `core_created_user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `core_created_by_alias` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `core_created_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `core_modified_user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'Most recent user that modified',
  `core_modified_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `core_language` char(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `core_publish_up` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `core_publish_down` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `core_content_item_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'ID from the individual type table',
  `asset_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'FK to the #__assets table.',
  `core_images` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `core_urls` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `core_hits` int(10) unsigned NOT NULL DEFAULT '0',
  `core_version` int(10) unsigned NOT NULL DEFAULT '1',
  `core_ordering` int(11) NOT NULL DEFAULT '0',
  `core_metakey` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `core_metadesc` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `core_catid` int(10) unsigned NOT NULL DEFAULT '0',
  `core_xreference` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'A reference to enable linkages to external data sets.',
  `core_type_id` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`core_content_id`),
  KEY `tag_idx` (`core_state`,`core_access`),
  KEY `idx_access` (`core_access`),
  KEY `idx_language` (`core_language`),
  KEY `idx_modified_time` (`core_modified_time`),
  KEY `idx_created_time` (`core_created_time`),
  KEY `idx_core_modified_user_id` (`core_modified_user_id`),
  KEY `idx_core_checked_out_user_id` (`core_checked_out_user_id`),
  KEY `idx_core_created_user_id` (`core_created_user_id`),
  KEY `idx_core_type_id` (`core_type_id`),
  KEY `idx_alias` (`core_alias`(100)),
  KEY `idx_title` (`core_title`(100)),
  KEY `idx_content_type` (`core_type_alias`(100))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Contains core content data in name spaced fields';

-- ----------------------------
-- Records of u1260_ucm_content
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_ucm_history`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_ucm_history`;
CREATE TABLE `u1260_ucm_history` (
  `version_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ucm_item_id` int(10) unsigned NOT NULL,
  `ucm_type_id` int(10) unsigned NOT NULL,
  `version_note` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'Optional version name',
  `save_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `editor_user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `character_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'Number of characters in this version.',
  `sha1_hash` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'SHA1 hash of the version_data column.',
  `version_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'json-encoded string of version data',
  `keep_forever` tinyint(4) NOT NULL DEFAULT '0' COMMENT '0=auto delete; 1=keep',
  PRIMARY KEY (`version_id`),
  KEY `idx_ucm_item_id` (`ucm_type_id`,`ucm_item_id`),
  KEY `idx_save_date` (`save_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_ucm_history
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_updates`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_updates`;
CREATE TABLE `u1260_updates` (
  `update_id` int(11) NOT NULL AUTO_INCREMENT,
  `update_site_id` int(11) DEFAULT '0',
  `extension_id` int(11) DEFAULT '0',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `description` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `element` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `folder` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `client_id` tinyint(3) DEFAULT '0',
  `version` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `data` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `detailsurl` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `infourl` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `extra_query` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT '',
  PRIMARY KEY (`update_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Available Updates';

-- ----------------------------
-- Records of u1260_updates
-- ----------------------------
INSERT INTO `u1260_updates` VALUES ('1', '1', '700', 'Joomla', '', 'joomla', 'file', '', '0', '3.8.3', '', 'https://update.joomla.org/core/sts/extension_sts.xml', '', '');

-- ----------------------------
-- Table structure for `u1260_update_sites`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_update_sites`;
CREATE TABLE `u1260_update_sites` (
  `update_site_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `location` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `enabled` int(11) DEFAULT '0',
  `last_check_timestamp` bigint(20) DEFAULT '0',
  `extra_query` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT '',
  PRIMARY KEY (`update_site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Update Sites';

-- ----------------------------
-- Records of u1260_update_sites
-- ----------------------------
INSERT INTO `u1260_update_sites` VALUES ('1', 'Joomla! Core', 'collection', 'https://update.joomla.org/core/list.xml', '1', '1515498964', '');
INSERT INTO `u1260_update_sites` VALUES ('3', 'Accredited Joomla! Translations', 'collection', 'https://update.joomla.org/language/translationlist_3.xml', '1', '0', '');
INSERT INTO `u1260_update_sites` VALUES ('4', 'Joomla! Update Component Update Site', 'extension', 'https://update.joomla.org/core/extensions/com_joomlaupdate.xml', '1', '0', '');
INSERT INTO `u1260_update_sites` VALUES ('5', 'The PHP Factory Extensions Update', 'collection', 'http://thephpfactory.com/versions/update-c.xml', '1', '0', '');
INSERT INTO `u1260_update_sites` VALUES ('6', 'Community Builder Package Update Site', 'collection', 'https://update.joomlapolis.net/versions/pkg-communitybuilder-list.xml', '1', '0', '');

-- ----------------------------
-- Table structure for `u1260_update_sites_extensions`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_update_sites_extensions`;
CREATE TABLE `u1260_update_sites_extensions` (
  `update_site_id` int(11) NOT NULL DEFAULT '0',
  `extension_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`update_site_id`,`extension_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Links extensions to update sites';

-- ----------------------------
-- Records of u1260_update_sites_extensions
-- ----------------------------
INSERT INTO `u1260_update_sites_extensions` VALUES ('1', '700');
INSERT INTO `u1260_update_sites_extensions` VALUES ('3', '802');
INSERT INTO `u1260_update_sites_extensions` VALUES ('4', '28');
INSERT INTO `u1260_update_sites_extensions` VALUES ('5', '10160');
INSERT INTO `u1260_update_sites_extensions` VALUES ('5', '10171');
INSERT INTO `u1260_update_sites_extensions` VALUES ('6', '10204');

-- ----------------------------
-- Table structure for `u1260_usergroups`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_usergroups`;
CREATE TABLE `u1260_usergroups` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `parent_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'Adjacency List Reference Id',
  `lft` int(11) NOT NULL DEFAULT '0' COMMENT 'Nested set lft.',
  `rgt` int(11) NOT NULL DEFAULT '0' COMMENT 'Nested set rgt.',
  `title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_usergroup_parent_title_lookup` (`parent_id`,`title`),
  KEY `idx_usergroup_title_lookup` (`title`),
  KEY `idx_usergroup_adjacency_lookup` (`parent_id`),
  KEY `idx_usergroup_nested_set_lookup` (`lft`,`rgt`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_usergroups
-- ----------------------------
INSERT INTO `u1260_usergroups` VALUES ('1', '0', '1', '22', 'Public');
INSERT INTO `u1260_usergroups` VALUES ('2', '1', '8', '19', 'Registered');
INSERT INTO `u1260_usergroups` VALUES ('3', '2', '9', '14', 'Author');
INSERT INTO `u1260_usergroups` VALUES ('4', '3', '10', '13', 'Editor');
INSERT INTO `u1260_usergroups` VALUES ('5', '4', '11', '12', 'Publisher');
INSERT INTO `u1260_usergroups` VALUES ('6', '1', '4', '7', 'Manager');
INSERT INTO `u1260_usergroups` VALUES ('7', '6', '5', '6', 'Administrator');
INSERT INTO `u1260_usergroups` VALUES ('8', '1', '20', '21', 'Super Users');
INSERT INTO `u1260_usergroups` VALUES ('9', '1', '2', '3', 'Guest');
INSERT INTO `u1260_usergroups` VALUES ('10', '2', '15', '16', 'candidate');
INSERT INTO `u1260_usergroups` VALUES ('11', '2', '17', '18', 'company');

-- ----------------------------
-- Table structure for `u1260_users`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_users`;
CREATE TABLE `u1260_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(400) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `username` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `password` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `block` tinyint(4) NOT NULL DEFAULT '0',
  `sendEmail` tinyint(4) DEFAULT '0',
  `registerDate` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `lastvisitDate` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `activation` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `params` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `lastResetTime` datetime NOT NULL DEFAULT '0000-00-00 00:00:00' COMMENT 'Date of last password reset',
  `resetCount` int(11) NOT NULL DEFAULT '0' COMMENT 'Count of password resets since lastResetTime',
  `otpKey` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'Two factor authentication encrypted keys',
  `otep` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'One time emergency passwords',
  `requireReset` tinyint(4) NOT NULL DEFAULT '0' COMMENT 'Require user to reset password on next login',
  PRIMARY KEY (`id`),
  KEY `idx_block` (`block`),
  KEY `username` (`username`),
  KEY `email` (`email`),
  KEY `idx_name` (`name`(100))
) ENGINE=InnoDB AUTO_INCREMENT=646 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_users
-- ----------------------------
INSERT INTO `u1260_users` VALUES ('641', 'Super User', 'admin', 'cristiand90@gmail.com', '$2y$10$vOgG6s5jUmh86HEFqHwZZu5H6ojR8XCr9P.2lIjy16zxd0G/sEewi', '0', '1', '2016-02-26 09:54:19', '2018-01-09 16:24:21', '0', '{}', '0000-00-00 00:00:00', '0', '', '', '0');
INSERT INTO `u1260_users` VALUES ('642', 'candi', 'candi', 'candi@dsadas.com', '$2y$10$Lpwfp0Lp4VPKqINvYPNdcecHSuD47voO9dV/7T2gJqc77ipPRW8Z6', '0', '0', '2016-02-26 10:07:52', '2017-02-27 09:49:20', '', '{\"admin_style\":\"\",\"admin_language\":\"\",\"language\":\"\",\"editor\":\"\",\"helpsite\":\"\",\"timezone\":\"\"}', '0000-00-00 00:00:00', '0', '', '', '0');
INSERT INTO `u1260_users` VALUES ('643', 'user1', 'user1', 'dasjkd@dsajkd.com', '$2y$10$Qwk2sGPwcUAjeajhCXbCmeyUTRhibE1VWL02qGqjL3bvOnyHd1/wW', '0', '0', '2016-02-29 11:24:34', '2017-10-09 21:09:55', '', '{\"admin_style\":\"\",\"admin_language\":\"\",\"language\":\"\",\"editor\":\"\",\"helpsite\":\"\",\"timezone\":\"\"}', '0000-00-00 00:00:00', '0', '', '', '0');
INSERT INTO `u1260_users` VALUES ('644', 'test1', 'test1', 'a2@nup.ro', '$2y$10$5NZpdmFGUsqEchogffdwMelS3Kj2WNeSZiNfilPosKR1oAZedZn86', '0', '0', '2017-10-24 16:04:37', '2018-01-09 15:22:35', '', '{\"admin_style\":\"\",\"admin_language\":\"\",\"language\":\"\",\"editor\":\"\",\"helpsite\":\"\",\"timezone\":\"\"}', '0000-00-00 00:00:00', '0', '', '', '0');
INSERT INTO `u1260_users` VALUES ('645', 'Test2', 'test2', 'a3@nup.ro', '$2y$10$KhlwDdDnscILYciaDxuL3Omhp50.VFckZuSD.b2C77tWOdSkgaavS', '0', '0', '2017-10-24 16:05:14', '2017-11-18 15:42:19', '', '{\"admin_style\":\"\",\"admin_language\":\"\",\"language\":\"\",\"editor\":\"\",\"helpsite\":\"\",\"timezone\":\"\"}', '0000-00-00 00:00:00', '0', '', '', '0');

-- ----------------------------
-- Table structure for `u1260_user_keys`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_user_keys`;
CREATE TABLE `u1260_user_keys` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `series` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `invalid` tinyint(4) NOT NULL,
  `time` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uastring` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `series` (`series`),
  UNIQUE KEY `series_2` (`series`),
  UNIQUE KEY `series_3` (`series`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_user_keys
-- ----------------------------
INSERT INTO `u1260_user_keys` VALUES ('2', 'test2', '$2y$10$yNI9qmhKGONnwBNdmObTieRo7wqcbqOevuQjo5zUAdHscHqo40DlS', 'JuYJIB0eUNtq3yqpMsm6', '0', '1516203739', 'joomla_remember_me_95e27a81ac7769e85f96b6d7689ee5c0');
INSERT INTO `u1260_user_keys` VALUES ('3', 'test1', '$2y$10$VPRn5VMr0br9Kr/RBuLF/.ggUrUcbEsnwA.r39mENH8y2/5twyo2.', 'B9VyNSflPnqADch3IKpl', '0', '1516203916', 'joomla_remember_me_95e27a81ac7769e85f96b6d7689ee5c0');
INSERT INTO `u1260_user_keys` VALUES ('4', 'test1', '$2y$10$RGrm/WrRR8xMWTIhfCDDFuVXCUXqRWEDIBaqN5My/krnM04vYBee6', 'Rh9VCIaBNwH5blGiQ28B', '0', '1520541343', 'joomla_remember_me_5624b5b6f7e0bbb99f4c509af0c14144');

-- ----------------------------
-- Table structure for `u1260_user_notes`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_user_notes`;
CREATE TABLE `u1260_user_notes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `catid` int(10) unsigned NOT NULL DEFAULT '0',
  `subject` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `body` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` tinyint(3) NOT NULL DEFAULT '0',
  `checked_out` int(10) unsigned NOT NULL DEFAULT '0',
  `checked_out_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `created_user_id` int(10) unsigned NOT NULL DEFAULT '0',
  `created_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_user_id` int(10) unsigned NOT NULL,
  `modified_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `review_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_up` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `publish_down` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_category_id` (`catid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_user_notes
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_user_profiles`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_user_profiles`;
CREATE TABLE `u1260_user_profiles` (
  `user_id` int(11) NOT NULL,
  `profile_key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profile_value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `ordering` int(11) NOT NULL DEFAULT '0',
  UNIQUE KEY `idx_user_id_profile_key` (`user_id`,`profile_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Simple user profile storage table';

-- ----------------------------
-- Records of u1260_user_profiles
-- ----------------------------

-- ----------------------------
-- Table structure for `u1260_user_usergroup_map`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_user_usergroup_map`;
CREATE TABLE `u1260_user_usergroup_map` (
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'Foreign Key to #__users.id',
  `group_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'Foreign Key to #__usergroups.id',
  PRIMARY KEY (`user_id`,`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_user_usergroup_map
-- ----------------------------
INSERT INTO `u1260_user_usergroup_map` VALUES ('641', '2');
INSERT INTO `u1260_user_usergroup_map` VALUES ('641', '8');
INSERT INTO `u1260_user_usergroup_map` VALUES ('641', '11');
INSERT INTO `u1260_user_usergroup_map` VALUES ('642', '10');
INSERT INTO `u1260_user_usergroup_map` VALUES ('643', '2');
INSERT INTO `u1260_user_usergroup_map` VALUES ('644', '2');
INSERT INTO `u1260_user_usergroup_map` VALUES ('644', '10');
INSERT INTO `u1260_user_usergroup_map` VALUES ('645', '2');
INSERT INTO `u1260_user_usergroup_map` VALUES ('645', '11');

-- ----------------------------
-- Table structure for `u1260_utf8_conversion`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_utf8_conversion`;
CREATE TABLE `u1260_utf8_conversion` (
  `converted` tinyint(4) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_utf8_conversion
-- ----------------------------
INSERT INTO `u1260_utf8_conversion` VALUES ('2');

-- ----------------------------
-- Table structure for `u1260_viewlevels`
-- ----------------------------
DROP TABLE IF EXISTS `u1260_viewlevels`;
CREATE TABLE `u1260_viewlevels` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'Primary Key',
  `title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ordering` int(11) NOT NULL DEFAULT '0',
  `rules` varchar(5120) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'JSON encoded access control.',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_assetgroup_title_lookup` (`title`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------
-- Records of u1260_viewlevels
-- ----------------------------
INSERT INTO `u1260_viewlevels` VALUES ('1', 'Public', '0', '[1]');
INSERT INTO `u1260_viewlevels` VALUES ('2', 'Registered', '2', '[6,2,8]');
INSERT INTO `u1260_viewlevels` VALUES ('3', 'Special', '3', '[6,3,8]');
INSERT INTO `u1260_viewlevels` VALUES ('5', 'Guest', '1', '[9]');
INSERT INTO `u1260_viewlevels` VALUES ('6', 'Super Users', '4', '[8]');
