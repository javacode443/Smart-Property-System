-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl58280108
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
-- Current Database: `cl58280108`
--

/*!40000 DROP DATABASE IF EXISTS `cl58280108`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl58280108` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl58280108`;

--
-- Table structure for table `aboutus`
--

DROP TABLE IF EXISTS `aboutus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aboutus` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `subtitle` varchar(200) DEFAULT NULL COMMENT '副标题',
  `content` longtext NOT NULL COMMENT '内容',
  `picture1` longtext COMMENT '图片1',
  `picture2` longtext COMMENT '图片2',
  `picture3` longtext COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='物业信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aboutus`
--

LOCK TABLES `aboutus` WRITE;
/*!40000 ALTER TABLE `aboutus` DISABLE KEYS */;
INSERT INTO `aboutus` VALUES (1,'2024-03-08 10:00:06','发展历程','DEVELOPMENT HISTORY','让我掉下眼泪的，不止昨夜的酒，让我依依不舍的，不止你的温柔，余路还要走多久，你攥着我的手，让我感到为难的，是挣扎的自由，分别总是在九月，回忆是思念的愁，深秋嫩绿的垂柳，亲吻着我额头，在那座阴雨的小城里，我从未忘记你，成都 带不走的 只有你，和我在成都的街头走一走，直到所有的灯都熄灭了也不停留，你会挽着我的衣袖，我会把手揣进裤兜，走到玉林路的尽头，坐在小酒馆的门口，分别总是在九月，回忆是思念的愁，深秋嫩绿的垂柳，亲吻着我额头，在那座阴雨的小城里，我从未忘记你，成都 带不走的 只有你，和我在成都的街头走一走，直到所有的灯都熄灭了也不停留，你会挽着我的衣袖，我会把手揣进裤兜，走到玉林路的尽头，坐在小酒馆的门口，和我在成都的街头走一走，直到所有的灯都熄灭了也不停留，和我在成都的街头走一走，直到所有的灯都熄灭了也不停留，你会挽着我的衣袖，我会把手揣进裤兜，走到玉林路的尽头，走过小酒馆的门口，和我在成都的街头走一走，直到所有的灯都熄灭了也不停留。','file/aboutusPicture1.jpg','file/aboutusPicture2.jpg','file/aboutusPicture3.jpg');
/*!40000 ALTER TABLE `aboutus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `baoxiu`
--

DROP TABLE IF EXISTS `baoxiu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `baoxiu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `baoxiubiaoti` varchar(200) DEFAULT NULL COMMENT '报修标题',
  `baoxiumiaoshu` longtext COMMENT '报修描述',
  `baoxiuzhuangtai` varchar(200) DEFAULT NULL COMMENT '报修状态',
  `youxianji` varchar(200) DEFAULT NULL COMMENT '优先级',
  `baoxiushijian` datetime DEFAULT NULL COMMENT '报修时间',
  `tupian` longtext COMMENT '图片',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) DEFAULT NULL COMMENT '手机',
  `zhuzhi` varchar(200) DEFAULT NULL COMMENT '住址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8 COMMENT='报修';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `baoxiu`
--

LOCK TABLES `baoxiu` WRITE;
/*!40000 ALTER TABLE `baoxiu` DISABLE KEYS */;
INSERT INTO `baoxiu` VALUES (101,'2024-03-08 10:00:06','报修标题1','报修描述1','已办结','紧急','2024-03-08 18:00:06','file/baoxiuTupian1.jpg,file/baoxiuTupian2.jpg,file/baoxiuTupian3.jpg','账号1','姓名1','手机1','住址1'),(102,'2024-03-08 10:00:06','报修标题2','报修描述2','已办结','紧急','2024-03-08 18:00:06','file/baoxiuTupian2.jpg,file/baoxiuTupian3.jpg,file/baoxiuTupian4.jpg','账号2','姓名2','手机2','住址2'),(103,'2024-03-08 10:00:06','报修标题3','报修描述3','已办结','紧急','2024-03-08 18:00:06','file/baoxiuTupian3.jpg,file/baoxiuTupian4.jpg,file/baoxiuTupian5.jpg','账号3','姓名3','手机3','住址3'),(104,'2024-03-08 10:00:06','报修标题4','报修描述4','已办结','紧急','2024-03-08 18:00:06','file/baoxiuTupian4.jpg,file/baoxiuTupian5.jpg,file/baoxiuTupian6.jpg','账号4','姓名4','手机4','住址4'),(105,'2024-03-08 10:00:06','报修标题5','报修描述5','已办结','紧急','2024-03-08 18:00:06','file/baoxiuTupian5.jpg,file/baoxiuTupian6.jpg,file/baoxiuTupian7.jpg','账号5','姓名5','手机5','住址5'),(106,'2024-03-08 10:00:06','报修标题6','报修描述6','已办结','紧急','2024-03-08 18:00:06','file/baoxiuTupian6.jpg,file/baoxiuTupian7.jpg,file/baoxiuTupian8.jpg','账号6','姓名6','手机6','住址6');
/*!40000 ALTER TABLE `baoxiu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `adminid` bigint(20) DEFAULT NULL COMMENT '管理员id',
  `ask` longtext COMMENT '提问内容',
  `reply` longtext COMMENT '回复内容',
  `isreply` int(11) DEFAULT NULL COMMENT '是否回复',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='客服聊天';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
INSERT INTO `chat` VALUES (31,'2024-03-08 10:00:06',1,'提问内容1','回复内容1',1,1),(32,'2024-03-08 10:00:06',2,'提问内容2','回复内容2',2,2),(33,'2024-03-08 10:00:06',3,'提问内容3','回复内容3',3,3),(34,'2024-03-08 10:00:06',4,'提问内容4','回复内容4',4,4),(35,'2024-03-08 10:00:06',5,'提问内容5','回复内容5',5,5),(36,'2024-03-08 10:00:06',6,'提问内容6','回复内容6',6,6);
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
UNLOCK TABLES;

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
-- Table structure for table `gonggaotongzhi`
--

DROP TABLE IF EXISTS `gonggaotongzhi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gonggaotongzhi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gonggaobiaoti` varchar(200) DEFAULT NULL COMMENT '公告标题',
  `gonggaojianjie` longtext COMMENT '公告简介',
  `gonggaoxiangqing` longtext COMMENT '公告详情',
  `gonggaotupian` longtext COMMENT '公告图片',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=147 DEFAULT CHARSET=utf8 COMMENT='公告通知';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gonggaotongzhi`
--

LOCK TABLES `gonggaotongzhi` WRITE;
/*!40000 ALTER TABLE `gonggaotongzhi` DISABLE KEYS */;
INSERT INTO `gonggaotongzhi` VALUES (141,'2024-03-08 10:00:06','公告标题1','公告简介1','公告详情1','file/gonggaotongzhiGonggaotupian1.jpg,file/gonggaotongzhiGonggaotupian2.jpg,file/gonggaotongzhiGonggaotupian3.jpg','2024-03-08 18:00:06'),(142,'2024-03-08 10:00:06','公告标题2','公告简介2','公告详情2','file/gonggaotongzhiGonggaotupian2.jpg,file/gonggaotongzhiGonggaotupian3.jpg,file/gonggaotongzhiGonggaotupian4.jpg','2024-03-08 18:00:06'),(143,'2024-03-08 10:00:06','公告标题3','公告简介3','公告详情3','file/gonggaotongzhiGonggaotupian3.jpg,file/gonggaotongzhiGonggaotupian4.jpg,file/gonggaotongzhiGonggaotupian5.jpg','2024-03-08 18:00:06'),(144,'2024-03-08 10:00:06','公告标题4','公告简介4','公告详情4','file/gonggaotongzhiGonggaotupian4.jpg,file/gonggaotongzhiGonggaotupian5.jpg,file/gonggaotongzhiGonggaotupian6.jpg','2024-03-08 18:00:06'),(145,'2024-03-08 10:00:06','公告标题5','公告简介5','公告详情5','file/gonggaotongzhiGonggaotupian5.jpg,file/gonggaotongzhiGonggaotupian6.jpg,file/gonggaotongzhiGonggaotupian7.jpg','2024-03-08 18:00:06'),(146,'2024-03-08 10:00:06','公告标题6','公告简介6','公告详情6','file/gonggaotongzhiGonggaotupian6.jpg,file/gonggaotongzhiGonggaotupian7.jpg,file/gonggaotongzhiGonggaotupian8.jpg','2024-03-08 18:00:06');
/*!40000 ALTER TABLE `gonggaotongzhi` ENABLE KEYS */;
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
INSERT INTO `menu` VALUES (1,'2024-03-08 10:00:06','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"签到信息\",\"menuJump\":\"列表\",\"tableName\":\"qiandaoxinxi\"}],\"fontClass\":\"icon-common41\",\"menu\":\"签到管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"社区活动报名\",\"menuJump\":\"列表\",\"tableName\":\"shequhuodongbaoming\"}],\"fontClass\":\"icon-common44\",\"menu\":\"社区活动报名管理\",\"unicode\":\"&#xef28;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"社区活动\",\"menuJump\":\"列表\",\"tableName\":\"shequhuodong\"}],\"fontClass\":\"icon-common49\",\"menu\":\"社区活动管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"维修信息\",\"menuJump\":\"列表\",\"tableName\":\"weixiuxinxi\"}],\"fontClass\":\"icon-common34\",\"menu\":\"维修信息管理\",\"unicode\":\"&#xee85;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\",\"删除\",\"维修完成\"],\"menu\":\"报修\",\"menuJump\":\"列表\",\"tableName\":\"baoxiu\"}],\"fontClass\":\"icon-common39\",\"menu\":\"报修管理\",\"unicode\":\"&#xeeba;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"取消投票\",\"menuJump\":\"列表\",\"tableName\":\"quxiaotoupiao\"}],\"fontClass\":\"icon-common3\",\"menu\":\"取消投票管理\",\"unicode\":\"&#xeda5;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"我的投票\",\"menuJump\":\"列表\",\"tableName\":\"wodetoupiao\"}],\"fontClass\":\"icon-common41\",\"menu\":\"我的投票管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"投票信息\",\"menuJump\":\"列表\",\"tableName\":\"toupiaoxinxi\"}],\"fontClass\":\"icon-common9\",\"menu\":\"投票信息管理\",\"unicode\":\"&#xedc9;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"资讯类型\",\"menuJump\":\"列表\",\"tableName\":\"zixunleixing\"}],\"fontClass\":\"icon-common36\",\"menu\":\"资讯类型管理\",\"unicode\":\"&#xee9f;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"资讯\",\"menuJump\":\"列表\",\"tableName\":\"zixun\"}],\"fontClass\":\"icon-common47\",\"menu\":\"资讯管理\",\"unicode\":\"&#xef63;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"客服聊天\",\"menuJump\":\"列表\",\"tableName\":\"chat\"}],\"fontClass\":\"icon-common7\",\"menu\":\"客服聊天管理\",\"unicode\":\"&#xedb4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"业主\",\"menuJump\":\"列表\",\"tableName\":\"yezhu\"}],\"fontClass\":\"icon-common13\",\"menu\":\"业主管理\",\"unicode\":\"&#xedf7;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"}],\"fontClass\":\"icon-common23\",\"menu\":\"管理员管理\",\"unicode\":\"&#xee05;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"公告通知\",\"menuJump\":\"列表\",\"tableName\":\"gonggaotongzhi\"}],\"fontClass\":\"icon-common2\",\"menu\":\"公告通知管理\",\"unicode\":\"&#xeda4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common10\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xedd1;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-chat--fill\",\"menu\":\"资讯\",\"menuJump\":\"列表\",\"tableName\":\"zixun\",\"unicode\":\"&#xeddb;\"}],\"fontClass\":\"icon-chat--fill\",\"menu\":\"资讯\",\"unicode\":\"&#xeddb;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"投票\",\"查看\",\"取消投票\"],\"fontClass\":\"icon-bar-chart--fill\",\"menu\":\"投票信息\",\"menuJump\":\"列表\",\"tableName\":\"toupiaoxinxi\",\"unicode\":\"&#xedb0;\"}],\"fontClass\":\"icon-bar-chart--fill\",\"menu\":\"投票信息\",\"unicode\":\"&#xedb0;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"报名\",\"查看\"],\"fontClass\":\"icon-sun-fill\",\"menu\":\"社区活动\",\"menuJump\":\"列表\",\"tableName\":\"shequhuodong\",\"unicode\":\"&#xefab;\"}],\"fontClass\":\"icon-sun-fill\",\"menu\":\"社区活动\",\"unicode\":\"&#xefab;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-edit--fill\",\"menu\":\"报修\",\"menuJump\":\"列表\",\"tableName\":\"baoxiu\",\"unicode\":\"&#xedf8;\"}],\"fontClass\":\"icon-edit--fill\",\"menu\":\"报事报修\",\"unicode\":\"&#xedf8;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"取消投票\"],\"fontClass\":\"icon-bar-chart-box-fill\",\"menu\":\"我的投票\",\"menuJump\":\"列表\",\"tableName\":\"wodetoupiao\",\"unicode\":\"&#xedb2;\"}],\"fontClass\":\"icon-bar-chart-box-fill\",\"menu\":\"投票管理\",\"unicode\":\"&#xedb2;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"签到信息\",\"menuJump\":\"列表\",\"tableName\":\"qiandaoxinxi\"}],\"fontClass\":\"icon-common41\",\"menu\":\"签到管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"删除\",\"签到\"],\"menu\":\"社区活动报名\",\"menuJump\":\"列表\",\"tableName\":\"shequhuodongbaoming\"}],\"fontClass\":\"icon-common44\",\"menu\":\"社区活动报名管理\",\"unicode\":\"&#xef28;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"报修\",\"menuJump\":\"列表\",\"tableName\":\"baoxiu\"}],\"fontClass\":\"icon-common39\",\"menu\":\"报修管理\",\"unicode\":\"&#xeeba;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"取消投票\",\"menuJump\":\"列表\",\"tableName\":\"quxiaotoupiao\"}],\"fontClass\":\"icon-common3\",\"menu\":\"取消投票管理\",\"unicode\":\"&#xeda5;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"我的投票\",\"menuJump\":\"列表\",\"tableName\":\"wodetoupiao\"}],\"fontClass\":\"icon-common41\",\"menu\":\"我的投票管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\",\"删除\",\"新增\"],\"menu\":\"客服聊天\",\"menuJump\":\"列表\",\"tableName\":\"chat\"}],\"fontClass\":\"icon-common7\",\"menu\":\"客服聊天管理\",\"unicode\":\"&#xedb4;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-chat--fill\",\"menu\":\"资讯\",\"menuJump\":\"列表\",\"tableName\":\"zixun\",\"unicode\":\"&#xeddb;\"}],\"fontClass\":\"icon-chat--fill\",\"menu\":\"资讯\",\"unicode\":\"&#xeddb;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"投票\",\"查看\",\"取消投票\"],\"fontClass\":\"icon-bar-chart--fill\",\"menu\":\"投票信息\",\"menuJump\":\"列表\",\"tableName\":\"toupiaoxinxi\",\"unicode\":\"&#xedb0;\"}],\"fontClass\":\"icon-bar-chart--fill\",\"menu\":\"投票信息\",\"unicode\":\"&#xedb0;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"报名\",\"查看\"],\"fontClass\":\"icon-sun-fill\",\"menu\":\"社区活动\",\"menuJump\":\"列表\",\"tableName\":\"shequhuodong\",\"unicode\":\"&#xefab;\"}],\"fontClass\":\"icon-sun-fill\",\"menu\":\"社区活动\",\"unicode\":\"&#xefab;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-edit--fill\",\"menu\":\"报修\",\"menuJump\":\"列表\",\"tableName\":\"baoxiu\",\"unicode\":\"&#xedf8;\"}],\"fontClass\":\"icon-edit--fill\",\"menu\":\"报事报修\",\"unicode\":\"&#xedf8;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-keyboard\",\"buttons\":[\"取消投票\"],\"fontClass\":\"icon-bar-chart-box-fill\",\"menu\":\"我的投票\",\"menuJump\":\"列表\",\"tableName\":\"wodetoupiao\",\"unicode\":\"&#xedb2;\"}],\"fontClass\":\"icon-bar-chart-box-fill\",\"menu\":\"投票管理\",\"unicode\":\"&#xedb2;\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"业主\",\"tableName\":\"yezhu\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qiandaoxinxi`
--

DROP TABLE IF EXISTS `qiandaoxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qiandaoxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongbiaoti` varchar(200) DEFAULT NULL COMMENT '活动标题',
  `huodongshijian` varchar(200) DEFAULT NULL COMMENT '活动时间',
  `huodongdidian` varchar(200) DEFAULT NULL COMMENT '活动地点',
  `jubanzhe` varchar(200) DEFAULT NULL COMMENT '举办者',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) DEFAULT NULL COMMENT '手机',
  `qiandaoshijian` datetime DEFAULT NULL COMMENT '签到时间',
  `tupian` longtext COMMENT '图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8 COMMENT='签到信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qiandaoxinxi`
--

LOCK TABLES `qiandaoxinxi` WRITE;
/*!40000 ALTER TABLE `qiandaoxinxi` DISABLE KEYS */;
INSERT INTO `qiandaoxinxi` VALUES (131,'2024-03-08 10:00:06','活动标题1','活动时间1','活动地点1','举办者1','账号1','姓名1','手机1','2024-03-08 18:00:06','file/qiandaoxinxiTupian1.jpg,file/qiandaoxinxiTupian2.jpg,file/qiandaoxinxiTupian3.jpg'),(132,'2024-03-08 10:00:06','活动标题2','活动时间2','活动地点2','举办者2','账号2','姓名2','手机2','2024-03-08 18:00:06','file/qiandaoxinxiTupian2.jpg,file/qiandaoxinxiTupian3.jpg,file/qiandaoxinxiTupian4.jpg'),(133,'2024-03-08 10:00:06','活动标题3','活动时间3','活动地点3','举办者3','账号3','姓名3','手机3','2024-03-08 18:00:06','file/qiandaoxinxiTupian3.jpg,file/qiandaoxinxiTupian4.jpg,file/qiandaoxinxiTupian5.jpg'),(134,'2024-03-08 10:00:06','活动标题4','活动时间4','活动地点4','举办者4','账号4','姓名4','手机4','2024-03-08 18:00:06','file/qiandaoxinxiTupian4.jpg,file/qiandaoxinxiTupian5.jpg,file/qiandaoxinxiTupian6.jpg'),(135,'2024-03-08 10:00:06','活动标题5','活动时间5','活动地点5','举办者5','账号5','姓名5','手机5','2024-03-08 18:00:06','file/qiandaoxinxiTupian5.jpg,file/qiandaoxinxiTupian6.jpg,file/qiandaoxinxiTupian7.jpg'),(136,'2024-03-08 10:00:06','活动标题6','活动时间6','活动地点6','举办者6','账号6','姓名6','手机6','2024-03-08 18:00:06','file/qiandaoxinxiTupian6.jpg,file/qiandaoxinxiTupian7.jpg,file/qiandaoxinxiTupian8.jpg');
/*!40000 ALTER TABLE `qiandaoxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quxiaotoupiao`
--

DROP TABLE IF EXISTS `quxiaotoupiao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quxiaotoupiao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `toupiaobiaoti` varchar(200) DEFAULT NULL COMMENT '投票标题',
  `toupiaomiaoshu` longtext COMMENT '投票描述',
  `kaishishijian` datetime DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` datetime DEFAULT NULL COMMENT '结束时间',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) DEFAULT NULL COMMENT '手机',
  `toupiaoshu` int(11) DEFAULT NULL COMMENT '投票数',
  `quxiaotoupiaoshijian` datetime DEFAULT NULL COMMENT '取消投票时间',
  `tupian` longtext COMMENT '图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8 COMMENT='取消投票';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quxiaotoupiao`
