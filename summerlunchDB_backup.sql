CREATE DATABASE  IF NOT EXISTS "summerlunchDB" /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `summerlunchDB`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: mysql-29bc9beb-abbagail-d4f5.a.aivencloud.com    Database: summerlunchDB
-- ------------------------------------------------------
-- Server version	8.4.13

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '16209659-fccc-11f1-89a1-fa4e45af054d:1-16,
2c34c60d-94a3-11f1-95e0-dac35e392208:1-275,
2d22fa3a-7025-11f1-aadc-26d84bbbd7e3:1-477,
65c454e9-c006-11f1-9aeb-7e012ef4bec1:1-18,
6c546b3f-6f31-11f1-8c62-16309d1e3d5e:1-19,
d371f7e0-6f40-11f1-90d6-fac78c0f64d2:1-15,
fb2225b4-6d8f-11f1-bd1a-52c35998617c:1-47';

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `recipient_id` int NOT NULL,
  `attendance_date` date NOT NULL,
  PRIMARY KEY (`recipient_id`,`attendance_date`),
  CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`recipient_id`) REFERENCES `recipients` (`recipient_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES (1,'2026-06-15'),(1,'2026-06-29'),(1,'2026-06-30'),(1,'2026-07-08'),(2,'2026-06-15'),(2,'2026-06-29'),(2,'2026-06-30'),(4,'2026-06-17'),(5,'2026-06-18'),(5,'2026-06-30'),(5,'2026-07-08'),(6,'2026-06-19'),(6,'2026-06-29'),(6,'2026-06-30'),(6,'2026-07-06'),(7,'2026-06-22'),(7,'2026-07-06'),(8,'2026-06-22'),(9,'2026-06-23'),(10,'2026-06-24'),(11,'2026-06-25'),(11,'2026-06-29'),(11,'2026-06-30'),(11,'2026-07-06'),(11,'2026-07-08'),(11,'2026-09-28'),(12,'2026-06-26'),(13,'2026-06-26'),(14,'2026-06-26'),(14,'2026-07-01'),(15,'2026-06-26');
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `item_name` varchar(100) NOT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  `expire_date` date DEFAULT NULL,
  `shelf_stable` tinyint(1) NOT NULL DEFAULT '0',
  `category` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory`
--

LOCK TABLES `inventory` WRITE;
/*!40000 ALTER TABLE `inventory` DISABLE KEYS */;
INSERT INTO `inventory` VALUES (6,'Red Seedless Grapes (Lbs)',30,'2026-08-12',0,'fruit'),(10,'Apple Juice Boxes (6oz)',300,'2027-02-14',1,'drink'),(15,'Animal Crackers (Large Tubs)',12,'2026-12-25',1,'sweet'),(20,'White Bread (Loaves)',12,'2026-08-04',0,'sandwich'),(21,'Sliced Turkey (Lbs)',15,'2026-08-02',0,'sandwich'),(22,'Black Forest Ham (Lbs)',12,'2026-08-03',0,'sandwich'),(23,'American Cheese (Slices)',26,'2026-08-05',0,'sandwich'),(24,'Peanut Butter (Jars)',8,NULL,1,'sandwich'),(26,'Apples',80,'2026-08-06',0,'fruit'),(27,'Bananas',45,'2026-08-02',0,'fruit'),(28,'Peach Cups',72,NULL,1,'fruit'),(29,'Baby Carrots (Bags)',35,'2026-08-04',0,'vegetable'),(30,'Celery Sticks',30,'2026-08-03',0,'vegetable'),(31,'Yogurt',120,'2026-08-04',0,'dairy'),(33,'Apple Juice Boxes',90,NULL,1,'drink'),(34,'Orange Juice Boxes',60,NULL,1,'drink'),(35,'Chocolate Chip Cookies',140,NULL,1,'sweet'),(36,'Brownie Bites',75,NULL,1,'sweet'),(37,'Pretzels',100,NULL,1,'salty'),(38,'Baked Chips',90,NULL,1,'salty'),(39,'String Cheese',64,'2026-08-26',0,'dairy');
/*!40000 ALTER TABLE `inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu` (
  `menu_id` int NOT NULL AUTO_INCREMENT,
  `menu_date` date NOT NULL,
  `meal_name` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `estimated_recipients` int NOT NULL,
  PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (46,'2026-08-03','Turkey Lunch Special','2026-08-12 18:46:52',30),(47,'2026-08-04','Ham and Cheese Lunch Special','2026-08-12 18:46:53',30),(48,'2026-08-05','Midweek Turkey Lunch','2026-08-12 18:46:54',30),(49,'2026-08-06','Classic Ham Lunch','2026-08-12 18:46:56',30),(50,'2026-08-07','Friday Finale Lunch','2026-08-12 18:46:57',30);
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_ingredients`
--

DROP TABLE IF EXISTS `menu_ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_ingredients` (
  `menu_ingredient_id` int NOT NULL AUTO_INCREMENT,
  `menu_item_id` int NOT NULL,
  `item_id` int DEFAULT NULL,
  `ingredient_name` varchar(100) NOT NULL,
  `req_quant` decimal(10,2) NOT NULL,
  `unit` varchar(30) NOT NULL,
  PRIMARY KEY (`menu_ingredient_id`),
  KEY `menu_item_id` (`menu_item_id`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `menu_ingredients_ibfk_1` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`menu_item_id`) ON DELETE CASCADE,
  CONSTRAINT `menu_ingredients_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `inventory` (`item_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=247 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_ingredients`
--

LOCK TABLES `menu_ingredients` WRITE;
/*!40000 ALTER TABLE `menu_ingredients` DISABLE KEYS */;
INSERT INTO `menu_ingredients` VALUES (204,256,20,'White Bread (Loaves)',2.50,'loaves'),(205,256,21,'Sliced Turkey (Lbs)',3.00,'lbs'),(206,257,27,'Bananas',30.00,'pieces'),(207,258,30,'Celery Sticks',30.00,'servings'),(208,259,31,'Yogurt',30.00,'cups'),(209,260,34,'Orange Juice Boxes',30.00,'boxes'),(210,261,35,'Chocolate Chip Cookies',30.00,'cookies'),(211,262,38,'Baked Chips',30.00,'bags'),(212,263,20,'White Bread (Loaves)',2.50,'loaves'),(213,263,22,'Black Forest Ham (Lbs)',3.00,'lbs'),(214,263,23,'American Cheese (Slices)',26.00,'slices'),(215,263,NULL,'American Cheese (Slices)',4.00,'slices'),(216,264,26,'Apples',30.00,'pieces'),(217,265,29,'Baby Carrots (Bags)',30.00,'bags'),(218,266,31,'Yogurt',30.00,'cups'),(219,267,10,'Apple Juice Boxes (6oz)',30.00,'boxes'),(220,268,36,'Brownie Bites',30.00,'pieces'),(221,269,37,'Pretzels',30.00,'bags'),(222,270,20,'White Bread (Loaves)',2.50,'loaves'),(223,270,21,'Sliced Turkey (Lbs)',3.00,'lbs'),(224,271,6,'Red Seedless Grapes (Lbs)',5.00,'lbs'),(225,272,NULL,'Cucumber Slices',30.00,'servings'),(226,273,31,'Yogurt',30.00,'cups'),(227,274,34,'Orange Juice Boxes',30.00,'boxes'),(228,275,15,'Animal Crackers (Large Tubs)',1.00,'tubs'),(229,276,38,'Baked Chips',30.00,'bags'),(230,277,20,'White Bread (Loaves)',2.50,'loaves'),(231,277,22,'Black Forest Ham (Lbs)',3.00,'lbs'),(232,278,28,'Peach Cups',30.00,'cups'),(233,279,NULL,'Cherry Tomatoes',30.00,'servings'),(234,280,31,'Yogurt',30.00,'cups'),(235,281,33,'Apple Juice Boxes',30.00,'boxes'),(236,282,35,'Chocolate Chip Cookies',30.00,'cookies'),(237,283,37,'Pretzels',30.00,'bags'),(238,284,20,'White Bread (Loaves)',2.00,'loaves'),(239,284,NULL,'White Bread (Loaves)',0.50,'loaves'),(240,284,21,'Sliced Turkey (Lbs)',3.00,'lbs'),(241,285,26,'Apples',30.00,'pieces'),(242,286,NULL,'Sugar Snap Peas',30.00,'servings'),(243,287,39,'String Cheese',30.00,'sticks'),(244,288,10,'Apple Juice Boxes (6oz)',30.00,'boxes'),(245,289,36,'Brownie Bites',30.00,'pieces'),(246,290,38,'Baked Chips',30.00,'bags');
/*!40000 ALTER TABLE `menu_ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_items`
--

DROP TABLE IF EXISTS `menu_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_items` (
  `menu_item_id` int NOT NULL AUTO_INCREMENT,
  `menu_id` int NOT NULL,
  `item_id` int DEFAULT NULL,
  `category` varchar(50) NOT NULL,
  `menu_item_name` varchar(100) NOT NULL,
  `req_quant` decimal(10,2) NOT NULL,
  `unit` varchar(30) NOT NULL,
  PRIMARY KEY (`menu_item_id`),
  KEY `menu_id` (`menu_id`),
  KEY `item_id` (`item_id`),
  CONSTRAINT `menu_items_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `menu` (`menu_id`) ON DELETE CASCADE,
  CONSTRAINT `menu_items_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `inventory` (`item_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=291 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_items`
--

LOCK TABLES `menu_items` WRITE;
/*!40000 ALTER TABLE `menu_items` DISABLE KEYS */;
INSERT INTO `menu_items` VALUES (256,46,NULL,'sandwich','Turkey Sandwich',30.00,'servings'),(257,46,27,'fruit','Fresh Bananas',30.00,'servings'),(258,46,30,'vegetable','Celery Sticks',30.00,'servings'),(259,46,31,'dairy','Yogurt Cup',30.00,'servings'),(260,46,34,'drink','Orange Juice',30.00,'servings'),(261,46,35,'sweet','Chocolate Chip Cookies',30.00,'servings'),(262,46,38,'salty','Baked Chips',30.00,'servings'),(263,47,NULL,'sandwich','Ham and Cheese Sandwich',30.00,'servings'),(264,47,26,'fruit','Fresh Apples',30.00,'servings'),(265,47,29,'vegetable','Baby Carrots',30.00,'servings'),(266,47,31,'dairy','Yogurt Cup',30.00,'servings'),(267,47,10,'drink','Apple Juice',30.00,'servings'),(268,47,36,'sweet','Brownie Bites',30.00,'servings'),(269,47,37,'salty','Pretzels',30.00,'servings'),(270,48,NULL,'sandwich','Turkey Sandwich',30.00,'servings'),(271,48,6,'fruit','Red Seedless Grapes',30.00,'servings'),(272,48,NULL,'vegetable','Cucumber Slices',30.00,'servings'),(273,48,31,'dairy','Yogurt Cup',30.00,'servings'),(274,48,34,'drink','Orange Juice',30.00,'servings'),(275,48,15,'sweet','Animal Crackers',30.00,'servings'),(276,48,38,'salty','Baked Chips',30.00,'servings'),(277,49,NULL,'sandwich','Ham Sandwich',30.00,'servings'),(278,49,28,'fruit','Peach Cups',30.00,'servings'),(279,49,NULL,'vegetable','Cherry Tomatoes',30.00,'servings'),(280,49,31,'dairy','Yogurt Cup',30.00,'servings'),(281,49,33,'drink','Apple Juice',30.00,'servings'),(282,49,35,'sweet','Chocolate Chip Cookies',30.00,'servings'),(283,49,37,'salty','Pretzels',30.00,'servings'),(284,50,NULL,'sandwich','Turkey Sandwich',30.00,'servings'),(285,50,26,'fruit','Fresh Apples',30.00,'servings'),(286,50,NULL,'vegetable','Sugar Snap Peas',30.00,'servings'),(287,50,39,'dairy','String Cheese',30.00,'servings'),(288,50,10,'drink','Apple Juice',30.00,'servings'),(289,50,36,'sweet','Brownie Bites',30.00,'servings'),(290,50,38,'salty','Baked Chips',30.00,'servings');
/*!40000 ALTER TABLE `menu_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipients`
--

DROP TABLE IF EXISTS `recipients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipients` (
  `recipient_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `age` int NOT NULL,
  `guardian_fname` varchar(50) DEFAULT NULL,
  `guardian_lname` varchar(50) DEFAULT NULL,
  `contact` varchar(50) NOT NULL,
  `allergies` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`recipient_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipients`
--

LOCK TABLES `recipients` WRITE;
/*!40000 ALTER TABLE `recipients` DISABLE KEYS */;
INSERT INTO `recipients` VALUES (1,'John','Doe',11,'Robert','Doe','301-555-9876','Peanuts'),(2,'Jane','Doe',9,'Robert','Doe','301-555-9876',''),(4,'Tommy','Smith',12,'Mary','Smith','301-555-8765','Dairy'),(5,'Lily','Davis',9,'Linda','Davis','301-555-6543',''),(6,'Marcus','Davis',13,'Linda','Davis','301-555-6543','None'),(7,'Ella','Garcia',11,'Barbara','Garcia','301-555-4321','Tree nuts'),(8,'Noah','Garcia',8,'Barbara','Garcia','301-555-4321',''),(9,'Liam','Martinez',9,'Jennifer','Martinez','301-555-1098',''),(10,'Sophia','Martinez',12,'Jennifer','Martinez','301-555-1098',''),(11,'Olivia','Andersons',17,'Williams','Anderson','240-555-0197','Strawberries and nut'),(12,'Lucas','Taylor',11,'David','Taylor','301-555-9182',''),(13,'Ava','Thomas',10,'Richard','Thomas','301-555-8273',''),(14,'Ethan','Moore',12,'Joseph','Moore','240-555-7364',''),(15,'Mia','Jackson',9,'Susan','Jackson','301-555-6455','Gluten'),(17,'test123','rice',13,'Abbagail','','5555555555','nut');
/*!40000 ALTER TABLE `recipients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shopping_list`
--

DROP TABLE IF EXISTS `shopping_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shopping_list` (
  `shopping_item_id` int NOT NULL AUTO_INCREMENT,
  `menu_id` int NOT NULL,
  `shopping_item_name` varchar(100) NOT NULL,
  `needed_quant` decimal(10,2) NOT NULL,
  `unit` varchar(30) NOT NULL,
  `in_stock` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`shopping_item_id`),
  KEY `menu_id` (`menu_id`),
  CONSTRAINT `shopping_list_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `menu` (`menu_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shopping_list`
--

LOCK TABLES `shopping_list` WRITE;
/*!40000 ALTER TABLE `shopping_list` DISABLE KEYS */;
INSERT INTO `shopping_list` VALUES (5,46,'American Cheese (Slices)',4.00,'slices',0,'2026-08-12 18:51:41'),(6,46,'Cherry Tomatoes',30.00,'servings',0,'2026-08-12 18:51:41'),(7,46,'Cucumber Slices',30.00,'servings',0,'2026-08-12 18:51:41'),(8,46,'Sugar Snap Peas',30.00,'servings',0,'2026-08-12 18:51:41'),(9,46,'White Bread (Loaves)',0.50,'loaves',0,'2026-08-12 18:51:41');
/*!40000 ALTER TABLE `shopping_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `volunteers`
--

DROP TABLE IF EXISTS `volunteers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `volunteers` (
  `volunteer_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `contact` varchar(50) NOT NULL,
  `has_keys` tinyint(1) NOT NULL DEFAULT '0',
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `is_approved` tinyint(1) NOT NULL DEFAULT '0',
  `is_admin` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`volunteer_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `volunteers`
--

LOCK TABLES `volunteers` WRITE;
/*!40000 ALTER TABLE `volunteers` DISABLE KEYS */;
INSERT INTO `volunteers` VALUES (1,'Admin','Test','5555555555',1,'admin_slp','$2y$10$INFUdmuelOZ7rvh1fWZ1o.kkRE1DJ7nfMPtlDmbspXBFfoZEsNybG',1,1),(2,'test','Tester','5555555555',1,'john','$2y$10$yoQJPA.EICn8CNni2OzZ..Z7wfIpr735e7OqhI//gKfkVXv6Qu6lu',1,0),(3,'mike','Flinn','5555555555',1,'mFlinn','$2y$10$.h7lByhuzWfqWTxF5FNdPee/9HvBUDYZZjfjcOd0s6C4owHbIHHXq',1,0),(4,'test','Tester','5555555555',0,'tester123','$2y$10$kODlkelnVqDB4y/k48YH8O13RIztzhX7Tf7ssxjlzdeCeERERq0Ty',0,0),(5,'jane','test','5555555555',1,'test','$2y$10$2C87YUGTH/sQxKBGXNIJ8Opezb4Yhn07zBpsQw/UBQoCMHS4ZT3xa',1,0);
/*!40000 ALTER TABLE `volunteers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'summerlunchDB'
--
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-20 18:26:29
