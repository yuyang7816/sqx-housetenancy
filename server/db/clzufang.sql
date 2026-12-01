/*
 Navicat Premium Data Transfer

 Source Server         : 服务器
 Source Server Type    : MySQL
 Source Server Version : 50744
 Source Host           : 127.0.0.1:3306
 Source Schema         : clzufang

 Target Server Type    : MySQL
 Target Server Version : 50744
 File Encoding         : 65001

 Date: 13/11/2026 17:09:10
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address`  (
  `address_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `user_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户姓名',
  `user_phone` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户电话',
  `province` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '省',
  `city` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '市',
  `district` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '区',
  `address_detail` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户详细地址（用户手动输入的地址）',
  `lng` double(20, 10) NULL DEFAULT NULL COMMENT '经度',
  `lat` double(20, 10) NULL DEFAULT NULL COMMENT '维度',
  `delete_flag` int(11) NULL DEFAULT NULL COMMENT '是否删除（0：未删除；1：删除）',
  `address_default` int(11) NULL DEFAULT NULL COMMENT '默认地址 0：非默认   1：默认',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`address_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of address
-- ----------------------------

-- ----------------------------
-- Table structure for app
-- ----------------------------
DROP TABLE IF EXISTS `app`;
CREATE TABLE `app`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `android_wgt_url` varchar(600) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `create_at` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL,
  `des` varchar(600) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `ios_version` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL,
  `ios_wgt_url` varchar(600) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `method` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL,
  `version` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL,
  `wgt_url` varchar(600) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = big5 COLLATE = big5_chinese_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of app
-- ----------------------------
INSERT INTO `app` VALUES (5, 'https://www.pgyer.com/hb2v', '2020-07-20 18:35:00', '升级', NULL, '', 'false', '1.1', 'https://www.pgyer.com/hb2v');

-- ----------------------------
-- Table structure for apply
-- ----------------------------
DROP TABLE IF EXISTS `apply`;
CREATE TABLE `apply`  (
  `apply_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '申请id',
  `apply_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人姓名',
  `apply_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人电话',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址',
  `apply_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '内容',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态 1待审核 2通过 3拒绝',
  `audit_content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '审核内容',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`apply_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of apply
-- ----------------------------

-- ----------------------------
-- Table structure for banner
-- ----------------------------
DROP TABLE IF EXISTS `banner`;
CREATE TABLE `banner`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'bannerid',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片地址',
  `state` int(2) NULL DEFAULT NULL COMMENT '状态1正常2隐藏',
  `classify` int(2) NULL DEFAULT NULL COMMENT '分类1banner图2金刚区分类',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '跳转地址 ',
  `sort` int(4) NULL DEFAULT NULL COMMENT '顺序',
  `describes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 60 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of banner
-- ----------------------------
INSERT INTO `banner` VALUES (49, '2023-11-21 17:38:51', '整租', 'https://tcxx.xianmaxiong.com/file/uploadPath/2023/11/21/fe7491e52092a447167a5c8626e2cd81.png', 1, 2, '/pages/index/classify/index?classId=1&className=整租', NULL, 'd');
INSERT INTO `banner` VALUES (50, '2025-02-21 12:13:32', '次新租房', 'https://tcxx.xianmaxiong.com/file/uploadPath/2023/11/21/daa72b617fee86a6a5d72ab820b66873.png', 1, 2, '/pages/index/classify/index?classId=2&className=合租', NULL, '次新租房');
INSERT INTO `banner` VALUES (51, '2025-02-21 12:13:32', '二手房', 'https://tcxx.xianmaxiong.com/file/uploadPath/2023/11/21/109637c285566d2f1aba271d99d33cd3.png', 1, 2, '/pages/index/classify/index?classId=3&className=长租', NULL, '二手房');
INSERT INTO `banner` VALUES (52, '2025-02-21 12:13:32', '笋盘', 'https://tcxx.xianmaxiong.com/file/uploadPath/2023/11/21/d0141cfb35313d73c1cbe5c55d013d72.png', 1, 2, '/pages/index/classify/index?classId=4&className=短租', NULL, '笋盘');
INSERT INTO `banner` VALUES (53, '2025-08-18 14:51:31', '首页', 'https://clzf.xianmxkj.com/file/uploadPath/2025/08/18/c778c6797b793d12bc80d4c1cbfe2d78.png', 1, 1, NULL, NULL, NULL);
INSERT INTO `banner` VALUES (54, '2025-02-21 12:13:32', '新房', 'https://tcxx.xianmaxiong.com/file/uploadPath/2023/11/21/ed275be2e31971601a8185a14d6e9e40.png', 1, 2, '/pages/index/classify/index?classId=5&className=公寓', NULL, '新房');
INSERT INTO `banner` VALUES (55, '2023-11-22 15:19:42', '新手礼包', 'https://tcxx.xianmaxiong.com/file/uploadPath/2023/11/22/a5f74a3dd56719b49794529d01d99d55.png', 1, 10, NULL, NULL, '新手礼包');
INSERT INTO `banner` VALUES (56, '2023-11-22 15:20:05', '交易保障', 'https://tcxx.xianmaxiong.com/file/uploadPath/2023/11/22/0a882f917e0cdbc61e516bfe831f3c24.png', 1, 10, NULL, NULL, '交易保障');
INSERT INTO `banner` VALUES (57, '2023-11-22 15:20:32', '租房优惠', 'https://tcxx.xianmaxiong.com/file/uploadPath/2023/11/22/e3d1694f48d08406ccd6ea4d8e27ac0b.png', 1, 10, NULL, NULL, '租房优惠');
INSERT INTO `banner` VALUES (58, '2023-11-22 15:20:52', '专属客服', 'https://tcxx.xianmaxiong.com/file/uploadPath/2023/11/22/3ba8012c3486d036a48645e0d4960e9e.png', 1, 10, NULL, NULL, '专属客服');
INSERT INTO `banner` VALUES (59, '2023-11-22 15:21:17', '顶级顾问', 'https://tcxx.xianmaxiong.com/file/uploadPath/2023/11/22/19c10cd38660b1efdd34f72c21cf28ac.png', 1, 10, NULL, NULL, '顶级顾问');

-- ----------------------------
-- Table structure for cash_out
-- ----------------------------
DROP TABLE IF EXISTS `cash_out`;
CREATE TABLE `cash_out`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '申请提现id',
  `create_at` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '申请时间',
  `is_out` int(2) NULL DEFAULT NULL COMMENT '是否转账',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '提现金额',
  `out_at` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '转账时间',
  `relation_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '会员编号',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `zhifubao` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付宝账号',
  `zhifubao_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付宝姓名',
  `order_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单编号',
  `state` int(11) NULL DEFAULT NULL COMMENT '状态 0待转账 1成功 -1退款',
  `refund` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '退款原因',
  `classify` int(11) NULL DEFAULT NULL COMMENT '提现方式 1支付宝 2微信小程序  3微信公众号',
  `wx_img` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信图片',
  `rate` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '利息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cash_out
-- ----------------------------

-- ----------------------------
-- Table structure for chat_content
-- ----------------------------
DROP TABLE IF EXISTS `chat_content`;
CREATE TABLE `chat_content`  (
  `chat_content_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '聊天内容id',
  `chat_conversation_id` int(11) NULL DEFAULT NULL COMMENT '聊天会话id',
  `content` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '内容',
  `message_type` int(11) NULL DEFAULT NULL COMMENT '类型 1文字 2图片 3语音 4房源 5表情包',
  `width` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片宽度',
  `height` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片高度',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '发送用户id',
  `status` int(11) NULL DEFAULT NULL COMMENT '0未读 1已读',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发送时间',
  `voice_length` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`chat_content_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 241 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chat_content
-- ----------------------------

-- ----------------------------
-- Table structure for chat_conversation
-- ----------------------------
DROP TABLE IF EXISTS `chat_conversation`;
CREATE TABLE `chat_conversation`  (
  `chat_conversation_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '聊天会话id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '发送用户id',
  `focused_user_id` int(11) NULL DEFAULT NULL COMMENT '接受用户id',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `is_send_msg` int(11) NULL DEFAULT NULL,
  `is_wx_msg` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`chat_conversation_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 91 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chat_conversation
-- ----------------------------

-- ----------------------------
-- Table structure for chats
-- ----------------------------
DROP TABLE IF EXISTS `chats`;
CREATE TABLE `chats`  (
  `chat_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '会话id',
  `create_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `user_count` int(20) NULL DEFAULT 0 COMMENT '用户未读条数',
  `user_count2` int(20) NULL DEFAULT 0 COMMENT '好友未读条数',
  `user_head` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户头像',
  `user_head2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '好友头像',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `user_id2` bigint(20) NULL DEFAULT NULL COMMENT '好友id',
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `user_name2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '好友昵称',
  `store_count` int(11) NULL DEFAULT 0 COMMENT '后台未读条数',
  `store_head` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '后台头像',
  `store_id` bigint(20) NULL DEFAULT NULL COMMENT '总后台id(总后台传0',
  `store_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商户昵称',
  PRIMARY KEY (`chat_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '聊天会话' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chats
-- ----------------------------

-- ----------------------------
-- Table structure for chats_content
-- ----------------------------
DROP TABLE IF EXISTS `chats_content`;
CREATE TABLE `chats_content`  (
  `chat_content_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '会话内容id',
  `chat_id` bigint(20) NULL DEFAULT NULL COMMENT '会话Id',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '聊天内容',
  `create_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `send_type` bigint(20) NULL DEFAULT NULL COMMENT '消息来源（1用户消息 2好友消息）',
  `status` int(11) NULL DEFAULT 1 COMMENT '是否已读(1未读 2已读)',
  `type` int(1) NULL DEFAULT NULL COMMENT '类型（1文字 2图片 3链接）',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `user_id2` bigint(20) NULL DEFAULT NULL COMMENT '好友id',
  `store_id` bigint(20) NULL DEFAULT NULL COMMENT '后台id（总后台传0）',
  PRIMARY KEY (`chat_content_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '聊天会话内容' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chats_content
-- ----------------------------

-- ----------------------------
-- Table structure for city_info
-- ----------------------------
DROP TABLE IF EXISTS `city_info`;
CREATE TABLE `city_info`  (
  `info_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '信息id',
  `type` int(1) NULL DEFAULT NULL COMMENT '1区 2地铁',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `sort` int(1) NULL DEFAULT NULL COMMENT '排序',
  `parent_id` int(11) NULL DEFAULT NULL COMMENT '上级id',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`info_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 124 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of city_info
-- ----------------------------
INSERT INTO `city_info` VALUES (1, 1, '陕西省', 1, 0, '2023-11-21 17:30:50');
INSERT INTO `city_info` VALUES (2, 1, '西安市', 1, 1, '2023-11-21 17:31:18');
INSERT INTO `city_info` VALUES (3, 1, '渭南市', 2, 1, '2023-11-21 17:31:30');
INSERT INTO `city_info` VALUES (4, 1, '高新区', 1, 2, '2023-11-21 17:31:49');
INSERT INTO `city_info` VALUES (5, 2, '地铁3号线', 1, 2, '2023-11-21 17:36:40');
INSERT INTO `city_info` VALUES (6, 1, '河北省', 2, 0, '2023-11-21 17:42:07');
INSERT INTO `city_info` VALUES (7, 1, '保定市', 1, 6, '2023-11-21 17:42:26');
INSERT INTO `city_info` VALUES (8, 1, '容城县2', 1, 7, '2023-11-21 17:42:39');
INSERT INTO `city_info` VALUES (9, 2, '吉祥村', 1, 5, '2023-11-22 11:12:24');
INSERT INTO `city_info` VALUES (10, 1, '大明宫', 1, 4, '2023-11-22 11:13:22');
INSERT INTO `city_info` VALUES (11, 1, '二府庄', 2, 4, '2023-11-22 11:13:43');
INSERT INTO `city_info` VALUES (15, 1, '雁塔区', 2, 2, '2023-11-23 18:02:56');
INSERT INTO `city_info` VALUES (16, 1, '科技路', 1, 15, '2023-11-23 18:03:20');
INSERT INTO `city_info` VALUES (17, 1, '高新四号', 2, 15, '2023-11-23 18:03:31');
INSERT INTO `city_info` VALUES (18, 1, '丈八街道', 1, 15, '2023-11-23 18:03:42');
INSERT INTO `city_info` VALUES (19, NULL, '朗臣大厦', 3, 15, '2023-11-23 18:19:27');
INSERT INTO `city_info` VALUES (20, 1, '板正大街', 1, 8, '2023-11-23 18:45:48');
INSERT INTO `city_info` VALUES (21, 2, '1号线', 1, 7, '2023-11-23 18:46:16');
INSERT INTO `city_info` VALUES (22, 2, '惠友超市', 1, 21, '2023-11-23 18:46:41');
INSERT INTO `city_info` VALUES (23, 2, '地铁1号线', 1, 2, '2023-11-24 10:31:30');
INSERT INTO `city_info` VALUES (24, 1, '机场路', 1, 23, '2023-11-24 10:31:41');
INSERT INTO `city_info` VALUES (25, 1, '大庆路', 2, 23, '2023-11-24 10:31:49');
INSERT INTO `city_info` VALUES (26, 1, '土门', 3, 23, '2023-11-24 10:31:49');
INSERT INTO `city_info` VALUES (27, 1, '莲湖区', 3, 2, '2023-11-24 10:34:22');
INSERT INTO `city_info` VALUES (29, 2, '地铁6号线', 2, 2, '2023-11-24 10:35:10');
INSERT INTO `city_info` VALUES (32, 2, '小寨', 2, 5, '2023-11-24 11:18:02');
INSERT INTO `city_info` VALUES (33, 2, '大雁塔', 3, 5, '2023-11-24 11:18:10');
INSERT INTO `city_info` VALUES (34, 2, '劳动路', 1, 23, '2023-11-24 11:18:40');
INSERT INTO `city_info` VALUES (35, 2, '玉祥门', 2, 23, '2023-11-24 11:18:52');
INSERT INTO `city_info` VALUES (36, 2, '洒金桥', 3, 23, '2023-11-24 11:19:04');
INSERT INTO `city_info` VALUES (37, 2, '北大街', 4, 23, '2023-11-24 11:19:13');
INSERT INTO `city_info` VALUES (38, 2, '西安国际医学中心', 1, 29, '2023-11-24 11:19:48');
INSERT INTO `city_info` VALUES (39, 2, '任村', 2, 29, '2023-11-24 11:20:05');
INSERT INTO `city_info` VALUES (40, 2, '西部大道', 3, 29, '2023-11-24 11:20:17');
INSERT INTO `city_info` VALUES (41, 2, '造字台', 3, 29, '2023-11-24 11:20:31');
INSERT INTO `city_info` VALUES (42, 2, '丈八四路', 4, 29, '2023-11-24 11:20:48');
INSERT INTO `city_info` VALUES (43, 2, '丰庆公园', 5, 29, '2023-11-24 13:35:27');
INSERT INTO `city_info` VALUES (44, 1, '高陵区', 4, 2, '2023-11-24 16:34:10');
INSERT INTO `city_info` VALUES (46, 2, '附近3公里范围内无地铁', 4, 2, '2023-11-28 13:39:32');
INSERT INTO `city_info` VALUES (47, 2, '附近无地铁', 1, 46, '2023-11-28 13:43:27');
INSERT INTO `city_info` VALUES (50, 1, '小寨东路', 3, 15, '2023-12-28 13:18:21');
INSERT INTO `city_info` VALUES (104, NULL, '上海', 3, 0, '2025-02-24 11:04:47');
INSERT INTO `city_info` VALUES (111, NULL, '上海市', 1, 104, '2025-02-24 11:57:23');
INSERT INTO `city_info` VALUES (112, 1, '宝山区', 1, 111, '2025-02-24 11:57:52');
INSERT INTO `city_info` VALUES (113, 1, '普陀区', 2, 111, '2025-02-24 11:59:17');
INSERT INTO `city_info` VALUES (114, 2, '地铁7号线', 1, 111, '2025-02-24 11:59:47');
INSERT INTO `city_info` VALUES (115, 2, '地铁15号线', 2, 111, '2025-02-24 11:59:52');
INSERT INTO `city_info` VALUES (116, 2, '站点1', 1, 114, '2025-02-24 12:02:01');
INSERT INTO `city_info` VALUES (117, 2, '站点2', 2, 114, '2025-02-24 12:02:11');
INSERT INTO `city_info` VALUES (118, 1, '静安区', 3, 111, '2025-02-25 10:19:09');
INSERT INTO `city_info` VALUES (119, 1, '大场镇', 1, 112, '2025-02-25 10:20:35');
INSERT INTO `city_info` VALUES (120, 1, '顾村镇', 2, 112, '2025-02-25 10:20:57');
INSERT INTO `city_info` VALUES (121, 1, '罗店镇', 3, 112, '2025-02-25 10:22:26');
INSERT INTO `city_info` VALUES (122, 1, '甘泉路街道', 1, 113, '2025-02-25 10:23:34');
INSERT INTO `city_info` VALUES (123, 1, '曹阳新村街道', 2, 113, '2025-02-25 10:23:52');

-- ----------------------------
-- Table structure for common_info
-- ----------------------------
DROP TABLE IF EXISTS `common_info`;
CREATE TABLE `common_info`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '配置文件id',
  `create_at` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '创建时间',
  `max` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL,
  `min` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '配置文件名称',
  `type` int(11) NULL DEFAULT NULL COMMENT '类型',
  `value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL COMMENT '值',
  `condition_from` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '分类',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 420 CHARACTER SET = big5 COLLATE = big5_chinese_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of common_info
-- ----------------------------
INSERT INTO `common_info` VALUES (1, '2023-07-18 09:40:54', NULL, '客服二维码', 1, '', 'xitong');
INSERT INTO `common_info` VALUES (2, '2020-02-21 21:17:17', NULL, '公众号二维码', 2, '', 'xitong');
INSERT INTO `common_info` VALUES (6, '2020-07-09 17:59:45', NULL, '微信公众号APPID	', 5, '', 'weixin');
INSERT INTO `common_info` VALUES (7, '2021-03-15 21:16:30', NULL, '短信签名', 6, '', 'duanxin');
INSERT INTO `common_info` VALUES (16, '2020-02-25 20:43:38', NULL, '微信公众号秘钥	', 21, '', 'weixin');
INSERT INTO `common_info` VALUES (17, '2020-02-25 20:43:59', NULL, '公众号Token', 16, '', 'weixin');
INSERT INTO `common_info` VALUES (18, '2020-02-25 20:44:15', NULL, '公众号EncodingAESKey	', 17, '', 'weixin');
INSERT INTO `common_info` VALUES (20, '2025-07-29 10:27:07', NULL, '后台管理平台域名配置	', 20, '', 'xitong');
INSERT INTO `common_info` VALUES (21, '2025-07-29 10:07:36', NULL, 'h5服务域名配置	', 19, '', 'xitong');
INSERT INTO `common_info` VALUES (22, '2020-07-27 15:17', NULL, '短信服务商（1 腾讯云  2阿里云  3短信宝）', 79, '', 'duanxin');
INSERT INTO `common_info` VALUES (23, '2025-02-21 12:57:09', NULL, '后台服务名称	', 12, '', 'xitong');
INSERT INTO `common_info` VALUES (27, '2023-07-18 11:04:22', NULL, '通用APP下载地址	', 25, '', 'xitong');
INSERT INTO `common_info` VALUES (33, '2021-03-15 21:19:27', NULL, '腾讯云短信clientId	', 31, '', 'duanxin');
INSERT INTO `common_info` VALUES (34, '2020-03-28 00:47', NULL, '腾讯云短信clientSecret	', 32, '', 'duanxin');
INSERT INTO `common_info` VALUES (44, '2022-03-10 20:38:21', NULL, '客服微信号', 44, '', 'xitong');
INSERT INTO `common_info` VALUES (47, '2022-01-22 20:52:42', NULL, '微信小程序APPID', 45, '', 'weixin');
INSERT INTO `common_info` VALUES (48, '2022-01-22 20:52:48', NULL, '微信小程序秘钥', 46, '', 'weixin');
INSERT INTO `common_info` VALUES (51, '2020-03-29 00:21', NULL, '分享安卓下载地址', 49, '', 'xitong');
INSERT INTO `common_info` VALUES (52, '2020-03-29 00:21', NULL, '分享苹果下载地址', 50, '', 'xitong');
INSERT INTO `common_info` VALUES (58, '2020-03-29 00:21', NULL, '开启微信登录', 53, '', 'kaiguans');
INSERT INTO `common_info` VALUES (69, '2020-06-04 16:34', NULL, 'APP消息推送PushAppKey', 60, '', 'push');
INSERT INTO `common_info` VALUES (70, '2020-06-04 16:34', NULL, 'APP消息推送PushAppId', 61, '', 'push');
INSERT INTO `common_info` VALUES (71, '2020-06-04 16:34', NULL, 'APP消息推送PushMasterSecret', 62, '', 'push');
INSERT INTO `common_info` VALUES (72, '2020-06-04 16:34', NULL, '企业支付宝APPID', 63, '', 'zhifubao');
INSERT INTO `common_info` VALUES (73, '2020-06-04 16:34', NULL, '企业支付宝公钥', 64, '', 'zhifubaos');
INSERT INTO `common_info` VALUES (74, '2020-06-04 16:34', NULL, '企业支付宝商户秘钥', 65, '', 'zhifubao');
INSERT INTO `common_info` VALUES (77, '2021-03-15 21:22:30', NULL, '文件上传阿里云Endpoint', 68, '', 'oss');
INSERT INTO `common_info` VALUES (78, '2021-03-15 21:22:38', NULL, '文件上传阿里云账号accessKeyId', 69, '', 'oss');
INSERT INTO `common_info` VALUES (79, '2021-03-15 21:22:46', NULL, '文件上传阿里云账号accessKeySecret', 70, '', 'oss');
INSERT INTO `common_info` VALUES (80, '2021-03-15 21:22:53', NULL, '文件上传阿里云Bucket名称', 71, '', 'oss');
INSERT INTO `common_info` VALUES (81, '2021-03-15 21:23:00', NULL, '文件上传阿里云Bucket域名', 72, '', 'oss');
INSERT INTO `common_info` VALUES (83, '2020-07-27 15:17', NULL, '微信APPappId', 74, '', 'weixin');
INSERT INTO `common_info` VALUES (84, '2020-07-27 15:17', NULL, '微信商户key', 75, '', 'weixins');
INSERT INTO `common_info` VALUES (85, '2020-07-27 15:17', NULL, '微信商户号mchId', 76, '', 'weixin');
INSERT INTO `common_info` VALUES (90, '2023-03-18 11:05:50', NULL, '百度云apiKey', 90, '', 'xitong');
INSERT INTO `common_info` VALUES (91, '2023-03-18 11:05:50', NULL, '百度云secretKey', 91, '', 'xitong');
INSERT INTO `common_info` VALUES (96, '2020-07-27 15:17', NULL, '阿里云登陆或注册模板code（开启阿里云短信必须配置）', 80, '', 'duanxin');
INSERT INTO `common_info` VALUES (97, '2020-07-27 15:17', NULL, '阿里云找回密码模板code（开启阿里云短信必须配置）', 81, '', 'duanxin');
INSERT INTO `common_info` VALUES (98, '2020-07-27 15:17', NULL, '阿里云绑定手机号模板code（开启阿里云短信必须配置）', 82, '', 'duanxin');
INSERT INTO `common_info` VALUES (99, '2020-07-27 15:17', NULL, '阿里云短信accessKeyId', 83, '', 'duanxin');
INSERT INTO `common_info` VALUES (100, '2020-07-27 15:17', NULL, '阿里云短信accessSecret', 84, '', 'duanxin');
INSERT INTO `common_info` VALUES (102, '2022-04-21 19:40:07', NULL, '转账方式 1支付宝证书  2支付宝秘钥 3手动', 98, '', 'zhifubao');
INSERT INTO `common_info` VALUES (108, '2023-07-14 16:40:21', NULL, '公众号是否自动登录', 108, '', 'kaiguans');
INSERT INTO `common_info` VALUES (118, '2020-07-27 15:17', NULL, '邀请推广内容', 101, '', 'xitongs');
INSERT INTO `common_info` VALUES (120, '2023-07-18 11:14:42', NULL, '邀请微信分享内容', 103, '', 'weixin');
INSERT INTO `common_info` VALUES (130, '2020-11-04 10:31:40', NULL, '提现最低额度', 112, '', 'fuwufei');
INSERT INTO `common_info` VALUES (134, '2023-07-18 11:04:46', NULL, '海报邀请语', 116, '', 'xitong');
INSERT INTO `common_info` VALUES (154, '2023-07-18 11:15:11', NULL, '是否开启APP微信分享', 136, '', 'kaiguan');
INSERT INTO `common_info` VALUES (159, '2023-07-18 11:15:15', NULL, 'H5推广是否分享APP下载页面', 141, '', 'kaiguan');
INSERT INTO `common_info` VALUES (170, '2025-08-18 10:06:34', NULL, '提现手续费（用户提现时候的手续费，可以作为平台服务费使用，设置0.3就是百分之30，举例提现100服务费30，到账70）', 152, '', 'fuwufei');
INSERT INTO `common_info` VALUES (171, '2021-09-06 16:19:51', NULL, '最高提现金额', 153, '', 'fuwufei');
INSERT INTO `common_info` VALUES (182, '2022-03-20 15:06:28', NULL, '短信宝用户名', 164, '', 'duanxin');
INSERT INTO `common_info` VALUES (183, '2025-06-20 15:49:41', NULL, '短信宝密码', 165, '', 'duanxin');
INSERT INTO `common_info` VALUES (200, '2021-07-19 11:32:12', NULL, '帮助中心', 175, '', 'xieyi');
INSERT INTO `common_info` VALUES (201, '2022-04-18 14:05:03', NULL, '隐私政策', 176, '', 'xieyi');
INSERT INTO `common_info` VALUES (202, '2021-08-14 19:09:54', NULL, '注册协议', 177, '', 'xieyi');
INSERT INTO `common_info` VALUES (203, '2021-08-14 19:09:54', NULL, '关于我们', 187, '', 'xieyi');
INSERT INTO `common_info` VALUES (204, '2023-07-18 09:36:04', NULL, '登录是否获取手机号', 188, '', 'kaiguan');
INSERT INTO `common_info` VALUES (217, '2020-07-27 15:17', NULL, '腾讯地图key', 217, '', 'xitong');
INSERT INTO `common_info` VALUES (234, '2020-11-04 10:31:40', NULL, '上传方式 1阿里云oss  2本地', 234, '', 'oss');
INSERT INTO `common_info` VALUES (236, '2020-11-04 10:31:40', NULL, '退款微信通知', 236, '', 'weixin');
INSERT INTO `common_info` VALUES (240, '2020-11-04 10:31:40', NULL, '微信消息通知模版', 240, '', 'weixins');
INSERT INTO `common_info` VALUES (241, '2020-11-04 10:31:40', NULL, '超时几分钟短信通知', 241, '', 'xitong');
INSERT INTO `common_info` VALUES (242, '2020-11-04 10:31:40', NULL, '几条未读短信通知', 242, '', 'xitong');
INSERT INTO `common_info` VALUES (243, '2020-11-04 10:31:40', NULL, '是否开启微信提现', 243, '', 'kaiguan');
INSERT INTO `common_info` VALUES (244, '2021-12-22 10:11:36', NULL, '微信提现方式 1自动 2手动', 244, '', 'xitong');
INSERT INTO `common_info` VALUES (245, '2020-11-04 10:31:40', NULL, '是否开启支付宝提现', 245, '', 'kaiguan');
INSERT INTO `common_info` VALUES (246, '2020-10-28 16:57:07', NULL, '微信证书地址', 201, '', 'weixin');
INSERT INTO `common_info` VALUES (257, '2020-11-04 10:31:40', NULL, '身份验证SecretID', 257, '', 'xitong');
INSERT INTO `common_info` VALUES (258, '2020-11-04 10:31:40', NULL, '身份验证SecretKey', 258, '', 'xitongs');
INSERT INTO `common_info` VALUES (259, '2020-11-04 10:31:40', NULL, '身份验证实例ID', 259, '', 'xitong');
INSERT INTO `common_info` VALUES (262, '2022-05-26 21:31:52', NULL, '小程序是否上架', 262, '', 'kaiguan');
INSERT INTO `common_info` VALUES (276, '2023-07-13 16:32:33', NULL, '推广文案', 276, '', 'xitong');
INSERT INTO `common_info` VALUES (285, '2022-04-29 19:19:05', NULL, '免费用户每天最多刷新几次', 285, '', 'xitongs');
INSERT INTO `common_info` VALUES (286, '2023-06-21 11:35:07', NULL, 'VIP用户每天最多刷新几次', 286, '', 'xitongs');
INSERT INTO `common_info` VALUES (289, '2025-08-15 13:57:59', NULL, '推广图片', 289, '', 'image');
INSERT INTO `common_info` VALUES (290, '2023-07-10 10:32:30', NULL, '关键词过滤', 290, '', 'xitong');
INSERT INTO `common_info` VALUES (291, '2023-07-10 10:36:08', NULL, '聊天警告文字提醒', 291, '', 'xitong');
INSERT INTO `common_info` VALUES (292, '2025-08-15 17:44:47', NULL, '审核状态通知', 292, '', 'weixin');
INSERT INTO `common_info` VALUES (293, '2023-07-10 17:31:30', NULL, '用户注销协议', 293, '', 'xieyi');
INSERT INTO `common_info` VALUES (294, '2025-08-15 17:43:05', NULL, 'vip到期提醒', 294, '', 'weixin');
INSERT INTO `common_info` VALUES (295, '2023-07-11 13:32:12', NULL, 'vip到期提前几天提醒', 295, '', 'weixin');
INSERT INTO `common_info` VALUES (296, '2023-07-18 10:09:35', NULL, '客服类型(1:电话，2:企业微信，3:客服二维码)', 296, '', 'xitong');
INSERT INTO `common_info` VALUES (297, '2023-07-11 16:07:32', NULL, '企业微信客服APPID\r\n', 297, '', 'xitong');
INSERT INTO `common_info` VALUES (298, '2023-07-11 16:04:28', NULL, '客服电话', 298, '', 'xitong');
INSERT INTO `common_info` VALUES (300, '2023-07-11 16:07:27', NULL, '企业客户链接', 300, '', 'xitong');
INSERT INTO `common_info` VALUES (301, '2025-08-18 15:51:27', NULL, '小程序上线开关1', 301, '', 'kaiguan');
INSERT INTO `common_info` VALUES (302, '2025-08-19 10:13:15', NULL, '小程序上线开关2', 302, '', 'kaiguan');
INSERT INTO `common_info` VALUES (303, '2023-07-12 09:42:00', NULL, '是否开启分佣提成', 303, '', 'kaiguan');
INSERT INTO `common_info` VALUES (304, '2025-08-15 15:45:24', NULL, '一级佣金', 304, '', 'fuwufei');
INSERT INTO `common_info` VALUES (305, '2025-08-15 15:45:30', NULL, '二级佣金', 305, '', 'fuwufei');
INSERT INTO `common_info` VALUES (306, '2025-08-18 10:41:23', NULL, '新人赠送vip天数(0表示不赠送)', 306, '', 'xitong');
INSERT INTO `common_info` VALUES (309, '2025-02-21 12:58:20', NULL, '用户小程序名称配置', 309, '', 'xitong');
INSERT INTO `common_info` VALUES (310, '2023-11-22 17:52:01', NULL, '房源图片上传规范', 310, '', 'xieyi');
INSERT INTO `common_info` VALUES (311, '2023-11-22 17:51:09', NULL, '房源描述填写规范', 311, '', 'xieyi');
INSERT INTO `common_info` VALUES (312, '2023-11-21 10:38:22', NULL, '个人用户租房房源推广服务协议', 312, NULL, 'xieyi');
INSERT INTO `common_info` VALUES (414, '2023-07-26 16:27:15', NULL, '地图方式 1腾讯 2天地图', 414, '', 'xitong');
INSERT INTO `common_info` VALUES (415, '2023-07-26 16:27:15', NULL, '天地图key', 415, '', 'xitong');
INSERT INTO `common_info` VALUES (416, '2023-11-22 20:46:14', NULL, '发布图片配置', 416, '', 'image');
INSERT INTO `common_info` VALUES (417, '2023-11-22 20:46:14', NULL, '表情包数量', 417, '', 'xitongs');
INSERT INTO `common_info` VALUES (418, '2023-11-22 20:46:14', NULL, '是否开启自动审核', 418, '', 'kaiguan');
INSERT INTO `common_info` VALUES (419, '2023-11-22 20:46:14', NULL, '是否开启小程序自动登录', 419, '', 'kaiguan');

-- ----------------------------
-- Table structure for help_classify
-- ----------------------------
DROP TABLE IF EXISTS `help_classify`;
CREATE TABLE `help_classify`  (
  `help_classify_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '帮助中心分类',
  `help_classify_name` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分类名称',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `parent_id` int(11) NULL DEFAULT NULL COMMENT '上级id',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`help_classify_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of help_classify
-- ----------------------------
INSERT INTO `help_classify` VALUES (2, '小程序如何注册?', 1, 0, '2020-12-12 12:12:12');
INSERT INTO `help_classify` VALUES (3, '个人如何发布房屋信息?', 2, 0, '2020-12-12 12:12:12');
INSERT INTO `help_classify` VALUES (5, '企业如何发布房屋租赁信息?', 3, NULL, '2022-06-07');

-- ----------------------------
-- Table structure for help_word
-- ----------------------------
DROP TABLE IF EXISTS `help_word`;
CREATE TABLE `help_word`  (
  `help_word_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '帮助文档id',
  `help_word_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '帮助标题',
  `help_word_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '帮助文档内容',
  `help_classify_id` int(11) NULL DEFAULT NULL COMMENT '帮助分类id',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`help_word_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of help_word
-- ----------------------------
INSERT INTO `help_word` VALUES (1, '为什么提示不支持打开非业务域名', '因为所以科学道理', 2, 1, '2020-12-12 12:12:12');
INSERT INTO `help_word` VALUES (2, '文件类课间如何保存', '不知道', 2, 2, '2020-12-12 12:12:12');
INSERT INTO `help_word` VALUES (3, '已报名的活动可以取消吗', '可以，需要扣除百分之20', 3, 1, '2020-12-12 12:12:12');
INSERT INTO `help_word` VALUES (6, '规则，请查看', '<p>规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看</p>', 5, 0, '2022-06-07');

-- ----------------------------
-- Table structure for invite
-- ----------------------------
DROP TABLE IF EXISTS `invite`;
CREATE TABLE `invite`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '邀请者id',
  `invitee_user_id` int(11) NULL DEFAULT NULL COMMENT '被邀请者id',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '收益',
  `create_time` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `money_type` int(1) NULL DEFAULT NULL COMMENT '1会员2陪玩',
  `state` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 966 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '邀请信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of invite
-- ----------------------------

-- ----------------------------
-- Table structure for invite_money
-- ----------------------------
DROP TABLE IF EXISTS `invite_money`;
CREATE TABLE `invite_money`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '收益钱包id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `money_sum` decimal(10, 2) NULL DEFAULT NULL COMMENT '总获取收益',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '当前金额',
  `cash_out` decimal(10, 2) NULL DEFAULT NULL COMMENT '累计提现',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 135 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of invite_money
-- ----------------------------

-- ----------------------------
-- Table structure for member
-- ----------------------------
DROP TABLE IF EXISTS `member`;
CREATE TABLE `member`  (
  `member_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '会员特权id',
  `member_img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '特权图标',
  `member_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '特权名称',
  `sort` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '排序',
  PRIMARY KEY (`member_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member
-- ----------------------------
INSERT INTO `member` VALUES (3, 'https://pw.xianmxkj.com/file/uploadPath/2022/01/19/2ef451b3e0f7f98464b38430c13051b0.png', '团队特权', '2');
INSERT INTO `member` VALUES (4, 'https://pw.xianmxkj.com/file/uploadPath/2022/01/19/37c225b26b3f011319de1cb4f1c18baf.png', '九折专享', '1');
INSERT INTO `member` VALUES (6, 'https://pw.xianmxkj.com/file/uploadPath/2022/01/19/d03a8a0f55240c438209777b896ebd94.png', '身份标识', '4');
INSERT INTO `member` VALUES (9, 'https://pw.xianmxkj.com/file/uploadPath/2022/01/19/071892b060308ae7f0c7275d26d92f80.png', '免广告', '5');
INSERT INTO `member` VALUES (10, 'https://pw.xianmxkj.com/file/uploadPath/2022/01/19/b9e72742a7bba9a20cf2d13906af441c.png', '专属客服', '6');
INSERT INTO `member` VALUES (11, 'https://pw.xianmxkj.com/file/uploadPath/2022/01/19/423a302253532b6a993788efab1ce8f7.png', '生日特权', '7');
INSERT INTO `member` VALUES (12, 'https://pw.xianmxkj.com/file/uploadPath/2022/01/19/dfb149846d4cc92a9f00d261d4c3cca1.png', '专属奖励', '8');

-- ----------------------------
-- Table structure for message_info
-- ----------------------------
DROP TABLE IF EXISTS `message_info`;
CREATE TABLE `message_info`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '消息id',
  `content` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '内容',
  `create_at` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '创建时间',
  `image` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '图片',
  `is_see` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL,
  `send_state` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL,
  `send_time` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL,
  `state` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '1为公告2位用户反馈 3为投诉服务 4为投诉店铺 5为用户消息 6客服消息',
  `title` varchar(600) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '标题',
  `url` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '地址',
  `type` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL,
  `platform` int(11) NULL DEFAULT NULL COMMENT '来源',
  `user_id` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '用户id',
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `audit_content` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `by_user_id` int(11) NULL DEFAULT NULL,
  `platform_id` int(11) NULL DEFAULT NULL,
  `type_id` int(11) NULL DEFAULT NULL COMMENT '房源id',
  `phone` varchar(25) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '联系方式',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 381 CHARACTER SET = big5 COLLATE = big5_chinese_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of message_info
-- ----------------------------

-- ----------------------------
-- Table structure for msg
-- ----------------------------
DROP TABLE IF EXISTS `msg`;
CREATE TABLE `msg`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `code` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '短信验证码',
  `phone` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '电话',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_name`(`code`, `phone`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 189 CHARACTER SET = big5 COLLATE = big5_chinese_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of msg
-- ----------------------------

-- ----------------------------
-- Table structure for pay_classify
-- ----------------------------
DROP TABLE IF EXISTS `pay_classify`;
CREATE TABLE `pay_classify`  (
  `pay_classify_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '充值分类id',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '售价',
  `give_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '赠送数量',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '水晶数量',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`pay_classify_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_classify
-- ----------------------------
INSERT INTO `pay_classify` VALUES (1, 0.01, 1.00, 105.00, 1, NULL);
INSERT INTO `pay_classify` VALUES (2, 300.00, 1.00, 320.00, 2, NULL);
INSERT INTO `pay_classify` VALUES (3, 500.00, 1.00, 540.00, 3, NULL);
INSERT INTO `pay_classify` VALUES (4, 1000.00, 1.00, 1100.00, 4, NULL);
INSERT INTO `pay_classify` VALUES (5, 3000.00, 1.00, 3400.00, 5, NULL);
INSERT INTO `pay_classify` VALUES (6, 5000.00, 1.00, 5700.00, 6, NULL);
INSERT INTO `pay_classify` VALUES (7, 10000.00, 1.00, 11500.00, 7, NULL);
INSERT INTO `pay_classify` VALUES (8, 30000.00, 1.00, 35000.00, 8, NULL);

-- ----------------------------
-- Table structure for pay_details
-- ----------------------------
DROP TABLE IF EXISTS `pay_details`;
CREATE TABLE `pay_details`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '充值id',
  `classify` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT ' 1app  2微信二维码支付  3微信小程序 公众号支付 4支付宝APP支付 5支付宝H5支付',
  `order_id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单编号',
  `trade_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付单号',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '充值金额',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `state` int(4) NULL DEFAULT NULL COMMENT '0待支付 1支付成功 2失败',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `pay_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付时间',
  `type` int(4) NULL DEFAULT NULL COMMENT '购买类型 1充值余额 2购买会员',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `parent_id` int(11) NULL DEFAULT NULL COMMENT '关联id(如果是购买会员则是会员类型id)',
  `refund_status` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 741 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_details
-- ----------------------------

-- ----------------------------
-- Table structure for sc_browse
-- ----------------------------
DROP TABLE IF EXISTS `sc_browse`;
CREATE TABLE `sc_browse`  (
  `browse_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '浏览记录id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `type_id` int(11) NULL DEFAULT NULL COMMENT '房源id',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`browse_id`) USING BTREE,
  INDEX `data_browse`(`type_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 741 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sc_browse
-- ----------------------------

-- ----------------------------
-- Table structure for sc_follow
-- ----------------------------
DROP TABLE IF EXISTS `sc_follow`;
CREATE TABLE `sc_follow`  (
  `follow_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '关注id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `type_id` int(11) NULL DEFAULT NULL COMMENT '被关注的房源id',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`follow_id`) USING BTREE,
  INDEX `delete_data`(`type_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 123 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sc_follow
-- ----------------------------

-- ----------------------------
-- Table structure for sc_notice
-- ----------------------------
DROP TABLE IF EXISTS `sc_notice`;
CREATE TABLE `sc_notice`  (
  `notice_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '公告id',
  `title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '公告内容',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '发布人id',
  `status` int(1) NULL DEFAULT NULL COMMENT '0未发布 1已发布',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `release_time` datetime NULL DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sc_notice
-- ----------------------------

-- ----------------------------
-- Table structure for screen_money
-- ----------------------------
DROP TABLE IF EXISTS `screen_money`;
CREATE TABLE `screen_money`  (
  `screen_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '筛选id',
  `min_money` int(11) NULL DEFAULT NULL COMMENT '最小价格|最小户型',
  `max_money` int(11) NULL DEFAULT NULL COMMENT '最大价格|最大户型',
  `sort` int(1) NULL DEFAULT NULL COMMENT '排序',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `type` int(1) NULL DEFAULT NULL COMMENT '1价格筛选 2户型筛选',
  PRIMARY KEY (`screen_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '价格筛选' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of screen_money
-- ----------------------------
INSERT INTO `screen_money` VALUES (1, 3000, 5000, 1, '2023-11-20 13:59:14', 1);
INSERT INTO `screen_money` VALUES (2, 5000, 8000, 2, '2023-11-20 13:59:24', 1);
INSERT INTO `screen_money` VALUES (3, 8000, 12000, 3, '2023-11-20 13:59:32', 1);
INSERT INTO `screen_money` VALUES (4, 12000, 20000, 4, '2023-11-20 13:59:41', 1);
INSERT INTO `screen_money` VALUES (5, 1200, 3000, 5, '2023-11-20 13:59:48', 1);
INSERT INTO `screen_money` VALUES (6, 5000, 8000, 6, '2023-11-20 13:59:56', 1);
INSERT INTO `screen_money` VALUES (7, 8000, 10000, 7, '2023-11-20 14:00:04', 1);
INSERT INTO `screen_money` VALUES (8, 1, 1, 1, '2023-11-22 11:41:23', 2);
INSERT INTO `screen_money` VALUES (9, 2, 2, 2, '2023-11-22 11:41:23', 2);
INSERT INTO `screen_money` VALUES (10, 3, 3, 3, '2023-11-22 11:41:23', 2);
INSERT INTO `screen_money` VALUES (11, 4, 4, 4, '2023-11-22 11:41:23', 2);
INSERT INTO `screen_money` VALUES (12, 5, 5, 5, '2023-11-22 11:41:23', 2);

-- ----------------------------
-- Table structure for search
-- ----------------------------
DROP TABLE IF EXISTS `search`;
CREATE TABLE `search`  (
  `search_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '搜索id',
  `key_word` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '搜索名称',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`search_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 189 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of search
-- ----------------------------

-- ----------------------------
-- Table structure for sys_captcha
-- ----------------------------
DROP TABLE IF EXISTS `sys_captcha`;
CREATE TABLE `sys_captcha`  (
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'uuid',
  `code` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '验证码',
  `expire_time` datetime NULL DEFAULT NULL COMMENT '过期时间',
  PRIMARY KEY (`uuid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统验证码' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_captcha
-- ----------------------------
INSERT INTO `sys_captcha` VALUES ('000b38c4-3c07-42d1-87d5-5709ce1b22e9', 'cxb4d', '2022-04-06 22:15:31');

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `param_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'key',
  `param_value` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'value',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '状态   0：隐藏   1：显示',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `param_key`(`param_key`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统配置信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, 'CLOUD_STORAGE_CONFIG_KEY', '{\"aliyunAccessKeyId\":\"\",\"aliyunAccessKeySecret\":\"\",\"aliyunBucketName\":\"\",\"aliyunDomain\":\"\",\"aliyunEndPoint\":\"\",\"aliyunPrefix\":\"\",\"qcloudBucketName\":\"\",\"qcloudDomain\":\"\",\"qcloudPrefix\":\"\",\"qcloudSecretId\":\"\",\"qcloudSecretKey\":\"\",\"qiniuAccessKey\":\"NrgMfABZxWLo5B-YYSjoE8-AZ1EISdi1Z3ubLOeZ\",\"qiniuBucketName\":\"ios-app\",\"qiniuDomain\":\"http://7xqbwh.dl1.z0.glb.clouddn.com\",\"qiniuPrefix\":\"upload\",\"qiniuSecretKey\":\"uIwJHevMRWU0VLxFvgy0tAcOdGqasdtVlJkdy6vV\",\"type\":1}', 0, '云存储配置信息');

-- ----------------------------
-- Table structure for sys_dict
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict`;
CREATE TABLE `sys_dict`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字典名称',
  `type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字典类型',
  `code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字典码',
  `value` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字典值',
  `order_num` int(11) NULL DEFAULT 0 COMMENT '排序',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `parent_id` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 234 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '数据字典表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict
-- ----------------------------
INSERT INTO `sys_dict` VALUES (138, '付款方式', '付款方式', NULL, NULL, 8, '付款方式', 0);
INSERT INTO `sys_dict` VALUES (139, NULL, NULL, '付一押一', '付一押一', 0, NULL, 138);
INSERT INTO `sys_dict` VALUES (140, NULL, NULL, '付三押一', '付三押一', 0, NULL, 138);
INSERT INTO `sys_dict` VALUES (142, NULL, NULL, '年付', '年付', 0, NULL, 138);
INSERT INTO `sys_dict` VALUES (143, '租金包含费用', '租金包含费用', NULL, NULL, 0, '租金包含费用', 0);
INSERT INTO `sys_dict` VALUES (148, NULL, NULL, '物业费', '物业费', 0, NULL, 143);
INSERT INTO `sys_dict` VALUES (151, NULL, NULL, '停车费', '停车费', 0, NULL, 143);
INSERT INTO `sys_dict` VALUES (152, '看房时间', '看房时间', NULL, NULL, 0, '看房时间', 0);
INSERT INTO `sys_dict` VALUES (153, NULL, NULL, '仅周末', '仅周末', 0, NULL, 152);
INSERT INTO `sys_dict` VALUES (154, NULL, NULL, '预约', '预约', 0, NULL, 152);
INSERT INTO `sys_dict` VALUES (155, NULL, NULL, '随时看房', '随时看房', 0, NULL, 152);
INSERT INTO `sys_dict` VALUES (156, NULL, NULL, '工作日晚上和周末', '工作日晚上和周末', 0, NULL, 152);
INSERT INTO `sys_dict` VALUES (157, '朝向', '朝向', NULL, NULL, 0, '朝向', 0);
INSERT INTO `sys_dict` VALUES (158, NULL, NULL, '东', '东', 0, NULL, 157);
INSERT INTO `sys_dict` VALUES (159, NULL, NULL, '南', '南', 0, NULL, 157);
INSERT INTO `sys_dict` VALUES (160, NULL, NULL, '西', '西', 0, NULL, 157);
INSERT INTO `sys_dict` VALUES (161, NULL, NULL, '北', '北', 0, NULL, 157);
INSERT INTO `sys_dict` VALUES (162, NULL, NULL, '东南', '东南', 0, NULL, 157);
INSERT INTO `sys_dict` VALUES (163, NULL, NULL, '东北', '东北', 0, NULL, 157);
INSERT INTO `sys_dict` VALUES (164, NULL, NULL, '西南', '西南', 0, NULL, 157);
INSERT INTO `sys_dict` VALUES (165, NULL, NULL, '西北', '西北', 0, NULL, 157);
INSERT INTO `sys_dict` VALUES (166, NULL, NULL, '南北', '南北', 0, NULL, 157);
INSERT INTO `sys_dict` VALUES (167, NULL, NULL, '东西', '东西', 0, NULL, 157);
INSERT INTO `sys_dict` VALUES (168, '配套设施', '配套设施', NULL, NULL, 0, '配套设施', 0);
INSERT INTO `sys_dict` VALUES (169, NULL, NULL, '电视', '电视', 0, NULL, 168);
INSERT INTO `sys_dict` VALUES (170, NULL, NULL, '空调', '空调', 0, NULL, 168);
INSERT INTO `sys_dict` VALUES (171, NULL, NULL, '暖气', '暖气', 0, NULL, 168);
INSERT INTO `sys_dict` VALUES (172, NULL, NULL, '床', '床', 0, NULL, 168);
INSERT INTO `sys_dict` VALUES (173, NULL, NULL, '卫生间', '卫生间', 0, NULL, 168);
INSERT INTO `sys_dict` VALUES (174, NULL, NULL, '智能门锁', '智能门锁', 0, NULL, 168);
INSERT INTO `sys_dict` VALUES (175, NULL, NULL, '阳台', '阳台', 0, NULL, 168);
INSERT INTO `sys_dict` VALUES (177, NULL, NULL, '冰箱', '冰箱', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (178, NULL, NULL, '洗衣机', '洗衣机', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (179, NULL, NULL, '热水器', '热水器', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (180, NULL, NULL, '宽带', '宽带', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (181, NULL, NULL, '沙发', '沙发', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (182, NULL, NULL, '油烟机', '油烟机', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (183, NULL, NULL, '煤气灶', '煤气灶', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (184, NULL, NULL, '可做饭', '可做饭', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (185, NULL, NULL, '电磁炉', '电磁炉', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (186, NULL, NULL, '微波炉', '微波炉', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (187, NULL, NULL, '橱柜', '橱柜', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (188, NULL, NULL, 'WIFI', 'WIFI', 0, NULL, 176);
INSERT INTO `sys_dict` VALUES (189, '房型-室数量', '房型-室数量', NULL, NULL, 0, '房型-室数量', 0);
INSERT INTO `sys_dict` VALUES (190, NULL, NULL, '1', '1', 0, NULL, 189);
INSERT INTO `sys_dict` VALUES (191, NULL, NULL, '2', '2', 0, NULL, 189);
INSERT INTO `sys_dict` VALUES (192, NULL, NULL, '3', '3', 0, NULL, 189);
INSERT INTO `sys_dict` VALUES (193, NULL, NULL, '4', '4', 0, NULL, 189);
INSERT INTO `sys_dict` VALUES (194, NULL, NULL, '5', '5', 0, NULL, 189);
INSERT INTO `sys_dict` VALUES (195, '房型-厅数量', '房型-厅数量', NULL, NULL, 0, '房型-厅数量', 0);
INSERT INTO `sys_dict` VALUES (196, NULL, NULL, '1', '1', 0, NULL, 195);
INSERT INTO `sys_dict` VALUES (197, NULL, NULL, '2', '2', 0, NULL, 195);
INSERT INTO `sys_dict` VALUES (198, NULL, NULL, '3', '3', 0, NULL, 195);
INSERT INTO `sys_dict` VALUES (199, NULL, NULL, '4', '4', 0, NULL, 195);
INSERT INTO `sys_dict` VALUES (200, NULL, NULL, '5', '5', 0, NULL, 195);
INSERT INTO `sys_dict` VALUES (201, '房型-卫数量', '房型-卫数量', NULL, NULL, 0, '房型-卫数量', 0);
INSERT INTO `sys_dict` VALUES (202, NULL, NULL, '1', '1', 0, NULL, 201);
INSERT INTO `sys_dict` VALUES (203, NULL, NULL, '2', '2', 0, NULL, 201);
INSERT INTO `sys_dict` VALUES (204, NULL, NULL, '3', '3', 0, NULL, 201);
INSERT INTO `sys_dict` VALUES (205, NULL, NULL, '4', '4', 0, NULL, 201);
INSERT INTO `sys_dict` VALUES (206, NULL, NULL, '5', '5', 0, NULL, 201);
INSERT INTO `sys_dict` VALUES (207, NULL, NULL, '0', '0', 0, NULL, NULL);
INSERT INTO `sys_dict` VALUES (208, NULL, NULL, '0', '0', 6, NULL, NULL);
INSERT INTO `sys_dict` VALUES (209, NULL, NULL, '0', '0', 6, NULL, NULL);
INSERT INTO `sys_dict` VALUES (210, NULL, NULL, '0', '0', 5, '0卫', NULL);
INSERT INTO `sys_dict` VALUES (211, NULL, NULL, '0', '0', 5, '0卫', NULL);
INSERT INTO `sys_dict` VALUES (215, '1', '1', NULL, NULL, 0, NULL, NULL);
INSERT INTO `sys_dict` VALUES (216, NULL, NULL, '0', '0', 5, '0', 201);
INSERT INTO `sys_dict` VALUES (218, NULL, NULL, '热水器', '热水器', 0, '热水器', 168);
INSERT INTO `sys_dict` VALUES (219, NULL, NULL, '沙发', '沙发', 0, '沙发', 168);
INSERT INTO `sys_dict` VALUES (220, NULL, NULL, '煤气灶', '煤气灶', 0, '煤气灶', 168);
INSERT INTO `sys_dict` VALUES (221, NULL, NULL, '煤气灶', '煤气灶', 0, '煤气灶', 168);
INSERT INTO `sys_dict` VALUES (222, NULL, NULL, '可接受贷款', '可接受贷款贷款', 1, NULL, 138);
INSERT INTO `sys_dict` VALUES (223, NULL, NULL, '全款', '全款', 2, NULL, 138);
INSERT INTO `sys_dict` VALUES (224, '房型-亮点', '房型-亮点', NULL, NULL, 0, '房型-亮点', 0);
INSERT INTO `sys_dict` VALUES (225, NULL, NULL, '小区', '小区', 0, NULL, 224);
INSERT INTO `sys_dict` VALUES (226, NULL, NULL, '复式', '复式', 0, NULL, 224);
INSERT INTO `sys_dict` VALUES (227, NULL, NULL, '电梯', '电梯', 0, NULL, 224);
INSERT INTO `sys_dict` VALUES (228, NULL, NULL, '光线好', '光线好', 1, NULL, 224);
INSERT INTO `sys_dict` VALUES (229, NULL, NULL, '可养宠物', '可养宠物', 2, NULL, 224);
INSERT INTO `sys_dict` VALUES (230, NULL, NULL, '可短租', '可短租', 0, NULL, 224);
INSERT INTO `sys_dict` VALUES (231, NULL, NULL, '近地铁', '近地铁', 0, NULL, 224);
INSERT INTO `sys_dict` VALUES (232, NULL, NULL, '路边', '路边', 0, NULL, 224);
INSERT INTO `sys_dict` VALUES (233, NULL, NULL, '面积大', '面积大', 1, NULL, 224);

-- ----------------------------
-- Table structure for sys_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_log`;
CREATE TABLE `sys_log`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `operation` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户操作',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '请求方法',
  `params` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '请求参数',
  `time` bigint(20) NOT NULL COMMENT '执行时长(毫秒)',
  `ip` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'IP地址',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 490 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统日志' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_log
-- ----------------------------
INSERT INTO `sys_log` VALUES (1, 'admin', '保存菜单', 'com.sqx.modules.sys.controller.SysMenuController.save()', '[{\"menuId\":32,\"parentId\":0,\"name\":\"用户中心\",\"url\":\"userList\",\"perms\":\"\",\"type\":1,\"icon\":\"geren\",\"orderNum\":0}]', 67, '192.168.1.105', '2020-09-27 14:33:26');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(20) NULL DEFAULT NULL COMMENT '父菜单ID，一级菜单为0',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单名称',
  `url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单URL',
  `perms` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '授权(多个用逗号分隔，如：user:list,user:create)',
  `type` int(11) NULL DEFAULT NULL COMMENT '类型   0：目录   1：菜单   2：按钮',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单图标',
  `order_num` int(11) NULL DEFAULT NULL COMMENT '排序',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 202 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '菜单管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (2, 126, '管理员列表', 'sys/user', NULL, 1, 'admin', 10);
INSERT INTO `sys_menu` VALUES (3, 126, '角色管理', 'sys/role', NULL, 1, 'role', 11);
INSERT INTO `sys_menu` VALUES (4, 126, '菜单管理', 'sys/menu', NULL, 1, 'menu', 12);
INSERT INTO `sys_menu` VALUES (15, 2, '查看', NULL, 'sys:user:list,sys:user:info', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (16, 2, '新增', NULL, 'sys:user:save,sys:role:select', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (17, 2, '修改', NULL, 'sys:user:update,sys:role:select', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (18, 2, '删除', NULL, 'sys:user:delete', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (19, 3, '查看', NULL, 'sys:role:list,sys:role:info', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (20, 3, '新增', NULL, 'sys:role:save,sys:menu:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (21, 3, '修改', NULL, 'sys:role:update,sys:menu:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (22, 3, '删除', NULL, 'sys:role:delete', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (23, 4, '查看', NULL, 'sys:menu:list,sys:menu:info', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (24, 4, '新增', NULL, 'sys:menu:save,sys:menu:select', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (25, 4, '修改', NULL, 'sys:menu:update,sys:menu:select', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (26, 4, '删除', NULL, 'sys:menu:delete', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (32, 0, '用户中心', 'userList', '', 1, 'yonghul', 1);
INSERT INTO `sys_menu` VALUES (33, 0, '数据中心', 'home', '', 1, 'shuju', 0);
INSERT INTO `sys_menu` VALUES (34, 0, '财务中心', 'financeList', '', 1, 'caiwu', 1);
INSERT INTO `sys_menu` VALUES (35, 34, '查看', '', 'financeList:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (36, 34, '转账', '', 'financeList:transfer', 2, '', 0);
INSERT INTO `sys_menu` VALUES (37, 34, '退款', '', 'financeList:refund', 2, '', 0);
INSERT INTO `sys_menu` VALUES (38, 34, '退款', '', 'financeList:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (39, 34, '修改', '', 'financeList:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (40, 34, '删除', '', 'financeList:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (41, 0, '消息中心', 'message', '', 1, 'xiaoxi', 1);
INSERT INTO `sys_menu` VALUES (42, 41, '查看', '', 'message:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (43, 41, '消息推送', '', 'message:push', 2, '', 0);
INSERT INTO `sys_menu` VALUES (50, 0, '首页装修', 'bannerList', '', 1, 'shangpin', 2);
INSERT INTO `sys_menu` VALUES (51, 50, '查看', '', 'bannerList:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (52, 50, '添加', '', 'bannerList:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (53, 50, '修改', '', 'bannerList:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (54, 50, '删除', '', 'bannerList:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (57, 0, '系统配置', 'allocationList', '', 1, 'menu', 9);
INSERT INTO `sys_menu` VALUES (58, 57, '查看', '', 'allocationList:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (59, 57, '修改', '', 'allocationList:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (60, 32, '查看', '', 'userList:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (61, 32, '删除', '', 'userList:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (69, 41, '添加', '', 'message:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (70, 41, '修改', '', 'message:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (71, 41, '删除', '', 'message:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (72, 0, '筛选配置', 'locality', '', 1, 'order', 5);
INSERT INTO `sys_menu` VALUES (73, 72, '添加', '', 'locality:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (74, 72, '查看', '', 'locality:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (75, 72, '修改', '', 'locality:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (76, 72, '删除', '', 'locality:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (77, 0, '房源管理', 'autonym', '', 1, 'renwu', 6);
INSERT INTO `sys_menu` VALUES (78, 77, '列表', '', 'autonym:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (90, 32, '修改积分', '', 'userList:updatejf', 2, '', 0);
INSERT INTO `sys_menu` VALUES (91, 32, '修改用户状态', '', 'userList:updateStatus', 2, '', 0);
INSERT INTO `sys_menu` VALUES (92, 77, '通过', '', 'autonym:tongguo', 2, '', 0);
INSERT INTO `sys_menu` VALUES (93, 77, '拒绝', '', 'autonym:jujue', 2, '', 0);
INSERT INTO `sys_menu` VALUES (105, 32, '修改积分', '', 'userList:updatebl', 2, '', 0);
INSERT INTO `sys_menu` VALUES (116, 0, '会员配置', 'coupon', '', 1, 'caiwu', 7);
INSERT INTO `sys_menu` VALUES (117, 116, '查看', '', 'coupon:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (118, 116, '添加', '', 'coupon:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (119, 116, '修改', '', 'coupon:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (120, 116, '删除', '', 'coupon:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (126, 0, '系统管理', '', '', 0, 'shezhi', 20);
INSERT INTO `sys_menu` VALUES (128, 0, '会员管理', '', '', 0, 'jifen', 7);
INSERT INTO `sys_menu` VALUES (144, 0, '帮助中心', 'materialsList', '', 1, 'renwu', 8);
INSERT INTO `sys_menu` VALUES (145, 144, '查看', '', 'materialsList:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (146, 144, '添加', '', 'materialsList:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (147, 144, '修改', '', 'materialsList:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (148, 144, '删除', '', 'materialsList:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (149, 77, '删除', '', 'autonym:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (150, 0, '认证审核', 'authentication', '', 1, 'yonghul', 4);
INSERT INTO `sys_menu` VALUES (151, 150, '通过', '', 'authentication:pass', 2, '', 0);
INSERT INTO `sys_menu` VALUES (152, 150, '拒绝', '', 'authentication:refuse', 2, '', 0);
INSERT INTO `sys_menu` VALUES (159, 150, '修改', '', 'authentication:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (160, 150, '删除', '', 'authentication:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (161, 32, '设置会员', '', 'userList:updateVip', 2, '', 0);
INSERT INTO `sys_menu` VALUES (162, 0, '注销信息', 'messageZx', NULL, 1, 'order', 1);
INSERT INTO `sys_menu` VALUES (163, 162, '查看', NULL, 'messageZx:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (164, 162, '注销', NULL, 'messageZx:shenhe', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (165, 77, '添加', NULL, 'autonym:add', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (166, 77, '修改', NULL, 'autonym:update', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (167, 77, '封禁', NULL, 'autonym:fengjin', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (168, 0, '订单中心', 'exchangeList', NULL, 1, 'order', 4);
INSERT INTO `sys_menu` VALUES (169, 168, '查看', NULL, 'exchangeList:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (170, 168, '退款', NULL, 'exchangeList:tuikuan', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (171, 0, '聊天记录', 'chatRecord', NULL, 1, 'pinglun', 6);
INSERT INTO `sys_menu` VALUES (172, 171, '查看', NULL, 'chatRecord:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (173, 34, '导出', NULL, 'financeList:daochu', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (174, 128, '会员特权', 'vipPrivilege', NULL, 1, 'shoucangfill', 0);
INSERT INTO `sys_menu` VALUES (175, 174, '查看', NULL, 'vipPrivilege:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (176, 174, '添加', NULL, 'vipPrivilege:add', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (177, 174, '修改', NULL, 'vipPrivilege:update', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (178, 174, '删除', NULL, 'vipPrivilege:delete', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (179, 126, '升级配置', 'app', NULL, 1, 'shezhi', 0);
INSERT INTO `sys_menu` VALUES (180, 179, '查看', NULL, 'app:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (181, 179, '添加', NULL, 'app:add', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (182, 179, '修改', NULL, 'app:update', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (183, 179, '删除', NULL, 'app:delete', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (184, 126, '字典', 'sys/dict', NULL, 1, 'fenleilist', 0);
INSERT INTO `sys_menu` VALUES (185, 184, '查看', NULL, 'sys:dict:list,sys:dict:info', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (186, 184, '添加', NULL, 'sys:dict:save', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (187, 184, '修改', NULL, 'sys:dict:update', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (188, 184, '删除', NULL, 'sys:dict:delete', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (189, 0, '区域管理', 'region', NULL, 1, 'mudedi', 5);
INSERT INTO `sys_menu` VALUES (190, 189, '查看', NULL, 'region:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (191, 189, '添加', NULL, 'region:add', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (192, 189, '修改', NULL, 'region:update', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (193, 189, '删除', NULL, 'region:delete', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (194, 0, '问答管理', 'concernedMessage', NULL, 1, 'pinglun', 3);
INSERT INTO `sys_menu` VALUES (195, 194, '查看', NULL, 'concernedMessage:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (196, 194, '添加', NULL, 'concernedMessage:add', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (197, 194, '修改', NULL, 'concernedMessage:update', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (198, 194, '删除', NULL, 'concernedMessage:delete', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (199, 0, '推广申请', 'merchantEnter', NULL, 1, 'shuju', 6);
INSERT INTO `sys_menu` VALUES (200, 199, '查看', NULL, 'merchantEnter:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (201, 199, '审核', NULL, 'merchantEnter:shenhe', 2, NULL, 0);

-- ----------------------------
-- Table structure for sys_oss
-- ----------------------------
DROP TABLE IF EXISTS `sys_oss`;
CREATE TABLE `sys_oss`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'URL地址',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文件上传' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oss
-- ----------------------------

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `role_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '角色名称',
  `remark` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_user_id` bigint(20) NULL DEFAULT NULL COMMENT '创建者ID',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'super', 2, '2021-06-04 17:38:28');
INSERT INTO `sys_role` VALUES (4, '普通用户', '普通用户', 2, '2021-09-10 15:33:47');

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `role_id` bigint(20) NULL DEFAULT NULL COMMENT '角色ID',
  `menu_id` bigint(20) NULL DEFAULT NULL COMMENT '菜单ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6447 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色与菜单对应关系' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (5997, 4, 33);
INSERT INTO `sys_role_menu` VALUES (5998, 4, 60);
INSERT INTO `sys_role_menu` VALUES (5999, 4, 90);
INSERT INTO `sys_role_menu` VALUES (6000, 4, 91);
INSERT INTO `sys_role_menu` VALUES (6001, 4, 105);
INSERT INTO `sys_role_menu` VALUES (6002, 4, 161);
INSERT INTO `sys_role_menu` VALUES (6003, 4, 35);
INSERT INTO `sys_role_menu` VALUES (6004, 4, 36);
INSERT INTO `sys_role_menu` VALUES (6005, 4, 37);
INSERT INTO `sys_role_menu` VALUES (6006, 4, 38);
INSERT INTO `sys_role_menu` VALUES (6007, 4, 39);
INSERT INTO `sys_role_menu` VALUES (6008, 4, 173);
INSERT INTO `sys_role_menu` VALUES (6009, 4, 42);
INSERT INTO `sys_role_menu` VALUES (6010, 4, 162);
INSERT INTO `sys_role_menu` VALUES (6011, 4, 163);
INSERT INTO `sys_role_menu` VALUES (6012, 4, 164);
INSERT INTO `sys_role_menu` VALUES (6013, 4, 51);
INSERT INTO `sys_role_menu` VALUES (6014, 4, 150);
INSERT INTO `sys_role_menu` VALUES (6015, 4, 151);
INSERT INTO `sys_role_menu` VALUES (6016, 4, 152);
INSERT INTO `sys_role_menu` VALUES (6017, 4, 159);
INSERT INTO `sys_role_menu` VALUES (6018, 4, 160);
INSERT INTO `sys_role_menu` VALUES (6019, 4, 168);
INSERT INTO `sys_role_menu` VALUES (6020, 4, 169);
INSERT INTO `sys_role_menu` VALUES (6021, 4, 170);
INSERT INTO `sys_role_menu` VALUES (6022, 4, 73);
INSERT INTO `sys_role_menu` VALUES (6023, 4, 74);
INSERT INTO `sys_role_menu` VALUES (6024, 4, 75);
INSERT INTO `sys_role_menu` VALUES (6025, 4, 77);
INSERT INTO `sys_role_menu` VALUES (6026, 4, 78);
INSERT INTO `sys_role_menu` VALUES (6027, 4, 92);
INSERT INTO `sys_role_menu` VALUES (6028, 4, 93);
INSERT INTO `sys_role_menu` VALUES (6029, 4, 149);
INSERT INTO `sys_role_menu` VALUES (6030, 4, 165);
INSERT INTO `sys_role_menu` VALUES (6031, 4, 166);
INSERT INTO `sys_role_menu` VALUES (6032, 4, 167);
INSERT INTO `sys_role_menu` VALUES (6033, 4, 171);
INSERT INTO `sys_role_menu` VALUES (6034, 4, 172);
INSERT INTO `sys_role_menu` VALUES (6035, 4, 117);
INSERT INTO `sys_role_menu` VALUES (6036, 4, 118);
INSERT INTO `sys_role_menu` VALUES (6037, 4, 119);
INSERT INTO `sys_role_menu` VALUES (6038, 4, 144);
INSERT INTO `sys_role_menu` VALUES (6039, 4, 145);
INSERT INTO `sys_role_menu` VALUES (6040, 4, 146);
INSERT INTO `sys_role_menu` VALUES (6041, 4, 147);
INSERT INTO `sys_role_menu` VALUES (6042, 4, 148);
INSERT INTO `sys_role_menu` VALUES (6043, 4, 58);
INSERT INTO `sys_role_menu` VALUES (6044, 4, 180);
INSERT INTO `sys_role_menu` VALUES (6045, 4, 185);
INSERT INTO `sys_role_menu` VALUES (6046, 4, 15);
INSERT INTO `sys_role_menu` VALUES (6047, 4, 19);
INSERT INTO `sys_role_menu` VALUES (6048, 4, 23);
INSERT INTO `sys_role_menu` VALUES (6049, 4, -666666);
INSERT INTO `sys_role_menu` VALUES (6050, 4, 32);
INSERT INTO `sys_role_menu` VALUES (6051, 4, 34);
INSERT INTO `sys_role_menu` VALUES (6052, 4, 41);
INSERT INTO `sys_role_menu` VALUES (6053, 4, 50);
INSERT INTO `sys_role_menu` VALUES (6054, 4, 72);
INSERT INTO `sys_role_menu` VALUES (6055, 4, 128);
INSERT INTO `sys_role_menu` VALUES (6056, 4, 116);
INSERT INTO `sys_role_menu` VALUES (6057, 4, 57);
INSERT INTO `sys_role_menu` VALUES (6058, 4, 126);
INSERT INTO `sys_role_menu` VALUES (6059, 4, 179);
INSERT INTO `sys_role_menu` VALUES (6060, 4, 184);
INSERT INTO `sys_role_menu` VALUES (6061, 4, 2);
INSERT INTO `sys_role_menu` VALUES (6062, 4, 3);
INSERT INTO `sys_role_menu` VALUES (6063, 4, 4);
INSERT INTO `sys_role_menu` VALUES (6348, 1, 33);
INSERT INTO `sys_role_menu` VALUES (6349, 1, 32);
INSERT INTO `sys_role_menu` VALUES (6350, 1, 60);
INSERT INTO `sys_role_menu` VALUES (6351, 1, 61);
INSERT INTO `sys_role_menu` VALUES (6352, 1, 90);
INSERT INTO `sys_role_menu` VALUES (6353, 1, 91);
INSERT INTO `sys_role_menu` VALUES (6354, 1, 105);
INSERT INTO `sys_role_menu` VALUES (6355, 1, 161);
INSERT INTO `sys_role_menu` VALUES (6356, 1, 34);
INSERT INTO `sys_role_menu` VALUES (6357, 1, 35);
INSERT INTO `sys_role_menu` VALUES (6358, 1, 36);
INSERT INTO `sys_role_menu` VALUES (6359, 1, 37);
INSERT INTO `sys_role_menu` VALUES (6360, 1, 38);
INSERT INTO `sys_role_menu` VALUES (6361, 1, 39);
INSERT INTO `sys_role_menu` VALUES (6362, 1, 40);
INSERT INTO `sys_role_menu` VALUES (6363, 1, 173);
INSERT INTO `sys_role_menu` VALUES (6364, 1, 41);
INSERT INTO `sys_role_menu` VALUES (6365, 1, 42);
INSERT INTO `sys_role_menu` VALUES (6366, 1, 43);
INSERT INTO `sys_role_menu` VALUES (6367, 1, 69);
INSERT INTO `sys_role_menu` VALUES (6368, 1, 70);
INSERT INTO `sys_role_menu` VALUES (6369, 1, 71);
INSERT INTO `sys_role_menu` VALUES (6370, 1, 162);
INSERT INTO `sys_role_menu` VALUES (6371, 1, 163);
INSERT INTO `sys_role_menu` VALUES (6372, 1, 164);
INSERT INTO `sys_role_menu` VALUES (6373, 1, 50);
INSERT INTO `sys_role_menu` VALUES (6374, 1, 51);
INSERT INTO `sys_role_menu` VALUES (6375, 1, 52);
INSERT INTO `sys_role_menu` VALUES (6376, 1, 53);
INSERT INTO `sys_role_menu` VALUES (6377, 1, 54);
INSERT INTO `sys_role_menu` VALUES (6378, 1, 194);
INSERT INTO `sys_role_menu` VALUES (6379, 1, 195);
INSERT INTO `sys_role_menu` VALUES (6380, 1, 196);
INSERT INTO `sys_role_menu` VALUES (6381, 1, 197);
INSERT INTO `sys_role_menu` VALUES (6382, 1, 198);
INSERT INTO `sys_role_menu` VALUES (6383, 1, 168);
INSERT INTO `sys_role_menu` VALUES (6384, 1, 169);
INSERT INTO `sys_role_menu` VALUES (6385, 1, 170);
INSERT INTO `sys_role_menu` VALUES (6386, 1, 72);
INSERT INTO `sys_role_menu` VALUES (6387, 1, 73);
INSERT INTO `sys_role_menu` VALUES (6388, 1, 74);
INSERT INTO `sys_role_menu` VALUES (6389, 1, 75);
INSERT INTO `sys_role_menu` VALUES (6390, 1, 76);
INSERT INTO `sys_role_menu` VALUES (6391, 1, 189);
INSERT INTO `sys_role_menu` VALUES (6392, 1, 190);
INSERT INTO `sys_role_menu` VALUES (6393, 1, 191);
INSERT INTO `sys_role_menu` VALUES (6394, 1, 192);
INSERT INTO `sys_role_menu` VALUES (6395, 1, 193);
INSERT INTO `sys_role_menu` VALUES (6396, 1, 77);
INSERT INTO `sys_role_menu` VALUES (6397, 1, 78);
INSERT INTO `sys_role_menu` VALUES (6398, 1, 92);
INSERT INTO `sys_role_menu` VALUES (6399, 1, 93);
INSERT INTO `sys_role_menu` VALUES (6400, 1, 149);
INSERT INTO `sys_role_menu` VALUES (6401, 1, 165);
INSERT INTO `sys_role_menu` VALUES (6402, 1, 166);
INSERT INTO `sys_role_menu` VALUES (6403, 1, 167);
INSERT INTO `sys_role_menu` VALUES (6404, 1, 199);
INSERT INTO `sys_role_menu` VALUES (6405, 1, 200);
INSERT INTO `sys_role_menu` VALUES (6406, 1, 201);
INSERT INTO `sys_role_menu` VALUES (6407, 1, 116);
INSERT INTO `sys_role_menu` VALUES (6408, 1, 117);
INSERT INTO `sys_role_menu` VALUES (6409, 1, 118);
INSERT INTO `sys_role_menu` VALUES (6410, 1, 119);
INSERT INTO `sys_role_menu` VALUES (6411, 1, 120);
INSERT INTO `sys_role_menu` VALUES (6412, 1, 144);
INSERT INTO `sys_role_menu` VALUES (6413, 1, 145);
INSERT INTO `sys_role_menu` VALUES (6414, 1, 146);
INSERT INTO `sys_role_menu` VALUES (6415, 1, 147);
INSERT INTO `sys_role_menu` VALUES (6416, 1, 148);
INSERT INTO `sys_role_menu` VALUES (6417, 1, 57);
INSERT INTO `sys_role_menu` VALUES (6418, 1, 58);
INSERT INTO `sys_role_menu` VALUES (6419, 1, 59);
INSERT INTO `sys_role_menu` VALUES (6420, 1, 126);
INSERT INTO `sys_role_menu` VALUES (6421, 1, 179);
INSERT INTO `sys_role_menu` VALUES (6422, 1, 180);
INSERT INTO `sys_role_menu` VALUES (6423, 1, 181);
INSERT INTO `sys_role_menu` VALUES (6424, 1, 182);
INSERT INTO `sys_role_menu` VALUES (6425, 1, 183);
INSERT INTO `sys_role_menu` VALUES (6426, 1, 184);
INSERT INTO `sys_role_menu` VALUES (6427, 1, 185);
INSERT INTO `sys_role_menu` VALUES (6428, 1, 186);
INSERT INTO `sys_role_menu` VALUES (6429, 1, 187);
INSERT INTO `sys_role_menu` VALUES (6430, 1, 188);
INSERT INTO `sys_role_menu` VALUES (6431, 1, 2);
INSERT INTO `sys_role_menu` VALUES (6432, 1, 15);
INSERT INTO `sys_role_menu` VALUES (6433, 1, 16);
INSERT INTO `sys_role_menu` VALUES (6434, 1, 17);
INSERT INTO `sys_role_menu` VALUES (6435, 1, 18);
INSERT INTO `sys_role_menu` VALUES (6436, 1, 3);
INSERT INTO `sys_role_menu` VALUES (6437, 1, 19);
INSERT INTO `sys_role_menu` VALUES (6438, 1, 20);
INSERT INTO `sys_role_menu` VALUES (6439, 1, 21);
INSERT INTO `sys_role_menu` VALUES (6440, 1, 22);
INSERT INTO `sys_role_menu` VALUES (6441, 1, 4);
INSERT INTO `sys_role_menu` VALUES (6442, 1, 23);
INSERT INTO `sys_role_menu` VALUES (6443, 1, 24);
INSERT INTO `sys_role_menu` VALUES (6444, 1, 25);
INSERT INTO `sys_role_menu` VALUES (6445, 1, 26);
INSERT INTO `sys_role_menu` VALUES (6446, 1, -666666);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密码',
  `salt` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '盐',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `mobile` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `status` tinyint(4) NULL DEFAULT NULL COMMENT '状态  0：禁用   1：正常',
  `create_user_id` bigint(20) NULL DEFAULT NULL COMMENT '创建者ID',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `inviter_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', '1cc7f0f4e29524bfbfb2a299dde135e6ebad047b2c0ef70eceb7fbc198293927', 'YKJpTRPDurwTYVsIhd0P', 'root', '13612345678', 1, 1, '2016-11-11 11:11:11', NULL);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户ID',
  `role_id` bigint(20) NULL DEFAULT NULL COMMENT '角色ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 41 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户与角色对应关系' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (2, 4, 1);
INSERT INTO `sys_user_role` VALUES (3, 5, 1);
INSERT INTO `sys_user_role` VALUES (5, 7, 1);
INSERT INTO `sys_user_role` VALUES (7, 9, 1);
INSERT INTO `sys_user_role` VALUES (8, 8, 1);
INSERT INTO `sys_user_role` VALUES (10, 11, 1);
INSERT INTO `sys_user_role` VALUES (20, 10, 1);
INSERT INTO `sys_user_role` VALUES (22, 2, 1);
INSERT INTO `sys_user_role` VALUES (28, 6, 1);
INSERT INTO `sys_user_role` VALUES (29, 13, 1);
INSERT INTO `sys_user_role` VALUES (40, 12, 1);

-- ----------------------------
-- Table structure for sys_user_token
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_token`;
CREATE TABLE `sys_user_token`  (
  `user_id` bigint(20) NOT NULL,
  `token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'token',
  `expire_time` datetime NULL DEFAULT NULL COMMENT '过期时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `token`(`token`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统用户Token' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_token
-- ----------------------------
INSERT INTO `sys_user_token` VALUES (1, '88eead8cef661cbb8ada4fdd514a1bc9', '2025-06-12 03:26:12', '2025-06-11 15:26:12');

-- ----------------------------
-- Table structure for tb_user
-- ----------------------------
DROP TABLE IF EXISTS `tb_user`;
CREATE TABLE `tb_user`  (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `user_name` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `sex` int(11) NULL DEFAULT NULL COMMENT '性别 1男 2女',
  `age` int(4) NULL DEFAULT NULL COMMENT '年龄',
  `open_id` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信小程序openId',
  `wx_open_id` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信公众号openId',
  `account_open_id` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信App  openId',
  `balance` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '收益',
  `password` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密码',
  `salt` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '加密盐',
  `apple_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '苹果id',
  `sys_phone` int(11) NULL DEFAULT NULL COMMENT '手机类型 1安卓 2ios',
  `status` int(11) NULL DEFAULT 1 COMMENT '状态 1正常 2禁用',
  `platform` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '来源 APP 小程序  公众号',
  `clientid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'app推送id',
  `zhi_fu_bao_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付宝名称',
  `zhi_fu_bao` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付宝账号',
  `is_send_msg` int(11) NULL DEFAULT NULL COMMENT '是否推送消息',
  `wx_img` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信提现图片',
  `msg` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '最近一条信息内容',
  `user_type` int(1) NULL DEFAULT 0 COMMENT '用户类型 0未认证 1普通用户 2企业用户',
  `is_vip` int(1) NULL DEFAULT 0 COMMENT '是否是会员(0不是 1是)',
  `vip_end_time` datetime NULL DEFAULT NULL COMMENT 'vip到期时间',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `invitation_code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邀请码',
  `inviter_code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邀请人的邀请码',
  `inviter_inviter_code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邀请人的上级',
  `label` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标签',
  `zhi_rate` decimal(10, 2) NULL DEFAULT NULL COMMENT '直属佣金',
  `fei_rate` decimal(10, 2) NULL DEFAULT NULL COMMENT '非直属佣金',
  `ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '最后一次登录ip',
  `address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '行政区域',
  `zf_user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '房东认证姓名',
  `zf_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '房东认证手机号',
  `zf_wx_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '房东认证微信',
  `zf_describe` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '房源描述',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 208 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tb_user
-- ----------------------------

-- ----------------------------
-- Table structure for user_certification
-- ----------------------------
DROP TABLE IF EXISTS `user_certification`;
CREATE TABLE `user_certification`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户实名认证id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `user_type` int(1) NULL DEFAULT NULL COMMENT '认证类型  1普通用户 2企业用户',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '真实姓名|法人姓名',
  `identity_card_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '证件号码|法人身份证',
  `phone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `identity_card_front` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '身份证正面图片',
  `identity_card_verso` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '身份证反面图片',
  `enterprise_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '企业名称',
  `business_license` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '营业执照号',
  `business_license_img` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '营业执照图片',
  `door_head_photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '门头照片',
  `status` int(1) NULL DEFAULT NULL COMMENT '0待审核 1已通过 2未通过',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '审核原因',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `is_submit` int(1) NULL DEFAULT 0 COMMENT '是否允许提交0是 1否',
  `main_business_scope` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '主营范围',
  `main_village` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '主营小区',
  `village_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '小区地址',
  `scope_facilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '周围设施',
  `source_describe` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '房源设施',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 162 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_certification
-- ----------------------------

-- ----------------------------
-- Table structure for user_money
-- ----------------------------
DROP TABLE IF EXISTS `user_money`;
CREATE TABLE `user_money`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '钱包id',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '钱包金额',
  `user_id` bigint(11) NULL DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 518 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_money
-- ----------------------------

-- ----------------------------
-- Table structure for user_money_details
-- ----------------------------
DROP TABLE IF EXISTS `user_money_details`;
CREATE TABLE `user_money_details`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '钱包详情id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `by_user_id` int(11) NULL DEFAULT NULL COMMENT '邀请用户id',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标题',
  `classify` int(11) NULL DEFAULT NULL COMMENT '用途 0余额 1购买vip 3下级分成 4退款',
  `type` int(11) NULL DEFAULT NULL COMMENT '类型 1增加 2减少',
  `state` int(11) NULL DEFAULT 1 COMMENT '状态 1待支付 2已到账 3取消',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '金额',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '内容',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '创建时间',
  `user_level` int(1) NULL DEFAULT NULL COMMENT '1一级 2二级',
  `relation_id` int(11) NULL DEFAULT NULL COMMENT '关联id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_money_details
-- ----------------------------

-- ----------------------------
-- Table structure for user_vip
-- ----------------------------
DROP TABLE IF EXISTS `user_vip`;
CREATE TABLE `user_vip`  (
  `vip_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '会员id',
  `vip_name_type` int(2) NULL DEFAULT NULL COMMENT '会员类型0月1季2年',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `create_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '购买时间',
  `end_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '到期时间',
  `is_vip` int(255) NULL DEFAULT NULL COMMENT '1是会员2不是',
  PRIMARY KEY (`vip_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_vip
-- ----------------------------

-- ----------------------------
-- Table structure for user_visitor
-- ----------------------------
DROP TABLE IF EXISTS `user_visitor`;
CREATE TABLE `user_visitor`  (
  `id` bigint(32) NOT NULL AUTO_INCREMENT COMMENT '访客id',
  `user_id` bigint(32) NULL DEFAULT NULL COMMENT '用户id',
  `by_user_id` bigint(32) NULL DEFAULT NULL COMMENT '访问用户id',
  `update_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_visitor
-- ----------------------------

-- ----------------------------
-- Table structure for vip_details
-- ----------------------------
DROP TABLE IF EXISTS `vip_details`;
CREATE TABLE `vip_details`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `vip_month_count` int(2) NULL DEFAULT NULL COMMENT '月数',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '会员价格',
  `vip_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '会员名称',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `is_enable` int(1) NULL DEFAULT 0 COMMENT '是否启用(1启用 0未启用)',
  `people_num` int(11) NULL DEFAULT NULL COMMENT '提供联系人数',
  `give_month` int(11) NULL DEFAULT NULL COMMENT '赠送月数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of vip_details
-- ----------------------------
INSERT INTO `vip_details` VALUES (2, 3, 0.01, '季度', '2025-08-18 17:18:44', 1, 2, 0);
INSERT INTO `vip_details` VALUES (3, 6, 0.02, '半年', '2025-07-28 16:51:07', 1, 70, 1);
INSERT INTO `vip_details` VALUES (4, 12, 998.00, '一年', '2025-07-28 16:51:19', 1, 150, 2);

-- ----------------------------
-- Table structure for vip_discount
-- ----------------------------
DROP TABLE IF EXISTS `vip_discount`;
CREATE TABLE `vip_discount`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `discount` decimal(10, 0) NULL DEFAULT NULL COMMENT '优惠金币',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of vip_discount
-- ----------------------------
INSERT INTO `vip_discount` VALUES (1, 3);

-- ----------------------------
-- Table structure for zf_room_type
-- ----------------------------
DROP TABLE IF EXISTS `zf_room_type`;
CREATE TABLE `zf_room_type`  (
  `type_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '信息id',
  `data_type` int(1) NULL DEFAULT NULL COMMENT '1整租 2合租 3长租 4短租 5公寓',
  `title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '标题',
  `room_img` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '室内图',
  `room_video_url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '视频',
  `province` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省',
  `city` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '市',
  `district` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '区',
  `street` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '街道',
  `metro` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地铁',
  `metro_line` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地铁线路',
  `lng` decimal(10, 6) NULL DEFAULT NULL COMMENT '经度',
  `lat` decimal(10, 6) NULL DEFAULT NULL COMMENT '纬度',
  `address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '详细地址',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '价格',
  `pay_way` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '付款方式(字典)',
  `contain_cost` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '租金包含费用(字典)',
  `room_area` decimal(10, 2) NULL DEFAULT NULL COMMENT '面积(单位:m²)',
  `check_room_time` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '看房时间(字典)',
  `check_time` date NULL DEFAULT NULL COMMENT '入住时间',
  `bedroom_count` int(3) NULL DEFAULT NULL COMMENT '房型-室',
  `living_room_count` int(3) NULL DEFAULT NULL COMMENT '房型-厅',
  `toilet_count` int(3) NULL DEFAULT NULL COMMENT '房型-卫',
  `toward` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '朝向(字典)',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '发布人id',
  `is_recommend` int(1) NULL DEFAULT NULL COMMENT '是否是推荐 0否 1是',
  `max_floor` int(11) NULL DEFAULT NULL COMMENT '总楼层',
  `floor` int(11) NULL DEFAULT NULL COMMENT '楼层',
  `status` int(1) NULL DEFAULT NULL COMMENT '状态 1待审核 2审核通过 3审核未通过 4已封禁',
  `state` int(1) NULL DEFAULT 1 COMMENT '1正常 2vip过期超出次数的服务已下架',
  `examine_remarks` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '审核备注',
  `ban_remarks` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '封禁备注',
  `zf_describe` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '房源描述',
  `is_enable` int(1) NULL DEFAULT NULL COMMENT '是否上架 0否 1是',
  `user_type` int(1) NULL DEFAULT NULL COMMENT '1用戶发布 2企业发布',
  `bedroom_facilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '卧室设施(字典)',
  `common_facilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '房型-亮点(字典)',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `inventory` int(11) NULL DEFAULT NULL COMMENT '库存',
  `sum_inventory` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`type_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 99 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '房型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of zf_room_type
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