--

LOCK TABLES `quxiaotoupiao` WRITE;
/*!40000 ALTER TABLE `quxiaotoupiao` DISABLE KEYS */;
INSERT INTO `quxiaotoupiao` VALUES (91,'2024-03-08 10:00:06','投票标题1','投票描述1','2024-03-08 18:00:06','2024-03-08 18:00:06','账号1','姓名1','手机1',1,'2024-03-08 18:00:06','file/quxiaotoupiaoTupian1.jpg,file/quxiaotoupiaoTupian2.jpg,file/quxiaotoupiaoTupian3.jpg'),(92,'2024-03-08 10:00:06','投票标题2','投票描述2','2024-03-08 18:00:06','2024-03-08 18:00:06','账号2','姓名2','手机2',2,'2024-03-08 18:00:06','file/quxiaotoupiaoTupian2.jpg,file/quxiaotoupiaoTupian3.jpg,file/quxiaotoupiaoTupian4.jpg'),(93,'2024-03-08 10:00:06','投票标题3','投票描述3','2024-03-08 18:00:06','2024-03-08 18:00:06','账号3','姓名3','手机3',3,'2024-03-08 18:00:06','file/quxiaotoupiaoTupian3.jpg,file/quxiaotoupiaoTupian4.jpg,file/quxiaotoupiaoTupian5.jpg'),(94,'2024-03-08 10:00:06','投票标题4','投票描述4','2024-03-08 18:00:06','2024-03-08 18:00:06','账号4','姓名4','手机4',4,'2024-03-08 18:00:06','file/quxiaotoupiaoTupian4.jpg,file/quxiaotoupiaoTupian5.jpg,file/quxiaotoupiaoTupian6.jpg'),(95,'2024-03-08 10:00:06','投票标题5','投票描述5','2024-03-08 18:00:06','2024-03-08 18:00:06','账号5','姓名5','手机5',5,'2024-03-08 18:00:06','file/quxiaotoupiaoTupian5.jpg,file/quxiaotoupiaoTupian6.jpg,file/quxiaotoupiaoTupian7.jpg'),(96,'2024-03-08 10:00:06','投票标题6','投票描述6','2024-03-08 18:00:06','2024-03-08 18:00:06','账号6','姓名6','手机6',6,'2024-03-08 18:00:06','file/quxiaotoupiaoTupian6.jpg,file/quxiaotoupiaoTupian7.jpg,file/quxiaotoupiaoTupian8.jpg');
/*!40000 ALTER TABLE `quxiaotoupiao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shequhuodong`
--

DROP TABLE IF EXISTS `shequhuodong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shequhuodong` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongbiaoti` varchar(200) DEFAULT NULL COMMENT '活动标题',
  `shequhuodongmiaoshu` longtext COMMENT '社区活动描述',
  `huodongshijian` datetime DEFAULT NULL COMMENT '活动时间',
  `huodongdidian` varchar(200) DEFAULT NULL COMMENT '活动地点',
  `renshu` int(11) DEFAULT NULL COMMENT '人数',
  `jubanzhe` varchar(200) DEFAULT NULL COMMENT '举办者',
  `baomingkaishishijian` datetime DEFAULT NULL COMMENT '报名开始时间',
  `baomingjieshushijian` datetime DEFAULT NULL COMMENT '报名结束时间',
  `quxiaoguize` varchar(200) DEFAULT NULL COMMENT '取消规则',
  `tupian` longtext COMMENT '图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8 COMMENT='社区活动';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shequhuodong`
--

LOCK TABLES `shequhuodong` WRITE;
/*!40000 ALTER TABLE `shequhuodong` DISABLE KEYS */;
INSERT INTO `shequhuodong` VALUES (111,'2024-03-08 10:00:06','活动标题1','社区活动描述1','2024-03-08 18:00:06','活动地点1',1,'举办者1','2024-03-08 18:00:06','2024-03-08 18:00:06','取消规则1','file/shequhuodongTupian1.jpg,file/shequhuodongTupian2.jpg,file/shequhuodongTupian3.jpg'),(112,'2024-03-08 10:00:06','活动标题2','社区活动描述2','2024-03-08 18:00:06','活动地点2',2,'举办者2','2024-03-08 18:00:06','2024-03-08 18:00:06','取消规则2','file/shequhuodongTupian2.jpg,file/shequhuodongTupian3.jpg,file/shequhuodongTupian4.jpg'),(113,'2024-03-08 10:00:06','活动标题3','社区活动描述3','2024-03-08 18:00:06','活动地点3',3,'举办者3','2024-03-08 18:00:06','2024-03-08 18:00:06','取消规则3','file/shequhuodongTupian3.jpg,file/shequhuodongTupian4.jpg,file/shequhuodongTupian5.jpg'),(114,'2024-03-08 10:00:06','活动标题4','社区活动描述4','2024-03-08 18:00:06','活动地点4',4,'举办者4','2024-03-08 18:00:06','2024-03-08 18:00:06','取消规则4','file/shequhuodongTupian4.jpg,file/shequhuodongTupian5.jpg,file/shequhuodongTupian6.jpg'),(115,'2024-03-08 10:00:06','活动标题5','社区活动描述5','2024-03-08 18:00:06','活动地点5',5,'举办者5','2024-03-08 18:00:06','2024-03-08 18:00:06','取消规则5','file/shequhuodongTupian5.jpg,file/shequhuodongTupian6.jpg,file/shequhuodongTupian7.jpg'),(116,'2024-03-08 10:00:06','活动标题6','社区活动描述6','2024-03-08 18:00:06','活动地点6',6,'举办者6','2024-03-08 18:00:06','2024-03-08 18:00:06','取消规则6','file/shequhuodongTupian6.jpg,file/shequhuodongTupian7.jpg,file/shequhuodongTupian8.jpg');
/*!40000 ALTER TABLE `shequhuodong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shequhuodongbaoming`
--

DROP TABLE IF EXISTS `shequhuodongbaoming`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shequhuodongbaoming` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongbiaoti` varchar(200) DEFAULT NULL COMMENT '活动标题',
  `huodongshijian` varchar(200) DEFAULT NULL COMMENT '活动时间',
  `huodongdidian` varchar(200) DEFAULT NULL COMMENT '活动地点',
  `renshu` int(11) DEFAULT NULL COMMENT '人数',
  `jubanzhe` varchar(200) DEFAULT NULL COMMENT '举办者',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) DEFAULT NULL COMMENT '手机',
  `baomingshijian` datetime DEFAULT NULL COMMENT '报名时间',
  `qiandaozhuangtai` varchar(200) DEFAULT NULL COMMENT '签到状态',
  `tupian` longtext COMMENT '图片',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8 COMMENT='社区活动报名';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shequhuodongbaoming`
--

LOCK TABLES `shequhuodongbaoming` WRITE;
/*!40000 ALTER TABLE `shequhuodongbaoming` DISABLE KEYS */;
INSERT INTO `shequhuodongbaoming` VALUES (121,'2024-03-08 10:00:06','活动标题1','活动时间1','活动地点1',1,'举办者1','账号1','姓名1','手机1','2024-03-08 18:00:06','已签到','file/shequhuodongbaomingTupian1.jpg,file/shequhuodongbaomingTupian2.jpg,file/shequhuodongbaomingTupian3.jpg',1,1),(122,'2024-03-08 10:00:06','活动标题2','活动时间2','活动地点2',2,'举办者2','账号2','姓名2','手机2','2024-03-08 18:00:06','已签到','file/shequhuodongbaomingTupian2.jpg,file/shequhuodongbaomingTupian3.jpg,file/shequhuodongbaomingTupian4.jpg',2,2),(123,'2024-03-08 10:00:06','活动标题3','活动时间3','活动地点3',3,'举办者3','账号3','姓名3','手机3','2024-03-08 18:00:06','已签到','file/shequhuodongbaomingTupian3.jpg,file/shequhuodongbaomingTupian4.jpg,file/shequhuodongbaomingTupian5.jpg',3,3),(124,'2024-03-08 10:00:06','活动标题4','活动时间4','活动地点4',4,'举办者4','账号4','姓名4','手机4','2024-03-08 18:00:06','已签到','file/shequhuodongbaomingTupian4.jpg,file/shequhuodongbaomingTupian5.jpg,file/shequhuodongbaomingTupian6.jpg',4,4),(125,'2024-03-08 10:00:06','活动标题5','活动时间5','活动地点5',5,'举办者5','账号5','姓名5','手机5','2024-03-08 18:00:06','已签到','file/shequhuodongbaomingTupian5.jpg,file/shequhuodongbaomingTupian6.jpg,file/shequhuodongbaomingTupian7.jpg',5,5),(126,'2024-03-08 10:00:06','活动标题6','活动时间6','活动地点6',6,'举办者6','账号6','姓名6','手机6','2024-03-08 18:00:06','已签到','file/shequhuodongbaomingTupian6.jpg,file/shequhuodongbaomingTupian7.jpg,file/shequhuodongbaomingTupian8.jpg',6,6);
/*!40000 ALTER TABLE `shequhuodongbaoming` ENABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `toupiaoxinxi`
--

DROP TABLE IF EXISTS `toupiaoxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `toupiaoxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `toupiaobiaoti` varchar(200) DEFAULT NULL COMMENT '投票标题',
  `toupiaomiaoshu` longtext COMMENT '投票描述',
  `toupiaoshu` varchar(200) DEFAULT NULL COMMENT '投票数',
  `kaishishijian` datetime DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` datetime DEFAULT NULL COMMENT '结束时间',
  `tupian` longtext COMMENT '图片',
  `zhuangtai` varchar(200) DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8 COMMENT='投票信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `toupiaoxinxi`
--

LOCK TABLES `toupiaoxinxi` WRITE;
/*!40000 ALTER TABLE `toupiaoxinxi` DISABLE KEYS */;
INSERT INTO `toupiaoxinxi` VALUES (71,'2024-03-08 10:00:06','投票标题1','投票描述1','0','2024-03-08 18:00:06','2024-03-08 18:00:06','file/toupiaoxinxiTupian1.jpg,file/toupiaoxinxiTupian2.jpg,file/toupiaoxinxiTupian3.jpg','已投票'),(72,'2024-03-08 10:00:06','投票标题2','投票描述2','0','2024-03-08 18:00:06','2024-03-08 18:00:06','file/toupiaoxinxiTupian2.jpg,file/toupiaoxinxiTupian3.jpg,file/toupiaoxinxiTupian4.jpg','已投票'),(73,'2024-03-08 10:00:06','投票标题3','投票描述3','0','2024-03-08 18:00:06','2024-03-08 18:00:06','file/toupiaoxinxiTupian3.jpg,file/toupiaoxinxiTupian4.jpg,file/toupiaoxinxiTupian5.jpg','已投票'),(74,'2024-03-08 10:00:06','投票标题4','投票描述4','0','2024-03-08 18:00:06','2024-03-08 18:00:06','file/toupiaoxinxiTupian4.jpg,file/toupiaoxinxiTupian5.jpg,file/toupiaoxinxiTupian6.jpg','已投票'),(75,'2024-03-08 10:00:06','投票标题5','投票描述5','0','2024-03-08 18:00:06','2024-03-08 18:00:06','file/toupiaoxinxiTupian5.jpg,file/toupiaoxinxiTupian6.jpg,file/toupiaoxinxiTupian7.jpg','已投票'),(76,'2024-03-08 10:00:06','投票标题6','投票描述6','0','2024-03-08 18:00:06','2024-03-08 18:00:06','file/toupiaoxinxiTupian6.jpg,file/toupiaoxinxiTupian7.jpg,file/toupiaoxinxiTupian8.jpg','已投票');
/*!40000 ALTER TABLE `toupiaoxinxi` ENABLE KEYS */;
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
INSERT INTO `users` VALUES (1,'2024-03-08 10:00:06','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weixiuxinxi`
--

DROP TABLE IF EXISTS `weixiuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weixiuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `baoxiubiaoti` varchar(200) DEFAULT NULL COMMENT '报修标题',
  `baoxiushijian` datetime DEFAULT NULL COMMENT '报修时间',
  `weixiushijian` datetime DEFAULT NULL COMMENT '维修时间',
  `tupian` longtext COMMENT '图片',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `zhuzhi` varchar(200) DEFAULT NULL COMMENT '住址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=157 DEFAULT CHARSET=utf8 COMMENT='维修信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weixiuxinxi`
--

LOCK TABLES `weixiuxinxi` WRITE;
/*!40000 ALTER TABLE `weixiuxinxi` DISABLE KEYS */;
INSERT INTO `weixiuxinxi` VALUES (151,'2024-03-08 10:00:06','报修标题1','2024-03-08 18:00:06','2024-03-08 18:00:06','file/weixiuxinxiTupian1.jpg,file/weixiuxinxiTupian2.jpg,file/weixiuxinxiTupian3.jpg','姓名1','账号1','住址1'),(152,'2024-03-08 10:00:06','报修标题2','2024-03-08 18:00:06','2024-03-08 18:00:06','file/weixiuxinxiTupian2.jpg,file/weixiuxinxiTupian3.jpg,file/weixiuxinxiTupian4.jpg','姓名2','账号2','住址2'),(153,'2024-03-08 10:00:06','报修标题3','2024-03-08 18:00:06','2024-03-08 18:00:06','file/weixiuxinxiTupian3.jpg,file/weixiuxinxiTupian4.jpg,file/weixiuxinxiTupian5.jpg','姓名3','账号3','住址3'),(154,'2024-03-08 10:00:06','报修标题4','2024-03-08 18:00:06','2024-03-08 18:00:06','file/weixiuxinxiTupian4.jpg,file/weixiuxinxiTupian5.jpg,file/weixiuxinxiTupian6.jpg','姓名4','账号4','住址4'),(155,'2024-03-08 10:00:06','报修标题5','2024-03-08 18:00:06','2024-03-08 18:00:06','file/weixiuxinxiTupian5.jpg,file/weixiuxinxiTupian6.jpg,file/weixiuxinxiTupian7.jpg','姓名5','账号5','住址5'),(156,'2024-03-08 10:00:06','报修标题6','2024-03-08 18:00:06','2024-03-08 18:00:06','file/weixiuxinxiTupian6.jpg,file/weixiuxinxiTupian7.jpg,file/weixiuxinxiTupian8.jpg','姓名6','账号6','住址6');
/*!40000 ALTER TABLE `weixiuxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wodetoupiao`
--

DROP TABLE IF EXISTS `wodetoupiao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wodetoupiao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `toupiaobiaoti` varchar(200) DEFAULT NULL COMMENT '投票标题',
  `toupiaomiaoshu` longtext COMMENT '投票描述',
  `kaishishijian` datetime DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` datetime DEFAULT NULL COMMENT '结束时间',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) DEFAULT NULL COMMENT '手机',
  `toupiaoshu` int(11) DEFAULT NULL COMMENT '投票数',
  `toupiaoshijian` datetime DEFAULT NULL COMMENT '投票时间',
  `tupian` longtext COMMENT '图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='我的投票';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wodetoupiao`
--

LOCK TABLES `wodetoupiao` WRITE;
/*!40000 ALTER TABLE `wodetoupiao` DISABLE KEYS */;
INSERT INTO `wodetoupiao` VALUES (81,'2024-03-08 10:00:06','投票标题1','投票描述1','2024-03-08 18:00:06','2024-03-08 18:00:06','账号1','姓名1','手机1',1,'2024-03-08 18:00:06','file/wodetoupiaoTupian1.jpg,file/wodetoupiaoTupian2.jpg,file/wodetoupiaoTupian3.jpg'),(82,'2024-03-08 10:00:06','投票标题2','投票描述2','2024-03-08 18:00:06','2024-03-08 18:00:06','账号2','姓名2','手机2',1,'2024-03-08 18:00:06','file/wodetoupiaoTupian2.jpg,file/wodetoupiaoTupian3.jpg,file/wodetoupiaoTupian4.jpg'),(83,'2024-03-08 10:00:06','投票标题3','投票描述3','2024-03-08 18:00:06','2024-03-08 18:00:06','账号3','姓名3','手机3',1,'2024-03-08 18:00:06','file/wodetoupiaoTupian3.jpg,file/wodetoupiaoTupian4.jpg,file/wodetoupiaoTupian5.jpg'),(84,'2024-03-08 10:00:06','投票标题4','投票描述4','2024-03-08 18:00:06','2024-03-08 18:00:06','账号4','姓名4','手机4',1,'2024-03-08 18:00:06','file/wodetoupiaoTupian4.jpg,file/wodetoupiaoTupian5.jpg,file/wodetoupiaoTupian6.jpg'),(85,'2024-03-08 10:00:06','投票标题5','投票描述5','2024-03-08 18:00:06','2024-03-08 18:00:06','账号5','姓名5','手机5',1,'2024-03-08 18:00:06','file/wodetoupiaoTupian5.jpg,file/wodetoupiaoTupian6.jpg,file/wodetoupiaoTupian7.jpg'),(86,'2024-03-08 10:00:06','投票标题6','投票描述6','2024-03-08 18:00:06','2024-03-08 18:00:06','账号6','姓名6','手机6',1,'2024-03-08 18:00:06','file/wodetoupiaoTupian6.jpg,file/wodetoupiaoTupian7.jpg,file/wodetoupiaoTupian8.jpg');
/*!40000 ALTER TABLE `wodetoupiao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yezhu`
--

DROP TABLE IF EXISTS `yezhu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yezhu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(200) DEFAULT NULL COMMENT '账号',
  `mima` varchar(200) DEFAULT NULL COMMENT '密码',
  `xingming` varchar(200) DEFAULT NULL COMMENT '姓名',
  `shouji` varchar(200) DEFAULT NULL COMMENT '手机',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `touxiang` longtext COMMENT '头像',
  `zhuzhi` varchar(200) DEFAULT NULL COMMENT '住址',
  `shenfenzheng` varchar(200) DEFAULT NULL COMMENT '身份证',
  `fangchanzheng` longtext COMMENT '房产证',
  `pquestion` varchar(200) DEFAULT NULL COMMENT '密保问题',
  `panswer` varchar(200) DEFAULT NULL COMMENT '密保答案',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhanghao` (`zhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='业主';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yezhu`
--

LOCK TABLES `yezhu` WRITE;
/*!40000 ALTER TABLE `yezhu` DISABLE KEYS */;
INSERT INTO `yezhu` VALUES (41,'2024-03-08 10:00:06','账号1','123456','姓名1','19819881111','男','file/yezhuTouxiang1.jpg','住址1','441622200101010001','file/yezhuFangchanzheng1.jpg','密保问题1','密保答案1','是',''),(42,'2024-03-08 10:00:06','账号2','123456','姓名2','19819881112','男','file/yezhuTouxiang2.jpg','住址2','441622200202020002','file/yezhuFangchanzheng2.jpg','密保问题2','密保答案2','是',''),(43,'2024-03-08 10:00:06','账号3','123456','姓名3','19819881113','男','file/yezhuTouxiang3.jpg','住址3','441622200303030003','file/yezhuFangchanzheng3.jpg','密保问题3','密保答案3','是',''),(44,'2024-03-08 10:00:06','账号4','123456','姓名4','19819881114','男','file/yezhuTouxiang4.jpg','住址4','441622200404040004','file/yezhuFangchanzheng4.jpg','密保问题4','密保答案4','是',''),(45,'2024-03-08 10:00:06','账号5','123456','姓名5','19819881115','男','file/yezhuTouxiang5.jpg','住址5','441622200505050005','file/yezhuFangchanzheng5.jpg','密保问题5','密保答案5','是',''),(46,'2024-03-08 10:00:06','账号6','123456','姓名6','19819881116','男','file/yezhuTouxiang6.jpg','住址6','441622200606060006','file/yezhuFangchanzheng6.jpg','密保问题6','密保答案6','是','');
/*!40000 ALTER TABLE `yezhu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zixun`
--

DROP TABLE IF EXISTS `zixun`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zixun` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) DEFAULT NULL COMMENT '标题',
  `neirong` longtext COMMENT '内容',
  `tupian` longtext COMMENT '图片',
  `leixing` varchar(200) DEFAULT NULL COMMENT '类型',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='资讯';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zixun`
--

LOCK TABLES `zixun` WRITE;
/*!40000 ALTER TABLE `zixun` DISABLE KEYS */;
INSERT INTO `zixun` VALUES (51,'2024-03-08 10:00:06','标题1','内容1','file/zixunTupian1.jpg,file/zixunTupian2.jpg,file/zixunTupian3.jpg','类型1','2024-03-08 18:00:06'),(52,'2024-03-08 10:00:06','标题2','内容2','file/zixunTupian2.jpg,file/zixunTupian3.jpg,file/zixunTupian4.jpg','类型2','2024-03-08 18:00:06'),(53,'2024-03-08 10:00:06','标题3','内容3','file/zixunTupian3.jpg,file/zixunTupian4.jpg,file/zixunTupian5.jpg','类型3','2024-03-08 18:00:06'),(54,'2024-03-08 10:00:06','标题4','内容4','file/zixunTupian4.jpg,file/zixunTupian5.jpg,file/zixunTupian6.jpg','类型4','2024-03-08 18:00:06'),(55,'2024-03-08 10:00:06','标题5','内容5','file/zixunTupian5.jpg,file/zixunTupian6.jpg,file/zixunTupian7.jpg','类型5','2024-03-08 18:00:06'),(56,'2024-03-08 10:00:06','标题6','内容6','file/zixunTupian6.jpg,file/zixunTupian7.jpg,file/zixunTupian8.jpg','类型6','2024-03-08 18:00:06');
/*!40000 ALTER TABLE `zixun` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zixunleixing`
--

DROP TABLE IF EXISTS `zixunleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zixunleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `leixing` varchar(200) DEFAULT NULL COMMENT '类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8 COMMENT='资讯类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zixunleixing`
--

LOCK TABLES `zixunleixing` WRITE;
/*!40000 ALTER TABLE `zixunleixing` DISABLE KEYS */;
INSERT INTO `zixunleixing` VALUES (61,'2024-03-08 10:00:06','类型1'),(62,'2024-03-08 10:00:06','类型2'),(63,'2024-03-08 10:00:06','类型3'),(64,'2024-03-08 10:00:06','类型4'),(65,'2024-03-08 10:00:06','类型5'),(66,'2024-03-08 10:00:06','类型6');
/*!40000 ALTER TABLE `zixunleixing` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-03-09 14:52:41
