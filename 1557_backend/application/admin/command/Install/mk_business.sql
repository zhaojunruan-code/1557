/*
Navicat MySQL Data Transfer

Source Server         : 1557
Source Server Version : 50728
Source Host           : 175.27.142.208:3306
Source Database       : 1557_mk_xy_com

Target Server Type    : MYSQL
Target Server Version : 50728
File Encoding         : 65001

Date: 2026-04-13 18:21:10
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for mk_admin
-- ----------------------------
DROP TABLE IF EXISTS `mk_admin`;
CREATE TABLE `mk_admin` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `username` varchar(20) DEFAULT '' COMMENT '用户名',
  `nickname` varchar(50) DEFAULT '' COMMENT '昵称',
  `password` varchar(32) DEFAULT '' COMMENT '密码',
  `salt` varchar(30) DEFAULT '' COMMENT '密码盐',
  `avatar` varchar(255) DEFAULT '' COMMENT '头像',
  `email` varchar(100) DEFAULT '' COMMENT '电子邮箱',
  `mobile` varchar(11) DEFAULT '' COMMENT '手机号码',
  `loginfailure` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '失败次数',
  `logintime` bigint(16) DEFAULT NULL COMMENT '登录时间',
  `loginip` varchar(50) DEFAULT NULL COMMENT '登录IP',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `token` varchar(59) DEFAULT '' COMMENT 'Session标识',
  `status` varchar(30) NOT NULL DEFAULT 'normal' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `username` (`username`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='管理员表';

-- ----------------------------
-- Records of mk_admin
-- ----------------------------
INSERT INTO `mk_admin` VALUES ('1', 'admin', 'Admin', '4c25e0ffddb7bb74a412707996dad1c0', 'd4ab84', '/assets/img/avatar.png', 'admin@admin.com', '', '0', '1776071592', '98.126.214.30', '1491635035', '1776071592', 'c40db4a3-10f7-4132-9036-eaf4d23a9a1a', 'normal');

-- ----------------------------
-- Table structure for mk_admin_log
-- ----------------------------
DROP TABLE IF EXISTS `mk_admin_log`;
CREATE TABLE `mk_admin_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `admin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '管理员ID',
  `username` varchar(30) DEFAULT '' COMMENT '管理员名字',
  `url` varchar(1500) DEFAULT '' COMMENT '操作页面',
  `title` varchar(100) DEFAULT '' COMMENT '日志标题',
  `content` longtext NOT NULL COMMENT '内容',
  `ip` varchar(50) DEFAULT '' COMMENT 'IP',
  `useragent` varchar(255) DEFAULT '' COMMENT 'User-Agent',
  `createtime` bigint(16) DEFAULT NULL COMMENT '操作时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `name` (`username`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='管理员日志表';

-- ----------------------------
-- Records of mk_admin_log
-- ----------------------------
INSERT INTO `mk_admin_log` VALUES ('1', '1', 'admin', '/EGDAcUduKo.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"ruby\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767868936');
INSERT INTO `mk_admin_log` VALUES ('2', '0', 'Unknown', '/EGDAcUduKo.php/index/logout', '', '{\"__token__\":\"***\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767868942');
INSERT INTO `mk_admin_log` VALUES ('3', '1', 'admin', '/EGDAcUduKo.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"ye6n\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767868963');
INSERT INTO `mk_admin_log` VALUES ('4', '1', 'admin', '/EGDAcUduKo.php/addon/install', '插件管理', '{\"name\":\"alioss\",\"force\":\"0\",\"uid\":\"7722\",\"token\":\"***\",\"version\":\"1.2.6\",\"faversion\":\"1.6.1.20250430\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869060');
INSERT INTO `mk_admin_log` VALUES ('5', '1', 'admin', '/EGDAcUduKo.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"alioss\",\"action\":\"enable\",\"force\":\"0\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869060');
INSERT INTO `mk_admin_log` VALUES ('6', '1', 'admin', '/EGDAcUduKo.php/addon/install', '插件管理', '{\"name\":\"bootstrapcontextmenu\",\"force\":\"0\",\"uid\":\"7722\",\"token\":\"***\",\"version\":\"1.0.1\",\"faversion\":\"1.6.1.20250430\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869081');
INSERT INTO `mk_admin_log` VALUES ('7', '1', 'admin', '/EGDAcUduKo.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"bootstrapcontextmenu\",\"action\":\"enable\",\"force\":\"0\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869081');
INSERT INTO `mk_admin_log` VALUES ('8', '1', 'admin', '/EGDAcUduKo.php/addon/install', '插件管理', '{\"name\":\"command\",\"force\":\"0\",\"uid\":\"7722\",\"token\":\"***\",\"version\":\"1.1.3\",\"faversion\":\"1.6.1.20250430\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869088');
INSERT INTO `mk_admin_log` VALUES ('9', '1', 'admin', '/EGDAcUduKo.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"command\",\"action\":\"enable\",\"force\":\"0\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869088');
INSERT INTO `mk_admin_log` VALUES ('10', '1', 'admin', '/EGDAcUduKo.php/addon/install', '插件管理', '{\"name\":\"epay\",\"force\":\"0\",\"uid\":\"7722\",\"token\":\"***\",\"version\":\"1.3.15\",\"faversion\":\"1.6.1.20250430\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869096');
INSERT INTO `mk_admin_log` VALUES ('11', '1', 'admin', '/EGDAcUduKo.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"epay\",\"action\":\"enable\",\"force\":\"0\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869096');
INSERT INTO `mk_admin_log` VALUES ('12', '1', 'admin', '/EGDAcUduKo.php/addon/install', '插件管理', '{\"name\":\"qcloudsms\",\"force\":\"0\",\"uid\":\"7722\",\"token\":\"***\",\"version\":\"1.0.4\",\"faversion\":\"1.6.1.20250430\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869104');
INSERT INTO `mk_admin_log` VALUES ('13', '1', 'admin', '/EGDAcUduKo.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"qcloudsms\",\"action\":\"enable\",\"force\":\"0\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869104');
INSERT INTO `mk_admin_log` VALUES ('14', '1', 'admin', '/EGDAcUduKo.php/addon/install', '插件管理', '{\"name\":\"summernote\",\"force\":\"0\",\"uid\":\"7722\",\"token\":\"***\",\"version\":\"1.2.2\",\"faversion\":\"1.6.1.20250430\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869111');
INSERT INTO `mk_admin_log` VALUES ('15', '1', 'admin', '/EGDAcUduKo.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"summernote\",\"action\":\"enable\",\"force\":\"0\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869111');
INSERT INTO `mk_admin_log` VALUES ('16', '1', 'admin', '/EGDAcUduKo.php/addon/install', '插件管理', '{\"name\":\"third\",\"force\":\"0\",\"uid\":\"7722\",\"token\":\"***\",\"version\":\"1.4.7\",\"faversion\":\"1.6.1.20250430\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869118');
INSERT INTO `mk_admin_log` VALUES ('17', '1', 'admin', '/EGDAcUduKo.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"third\",\"action\":\"enable\",\"force\":\"0\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869119');
INSERT INTO `mk_admin_log` VALUES ('18', '1', 'admin', '/EGDAcUduKo.php/addon/config?name=alioss&dialog=1', '插件管理 / 配置', '{\"name\":\"alioss\",\"dialog\":\"1\",\"row\":{\"accessKeyId\":\"1\",\"accessKeySecret\":\"1\",\"bucket\":\"yourbucket\",\"endpoint\":\"oss-cn-shenzhen.aliyuncs.com\",\"cdnurl\":\"https:\\/\\/yourbucket.oss-cn-shenzhen.aliyuncs.com\",\"uploadmode\":\"client\",\"serverbackup\":\"0\",\"savekey\":\"\\/\\/uploads\\/{year}{mon}{day}\\/{filemd5}{.suffix}\",\"expire\":\"600\",\"maxsize\":\"100M\",\"mimetype\":\"jpg,png,bmp,jpeg,gif,zip,rar,xls,xlsx\",\"multiple\":\"1\",\"thumbstyle\":\"\",\"chunking\":\"0\",\"chunksize\":\"4194304\",\"syncdelete\":\"1\",\"apiupload\":\"0\",\"noneedlogin\":[\"\"]}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869162');
INSERT INTO `mk_admin_log` VALUES ('19', '1', 'admin', '/EGDAcUduKo.php/addon/config?name=third&dialog=1', '插件管理 / 配置', '{\"name\":\"third\",\"dialog\":\"1\",\"row\":{\"qq\":\"{&quot;app_id&quot;:&quot;100000000&quot;,&quot;app_secret&quot;:&quot;123456&quot;,&quot;scope&quot;:&quot;get_user_info&quot;}\",\"wechat\":\"{&quot;app_id&quot;:&quot;100000000&quot;,&quot;app_secret&quot;:&quot;123456&quot;,&quot;scope&quot;:&quot;snsapi_userinfo&quot;}\",\"wechatweb\":\"{&quot;app_id&quot;:&quot;100000000&quot;,&quot;app_secret&quot;:&quot;123456&quot;,&quot;scope&quot;:&quot;snsapi_login&quot;,&quot;min_id&quot;:&quot;&quot;,&quot;min_key&quot;:&quot;&quot;}\",\"weibo\":\"{&quot;app_id&quot;:&quot;100000000&quot;,&quot;app_secret&quot;:&quot;123456&quot;,&quot;scope&quot;:&quot;get_user_info&quot;}\",\"bindaccount\":\"1\",\"status\":[\"qq\",\"wechat\",\"weibo\"],\"rewrite\":\"{&quot;index\\\\\\/index&quot;:&quot;\\\\\\/third$&quot;,&quot;index\\\\\\/connect&quot;:&quot;\\\\\\/third\\\\\\/connect\\\\\\/[:platform]&quot;,&quot;index\\\\\\/callback&quot;:&quot;\\\\\\/third\\\\\\/callback\\\\\\/[:platform]&quot;,&quot;index\\\\\\/bind&quot;:&quot;\\\\\\/third\\\\\\/bind\\\\\\/[:platform]&quot;,&quot;index\\\\\\/unbind&quot;:&quot;\\\\\\/third\\\\\\/unbind\\\\\\/[:platform]&quot;}\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869208');
INSERT INTO `mk_admin_log` VALUES ('20', '0', 'Unknown', '/EGDAcUduKo.php/index/logout', '', '{\"__token__\":\"***\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767869310');
INSERT INTO `mk_admin_log` VALUES ('21', '1', 'admin', '/EGDAcUduKo.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"zdn5\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870085');
INSERT INTO `mk_admin_log` VALUES ('22', '1', 'admin', '/EGDAcUduKo.php/command/get_field_list', '在线命令管理', '{\"table\":\"mk_admin\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870089');
INSERT INTO `mk_admin_log` VALUES ('23', '1', 'admin', '/EGDAcUduKo.php/command/get_field_list', '在线命令管理', '{\"table\":\"mk_test\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870093');
INSERT INTO `mk_admin_log` VALUES ('24', '1', 'admin', '/EGDAcUduKo.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"mk_test\",\"controller\":\"\",\"model\":\"\",\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870102');
INSERT INTO `mk_admin_log` VALUES ('25', '1', 'admin', '/EGDAcUduKo.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"mk_test\",\"controller\":\"\",\"model\":\"\",\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870114');
INSERT INTO `mk_admin_log` VALUES ('26', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870117');
INSERT INTO `mk_admin_log` VALUES ('27', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"test\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"test\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870119');
INSERT INTO `mk_admin_log` VALUES ('28', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870120');
INSERT INTO `mk_admin_log` VALUES ('29', '1', 'admin', '/EGDAcUduKo.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"menu\",\"allcontroller\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"controllerfile_text\":\"\",\"controllerfile\":\"Test.php\",\"action\":\"execute\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870122');
INSERT INTO `mk_admin_log` VALUES ('30', '1', 'admin', '/EGDAcUduKo.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"1\",\"table\":\"mk_test\",\"controller\":\"\",\"model\":\"\",\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870136');
INSERT INTO `mk_admin_log` VALUES ('31', '0', 'Unknown', '/EGDAcUduKo.php/index/logout', '', '{\"__token__\":\"***\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870609');
INSERT INTO `mk_admin_log` VALUES ('32', '1', 'admin', '/EGDAcUduKo.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767870614');
INSERT INTO `mk_admin_log` VALUES ('33', '1', 'admin', '/EGDAcUduKo.php/command/get_field_list', '在线命令管理', '{\"table\":\"mk_admin\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871057');
INSERT INTO `mk_admin_log` VALUES ('34', '1', 'admin', '/EGDAcUduKo.php/command/get_field_list', '在线命令管理', '{\"table\":\"mk_frontpackage\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871064');
INSERT INTO `mk_admin_log` VALUES ('35', '1', 'admin', '/EGDAcUduKo.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"mk_frontpackage\",\"controller\":\"\",\"model\":\"\",\"fields\":[\"id\",\"name\",\"file\",\"createtime\"],\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871072');
INSERT INTO `mk_admin_log` VALUES ('36', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871075');
INSERT INTO `mk_admin_log` VALUES ('37', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"fo\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"fo\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871076');
INSERT INTO `mk_admin_log` VALUES ('38', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"fon\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"fon\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871077');
INSERT INTO `mk_admin_log` VALUES ('39', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"Fon\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"Fon\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871080');
INSERT INTO `mk_admin_log` VALUES ('40', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"Fo\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"Fo\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871082');
INSERT INTO `mk_admin_log` VALUES ('41', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"F\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"F\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871083');
INSERT INTO `mk_admin_log` VALUES ('42', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"F\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"F\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871089');
INSERT INTO `mk_admin_log` VALUES ('43', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"Fr\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"Fr\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871090');
INSERT INTO `mk_admin_log` VALUES ('44', '1', 'admin', '/EGDAcUduKo.php/command/get_controller_list', '在线命令管理', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871091');
INSERT INTO `mk_admin_log` VALUES ('45', '1', 'admin', '/EGDAcUduKo.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"menu\",\"allcontroller\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"controllerfile_text\":\"\",\"controllerfile\":\"Frontpackage.php\",\"action\":\"execute\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871094');
INSERT INTO `mk_admin_log` VALUES ('46', '1', 'admin', '/EGDAcUduKo.php/ajax/upload', '', '{\"aliosstoken\":\"***\",\"category\":\"\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871444');
INSERT INTO `mk_admin_log` VALUES ('47', '1', 'admin', '/EGDAcUduKo.php/frontpackage/add?dialog=1', '前端包更新管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"name\":\"测试\",\"file\":\"\\/uploads\\/20260108\\/718d5c09f8cd5925a7a9daf2ff4f8bbb.zip\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767871447');
INSERT INTO `mk_admin_log` VALUES ('48', '1', 'admin', '/EGDAcUduKo.php/general/attachment/del', '常规管理 / 附件管理 / 删除', '{\"action\":\"del\",\"ids\":\"2\",\"params\":\"\"}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767873682');
INSERT INTO `mk_admin_log` VALUES ('49', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"test\",\"nickname\":\"测试\",\"password\":\"***\",\"email\":\"super@super.com\",\"mobile\":\"13888888888\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874043');
INSERT INTO `mk_admin_log` VALUES ('50', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"test\",\"nickname\":\"测试\",\"password\":\"***\",\"email\":\"super@super.com\",\"mobile\":\"13888888888\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874045');
INSERT INTO `mk_admin_log` VALUES ('51', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"test\",\"nickname\":\"测试\",\"password\":\"***\",\"email\":\"super@super.com\",\"mobile\":\"13888888888\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874066');
INSERT INTO `mk_admin_log` VALUES ('52', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"test\",\"nickname\":\"测试\",\"password\":\"***\",\"email\":\"super@super.com\",\"mobile\":\"13888888888\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874122');
INSERT INTO `mk_admin_log` VALUES ('53', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"test\",\"nickname\":\"测试\",\"password\":\"***\",\"email\":\"super@super.com\",\"mobile\":\"13888888888\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874127');
INSERT INTO `mk_admin_log` VALUES ('54', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"test\",\"nickname\":\"测试\",\"password\":\"***\",\"email\":\"super@super.com\",\"mobile\":\"13888888888\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874186');
INSERT INTO `mk_admin_log` VALUES ('55', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"test1\",\"nickname\":\"ce\",\"password\":\"***\",\"email\":\"super@super.com\",\"mobile\":\"13888888888\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874255');
INSERT INTO `mk_admin_log` VALUES ('56', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"test1\",\"nickname\":\"ce\",\"password\":\"***\",\"email\":\"super@super.com\",\"mobile\":\"13888888888\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874302');
INSERT INTO `mk_admin_log` VALUES ('57', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"test1\",\"nickname\":\"ce\",\"password\":\"***\",\"email\":\"super@super1.com\",\"mobile\":\"13888888881\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874462');
INSERT INTO `mk_admin_log` VALUES ('58', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"22\",\"nickname\":\"22\",\"password\":\"***\",\"email\":\"2831442075@qq.com\",\"mobile\":\"19105060708\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874495');
INSERT INTO `mk_admin_log` VALUES ('59', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"nn\",\"nickname\":\"22\",\"password\":\"***\",\"email\":\"2831442075@qq.com\",\"mobile\":\"19105060708\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874500');
INSERT INTO `mk_admin_log` VALUES ('60', '1', 'admin', '/EGDAcUduKo.php/user/user/add?dialog=1', '会员管理 / 会员管理 / 添加', '{\"dialog\":\"1\",\"row\":{\"username\":\"nnw\",\"nickname\":\"22\",\"password\":\"***\",\"email\":\"2831442075@qq.com\",\"mobile\":\"19105060708\",\"avatar\":\"\\/assets\\/img\\/qrcode.png\",\"gender\":\"0\",\"status\":\"normal\"}}', '120.36.175.182', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '1767874504');
INSERT INTO `mk_admin_log` VALUES ('61', '1', 'admin', '/EGDAcUduKo.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"keeplogin\":\"1\"}', '98.126.214.30', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '1776071592');

-- ----------------------------
-- Table structure for mk_area
-- ----------------------------
DROP TABLE IF EXISTS `mk_area`;
CREATE TABLE `mk_area` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `pid` int(10) DEFAULT NULL COMMENT '父id',
  `shortname` varchar(100) DEFAULT NULL COMMENT '简称',
  `name` varchar(100) DEFAULT NULL COMMENT '名称',
  `mergename` varchar(255) DEFAULT NULL COMMENT '全称',
  `level` tinyint(4) DEFAULT NULL COMMENT '层级:1=省,2=市,3=区/县',
  `pinyin` varchar(100) DEFAULT NULL COMMENT '拼音',
  `code` varchar(100) DEFAULT NULL COMMENT '长途区号',
  `zip` varchar(100) DEFAULT NULL COMMENT '邮编',
  `first` varchar(50) DEFAULT NULL COMMENT '首字母',
  `lng` varchar(100) DEFAULT NULL COMMENT '经度',
  `lat` varchar(100) DEFAULT NULL COMMENT '纬度',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `pid` (`pid`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='地区表';

-- ----------------------------
-- Records of mk_area
-- ----------------------------

-- ----------------------------
-- Table structure for mk_attachment
-- ----------------------------
DROP TABLE IF EXISTS `mk_attachment`;
CREATE TABLE `mk_attachment` (
  `id` int(20) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `category` varchar(50) DEFAULT '' COMMENT '类别',
  `admin_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '管理员ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '会员ID',
  `url` varchar(255) DEFAULT '' COMMENT '物理路径',
  `imagewidth` int(10) unsigned DEFAULT '0' COMMENT '宽度',
  `imageheight` int(10) unsigned DEFAULT '0' COMMENT '高度',
  `imagetype` varchar(30) DEFAULT '' COMMENT '图片类型',
  `imageframes` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '图片帧数',
  `filename` varchar(100) DEFAULT '' COMMENT '文件名称',
  `filesize` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '文件大小',
  `mimetype` varchar(100) DEFAULT '' COMMENT 'mime类型',
  `extparam` varchar(255) DEFAULT '' COMMENT '透传数据',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建日期',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `uploadtime` bigint(16) DEFAULT NULL COMMENT '上传时间',
  `storage` varchar(100) NOT NULL DEFAULT 'local' COMMENT '存储位置',
  `sha1` varchar(40) DEFAULT '' COMMENT '文件 sha1编码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='附件表';

-- ----------------------------
-- Records of mk_attachment
-- ----------------------------
INSERT INTO `mk_attachment` VALUES ('1', '', '1', '0', '/assets/img/qrcode.png', '150', '150', 'png', '0', 'qrcode.png', '21859', 'image/png', '', '1491635035', '1491635035', '1491635035', 'local', '17163603d0263e4838b9387ff2cd4877e8b018f6');

-- ----------------------------
-- Table structure for mk_auth_group
-- ----------------------------
DROP TABLE IF EXISTS `mk_auth_group`;
CREATE TABLE `mk_auth_group` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `pid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '父组别',
  `name` varchar(100) DEFAULT '' COMMENT '组名',
  `rules` text NOT NULL COMMENT '规则ID',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `status` varchar(30) DEFAULT '' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='分组表';

-- ----------------------------
-- Records of mk_auth_group
-- ----------------------------
INSERT INTO `mk_auth_group` VALUES ('1', '0', 'Admin group', '*', '1491635035', '1491635035', 'normal');
INSERT INTO `mk_auth_group` VALUES ('2', '1', 'Second group', '13,14,16,15,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,40,41,42,43,44,45,46,47,48,49,50,55,56,57,58,59,60,61,62,63,64,65,1,9,10,11,7,6,8,2,4,5', '1491635035', '1491635035', 'normal');
INSERT INTO `mk_auth_group` VALUES ('3', '2', 'Third group', '1,4,9,10,11,13,14,15,16,17,40,41,42,43,44,45,46,47,48,49,50,55,56,57,58,59,60,61,62,63,64,65,5', '1491635035', '1491635035', 'normal');
INSERT INTO `mk_auth_group` VALUES ('4', '1', 'Second group 2', '1,4,13,14,15,16,17,55,56,57,58,59,60,61,62,63,64,65', '1491635035', '1491635035', 'normal');
INSERT INTO `mk_auth_group` VALUES ('5', '2', 'Third group 2', '1,2,6,7,8,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34', '1491635035', '1491635035', 'normal');

-- ----------------------------
-- Table structure for mk_auth_group_access
-- ----------------------------
DROP TABLE IF EXISTS `mk_auth_group_access`;
CREATE TABLE `mk_auth_group_access` (
  `uid` int(10) unsigned NOT NULL COMMENT '会员ID',
  `group_id` int(10) unsigned NOT NULL COMMENT '级别ID',
  UNIQUE KEY `uid_group_id` (`uid`,`group_id`) USING BTREE,
  KEY `uid` (`uid`) USING BTREE,
  KEY `group_id` (`group_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='权限分组表';

-- ----------------------------
-- Records of mk_auth_group_access
-- ----------------------------
INSERT INTO `mk_auth_group_access` VALUES ('1', '1');

-- ----------------------------
-- Table structure for mk_auth_rule
-- ----------------------------
DROP TABLE IF EXISTS `mk_auth_rule`;
CREATE TABLE `mk_auth_rule` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` enum('menu','file') NOT NULL DEFAULT 'file' COMMENT 'menu为菜单,file为权限节点',
  `pid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '父ID',
  `name` varchar(100) DEFAULT '' COMMENT '规则名称',
  `title` varchar(50) DEFAULT '' COMMENT '规则名称',
  `icon` varchar(50) DEFAULT '' COMMENT '图标',
  `url` varchar(255) DEFAULT '' COMMENT '规则URL',
  `condition` varchar(255) DEFAULT '' COMMENT '条件',
  `remark` varchar(255) DEFAULT '' COMMENT '备注',
  `ismenu` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '是否为菜单',
  `menutype` enum('addtabs','blank','dialog','ajax') DEFAULT NULL COMMENT '菜单类型',
  `extend` varchar(255) DEFAULT '' COMMENT '扩展属性',
  `py` varchar(30) DEFAULT '' COMMENT '拼音首字母',
  `pinyin` varchar(100) DEFAULT '' COMMENT '拼音',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `weigh` int(10) NOT NULL DEFAULT '0' COMMENT '权重',
  `status` varchar(30) DEFAULT '' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE,
  KEY `pid` (`pid`) USING BTREE,
  KEY `weigh` (`weigh`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='节点表';

-- ----------------------------
-- Records of mk_auth_rule
-- ----------------------------
INSERT INTO `mk_auth_rule` VALUES ('1', 'file', '0', 'dashboard', 'Dashboard', 'fa fa-dashboard', '', '', 'Dashboard tips', '1', null, '', 'kzt', 'kongzhitai', '1491635035', '1491635035', '143', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('2', 'file', '0', 'general', 'General', 'fa fa-cogs', '', '', '', '1', null, '', 'cggl', 'changguiguanli', '1491635035', '1491635035', '137', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('3', 'file', '0', 'category', 'Category', 'fa fa-leaf', '', '', 'Category tips', '0', null, '', 'flgl', 'fenleiguanli', '1491635035', '1491635035', '119', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('4', 'file', '0', 'addon', 'Addon', 'fa fa-rocket', '', '', 'Addon tips', '1', null, '', 'cjgl', 'chajianguanli', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('5', 'file', '0', 'auth', 'Auth', 'fa fa-group', '', '', '', '1', null, '', 'qxgl', 'quanxianguanli', '1491635035', '1491635035', '99', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('6', 'file', '2', 'general/config', 'Config', 'fa fa-cog', '', '', 'Config tips', '1', null, '', 'xtpz', 'xitongpeizhi', '1491635035', '1491635035', '60', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('7', 'file', '2', 'general/attachment', 'Attachment', 'fa fa-file-image-o', '', '', 'Attachment tips', '1', null, '', 'fjgl', 'fujianguanli', '1491635035', '1491635035', '53', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('8', 'file', '2', 'general/profile', 'Profile', 'fa fa-user', '', '', '', '1', null, '', 'grzl', 'gerenziliao', '1491635035', '1491635035', '34', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('9', 'file', '5', 'auth/admin', 'Admin', 'fa fa-user', '', '', 'Admin tips', '1', null, '', 'glygl', 'guanliyuanguanli', '1491635035', '1491635035', '118', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('10', 'file', '5', 'auth/adminlog', 'Admin log', 'fa fa-list-alt', '', '', 'Admin log tips', '1', null, '', 'glyrz', 'guanliyuanrizhi', '1491635035', '1491635035', '113', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('11', 'file', '5', 'auth/group', 'Group', 'fa fa-group', '', '', 'Group tips', '1', null, '', 'jsz', 'juesezu', '1491635035', '1491635035', '109', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('12', 'file', '5', 'auth/rule', 'Rule', 'fa fa-bars', '', '', 'Rule tips', '1', null, '', 'cdgz', 'caidanguize', '1491635035', '1491635035', '104', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('13', 'file', '1', 'dashboard/index', 'View', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '136', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('14', 'file', '1', 'dashboard/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '135', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('15', 'file', '1', 'dashboard/del', 'Delete', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '133', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('16', 'file', '1', 'dashboard/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '134', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('17', 'file', '1', 'dashboard/multi', 'Multi', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '132', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('18', 'file', '6', 'general/config/index', 'View', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '52', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('19', 'file', '6', 'general/config/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '51', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('20', 'file', '6', 'general/config/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '50', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('21', 'file', '6', 'general/config/del', 'Delete', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '49', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('22', 'file', '6', 'general/config/multi', 'Multi', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '48', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('23', 'file', '7', 'general/attachment/index', 'View', 'fa fa-circle-o', '', '', 'Attachment tips', '0', null, '', '', '', '1491635035', '1491635035', '59', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('24', 'file', '7', 'general/attachment/select', 'Select attachment', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '58', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('25', 'file', '7', 'general/attachment/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '57', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('26', 'file', '7', 'general/attachment/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '56', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('27', 'file', '7', 'general/attachment/del', 'Delete', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '55', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('28', 'file', '7', 'general/attachment/multi', 'Multi', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '54', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('29', 'file', '8', 'general/profile/index', 'View', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '33', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('30', 'file', '8', 'general/profile/update', 'Update profile', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '32', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('31', 'file', '8', 'general/profile/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '31', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('32', 'file', '8', 'general/profile/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '30', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('33', 'file', '8', 'general/profile/del', 'Delete', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '29', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('34', 'file', '8', 'general/profile/multi', 'Multi', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '28', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('35', 'file', '3', 'category/index', 'View', 'fa fa-circle-o', '', '', 'Category tips', '0', null, '', '', '', '1491635035', '1491635035', '142', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('36', 'file', '3', 'category/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '141', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('37', 'file', '3', 'category/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '140', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('38', 'file', '3', 'category/del', 'Delete', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '139', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('39', 'file', '3', 'category/multi', 'Multi', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '138', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('40', 'file', '9', 'auth/admin/index', 'View', 'fa fa-circle-o', '', '', 'Admin tips', '0', null, '', '', '', '1491635035', '1491635035', '117', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('41', 'file', '9', 'auth/admin/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '116', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('42', 'file', '9', 'auth/admin/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '115', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('43', 'file', '9', 'auth/admin/del', 'Delete', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '114', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('44', 'file', '10', 'auth/adminlog/index', 'View', 'fa fa-circle-o', '', '', 'Admin log tips', '0', null, '', '', '', '1491635035', '1491635035', '112', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('45', 'file', '10', 'auth/adminlog/detail', 'Detail', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '111', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('46', 'file', '10', 'auth/adminlog/del', 'Delete', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '110', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('47', 'file', '11', 'auth/group/index', 'View', 'fa fa-circle-o', '', '', 'Group tips', '0', null, '', '', '', '1491635035', '1491635035', '108', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('48', 'file', '11', 'auth/group/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '107', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('49', 'file', '11', 'auth/group/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '106', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('50', 'file', '11', 'auth/group/del', 'Delete', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '105', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('51', 'file', '12', 'auth/rule/index', 'View', 'fa fa-circle-o', '', '', 'Rule tips', '0', null, '', '', '', '1491635035', '1491635035', '103', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('52', 'file', '12', 'auth/rule/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '102', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('53', 'file', '12', 'auth/rule/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '101', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('54', 'file', '12', 'auth/rule/del', 'Delete', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '100', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('55', 'file', '4', 'addon/index', 'View', 'fa fa-circle-o', '', '', 'Addon tips', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('56', 'file', '4', 'addon/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('57', 'file', '4', 'addon/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('58', 'file', '4', 'addon/del', 'Delete', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('59', 'file', '4', 'addon/downloaded', 'Local addon', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('60', 'file', '4', 'addon/state', 'Update state', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('63', 'file', '4', 'addon/config', 'Setting', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('64', 'file', '4', 'addon/refresh', 'Refresh', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('65', 'file', '4', 'addon/multi', 'Multi', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('66', 'file', '0', 'user', 'User', 'fa fa-user-circle', '', '', '', '1', null, '', 'hygl', 'huiyuanguanli', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('67', 'file', '66', 'user/user', 'User', 'fa fa-user', '', '', '', '1', null, '', 'hygl', 'huiyuanguanli', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('68', 'file', '67', 'user/user/index', 'View', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('69', 'file', '67', 'user/user/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('70', 'file', '67', 'user/user/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('71', 'file', '67', 'user/user/del', 'Del', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('72', 'file', '67', 'user/user/multi', 'Multi', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('73', 'file', '66', 'user/group', 'User group', 'fa fa-users', '', '', '', '1', null, '', 'hyfz', 'huiyuanfenzu', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('74', 'file', '73', 'user/group/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('75', 'file', '73', 'user/group/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('76', 'file', '73', 'user/group/index', 'View', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('77', 'file', '73', 'user/group/del', 'Del', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('78', 'file', '73', 'user/group/multi', 'Multi', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('79', 'file', '66', 'user/rule', 'User rule', 'fa fa-circle-o', '', '', '', '1', null, '', 'hygz', 'huiyuanguize', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('80', 'file', '79', 'user/rule/index', 'View', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('81', 'file', '79', 'user/rule/del', 'Del', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('82', 'file', '79', 'user/rule/add', 'Add', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('83', 'file', '79', 'user/rule/edit', 'Edit', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('84', 'file', '79', 'user/rule/multi', 'Multi', 'fa fa-circle-o', '', '', '', '0', null, '', '', '', '1491635035', '1491635035', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('85', 'file', '0', 'command', '在线命令管理', 'fa fa-terminal', '', '', '', '1', null, '', 'zxmlgl', 'zaixianminglingguanli', '1767869088', '1767869088', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('86', 'file', '85', 'command/index', '查看', 'fa fa-circle-o', '', '', '', '0', null, '', 'zk', 'zhakan', '1767869088', '1767869088', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('87', 'file', '85', 'command/add', '添加', 'fa fa-circle-o', '', '', '', '0', null, '', 'tj', 'tianjia', '1767869088', '1767869088', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('88', 'file', '85', 'command/detail', '详情', 'fa fa-circle-o', '', '', '', '0', null, '', 'xq', 'xiangqing', '1767869088', '1767869088', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('89', 'file', '85', 'command/command', '生成并执行命令', 'fa fa-circle-o', '', '', '', '0', null, '', 'scbzxml', 'shengchengbingzhixingmingling', '1767869088', '1767869088', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('90', 'file', '85', 'command/execute', '再次执行命令', 'fa fa-circle-o', '', '', '', '0', null, '', 'zczxml', 'zaicizhixingmingling', '1767869088', '1767869088', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('91', 'file', '85', 'command/del', '删除', 'fa fa-circle-o', '', '', '', '0', null, '', 'sc', 'shanchu', '1767869088', '1767869088', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('92', 'file', '85', 'command/multi', '批量更新', 'fa fa-circle-o', '', '', '', '0', null, '', 'plgx', 'pilianggengxin', '1767869088', '1767869088', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('93', 'file', '0', 'third', '第三方登录管理', 'fa fa-users', '', '', '', '1', null, '', 'dsfdlgl', 'disanfangdengluguanli', '1767869118', '1767869118', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('94', 'file', '93', 'third/index', '查看', 'fa fa-circle-o', '', '', '', '0', null, '', 'zk', 'zhakan', '1767869118', '1767869118', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('95', 'file', '93', 'third/del', '删除', 'fa fa-circle-o', '', '', '', '0', null, '', 'sc', 'shanchu', '1767869118', '1767869118', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('96', 'file', '0', 'test', '测试管理', 'fa fa-circle-o', '', '', '', '1', null, '', 'csgl', 'ceshiguanli', '1767870121', '1767870121', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('97', 'file', '96', 'test/index', '查看', 'fa fa-circle-o', '', '', '', '0', null, '', 'zk', 'zhakan', '1767870121', '1767870121', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('98', 'file', '96', 'test/recyclebin', '回收站', 'fa fa-circle-o', '', '', '', '0', null, '', 'hsz', 'huishouzhan', '1767870121', '1767870121', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('99', 'file', '96', 'test/add', '添加', 'fa fa-circle-o', '', '', '', '0', null, '', 'tj', 'tianjia', '1767870122', '1767870122', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('100', 'file', '96', 'test/edit', '编辑', 'fa fa-circle-o', '', '', '', '0', null, '', 'bj', 'bianji', '1767870122', '1767870122', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('101', 'file', '96', 'test/del', '删除', 'fa fa-circle-o', '', '', '', '0', null, '', 'sc', 'shanchu', '1767870122', '1767870122', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('102', 'file', '96', 'test/destroy', '真实删除', 'fa fa-circle-o', '', '', '', '0', null, '', 'zssc', 'zhenshishanchu', '1767870122', '1767870122', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('103', 'file', '96', 'test/restore', '还原', 'fa fa-circle-o', '', '', '', '0', null, '', 'hy', 'huanyuan', '1767870122', '1767870122', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('104', 'file', '96', 'test/multi', '批量更新', 'fa fa-circle-o', '', '', '', '0', null, '', 'plgx', 'pilianggengxin', '1767870122', '1767870122', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('105', 'file', '0', 'frontpackage', '前端包更新管理', 'fa fa-circle-o', '', '', '', '1', null, '', 'qdbgxgl', 'qianduanbaogengxinguanli', '1767871094', '1767871094', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('106', 'file', '105', 'frontpackage/index', '查看', 'fa fa-circle-o', '', '', '', '0', null, '', 'zk', 'zhakan', '1767871094', '1767871094', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('107', 'file', '105', 'frontpackage/add', '添加', 'fa fa-circle-o', '', '', '', '0', null, '', 'tj', 'tianjia', '1767871094', '1767871094', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('108', 'file', '105', 'frontpackage/edit', '编辑', 'fa fa-circle-o', '', '', '', '0', null, '', 'bj', 'bianji', '1767871094', '1767871094', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('109', 'file', '105', 'frontpackage/del', '删除', 'fa fa-circle-o', '', '', '', '0', null, '', 'sc', 'shanchu', '1767871094', '1767871094', '0', 'normal');
INSERT INTO `mk_auth_rule` VALUES ('110', 'file', '105', 'frontpackage/multi', '批量更新', 'fa fa-circle-o', '', '', '', '0', null, '', 'plgx', 'pilianggengxin', '1767871094', '1767871094', '0', 'normal');

-- ----------------------------
-- Table structure for mk_banner
-- ----------------------------
DROP TABLE IF EXISTS `mk_banner`;
CREATE TABLE `mk_banner` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `image` varchar(255) DEFAULT NULL COMMENT '轮播图',
  `weigh` int(10) DEFAULT '0' COMMENT '权重',
  `status` enum('normal','hidden') DEFAULT 'normal' COMMENT '状态:normal=正常,hidden=隐藏',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='首页轮播图';

-- ----------------------------
-- Records of mk_banner
-- ----------------------------

-- ----------------------------
-- Table structure for mk_category
-- ----------------------------
DROP TABLE IF EXISTS `mk_category`;
CREATE TABLE `mk_category` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `pid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '父ID',
  `type` varchar(30) DEFAULT '' COMMENT '栏目类型',
  `name` varchar(30) DEFAULT '',
  `nickname` varchar(50) DEFAULT '',
  `flag` set('hot','index','recommend') DEFAULT '',
  `image` varchar(100) DEFAULT '' COMMENT '图片',
  `keywords` varchar(255) DEFAULT '' COMMENT '关键字',
  `description` varchar(255) DEFAULT '' COMMENT '描述',
  `diyname` varchar(30) DEFAULT '' COMMENT '自定义名称',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `weigh` int(10) NOT NULL DEFAULT '0' COMMENT '权重',
  `status` varchar(30) DEFAULT '' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `weigh` (`weigh`,`id`) USING BTREE,
  KEY `pid` (`pid`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='分类表';

-- ----------------------------
-- Records of mk_category
-- ----------------------------
INSERT INTO `mk_category` VALUES ('1', '0', 'page', '官方新闻', 'news', 'recommend', '/assets/img/qrcode.png', '', '', 'news', '1491635035', '1491635035', '1', 'normal');
INSERT INTO `mk_category` VALUES ('2', '0', 'page', '移动应用', 'mobileapp', 'hot', '/assets/img/qrcode.png', '', '', 'mobileapp', '1491635035', '1491635035', '2', 'normal');
INSERT INTO `mk_category` VALUES ('3', '2', 'page', '微信公众号', 'wechatpublic', 'index', '/assets/img/qrcode.png', '', '', 'wechatpublic', '1491635035', '1491635035', '3', 'normal');
INSERT INTO `mk_category` VALUES ('4', '2', 'page', 'Android开发', 'android', 'recommend', '/assets/img/qrcode.png', '', '', 'android', '1491635035', '1491635035', '4', 'normal');
INSERT INTO `mk_category` VALUES ('5', '0', 'page', '软件产品', 'software', 'recommend', '/assets/img/qrcode.png', '', '', 'software', '1491635035', '1491635035', '5', 'normal');
INSERT INTO `mk_category` VALUES ('6', '5', 'page', '网站建站', 'website', 'recommend', '/assets/img/qrcode.png', '', '', 'website', '1491635035', '1491635035', '6', 'normal');
INSERT INTO `mk_category` VALUES ('7', '5', 'page', '企业管理软件', 'company', 'index', '/assets/img/qrcode.png', '', '', 'company', '1491635035', '1491635035', '7', 'normal');
INSERT INTO `mk_category` VALUES ('8', '6', 'page', 'PC端', 'website-pc', 'recommend', '/assets/img/qrcode.png', '', '', 'website-pc', '1491635035', '1491635035', '8', 'normal');
INSERT INTO `mk_category` VALUES ('9', '6', 'page', '移动端', 'website-mobile', 'recommend', '/assets/img/qrcode.png', '', '', 'website-mobile', '1491635035', '1491635035', '9', 'normal');
INSERT INTO `mk_category` VALUES ('10', '7', 'page', 'CRM系统 ', 'company-crm', 'recommend', '/assets/img/qrcode.png', '', '', 'company-crm', '1491635035', '1491635035', '10', 'normal');
INSERT INTO `mk_category` VALUES ('11', '7', 'page', 'SASS平台软件', 'company-sass', 'recommend', '/assets/img/qrcode.png', '', '', 'company-sass', '1491635035', '1491635035', '11', 'normal');
INSERT INTO `mk_category` VALUES ('12', '0', 'test', '测试1', 'test1', 'recommend', '/assets/img/qrcode.png', '', '', 'test1', '1491635035', '1491635035', '12', 'normal');
INSERT INTO `mk_category` VALUES ('13', '0', 'test', '测试2', 'test2', 'recommend', '/assets/img/qrcode.png', '', '', 'test2', '1491635035', '1491635035', '13', 'normal');

-- ----------------------------
-- Table structure for mk_command
-- ----------------------------
DROP TABLE IF EXISTS `mk_command`;
CREATE TABLE `mk_command` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `type` varchar(30) NOT NULL DEFAULT '' COMMENT '类型',
  `params` varchar(1500) NOT NULL DEFAULT '' COMMENT '参数',
  `command` varchar(1500) NOT NULL DEFAULT '' COMMENT '命令',
  `content` text COMMENT '返回结果',
  `executetime` bigint(16) unsigned DEFAULT NULL COMMENT '执行时间',
  `createtime` bigint(16) unsigned DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) unsigned DEFAULT NULL COMMENT '更新时间',
  `status` enum('successed','failured') NOT NULL DEFAULT 'failured' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='在线命令表';

-- ----------------------------
-- Records of mk_command
-- ----------------------------
INSERT INTO `mk_command` VALUES ('1', 'crud', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"mk_test\",\"controller\":\"\",\"model\":\"\",\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\"}', 'php think crud --table=mk_test', 'Build Successed', '1767870114', '1767870114', '1767870114', 'successed');
INSERT INTO `mk_command` VALUES ('2', 'menu', '{\"commandtype\":\"menu\",\"allcontroller\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"controllerfile_text\":\"\",\"controllerfile\":\"Test.php\"}', 'php think menu --controller=Test', 'Build Successed!', '1767870121', '1767870121', '1767870122', 'successed');
INSERT INTO `mk_command` VALUES ('3', 'crud', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"1\",\"table\":\"mk_test\",\"controller\":\"\",\"model\":\"\",\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\"}', 'php think crud --force=1 --table=mk_test', 'Build Successed', '1767870136', '1767870136', '1767870136', 'successed');
INSERT INTO `mk_command` VALUES ('4', 'crud', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"mk_frontpackage\",\"controller\":\"\",\"model\":\"\",\"fields\":[\"id\",\"name\",\"file\",\"createtime\"],\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\"}', 'php think crud --table=mk_frontpackage --fields=id,name,file,createtime', 'Build Successed', '1767871072', '1767871072', '1767871072', 'successed');
INSERT INTO `mk_command` VALUES ('5', 'menu', '{\"commandtype\":\"menu\",\"allcontroller\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"controllerfile_text\":\"\",\"controllerfile\":\"Frontpackage.php\"}', 'php think menu --controller=Frontpackage', 'Build Successed!', '1767871094', '1767871094', '1767871094', 'successed');

-- ----------------------------
-- Table structure for mk_config
-- ----------------------------
DROP TABLE IF EXISTS `mk_config`;
CREATE TABLE `mk_config` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(30) DEFAULT '' COMMENT '变量名',
  `group` varchar(30) DEFAULT '' COMMENT '分组',
  `title` varchar(100) DEFAULT '' COMMENT '变量标题',
  `tip` varchar(100) DEFAULT '' COMMENT '变量描述',
  `type` varchar(30) DEFAULT '' COMMENT '类型:string,text,int,bool,array,datetime,date,file',
  `visible` varchar(255) DEFAULT '' COMMENT '可见条件',
  `value` text COMMENT '变量值',
  `content` text COMMENT '变量字典数据',
  `rule` varchar(100) DEFAULT '' COMMENT '验证规则',
  `extend` varchar(255) DEFAULT '' COMMENT '扩展属性',
  `setting` varchar(255) DEFAULT '' COMMENT '配置',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='系统配置';

-- ----------------------------
-- Records of mk_config
-- ----------------------------
INSERT INTO `mk_config` VALUES ('1', 'name', 'basic', 'Site name', '请填写站点名称', 'string', '', '后台管理系统', '', 'required', '', '');
INSERT INTO `mk_config` VALUES ('2', 'beian', 'basic', 'Beian', '粤ICP备15000000号-1', 'string', '', '', '', '', '', '');
INSERT INTO `mk_config` VALUES ('3', 'cdnurl', 'basic', 'Cdn url', '如果全站静态资源使用第三方云储存请配置该值', 'string', '', '', '', '', '', '');
INSERT INTO `mk_config` VALUES ('4', 'version', 'basic', 'Version', '如果静态资源有变动请重新配置该值', 'string', '', '1.0.3', '', 'required', '', '');
INSERT INTO `mk_config` VALUES ('5', 'timezone', 'basic', 'Timezone', '', 'string', '', 'Asia/Shanghai', '', 'required', '', '');
INSERT INTO `mk_config` VALUES ('6', 'forbiddenip', 'basic', 'Forbidden ip', '一行一条记录', 'text', '', '', '', '', '', '');
INSERT INTO `mk_config` VALUES ('7', 'languages', 'basic', 'Languages', '', 'array', '', '{\"backend\":\"zh-cn\",\"frontend\":\"zh-cn\"}', '', 'required', '', '');
INSERT INTO `mk_config` VALUES ('8', 'fixedpage', 'basic', 'Fixed page', '请输入左侧菜单栏存在的链接', 'string', '', 'dashboard', '', 'required', '', '');
INSERT INTO `mk_config` VALUES ('9', 'categorytype', 'dictionary', 'Category type', '', 'array', '', '{\"default\":\"Default\",\"page\":\"Page\",\"article\":\"Article\",\"test\":\"Test\"}', '', '', '', '');
INSERT INTO `mk_config` VALUES ('10', 'configgroup', 'dictionary', 'Config group', '', 'array', '', '{\"basic\":\"Basic\",\"email\":\"Email\",\"dictionary\":\"Dictionary\",\"user\":\"User\",\"example\":\"Example\"}', '', '', '', '');
INSERT INTO `mk_config` VALUES ('11', 'mail_type', 'email', 'Mail type', '选择邮件发送方式', 'select', '', '1', '[\"请选择\",\"SMTP\"]', '', '', '');
INSERT INTO `mk_config` VALUES ('12', 'mail_smtp_host', 'email', 'Mail smtp host', '错误的配置发送邮件会导致服务器超时', 'string', '', 'smtp.qq.com', '', '', '', '');
INSERT INTO `mk_config` VALUES ('13', 'mail_smtp_port', 'email', 'Mail smtp port', '(不加密默认25,SSL默认465,TLS默认587)', 'string', '', '465', '', '', '', '');
INSERT INTO `mk_config` VALUES ('14', 'mail_smtp_user', 'email', 'Mail smtp user', '（填写完整用户名）', 'string', '', '', '', '', '', '');
INSERT INTO `mk_config` VALUES ('15', 'mail_smtp_pass', 'email', 'Mail smtp password', '（填写您的密码或授权码）', 'password', '', '', '', '', '', '');
INSERT INTO `mk_config` VALUES ('16', 'mail_verify_type', 'email', 'Mail vertify type', '（SMTP验证方式[推荐SSL]）', 'select', '', '2', '[\"无\",\"TLS\",\"SSL\"]', '', '', '');
INSERT INTO `mk_config` VALUES ('17', 'mail_from', 'email', 'Mail from', '', 'string', '', '', '', '', '', '');
INSERT INTO `mk_config` VALUES ('18', 'attachmentcategory', 'dictionary', 'Attachment category', '', 'array', '', '{\"category1\":\"Category1\",\"category2\":\"Category2\",\"custom\":\"Custom\"}', '', '', '', '');

-- ----------------------------
-- Table structure for mk_ems
-- ----------------------------
DROP TABLE IF EXISTS `mk_ems`;
CREATE TABLE `mk_ems` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `event` varchar(30) DEFAULT '' COMMENT '事件',
  `email` varchar(100) DEFAULT '' COMMENT '邮箱',
  `code` varchar(10) DEFAULT '' COMMENT '验证码',
  `times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '验证次数',
  `ip` varchar(30) DEFAULT '' COMMENT 'IP',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='邮箱验证码表';

-- ----------------------------
-- Records of mk_ems
-- ----------------------------

-- ----------------------------
-- Table structure for mk_enroll
-- ----------------------------
DROP TABLE IF EXISTS `mk_enroll`;
CREATE TABLE `mk_enroll` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `task_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '活动id',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '参与人id',
  `group_id` int(10) unsigned DEFAULT '0' COMMENT '分组id',
  `flowstate` enum('joined','signed','signedout','cancel') NOT NULL DEFAULT 'joined' COMMENT '流程状态:joined=已参加,signed=已签到,signedout=已签退,cancel=已取消',
  `jointime` bigint(16) DEFAULT NULL COMMENT '参加时间',
  `signtime` bigint(16) DEFAULT NULL COMMENT '签到时间',
  `signouttime` bigint(16) DEFAULT NULL COMMENT '签退时间',
  `weigh` int(10) DEFAULT '0' COMMENT '权重',
  `status` enum('normal','hidden') DEFAULT 'normal' COMMENT '状态:normal=正常,hidden=隐藏',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `task_user_unique` (`task_id`,`user_id`),
  KEY `task_id` (`task_id`),
  KEY `user_id` (`user_id`),
  KEY `group_id` (`group_id`),
  KEY `flowstate` (`flowstate`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='活动参与记录';

-- ----------------------------
-- Records of mk_enroll
-- ----------------------------

-- ----------------------------
-- Table structure for mk_frontpackage
-- ----------------------------
DROP TABLE IF EXISTS `mk_frontpackage`;
CREATE TABLE `mk_frontpackage` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '版本',
  `file` varchar(255) NOT NULL DEFAULT '' COMMENT '文件包',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='前端包更新表';

-- ----------------------------
-- Records of mk_frontpackage
-- ----------------------------

-- ----------------------------
-- Table structure for mk_group
-- ----------------------------
DROP TABLE IF EXISTS `mk_group`;
CREATE TABLE `mk_group` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `images` varchar(255) DEFAULT NULL COMMENT '轮播图',
  `title` varchar(100) DEFAULT '' COMMENT '标题',
  `leader_name` varchar(50) DEFAULT '' COMMENT '负责人姓名',
  `leader_mobile` varchar(20) DEFAULT '' COMMENT '负责人电话号码',
  `weigh` int(10) DEFAULT '0' COMMENT '权重',
  `status` enum('normal','hidden') DEFAULT 'normal' COMMENT '状态:normal=正常,hidden=隐藏',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='社区警务';

-- ----------------------------
-- Records of mk_group
-- ----------------------------

-- ----------------------------
-- Table structure for mk_honor
-- ----------------------------
DROP TABLE IF EXISTS `mk_honor`;
CREATE TABLE `mk_honor` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `image` varchar(255) DEFAULT '' COMMENT '图片',
  `weigh` int(10) DEFAULT '0' COMMENT '权重',
  `status` enum('normal','hidden') DEFAULT 'normal' COMMENT '状态:normal=正常,hidden=隐藏',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='荣誉墙';

-- ----------------------------
-- Records of mk_honor
-- ----------------------------

-- ----------------------------
-- Table structure for mk_member
-- ----------------------------
DROP TABLE IF EXISTS `mk_member`;
CREATE TABLE `mk_member` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `group_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '组织id',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '义警用户id',
  `jointime` bigint(16) DEFAULT NULL COMMENT '加入时间',
  `weigh` int(10) DEFAULT '0' COMMENT '权重',
  `status` enum('normal','hidden') DEFAULT 'normal' COMMENT '状态:normal=正常,hidden=隐藏',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `group_user_unique` (`group_id`,`user_id`),
  KEY `group_id` (`group_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='社区义警列表';

-- ----------------------------
-- Records of mk_member
-- ----------------------------

-- ----------------------------
-- Table structure for mk_order
-- ----------------------------
DROP TABLE IF EXISTS `mk_order`;
CREATE TABLE `mk_order` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `out_trade_no` varchar(60) NOT NULL DEFAULT '' COMMENT '订单号',
  `user_id` int(10) DEFAULT '0' COMMENT '用户',
  `price` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '价格',
  `status` tinyint(2) NOT NULL DEFAULT '0' COMMENT '订单状态:0=未支付,1=已完成',
  `remark` varchar(255) DEFAULT NULL COMMENT '用户备注',
  `name` varchar(255) DEFAULT '' COMMENT '收货人姓名',
  `phone` varchar(11) DEFAULT '' COMMENT '联系电话',
  `area` varchar(255) DEFAULT '' COMMENT '所在地区',
  `address` varchar(255) DEFAULT '' COMMENT '详细地址',
  `pay_fee` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '实际支付金额',
  `transaction_id` varchar(60) DEFAULT NULL COMMENT '交易单号',
  `payment_json` varchar(2500) DEFAULT NULL COMMENT '交易原始数据',
  `paytime` bigint(16) DEFAULT NULL COMMENT '支付时间',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='订单表';

-- ----------------------------
-- Records of mk_order
-- ----------------------------

-- ----------------------------
-- Table structure for mk_point
-- ----------------------------
DROP TABLE IF EXISTS `mk_point`;
CREATE TABLE `mk_point` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `task_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '活动id',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `group_id` int(10) unsigned DEFAULT '0' COMMENT '分组id:0=全部',
  `score` int(10) DEFAULT '0' COMMENT '积分',
  `weigh` int(10) DEFAULT '0' COMMENT '权重',
  `status` enum('normal','hidden') DEFAULT 'normal' COMMENT '状态:normal=正常,hidden=隐藏',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `task_user_point_unique` (`task_id`,`user_id`),
  KEY `task_id` (`task_id`),
  KEY `user_id` (`user_id`),
  KEY `group_id` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='积分排名';

-- ----------------------------
-- Records of mk_point
-- ----------------------------

-- ----------------------------
-- Table structure for mk_richtext
-- ----------------------------
DROP TABLE IF EXISTS `mk_richtext`;
CREATE TABLE `mk_richtext` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `type` tinyint(3) unsigned DEFAULT '0' COMMENT '类型',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '标题',
  `content` longtext COMMENT '内容',
  `createtime` bigint(16) unsigned DEFAULT '0' COMMENT '创建时间',
  `updatetime` bigint(16) unsigned DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='富文本表';

-- ----------------------------
-- Records of mk_richtext
-- ----------------------------

-- ----------------------------
-- Table structure for mk_sms
-- ----------------------------
DROP TABLE IF EXISTS `mk_sms`;
CREATE TABLE `mk_sms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `event` varchar(30) DEFAULT '' COMMENT '事件',
  `mobile` varchar(20) DEFAULT '' COMMENT '手机号',
  `code` varchar(10) DEFAULT '' COMMENT '验证码',
  `times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '验证次数',
  `ip` varchar(30) DEFAULT '' COMMENT 'IP',
  `createtime` bigint(16) unsigned DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='短信验证码表';

-- ----------------------------
-- Records of mk_sms
-- ----------------------------

-- ----------------------------
-- Table structure for mk_style
-- ----------------------------
DROP TABLE IF EXISTS `mk_style`;
CREATE TABLE `mk_style` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `image` varchar(255) DEFAULT '' COMMENT '图片',
  `weigh` int(10) DEFAULT '0' COMMENT '权重',
  `status` enum('normal','hidden') DEFAULT 'normal' COMMENT '状态:normal=正常,hidden=隐藏',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='义警风采';

-- ----------------------------
-- Records of mk_style
-- ----------------------------

-- ----------------------------
-- Table structure for mk_task
-- ----------------------------
DROP TABLE IF EXISTS `mk_task`;
CREATE TABLE `mk_task` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `images` varchar(1500) DEFAULT NULL COMMENT '轮播图',
  `title` varchar(150) DEFAULT NULL COMMENT '标题',
  `leader_name` varchar(50) DEFAULT NULL COMMENT '负责人姓名',
  `leader_mobile` varchar(20) DEFAULT NULL COMMENT '负责人电话号码',
  `starttime` bigint(16) DEFAULT NULL COMMENT '开始时间',
  `endtime` bigint(16) DEFAULT NULL COMMENT '结束时间',
  `address` varchar(255) DEFAULT NULL COMMENT '活动地点',
  `detailcontent` longtext COMMENT '活动详情富文本',
  `score` int(10) NOT NULL DEFAULT '0' COMMENT '活动积分',
  `weigh` int(10) DEFAULT '0' COMMENT '权重',
  `status` enum('normal','hidden') DEFAULT 'normal' COMMENT '状态:normal=正常,hidden=隐藏',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `type` enum('0','1','2','3') DEFAULT NULL COMMENT '类型:0=全部,1=待开始,2=进行中,3=已结束',
  PRIMARY KEY (`id`),
  KEY `starttime` (`starttime`),
  KEY `endtime` (`endtime`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='任务管理';

-- ----------------------------
-- Records of mk_task
-- ----------------------------

-- ----------------------------
-- Table structure for mk_test
-- ----------------------------
DROP TABLE IF EXISTS `mk_test`;
CREATE TABLE `mk_test` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int(10) DEFAULT '0' COMMENT '会员ID',
  `admin_id` int(10) DEFAULT '0' COMMENT '管理员ID',
  `category_id` int(10) unsigned DEFAULT '0' COMMENT '分类ID(单选)',
  `category_ids` varchar(100) DEFAULT NULL COMMENT '分类ID(多选)',
  `tags` varchar(255) DEFAULT '' COMMENT '标签',
  `week` enum('monday','tuesday','wednesday') DEFAULT NULL COMMENT '星期(单选):monday=星期一,tuesday=星期二,wednesday=星期三',
  `flag` set('hot','index','recommend') DEFAULT '' COMMENT '标志(多选):hot=热门,index=首页,recommend=推荐',
  `genderdata` enum('male','female') DEFAULT 'male' COMMENT '性别(单选):male=男,female=女',
  `hobbydata` set('music','reading','swimming') DEFAULT NULL COMMENT '爱好(多选):music=音乐,reading=读书,swimming=游泳',
  `title` varchar(100) DEFAULT '' COMMENT '标题',
  `content` text COMMENT '内容',
  `image` varchar(100) DEFAULT '' COMMENT '图片',
  `images` varchar(1500) DEFAULT '' COMMENT '图片组',
  `attachfile` varchar(100) DEFAULT '' COMMENT '附件',
  `keywords` varchar(255) DEFAULT '' COMMENT '关键字',
  `description` varchar(255) DEFAULT '' COMMENT '描述',
  `city` varchar(100) DEFAULT '' COMMENT '省市',
  `array` varchar(255) DEFAULT '' COMMENT '数组:value=值',
  `json` varchar(255) DEFAULT '' COMMENT '配置:key=名称,value=值',
  `multiplejson` varchar(1500) DEFAULT '' COMMENT '二维数组:title=标题,intro=介绍,author=作者,age=年龄',
  `price` decimal(10,2) unsigned DEFAULT '0.00' COMMENT '价格',
  `views` int(10) unsigned DEFAULT '0' COMMENT '点击',
  `workrange` varchar(100) DEFAULT '' COMMENT '时间区间',
  `startdate` date DEFAULT NULL COMMENT '开始日期',
  `activitytime` datetime DEFAULT NULL COMMENT '活动时间(datetime)',
  `year` year(4) DEFAULT NULL COMMENT '年',
  `times` time DEFAULT NULL COMMENT '时间',
  `refreshtime` bigint(16) DEFAULT NULL COMMENT '刷新时间',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `deletetime` bigint(16) DEFAULT NULL COMMENT '删除时间',
  `weigh` int(10) DEFAULT '0' COMMENT '权重',
  `switch` tinyint(1) DEFAULT '0' COMMENT '开关',
  `status` enum('normal','hidden') DEFAULT 'normal' COMMENT '状态',
  `state` enum('0','1','2') DEFAULT '1' COMMENT '状态值:0=禁用,1=正常,2=推荐',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='测试表';

-- ----------------------------
-- Records of mk_test
-- ----------------------------
INSERT INTO `mk_test` VALUES ('1', '1', '1', '12', '12,13', '互联网,计算机', 'monday', 'hot,index', 'male', 'music,reading', '我是一篇测试文章', '<p>我是测试内容</p>', '/assets/img/avatar.png', '/assets/img/avatar.png,/assets/img/qrcode.png', '/assets/img/avatar.png', '关键字', '我是一篇测试文章描述，内容过多时将自动隐藏', '广西壮族自治区/百色市/平果县', '[\"a\",\"b\"]', '{\"a\":\"1\",\"b\":\"2\"}', '[{\"title\":\"标题一\",\"intro\":\"介绍一\",\"author\":\"小明\",\"age\":\"21\"}]', '0.00', '0', '2020-10-01 00:00:00 - 2021-10-31 23:59:59', '2017-07-10', '2017-07-10 18:24:45', '2017', '18:24:45', '1491635035', '1491635035', '1491635035', null, '0', '1', 'normal', '1');

-- ----------------------------
-- Table structure for mk_third
-- ----------------------------
DROP TABLE IF EXISTS `mk_third`;
CREATE TABLE `mk_third` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int(10) unsigned DEFAULT '0' COMMENT '会员ID',
  `platform` varchar(30) DEFAULT '' COMMENT '第三方应用',
  `apptype` varchar(50) DEFAULT '' COMMENT '应用类型',
  `unionid` varchar(100) DEFAULT '' COMMENT '第三方UNIONID',
  `openname` varchar(100) NOT NULL DEFAULT '' COMMENT '第三方会员昵称',
  `openid` varchar(100) DEFAULT '' COMMENT '第三方OPENID',
  `access_token` varchar(255) DEFAULT '' COMMENT 'AccessToken',
  `refresh_token` varchar(255) DEFAULT 'RefreshToken',
  `expires_in` int(10) unsigned DEFAULT '0' COMMENT '有效期',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `logintime` bigint(16) DEFAULT NULL COMMENT '登录时间',
  `expiretime` bigint(16) DEFAULT NULL COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `platform` (`platform`,`openid`) USING BTREE,
  KEY `user_id` (`user_id`,`platform`) USING BTREE,
  KEY `unionid` (`platform`,`unionid`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='第三方登录表';

-- ----------------------------
-- Records of mk_third
-- ----------------------------

-- ----------------------------
-- Table structure for mk_train
-- ----------------------------
DROP TABLE IF EXISTS `mk_train`;
CREATE TABLE `mk_train` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `image` varchar(255) DEFAULT '' COMMENT '图片',
  `weigh` int(10) DEFAULT '0' COMMENT '权重',
  `status` enum('normal','hidden') DEFAULT 'normal' COMMENT '状态:normal=正常,hidden=隐藏',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='教育培训';

-- ----------------------------
-- Records of mk_train
-- ----------------------------

-- ----------------------------
-- Table structure for mk_user
-- ----------------------------
DROP TABLE IF EXISTS `mk_user`;
CREATE TABLE `mk_user` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `group_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '组别ID',
  `username` varchar(32) DEFAULT '' COMMENT '真实姓名',
  `nickname` varchar(50) DEFAULT '' COMMENT '昵称',
  `password` varchar(32) DEFAULT '' COMMENT '密码',
  `salt` varchar(30) DEFAULT '' COMMENT '密码盐',
  `email` varchar(100) DEFAULT '' COMMENT '电子邮箱',
  `mobile` varchar(11) DEFAULT '' COMMENT '手机号',
  `avatar` varchar(255) DEFAULT '' COMMENT '头像',
  `level` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '等级',
  `gender` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '性别',
  `birthday` date DEFAULT NULL COMMENT '生日',
  `bio` varchar(100) DEFAULT '' COMMENT '格言',
  `money` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '余额',
  `score` int(10) NOT NULL DEFAULT '0' COMMENT '积分',
  `successions` int(10) unsigned NOT NULL DEFAULT '1' COMMENT '连续登录天数',
  `maxsuccessions` int(10) unsigned NOT NULL DEFAULT '1' COMMENT '最大连续登录天数',
  `prevtime` bigint(16) DEFAULT NULL COMMENT '上次登录时间',
  `logintime` bigint(16) DEFAULT NULL COMMENT '登录时间',
  `loginip` varchar(50) DEFAULT '' COMMENT '登录IP',
  `loginfailure` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '失败次数',
  `loginfailuretime` bigint(16) DEFAULT NULL COMMENT '最后登录失败时间',
  `joinip` varchar(50) DEFAULT '' COMMENT '加入IP',
  `jointime` bigint(16) DEFAULT NULL COMMENT '加入时间',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `token` varchar(50) DEFAULT '' COMMENT 'Token',
  `status` varchar(30) DEFAULT '' COMMENT '状态',
  `verification` varchar(255) DEFAULT '' COMMENT '验证',
  `openid` varchar(255) DEFAULT '' COMMENT '小程序openid',
  `type` enum('0') DEFAULT '0' COMMENT '类别:0=''义警''',
  `groups_id` int(11) DEFAULT NULL COMMENT '社区ID',
  `idNo` int(18) DEFAULT NULL COMMENT '身份证号',
  `job` varchar(255) DEFAULT NULL COMMENT '职业',
  `is_real` enum('0','1') NOT NULL COMMENT '实名认证:0=未实名,1-已实名',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `username` (`username`) USING BTREE,
  KEY `email` (`email`) USING BTREE,
  KEY `mobile` (`mobile`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='会员表';

-- ----------------------------
-- Records of mk_user
-- ----------------------------
INSERT INTO `mk_user` VALUES ('1', '1', 'admin', 'admin', 'b2b2d9107dbcc5e140385a9044c94afc', '1426d7', 'admin@163.com', '13000000000', '/assets/img/avatar.png', '0', '0', '2017-04-08', '', '0.00', '0', '1', '1', '1491635035', '1491635035', '127.0.0.1', '0', '1491635035', '127.0.0.1', '1491635035', '0', '1491635035', '', 'normal', '', '', '0', null, null, null, '0');

-- ----------------------------
-- Table structure for mk_user_group
-- ----------------------------
DROP TABLE IF EXISTS `mk_user_group`;
CREATE TABLE `mk_user_group` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT '' COMMENT '组名',
  `rules` text COMMENT '权限节点',
  `createtime` bigint(16) DEFAULT NULL COMMENT '添加时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `status` enum('normal','hidden') DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='会员组表';

-- ----------------------------
-- Records of mk_user_group
-- ----------------------------
INSERT INTO `mk_user_group` VALUES ('1', '默认组', '1,2,3,4,5,6,7,8,9,10,11,12', '1491635035', '1491635035', 'normal');

-- ----------------------------
-- Table structure for mk_user_money_log
-- ----------------------------
DROP TABLE IF EXISTS `mk_user_money_log`;
CREATE TABLE `mk_user_money_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '会员ID',
  `money` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '变更余额',
  `before` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '变更前余额',
  `after` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '变更后余额',
  `memo` varchar(255) DEFAULT '' COMMENT '备注',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='会员余额变动表';

-- ----------------------------
-- Records of mk_user_money_log
-- ----------------------------

-- ----------------------------
-- Table structure for mk_user_rule
-- ----------------------------
DROP TABLE IF EXISTS `mk_user_rule`;
CREATE TABLE `mk_user_rule` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `pid` int(10) DEFAULT NULL COMMENT '父ID',
  `name` varchar(50) DEFAULT NULL COMMENT '名称',
  `title` varchar(50) DEFAULT '' COMMENT '标题',
  `remark` varchar(100) DEFAULT NULL COMMENT '备注',
  `ismenu` tinyint(1) DEFAULT NULL COMMENT '是否菜单',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `weigh` int(10) DEFAULT '0' COMMENT '权重',
  `status` enum('normal','hidden') DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='会员规则表';

-- ----------------------------
-- Records of mk_user_rule
-- ----------------------------
INSERT INTO `mk_user_rule` VALUES ('1', '0', 'index', 'Frontend', '', '1', '1491635035', '1491635035', '1', 'normal');
INSERT INTO `mk_user_rule` VALUES ('2', '0', 'api', 'API Interface', '', '1', '1491635035', '1491635035', '2', 'normal');
INSERT INTO `mk_user_rule` VALUES ('3', '1', 'user', 'User Module', '', '1', '1491635035', '1491635035', '12', 'normal');
INSERT INTO `mk_user_rule` VALUES ('4', '2', 'user', 'User Module', '', '1', '1491635035', '1491635035', '11', 'normal');
INSERT INTO `mk_user_rule` VALUES ('5', '3', 'index/user/login', 'Login', '', '0', '1491635035', '1491635035', '5', 'normal');
INSERT INTO `mk_user_rule` VALUES ('6', '3', 'index/user/register', 'Register', '', '0', '1491635035', '1491635035', '7', 'normal');
INSERT INTO `mk_user_rule` VALUES ('7', '3', 'index/user/index', 'User Center', '', '0', '1491635035', '1491635035', '9', 'normal');
INSERT INTO `mk_user_rule` VALUES ('8', '3', 'index/user/profile', 'Profile', '', '0', '1491635035', '1491635035', '4', 'normal');
INSERT INTO `mk_user_rule` VALUES ('9', '4', 'api/user/login', 'Login', '', '0', '1491635035', '1491635035', '6', 'normal');
INSERT INTO `mk_user_rule` VALUES ('10', '4', 'api/user/register', 'Register', '', '0', '1491635035', '1491635035', '8', 'normal');
INSERT INTO `mk_user_rule` VALUES ('11', '4', 'api/user/index', 'User Center', '', '0', '1491635035', '1491635035', '10', 'normal');
INSERT INTO `mk_user_rule` VALUES ('12', '4', 'api/user/profile', 'Profile', '', '0', '1491635035', '1491635035', '3', 'normal');

-- ----------------------------
-- Table structure for mk_user_score_log
-- ----------------------------
DROP TABLE IF EXISTS `mk_user_score_log`;
CREATE TABLE `mk_user_score_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '会员ID',
  `score` int(10) NOT NULL DEFAULT '0' COMMENT '变更积分',
  `before` int(10) NOT NULL DEFAULT '0' COMMENT '变更前积分',
  `after` int(10) NOT NULL DEFAULT '0' COMMENT '变更后积分',
  `memo` varchar(255) DEFAULT '' COMMENT '备注',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='会员积分变动表';

-- ----------------------------
-- Records of mk_user_score_log
-- ----------------------------

-- ----------------------------
-- Table structure for mk_user_token
-- ----------------------------
DROP TABLE IF EXISTS `mk_user_token`;
CREATE TABLE `mk_user_token` (
  `token` varchar(50) NOT NULL COMMENT 'Token',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '会员ID',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `expiretime` bigint(16) DEFAULT NULL COMMENT '过期时间',
  PRIMARY KEY (`token`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='会员Token表';

-- ----------------------------
-- Records of mk_user_token
-- ----------------------------

-- ----------------------------
-- Table structure for mk_version
-- ----------------------------
DROP TABLE IF EXISTS `mk_version`;
CREATE TABLE `mk_version` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `oldversion` varchar(30) DEFAULT '' COMMENT '旧版本号',
  `newversion` varchar(30) DEFAULT '' COMMENT '新版本号',
  `packagesize` varchar(30) DEFAULT '' COMMENT '包大小',
  `content` varchar(500) DEFAULT '' COMMENT '升级内容',
  `downloadurl` varchar(255) DEFAULT '' COMMENT '下载地址',
  `enforce` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '强制更新',
  `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
  `weigh` int(10) NOT NULL DEFAULT '0' COMMENT '权重',
  `status` varchar(30) DEFAULT '' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='版本表';

-- ----------------------------
-- Records of mk_version
-- ----------------------------
