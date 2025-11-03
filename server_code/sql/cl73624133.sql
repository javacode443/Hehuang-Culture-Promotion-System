-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl73624133
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl73624133`
--

/*!40000 DROP DATABASE IF EXISTS `cl73624133`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl73624133` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl73624133`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dianyingtuijian`
--

DROP TABLE IF EXISTS `dianyingtuijian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dianyingtuijian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dianyingmingcheng` varchar(200) DEFAULT NULL COMMENT '电影名称',
  `dianyingfengmian` longtext COMMENT '电影封面',
  `daoyan` varchar(200) DEFAULT NULL COMMENT '导演',
  `zhuyan` varchar(200) DEFAULT NULL COMMENT '主演',
  `shangyingshijian` date DEFAULT NULL COMMENT '上映时间',
  `dianyingjianjie` longtext COMMENT '电影简介',
  `thumbsupnum` int(11) DEFAULT NULL COMMENT '赞',
  `crazilynum` int(11) DEFAULT NULL COMMENT '踩',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8 COMMENT='电影推荐';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dianyingtuijian`
--

LOCK TABLES `dianyingtuijian` WRITE;
/*!40000 ALTER TABLE `dianyingtuijian` DISABLE KEYS */;
INSERT INTO `dianyingtuijian` VALUES (111,'2024-03-24 12:52:27','电影名称1','file/dianyingtuijianDianyingfengmian1.jpg,file/dianyingtuijianDianyingfengmian2.jpg,file/dianyingtuijianDianyingfengmian3.jpg','导演1','主演1','2024-03-24','电影简介1',1,1),(112,'2024-03-24 12:52:27','电影名称2','file/dianyingtuijianDianyingfengmian2.jpg,file/dianyingtuijianDianyingfengmian3.jpg,file/dianyingtuijianDianyingfengmian4.jpg','导演2','主演2','2024-03-24','电影简介2',2,2),(113,'2024-03-24 12:52:27','电影名称3','file/dianyingtuijianDianyingfengmian3.jpg,file/dianyingtuijianDianyingfengmian4.jpg,file/dianyingtuijianDianyingfengmian5.jpg','导演3','主演3','2024-03-24','电影简介3',3,3),(114,'2024-03-24 12:52:27','电影名称4','file/dianyingtuijianDianyingfengmian4.jpg,file/dianyingtuijianDianyingfengmian5.jpg,file/dianyingtuijianDianyingfengmian6.jpg','导演4','主演4','2024-03-24','电影简介4',4,4),(115,'2024-03-24 12:52:27','电影名称5','file/dianyingtuijianDianyingfengmian5.jpg,file/dianyingtuijianDianyingfengmian6.jpg,file/dianyingtuijianDianyingfengmian7.jpg','导演5','主演5','2024-03-24','电影简介5',5,5),(116,'2024-03-24 12:52:27','电影名称6','file/dianyingtuijianDianyingfengmian6.jpg,file/dianyingtuijianDianyingfengmian7.jpg,file/dianyingtuijianDianyingfengmian8.jpg','导演6','主演6','2024-03-24','电影简介6',6,6);
/*!40000 ALTER TABLE `dianyingtuijian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussdianyingtuijian`
--

DROP TABLE IF EXISTS `discussdianyingtuijian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussdianyingtuijian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='电影推荐评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussdianyingtuijian`
--

LOCK TABLES `discussdianyingtuijian` WRITE;
/*!40000 ALTER TABLE `discussdianyingtuijian` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussdianyingtuijian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discusshehuangwenhua`
--

DROP TABLE IF EXISTS `discusshehuangwenhua`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discusshehuangwenhua` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='河湟文化评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discusshehuangwenhua`
--

LOCK TABLES `discusshehuangwenhua` WRITE;
/*!40000 ALTER TABLE `discusshehuangwenhua` DISABLE KEYS */;
/*!40000 ALTER TABLE `discusshehuangwenhua` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjingdianxinxi`
--

DROP TABLE IF EXISTS `discussjingdianxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjingdianxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='景点信息评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjingdianxinxi`
--

LOCK TABLES `discussjingdianxinxi` WRITE;
/*!40000 ALTER TABLE `discussjingdianxinxi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussjingdianxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussxuanchuanshipin`
--

DROP TABLE IF EXISTS `discussxuanchuanshipin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussxuanchuanshipin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='宣传视频评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussxuanchuanshipin`
--

LOCK TABLES `discussxuanchuanshipin` WRITE;
/*!40000 ALTER TABLE `discussxuanchuanshipin` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussxuanchuanshipin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussyinletuijian`
--

DROP TABLE IF EXISTS `discussyinletuijian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussyinletuijian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='音乐推荐评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussyinletuijian`
--

LOCK TABLES `discussyinletuijian` WRITE;
/*!40000 ALTER TABLE `discussyinletuijian` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussyinletuijian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) DEFAULT NULL COMMENT '帖子标题',
  `content` longtext NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `username` varchar(200) DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COMMENT '头像',
  `isdone` varchar(200) DEFAULT NULL COMMENT '状态',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='论坛交流';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (41,'2024-03-24 12:52:26','帖子标题1','帖子内容1',0,'用户名1','file/forumAvatarurl1.jpg,file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg','开放',1),(42,'2024-03-24 12:52:26','帖子标题2','帖子内容2',0,'用户名2','file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg','开放',2),(43,'2024-03-24 12:52:26','帖子标题3','帖子内容3',0,'用户名3','file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg','开放',3),(44,'2024-03-24 12:52:26','帖子标题4','帖子内容4',0,'用户名4','file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg','开放',4),(45,'2024-03-24 12:52:26','帖子标题5','帖子内容5',0,'用户名5','file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg','开放',5),(46,'2024-03-24 12:52:26','帖子标题6','帖子内容6',0,'用户名6','file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg,file/forumAvatarurl8.jpg','开放',6);
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hehuangwenhua`
--

DROP TABLE IF EXISTS `hehuangwenhua`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hehuangwenhua` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) DEFAULT NULL COMMENT '标题',
  `fengmian` longtext COMMENT '封面',
  `neirongleixing` varchar(200) DEFAULT NULL COMMENT '内容类型',
  `neirongxiangqing` longtext COMMENT '内容详情',
  `shangchuanshijian` datetime DEFAULT NULL COMMENT '上传时间',
  `clicknum` int(11) DEFAULT NULL COMMENT '点击次数',
  `thumbsupnum` int(11) DEFAULT NULL COMMENT '赞',
  `crazilynum` int(11) DEFAULT NULL COMMENT '踩',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8 COMMENT='河湟文化';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hehuangwenhua`
--

LOCK TABLES `hehuangwenhua` WRITE;
/*!40000 ALTER TABLE `hehuangwenhua` DISABLE KEYS */;
INSERT INTO `hehuangwenhua` VALUES (91,'2024-03-24 12:52:27','标题1','file/hehuangwenhuaFengmian1.jpg,file/hehuangwenhuaFengmian2.jpg,file/hehuangwenhuaFengmian3.jpg','内容类型1','内容详情1','2024-03-24 20:52:27',2,1,1),(92,'2024-03-24 12:52:27','标题2','file/hehuangwenhuaFengmian2.jpg,file/hehuangwenhuaFengmian3.jpg,file/hehuangwenhuaFengmian4.jpg','内容类型2','内容详情2','2024-03-24 20:52:27',2,2,2),(93,'2024-03-24 12:52:27','标题3','file/hehuangwenhuaFengmian3.jpg,file/hehuangwenhuaFengmian4.jpg,file/hehuangwenhuaFengmian5.jpg','内容类型3','内容详情3','2024-03-24 20:52:27',3,3,3),(94,'2024-03-24 12:52:27','标题4','file/hehuangwenhuaFengmian4.jpg,file/hehuangwenhuaFengmian5.jpg,file/hehuangwenhuaFengmian6.jpg','内容类型4','内容详情4','2024-03-24 20:52:27',4,4,4),(95,'2024-03-24 12:52:27','标题5','file/hehuangwenhuaFengmian5.jpg,file/hehuangwenhuaFengmian6.jpg,file/hehuangwenhuaFengmian7.jpg','内容类型5','内容详情5','2024-03-24 20:52:27',5,5,5),(96,'2024-03-24 12:52:27','标题6','file/hehuangwenhuaFengmian6.jpg,file/hehuangwenhuaFengmian7.jpg,file/hehuangwenhuaFengmian8.jpg','内容类型6','内容详情6','2024-03-24 20:52:27',6,6,6);
/*!40000 ALTER TABLE `hehuangwenhua` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jingdianxinxi`
--

DROP TABLE IF EXISTS `jingdianxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jingdianxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jingdianmingcheng` varchar(200) NOT NULL COMMENT '景点名称',
  `jingdiantupian` longtext COMMENT '景点图片',
  `menpiaojiage` double NOT NULL COMMENT '门票价格',
  `kaifangshijian` varchar(200) NOT NULL COMMENT '开放时间',
  `jingdiandizhi` varchar(200) NOT NULL COMMENT '景点地址',
  `goupiaoxuzhi` longtext COMMENT '购票须知',
  `jingdianjieshao` longtext COMMENT '景点介绍',
  `thumbsupnum` int(11) DEFAULT NULL COMMENT '赞',
  `crazilynum` int(11) DEFAULT NULL COMMENT '踩',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8 COMMENT='景点信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jingdianxinxi`
--

LOCK TABLES `jingdianxinxi` WRITE;
/*!40000 ALTER TABLE `jingdianxinxi` DISABLE KEYS */;
INSERT INTO `jingdianxinxi` VALUES (61,'2024-03-24 12:52:26','景点名称1','file/jingdianxinxiJingdiantupian1.jpg,file/jingdianxinxiJingdiantupian2.jpg,file/jingdianxinxiJingdiantupian3.jpg',1,'开放时间1','景点地址1','购票须知1','景点介绍1',1,1,1),(62,'2024-03-24 12:52:26','景点名称2','file/jingdianxinxiJingdiantupian2.jpg,file/jingdianxinxiJingdiantupian3.jpg,file/jingdianxinxiJingdiantupian4.jpg',2,'开放时间2','景点地址2','购票须知2','景点介绍2',2,2,2),(63,'2024-03-24 12:52:26','景点名称3','file/jingdianxinxiJingdiantupian3.jpg,file/jingdianxinxiJingdiantupian4.jpg,file/jingdianxinxiJingdiantupian5.jpg',3,'开放时间3','景点地址3','购票须知3','景点介绍3',3,3,3),(64,'2024-03-24 12:52:26','景点名称4','file/jingdianxinxiJingdiantupian4.jpg,file/jingdianxinxiJingdiantupian5.jpg,file/jingdianxinxiJingdiantupian6.jpg',4,'开放时间4','景点地址4','购票须知4','景点介绍4',4,4,4),(65,'2024-03-24 12:52:26','景点名称5','file/jingdianxinxiJingdiantupian5.jpg,file/jingdianxinxiJingdiantupian6.jpg,file/jingdianxinxiJingdiantupian7.jpg',5,'开放时间5','景点地址5','购票须知5','景点介绍5',5,5,5),(66,'2024-03-24 12:52:26','景点名称6','file/jingdianxinxiJingdiantupian6.jpg,file/jingdianxinxiJingdiantupian7.jpg,file/jingdianxinxiJingdiantupian8.jpg',6,'开放时间6','景点地址6','购票须知6','景点介绍6',6,6,6);
/*!40000 ALTER TABLE `jingdianxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-03-24 12:52:27','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"},{\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-common31\",\"menu\":\"用户管理\",\"unicode\":\"&#xee48;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"内容类型\",\"menuJump\":\"列表\",\"tableName\":\"neirongleixing\"},{\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"河湟文化\",\"menuJump\":\"列表\",\"tableName\":\"hehuangwenhua\"},{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"宣传视频\",\"menuJump\":\"列表\",\"tableName\":\"xuanchuanshipin\"},{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"电影推荐\",\"menuJump\":\"列表\",\"tableName\":\"dianyingtuijian\"},{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"音乐推荐\",\"menuJump\":\"列表\",\"tableName\":\"yinletuijian\"}],\"fontClass\":\"icon-common2\",\"menu\":\"河湟文化管理\",\"unicode\":\"&#xeda4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"景点信息\",\"menuJump\":\"列表\",\"tableName\":\"jingdianxinxi\"}],\"fontClass\":\"icon-common31\",\"menu\":\"景点信息管理\",\"unicode\":\"&#xee48;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"查看\",\"删除\",\"查看评论\"],\"menu\":\"论坛交流\",\"tableName\":\"forum\"}],\"fontClass\":\"icon-common41\",\"menu\":\"论坛管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"},{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"公告资讯\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common48\",\"menu\":\"系统管理\",\"unicode\":\"&#xef65;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"查看\",\"查看评论\"],\"fontClass\":\"icon-common37\",\"menu\":\"宣传视频\",\"menuJump\":\"列表\",\"tableName\":\"xuanchuanshipin\",\"unicode\":\"&#xeea4;\"},{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\",\"查看评论\"],\"fontClass\":\"icon-common37\",\"menu\":\"电影推荐\",\"menuJump\":\"列表\",\"tableName\":\"dianyingtuijian\",\"unicode\":\"&#xeea4;\"},{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\",\"查看评论\"],\"fontClass\":\"icon-common37\",\"menu\":\"河湟文化\",\"menuJump\":\"列表\",\"tableName\":\"hehuangwenhua\",\"unicode\":\"&#xeea4;\"},{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"查看评论\"],\"fontClass\":\"icon-common37\",\"menu\":\"音乐推荐\",\"menuJump\":\"列表\",\"tableName\":\"yinletuijian\",\"unicode\":\"&#xeea4;\"}],\"fontClass\":\"icon-common37\",\"menu\":\"河湟文化\",\"unicode\":\"&#xeea4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"查看\",\"查看评论\"],\"fontClass\":\"icon-common43\",\"menu\":\"景点信息\",\"menuJump\":\"列表\",\"tableName\":\"jingdianxinxi\",\"unicode\":\"&#xef27;\"}],\"fontClass\":\"icon-common43\",\"menu\":\"景点信息\",\"unicode\":\"&#xef27;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common9\",\"menu\":\"论坛交流\",\"menuJump\":\"列表\",\"tableName\":\"forum\",\"unicode\":\"&#xedc9;\"}],\"fontClass\":\"icon-common9\",\"menu\":\"论坛交流\",\"unicode\":\"&#xedc9;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common13\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xedf7;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"我的发布\",\"menuJump\":\"14\",\"tableName\":\"forum\"}],\"fontClass\":\"icon-common41\",\"menu\":\"论坛管理\",\"unicode\":\"&#xeede;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"查看\",\"查看评论\"],\"fontClass\":\"icon-common37\",\"menu\":\"宣传视频\",\"menuJump\":\"列表\",\"tableName\":\"xuanchuanshipin\",\"unicode\":\"&#xeea4;\"},{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\",\"查看评论\"],\"fontClass\":\"icon-common37\",\"menu\":\"电影推荐\",\"menuJump\":\"列表\",\"tableName\":\"dianyingtuijian\",\"unicode\":\"&#xeea4;\"},{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\",\"查看评论\"],\"fontClass\":\"icon-common37\",\"menu\":\"河湟文化\",\"menuJump\":\"列表\",\"tableName\":\"hehuangwenhua\",\"unicode\":\"&#xeea4;\"},{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"查看评论\"],\"fontClass\":\"icon-common37\",\"menu\":\"音乐推荐\",\"menuJump\":\"列表\",\"tableName\":\"yinletuijian\",\"unicode\":\"&#xeea4;\"}],\"fontClass\":\"icon-common37\",\"menu\":\"河湟文化\",\"unicode\":\"&#xeea4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"查看\",\"查看评论\"],\"fontClass\":\"icon-common43\",\"menu\":\"景点信息\",\"menuJump\":\"列表\",\"tableName\":\"jingdianxinxi\",\"unicode\":\"&#xef27;\"}],\"fontClass\":\"icon-common43\",\"menu\":\"景点信息\",\"unicode\":\"&#xef27;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common9\",\"menu\":\"论坛交流\",\"menuJump\":\"列表\",\"tableName\":\"forum\",\"unicode\":\"&#xedc9;\"}],\"fontClass\":\"icon-common9\",\"menu\":\"论坛交流\",\"unicode\":\"&#xedc9;\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `neirongleixing`
--

DROP TABLE IF EXISTS `neirongleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `neirongleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `neirongleixing` varchar(200) DEFAULT NULL COMMENT '内容类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='内容类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `neirongleixing`
--

LOCK TABLES `neirongleixing` WRITE;
/*!40000 ALTER TABLE `neirongleixing` DISABLE KEYS */;
INSERT INTO `neirongleixing` VALUES (81,'2024-03-24 12:52:26','内容类型1'),(82,'2024-03-24 12:52:26','内容类型2'),(83,'2024-03-24 12:52:27','内容类型3'),(84,'2024-03-24 12:52:27','内容类型4'),(85,'2024-03-24 12:52:27','内容类型5'),(86,'2024-03-24 12:52:27','内容类型6');
/*!40000 ALTER TABLE `neirongleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='公告资讯';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (31,'2024-03-24 12:52:26','青花瓷','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起','file/newsPicture1.jpg','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起， 隔江千万里，在瓶底书前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起， 晕开了局，如传世的青花瓷自顾自美丽，你眼带笑意，色白花青的锦鲤跃然于碗底，临摹宋体落款时却惦记着你，你隐藏在窑烧里千年的秘密，极细腻犹如绣花针落地，帘外芭蕉惹骤雨门环惹铜绿，而我路过那江南小镇惹了你，在泼墨山水画里，你从墨色深处被隐去，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天色等烟雨 ，而我在等你，月色被打捞起， 晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起 ，晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意。'),(32,'2024-03-24 12:52:26','理想三旬','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在','file/newsPicture2.jpg','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在，青春又醉倒在，籍籍无名的怀，靠嬉笑来虚度，聚散得慷慨，辗转却去不到，对的站台，如果漂泊是成长，必经的路牌，你迷醒岁月中，那贫瘠的未来，像遗憾季节里，未结果的爱，弄脏了每一页诗，吻最疼痛的告白，而风声吹到这，已不需要释怀，就老去吧，孤独别醒来，渴望的离开只是无处停摆就歌唱吧，眼睛眯起来而热泪的崩坏，只是没抵达的存在，就甜蜜地忍耐，繁星润湿窗台，光影跳动着像在，困倦里说爱，再无谓的感慨，以为明白，梦倒塌的地方，今已爬满青苔。'),(33,'2024-03-24 12:52:26','七里香','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠','file/newsPicture3.jpg','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，雨下整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，你是我唯一想要的了解，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，那饱满的稻穗幸福了这个季节，而你的脸颊像田里熟透的番茄，你突然对我说七里香的名字很美，我此刻却只想亲吻你倔强的嘴，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，是我唯一想要的了解。'),(34,'2024-03-24 12:52:26','江南','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸','file/newsPicture4.jpg','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天 抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，相信爱一天抵过永远。在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂。'),(35,'2024-03-24 12:52:26','那些你很冒险的梦','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落','file/newsPicture5.jpg','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心有多执着就加倍心痛，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，我不想放手 你松开的左手，你爱的放纵 我白不回天空，我输了 累了，但你再也 不回头，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，你真的不懂 我的爱已降落。'),(36,'2024-03-24 12:52:26','孤勇者','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望','file/newsPicture6.jpg','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望，不肯哭一场，爱你破烂的衣裳，却敢堵命运的枪，爱你和我那么像，缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，他们说 要戒了你的狂，就像擦掉了污垢，他们说 要顺台阶而上，而代价是低头，那就让我 不可 乘风，你一样骄傲着 那种孤勇，谁说对弈平凡的不算英雄，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你破烂的衣裳 却敢堵命运的枪，爱你和我那么像 缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，你的斑驳 与众不同 与众不同，你的沉默 震耳欲聋 震耳欲聋，You Are The Hero，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你来自于蛮荒 一生不借谁的光，你将造你的城邦 在废墟之上，去吗 去啊 以最卑微的梦，战吗 战啊 以最孤高的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄。');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,51,'用户账号1','yonghu','用户','67qzc7nw6x4wmgyu5vkubp910wiod9t0','2024-03-24 12:55:20','2024-03-24 13:55:20');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-03-24 12:52:27','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xuanchuanshipin`
--

DROP TABLE IF EXISTS `xuanchuanshipin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xuanchuanshipin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) DEFAULT NULL COMMENT '标题',
  `fengmian` longtext COMMENT '封面',
  `neirongleixing` varchar(200) DEFAULT NULL COMMENT '内容类型',
  `xuanchuanshipin` longtext COMMENT '宣传视频',
  `shangchuanshijian` datetime DEFAULT NULL COMMENT '上传时间',
  `thumbsupnum` int(11) DEFAULT NULL COMMENT '赞',
  `crazilynum` int(11) DEFAULT NULL COMMENT '踩',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8 COMMENT='宣传视频';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xuanchuanshipin`
--

LOCK TABLES `xuanchuanshipin` WRITE;
/*!40000 ALTER TABLE `xuanchuanshipin` DISABLE KEYS */;
INSERT INTO `xuanchuanshipin` VALUES (101,'2024-03-24 12:52:27','标题1','file/xuanchuanshipinFengmian1.jpg,file/xuanchuanshipinFengmian2.jpg,file/xuanchuanshipinFengmian3.jpg','内容类型1','','2024-03-24 20:52:27',1,1),(102,'2024-03-24 12:52:27','标题2','file/xuanchuanshipinFengmian2.jpg,file/xuanchuanshipinFengmian3.jpg,file/xuanchuanshipinFengmian4.jpg','内容类型2','','2024-03-24 20:52:27',2,2),(103,'2024-03-24 12:52:27','标题3','file/xuanchuanshipinFengmian3.jpg,file/xuanchuanshipinFengmian4.jpg,file/xuanchuanshipinFengmian5.jpg','内容类型3','','2024-03-24 20:52:27',3,3),(104,'2024-03-24 12:52:27','标题4','file/xuanchuanshipinFengmian4.jpg,file/xuanchuanshipinFengmian5.jpg,file/xuanchuanshipinFengmian6.jpg','内容类型4','','2024-03-24 20:52:27',4,4),(105,'2024-03-24 12:52:27','标题5','file/xuanchuanshipinFengmian5.jpg,file/xuanchuanshipinFengmian6.jpg,file/xuanchuanshipinFengmian7.jpg','内容类型5','','2024-03-24 20:52:27',5,5),(106,'2024-03-24 12:52:27','标题6','file/xuanchuanshipinFengmian6.jpg,file/xuanchuanshipinFengmian7.jpg,file/xuanchuanshipinFengmian8.jpg','内容类型6','','2024-03-24 20:52:27',6,6);
/*!40000 ALTER TABLE `xuanchuanshipin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yinletuijian`
--

DROP TABLE IF EXISTS `yinletuijian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yinletuijian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fengmian` longtext COMMENT '封面',
  `songname` varchar(200) NOT NULL COMMENT '歌名',
  `songfile` longtext NOT NULL COMMENT '音乐文件',
  `singer` varchar(200) NOT NULL COMMENT '歌手',
  `shangchuanshijian` datetime DEFAULT NULL COMMENT '上传时间',
  `thumbsupnum` int(11) DEFAULT NULL COMMENT '赞',
  `crazilynum` int(11) DEFAULT NULL COMMENT '踩',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8 COMMENT='音乐推荐';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yinletuijian`
--

LOCK TABLES `yinletuijian` WRITE;
/*!40000 ALTER TABLE `yinletuijian` DISABLE KEYS */;
INSERT INTO `yinletuijian` VALUES (121,'2024-03-24 12:52:27','file/yinletuijianFengmian1.jpg,file/yinletuijianFengmian2.jpg,file/yinletuijianFengmian3.jpg','歌名1','','歌手1','2024-03-24 20:52:27',1,1),(122,'2024-03-24 12:52:27','file/yinletuijianFengmian2.jpg,file/yinletuijianFengmian3.jpg,file/yinletuijianFengmian4.jpg','歌名2','','歌手2','2024-03-24 20:52:27',2,2),(123,'2024-03-24 12:52:27','file/yinletuijianFengmian3.jpg,file/yinletuijianFengmian4.jpg,file/yinletuijianFengmian5.jpg','歌名3','','歌手3','2024-03-24 20:52:27',3,3),(124,'2024-03-24 12:52:27','file/yinletuijianFengmian4.jpg,file/yinletuijianFengmian5.jpg,file/yinletuijianFengmian6.jpg','歌名4','','歌手4','2024-03-24 20:52:27',4,4),(125,'2024-03-24 12:52:27','file/yinletuijianFengmian5.jpg,file/yinletuijianFengmian6.jpg,file/yinletuijianFengmian7.jpg','歌名5','','歌手5','2024-03-24 20:52:27',5,5),(126,'2024-03-24 12:52:27','file/yinletuijianFengmian6.jpg,file/yinletuijianFengmian7.jpg,file/yinletuijianFengmian8.jpg','歌名6','','歌手6','2024-03-24 20:52:27',6,6);
/*!40000 ALTER TABLE `yinletuijian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `yonghumima` varchar(200) NOT NULL COMMENT '用户密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `dianhuahaoma` varchar(200) DEFAULT NULL COMMENT '电话号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (51,'2024-03-24 12:52:26','用户账号1','123456','用户姓名1','file/yonghuTouxiang1.jpg','男','19819881111'),(52,'2024-03-24 12:52:26','用户账号2','123456','用户姓名2','file/yonghuTouxiang2.jpg','男','19819881112'),(53,'2024-03-24 12:52:26','用户账号3','123456','用户姓名3','file/yonghuTouxiang3.jpg','男','19819881113'),(54,'2024-03-24 12:52:26','用户账号4','123456','用户姓名4','file/yonghuTouxiang4.jpg','男','19819881114'),(55,'2024-03-24 12:52:26','用户账号5','123456','用户姓名5','file/yonghuTouxiang5.jpg','男','19819881115'),(56,'2024-03-24 12:52:26','用户账号6','123456','用户姓名6','file/yonghuTouxiang6.jpg','男','19819881116');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-03-24 21:55:22
