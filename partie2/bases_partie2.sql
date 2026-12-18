CREATE DATABASE  IF NOT EXISTS `product_datamart` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `product_datamart`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: product_datamart
-- ------------------------------------------------------
-- Server version	8.0.46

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

--
-- Table structure for table `brands`
--

DROP TABLE IF EXISTS `brands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brands` (
  `idbrands` int NOT NULL,
  `brand_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`idbrands`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brands`
--

LOCK TABLES `brands` WRITE;
/*!40000 ALTER TABLE `brands` DISABLE KEYS */;
/*!40000 ALTER TABLE `brands` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `idcategories` int NOT NULL,
  `category_name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`idcategories`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `brands_idbrands` int NOT NULL,
  `categories_idcategories` int NOT NULL,
  `stocks_idstocks` int NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `model_year` smallint NOT NULL,
  `list_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`brands_idbrands`,`categories_idcategories`,`stocks_idstocks`),
  KEY `fk_products_brands_idx` (`brands_idbrands`),
  KEY `fk_products_categories1_idx` (`categories_idcategories`),
  KEY `fk_products_stocks1_idx` (`stocks_idstocks`),
  CONSTRAINT `fk_products_brands` FOREIGN KEY (`brands_idbrands`) REFERENCES `brands` (`idbrands`),
  CONSTRAINT `fk_products_categories1` FOREIGN KEY (`categories_idcategories`) REFERENCES `categories` (`idcategories`),
  CONSTRAINT `fk_products_stocks1` FOREIGN KEY (`stocks_idstocks`) REFERENCES `stocks` (`idstocks`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stocks`
--

DROP TABLE IF EXISTS `stocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stocks` (
  `idstocks` int NOT NULL,
  `store_id` int NOT NULL,
  `Quantity` int DEFAULT NULL,
  PRIMARY KEY (`idstocks`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stocks`
--

LOCK TABLES `stocks` WRITE;
/*!40000 ALTER TABLE `stocks` DISABLE KEYS */;
/*!40000 ALTER TABLE `stocks` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 11:28:03
CREATE DATABASE  IF NOT EXISTS `production` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `production`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: production
-- ------------------------------------------------------
-- Server version	8.0.46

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

--
-- Table structure for table `brands`
--

DROP TABLE IF EXISTS `brands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brands` (
  `brand_id` int NOT NULL AUTO_INCREMENT,
  `brand_name` varchar(255) NOT NULL,
  PRIMARY KEY (`brand_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brands`
--

LOCK TABLES `brands` WRITE;
/*!40000 ALTER TABLE `brands` DISABLE KEYS */;
INSERT INTO `brands` VALUES (1,'Electra'),(2,'Haro'),(3,'Heller'),(4,'Pure Cycles'),(5,'Ritchey'),(6,'Strider'),(7,'Sun Bicycles'),(8,'Surly'),(9,'Trek');
/*!40000 ALTER TABLE `brands` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(255) NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Children Bicycles'),(2,'Comfort Bicycles'),(3,'Cruisers Bicycles'),(4,'Cyclocross Bicycles'),(5,'Electric Bikes'),(6,'Mountain Bikes'),(7,'Road Bikes');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(255) NOT NULL,
  `brand_id` int NOT NULL,
  `category_id` int NOT NULL,
  `model_year` smallint NOT NULL,
  `list_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`product_id`),
  KEY `category_id` (`category_id`),
  KEY `brand_id` (`brand_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `products_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`brand_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=322 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Trek 820 - 2016',9,6,2016,379.99),(2,'Ritchey Timberwolf Frameset - 2016',5,6,2016,749.99),(3,'Surly Wednesday Frameset - 2016',8,6,2016,999.99),(4,'Trek Fuel EX 8 29 - 2016',9,6,2016,2899.99),(5,'Heller Shagamaw Frame - 2016',3,6,2016,1320.99),(6,'Surly Ice Cream Truck Frameset - 2016',8,6,2016,469.99),(7,'Trek Slash 8 27.5 - 2016',9,6,2016,3999.99),(8,'Trek Remedy 29 Carbon Frameset - 2016',9,6,2016,1799.99),(9,'Trek Conduit+ - 2016',9,5,2016,2999.99),(10,'Surly Straggler - 2016',8,4,2016,1549.00),(11,'Surly Straggler 650b - 2016',8,4,2016,1680.99),(12,'Electra Townie Original 21D - 2016',1,3,2016,549.99),(13,'Electra Cruiser 1 (24-Inch) - 2016',1,3,2016,269.99),(14,'Electra Girl\'s Hawaii 1 (16-inch) - 2015/2016',1,3,2016,269.99),(15,'Electra Moto 1 - 2016',1,3,2016,529.99),(16,'Electra Townie Original 7D EQ - 2016',1,3,2016,599.99),(17,'Pure Cycles Vine 8-Speed - 2016',4,3,2016,429.00),(18,'Pure Cycles Western 3-Speed - Women\'s - 2015/2016',4,3,2016,449.00),(19,'Pure Cycles William 3-Speed - 2016',4,3,2016,449.00),(20,'Electra Townie Original 7D EQ - Women\'s - 2016',1,3,2016,599.99),(21,'Electra Cruiser 1 (24-Inch) - 2016',1,1,2016,269.99),(22,'Electra Girl\'s Hawaii 1 (16-inch) - 2015/2016',1,1,2016,269.99),(23,'Electra Girl\'s Hawaii 1 (20-inch) - 2015/2016',1,1,2016,299.99),(24,'Electra Townie Original 21D - 2016',1,2,2016,549.99),(25,'Electra Townie Original 7D - 2015/2016',1,2,2016,499.99),(26,'Electra Townie Original 7D EQ - 2016',1,2,2016,599.99),(27,'Surly Big Dummy Frameset - 2017',8,6,2017,999.99),(28,'Surly Karate Monkey 27.5+ Frameset - 2017',8,6,2017,2499.99),(29,'Trek X-Caliber 8 - 2017',9,6,2017,999.99),(30,'Surly Ice Cream Truck Frameset - 2017',8,6,2017,999.99),(31,'Surly Wednesday - 2017',8,6,2017,1632.99),(32,'Trek Farley Alloy Frameset - 2017',9,6,2017,469.99),(33,'Surly Wednesday Frameset - 2017',8,6,2017,469.99),(34,'Trek Session DH 27.5 Carbon Frameset - 2017',9,6,2017,469.99),(35,'Sun Bicycles Spider 3i - 2017',7,6,2017,832.99),(36,'Surly Troll Frameset - 2017',8,6,2017,832.99),(37,'Haro Flightline One ST - 2017',2,6,2017,379.99),(38,'Haro Flightline Two 26 Plus - 2017',2,6,2017,549.99),(39,'Trek Stache 5 - 2017',9,6,2017,1499.99),(40,'Trek Fuel EX 9.8 29 - 2017',9,6,2017,4999.99),(41,'Haro Shift R3 - 2017',2,6,2017,1469.99),(42,'Trek Fuel EX 5 27.5 Plus - 2017',9,6,2017,2299.99),(43,'Trek Fuel EX 9.8 27.5 Plus - 2017',9,6,2017,5299.99),(44,'Haro SR 1.1 - 2017',2,6,2017,539.99),(45,'Haro SR 1.2 - 2017',2,6,2017,869.99),(46,'Haro SR 1.3 - 2017',2,6,2017,1409.99),(47,'Trek Remedy 9.8 - 2017',9,6,2017,5299.99),(48,'Trek Emonda S 4 - 2017',9,7,2017,1499.99),(49,'Trek Domane SL 6 - 2017',9,7,2017,3499.99),(50,'Trek Silque SLR 7 Women\'s - 2017',9,7,2017,5999.99),(51,'Trek Silque SLR 8 Women\'s - 2017',9,7,2017,6499.99),(52,'Surly Steamroller - 2017',8,7,2017,875.99),(53,'Surly Ogre Frameset - 2017',8,7,2017,749.99),(54,'Trek Domane SL Disc Frameset - 2017',9,7,2017,3199.99),(55,'Trek Domane S 6 - 2017',9,7,2017,2699.99),(56,'Trek Domane SLR 6 Disc - 2017',9,7,2017,5499.99),(57,'Trek Emonda S 5 - 2017',9,7,2017,1999.99),(58,'Trek Madone 9.2 - 2017',9,7,2017,4999.99),(59,'Trek Domane S 5 Disc - 2017',9,7,2017,2599.99),(60,'Sun Bicycles ElectroLite - 2017',7,5,2017,1559.99),(61,'Trek Powerfly 8 FS Plus - 2017',9,5,2017,4999.99),(62,'Trek Boone 7 - 2017',9,4,2017,3499.99),(63,'Trek Boone Race Shop Limited - 2017',9,4,2017,3499.99),(64,'Electra Townie Original 7D - 2017',1,3,2017,489.99),(65,'Sun Bicycles Lil Bolt Type-R - 2017',7,3,2017,346.99),(66,'Sun Bicycles Revolutions 24 - 2017',7,3,2017,250.99),(67,'Sun Bicycles Revolutions 24 - Girl\'s - 2017',7,3,2017,250.99),(68,'Sun Bicycles Cruz 3 - 2017',7,3,2017,449.99),(69,'Sun Bicycles Cruz 7 - 2017',7,3,2017,416.99),(70,'Electra Amsterdam Original 3i - 2015/2017',1,3,2017,659.99),(71,'Sun Bicycles Atlas X-Type - 2017',7,3,2017,416.99),(72,'Sun Bicycles Biscayne Tandem 7 - 2017',7,3,2017,619.99),(73,'Sun Bicycles Brickell Tandem 7 - 2017',7,3,2017,749.99),(74,'Electra Cruiser Lux 1 - 2017',1,3,2017,439.99),(75,'Electra Cruiser Lux Fat Tire 1 Ladies - 2017',1,3,2017,599.99),(76,'Electra Girl\'s Hawaii 1 16\" - 2017',1,3,2017,299.99),(77,'Electra Glam Punk 3i Ladies\' - 2017',1,3,2017,799.99),(78,'Sun Bicycles Biscayne Tandem CB - 2017',7,3,2017,647.99),(79,'Sun Bicycles Boardwalk (24-inch Wheels) - 2017',7,3,2017,402.99),(80,'Sun Bicycles Brickell Tandem CB - 2017',7,3,2017,761.99),(81,'Electra Amsterdam Fashion 7i Ladies\' - 2017',1,3,2017,1099.99),(82,'Electra Amsterdam Original 3i Ladies\' - 2017',1,3,2017,659.99),(83,'Trek Boy\'s Kickster - 2015/2017',9,1,2017,149.99),(84,'Sun Bicycles Lil Kitt\'n - 2017',7,1,2017,109.99),(85,'Haro Downtown 16 - 2017',2,1,2017,329.99),(86,'Trek Girl\'s Kickster - 2017',9,1,2017,149.99),(87,'Trek Precaliber 12 Boys - 2017',9,1,2017,189.99),(88,'Trek Precaliber 12 Girls - 2017',9,1,2017,189.99),(89,'Trek Precaliber 16 Boys - 2017',9,1,2017,209.99),(90,'Trek Precaliber 16 Girls - 2017',9,1,2017,209.99),(91,'Trek Precaliber 24 (21-Speed) - Girls - 2017',9,1,2017,349.99),(92,'Haro Shredder 20 - 2017',2,1,2017,209.99),(93,'Haro Shredder 20 Girls - 2017',2,1,2017,209.99),(94,'Haro Shredder Pro 20 - 2017',2,1,2017,249.99),(95,'Electra Girl\'s Hawaii 1 16\" - 2017',1,1,2017,299.99),(96,'Electra Moto 3i (20-inch) - Boy\'s - 2017',1,1,2017,349.99),(97,'Electra Savannah 3i (20-inch) - Girl\'s - 2017',1,1,2017,349.99),(98,'Electra Straight 8 3i (20-inch) - Boy\'s - 2017',1,1,2017,489.99),(99,'Electra Sugar Skulls 1 (20-inch) - Girl\'s - 2017',1,1,2017,299.99),(100,'Electra Townie 3i EQ (20-inch) - Boys\' - 2017',1,1,2017,489.99),(101,'Electra Townie 7D (20-inch) - Boys\' - 2017',1,1,2017,339.99),(102,'Electra Townie Original 7D - 2017',1,2,2017,489.99),(103,'Sun Bicycles Streamway 3 - 2017',7,2,2017,551.99),(104,'Sun Bicycles Streamway - 2017',7,2,2017,481.99),(105,'Sun Bicycles Streamway 7 - 2017',7,2,2017,533.99),(106,'Sun Bicycles Cruz 3 - 2017',7,2,2017,449.99),(107,'Sun Bicycles Cruz 7 - 2017',7,2,2017,416.99),(108,'Sun Bicycles Cruz 3 - Women\'s - 2017',7,2,2017,449.99),(109,'Sun Bicycles Cruz 7 - Women\'s - 2017',7,2,2017,416.99),(110,'Sun Bicycles Drifter 7 - 2017',7,2,2017,470.99),(111,'Sun Bicycles Drifter 7 - Women\'s - 2017',7,2,2017,470.99),(112,'Trek 820 - 2018',9,6,2018,379.99),(113,'Trek Marlin 5 - 2018',9,6,2018,489.99),(114,'Trek Marlin 6 - 2018',9,6,2018,579.99),(115,'Trek Fuel EX 8 29 - 2018',9,6,2018,3199.99),(116,'Trek Marlin 7 - 2017/2018',9,6,2018,749.99),(117,'Trek Ticket S Frame - 2018',9,6,2018,1469.99),(118,'Trek X-Caliber 8 - 2018',9,6,2018,999.99),(119,'Trek Kids\' Neko - 2018',9,6,2018,469.99),(120,'Trek Fuel EX 7 29 - 2018',9,6,2018,2499.99),(121,'Surly Krampus Frameset - 2018',8,6,2018,2499.99),(122,'Surly Troll Frameset - 2018',8,6,2018,2499.99),(123,'Trek Farley Carbon Frameset - 2018',9,6,2018,999.99),(124,'Surly Krampus - 2018',8,6,2018,1499.00),(125,'Trek Kids\' Dual Sport - 2018',9,6,2018,469.99),(126,'Surly Big Fat Dummy Frameset - 2018',8,6,2018,469.99),(127,'Surly Pack Rat Frameset - 2018',8,6,2018,469.99),(128,'Surly ECR 27.5 - 2018',8,6,2018,1899.00),(129,'Trek X-Caliber 7 - 2018',9,6,2018,919.99),(130,'Trek Stache Carbon Frameset - 2018',9,6,2018,919.99),(131,'Heller Bloodhound Trail - 2018',3,6,2018,2599.00),(132,'Trek Procal AL Frameset - 2018',9,6,2018,1499.99),(133,'Trek Procaliber Frameset - 2018',9,6,2018,1499.99),(134,'Trek Remedy 27.5 C Frameset - 2018',9,6,2018,1499.99),(135,'Trek X-Caliber Frameset - 2018',9,6,2018,1499.99),(136,'Trek Procaliber 6 - 2018',9,6,2018,1799.99),(137,'Heller Shagamaw GX1 - 2018',3,6,2018,2599.00),(138,'Trek Fuel EX 5 Plus - 2018',9,6,2018,2249.99),(139,'Trek Remedy 7 27.5 - 2018',9,6,2018,2999.99),(140,'Trek Remedy 9.8 27.5 - 2018',9,6,2018,4999.99),(141,'Trek Stache 5 - 2018',9,6,2018,1599.99),(142,'Trek Fuel EX 8 29 XT - 2018',9,6,2018,3199.99),(143,'Trek Domane ALR 3 - 2018',9,7,2018,1099.99),(144,'Trek Domane ALR 4 Disc - 2018',9,7,2018,1549.99),(145,'Trek Domane ALR 5 Disc - 2018',9,7,2018,1799.99),(146,'Trek Domane SLR 6 - 2018',9,7,2018,4999.99),(147,'Trek Domane ALR 5 Gravel - 2018',9,7,2018,1799.99),(148,'Trek Domane SL 8 Disc - 2018',9,7,2018,5499.99),(149,'Trek Domane SLR 8 Disc - 2018',9,7,2018,7499.99),(150,'Trek Emonda SL 7 - 2018',9,7,2018,4499.99),(151,'Trek Domane ALR 4 Disc Women\'s - 2018',9,7,2018,1549.99),(152,'Trek Domane SL 5 Disc Women\'s - 2018',9,7,2018,2499.99),(153,'Trek Domane SL 7 Women\'s - 2018',9,7,2018,4999.99),(154,'Trek Domane SLR 6 Disc Women\'s - 2018',9,7,2018,5499.99),(155,'Trek Domane SLR 9 Disc - 2018',9,7,2018,11999.99),(156,'Trek Domane SL Frameset - 2018',9,7,2018,6499.99),(157,'Trek Domane SL Frameset Women\'s - 2018',9,7,2018,6499.99),(158,'Trek CrossRip 1 - 2018',9,7,2018,959.99),(159,'Trek Emonda ALR 6 - 2018',9,7,2018,2299.99),(160,'Trek Emonda SLR 6 - 2018',9,7,2018,4499.99),(161,'Surly ECR - 2018',8,7,2018,1899.00),(162,'Trek Emonda SL 6 Disc - 2018',9,7,2018,2999.99),(163,'Surly Pack Rat - 2018',8,7,2018,1349.00),(164,'Surly Straggler 650b - 2018',8,7,2018,1549.00),(165,'Trek 1120 - 2018',9,7,2018,2499.99),(166,'Trek Domane AL 2 Women\'s - 2018',9,7,2018,749.99),(167,'Surly ECR Frameset - 2018',8,7,2018,749.99),(168,'Surly Straggler - 2018',8,7,2018,1549.00),(169,'Trek Emonda SLR 8 - 2018',9,7,2018,6499.99),(170,'Trek CrossRip 2 - 2018',9,7,2018,1299.99),(171,'Trek Domane SL 6 - 2018',9,7,2018,3199.99),(172,'Trek Domane ALR Disc Frameset - 2018',9,7,2018,3199.99),(173,'Trek Domane ALR Frameset - 2018',9,7,2018,3199.99),(174,'Trek Domane SLR Disc Frameset - 2018',9,7,2018,3199.99),(175,'Trek Domane SLR Frameset - 2018',9,7,2018,3199.99),(176,'Trek Madone 9 Frameset - 2018',9,7,2018,3199.99),(177,'Trek Domane SLR 6 Disc - 2018',9,7,2018,5499.99),(178,'Trek Domane AL 2 - 2018',9,7,2018,749.99),(179,'Trek Domane AL 3 - 2018',9,7,2018,919.99),(180,'Trek Domane AL 3 Women\'s - 2018',9,7,2018,919.99),(181,'Trek Domane SL 5 - 2018',9,7,2018,2199.99),(182,'Trek Domane SL 5 Disc - 2018',9,7,2018,2499.99),(183,'Trek Domane SL 5 Women\'s - 2018',9,7,2018,2199.99),(184,'Trek Domane SL 6 Disc - 2018',9,7,2018,3499.99),(185,'Trek Conduit+ - 2018',9,5,2018,2799.99),(186,'Trek CrossRip+ - 2018',9,5,2018,4499.99),(187,'Trek Neko+ - 2018',9,5,2018,2799.99),(188,'Trek XM700+ Lowstep - 2018',9,5,2018,3499.99),(189,'Trek Lift+ Lowstep - 2018',9,5,2018,2799.99),(190,'Trek Dual Sport+ - 2018',9,5,2018,2799.99),(191,'Electra Loft Go! 8i - 2018',1,5,2018,2799.99),(192,'Electra Townie Go! 8i - 2017/2018',1,5,2018,2599.99),(193,'Trek Lift+ - 2018',9,5,2018,2799.99),(194,'Trek XM700+ - 2018',9,5,2018,3499.99),(195,'Electra Townie Go! 8i Ladies\' - 2018',1,5,2018,2599.99),(196,'Trek Verve+ - 2018',9,5,2018,2299.99),(197,'Trek Verve+ Lowstep - 2018',9,5,2018,2299.99),(198,'Electra Townie Commute Go! - 2018',1,5,2018,2999.99),(199,'Electra Townie Commute Go! Ladies\' - 2018',1,5,2018,2999.99),(200,'Trek Powerfly 5 - 2018',9,5,2018,3499.99),(201,'Trek Powerfly 5 FS - 2018',9,5,2018,4499.99),(202,'Trek Powerfly 5 Women\'s - 2018',9,5,2018,3499.99),(203,'Trek Powerfly 7 FS - 2018',9,5,2018,4999.99),(204,'Trek Super Commuter+ 7 - 2018',9,5,2018,3599.99),(205,'Trek Super Commuter+ 8S - 2018',9,5,2018,4999.99),(206,'Trek Boone 5 Disc - 2018',9,4,2018,3299.99),(207,'Trek Boone 7 Disc - 2018',9,4,2018,3999.99),(208,'Trek Crockett 5 Disc - 2018',9,4,2018,1799.99),(209,'Trek Crockett 7 Disc - 2018',9,4,2018,2999.99),(210,'Surly Straggler - 2018',8,4,2018,1549.00),(211,'Surly Straggler 650b - 2018',8,4,2018,1549.00),(212,'Electra Townie Original 21D - 2018',1,3,2018,559.99),(213,'Electra Cruiser 1 - 2016/2017/2018',1,3,2018,269.99),(214,'Electra Tiger Shark 3i - 2018',1,3,2018,899.99),(215,'Electra Queen of Hearts 3i - 2018',1,3,2018,749.99),(216,'Electra Super Moto 8i - 2018',1,3,2018,899.99),(217,'Electra Straight 8 3i - 2018',1,3,2018,909.99),(218,'Electra Cruiser 7D - 2016/2017/2018',1,3,2018,319.99),(219,'Electra Moto 3i - 2018',1,3,2018,639.99),(220,'Electra Cruiser 1 Ladies\' - 2018',1,3,2018,269.99),(221,'Electra Cruiser 7D Ladies\' - 2016/2018',1,3,2018,319.99),(222,'Electra Cruiser 1 Tall - 2016/2018',1,3,2018,269.99),(223,'Electra Cruiser Lux 3i - 2018',1,3,2018,529.99),(224,'Electra Cruiser Lux 7D - 2018',1,3,2018,479.99),(225,'Electra Delivery 3i - 2016/2017/2018',1,3,2018,959.99),(226,'Electra Townie Original 21D EQ - 2017/2018',1,3,2018,679.99),(227,'Electra Cruiser 7D (24-Inch) Ladies\' - 2016/2018',1,3,2018,319.99),(228,'Electra Cruiser 7D Tall - 2016/2018',1,3,2018,319.99),(229,'Electra Cruiser Lux 1 - 2016/2018',1,3,2018,429.99),(230,'Electra Cruiser Lux 1 Ladies\' - 2018',1,3,2018,429.99),(231,'Electra Cruiser Lux 3i Ladies\' - 2018',1,3,2018,529.99),(232,'Electra Cruiser Lux 7D Ladies\' - 2018',1,3,2018,479.99),(233,'Electra Cruiser Lux Fat Tire 7D - 2018',1,3,2018,639.99),(234,'Electra Daydreamer 3i Ladies\' - 2018',1,3,2018,899.99),(235,'Electra Koa 3i Ladies\' - 2018',1,3,2018,899.99),(236,'Electra Morningstar 3i Ladies\' - 2018',1,3,2018,749.99),(237,'Electra Relic 3i - 2018',1,3,2018,849.99),(238,'Electra Townie Balloon 8D EQ - 2016/2017/2018',1,3,2018,749.99),(239,'Electra Townie Balloon 8D EQ Ladies\' - 2016/2017/2018',1,3,2018,749.99),(240,'Electra Townie Commute 27D Ladies - 2018',1,3,2018,899.99),(241,'Electra Townie Commute 8D - 2018',1,3,2018,749.99),(242,'Electra Townie Commute 8D Ladies\' - 2018',1,3,2018,699.99),(243,'Electra Townie Original 21D EQ Ladies\' - 2018',1,3,2018,679.99),(244,'Electra Townie Original 21D Ladies\' - 2018',1,3,2018,559.99),(245,'Electra Townie Original 3i EQ - 2017/2018',1,3,2018,659.99),(246,'Electra Townie Original 3i EQ Ladies\' - 2018',1,3,2018,639.99),(247,'Electra Townie Original 7D EQ - 2018',1,3,2018,599.99),(248,'Electra Townie Original 7D EQ Ladies\' - 2017/2018',1,3,2018,599.99),(249,'Electra White Water 3i - 2018',1,3,2018,749.99),(250,'Electra Townie Go! 8i - 2017/2018',1,3,2018,2599.99),(251,'Electra Townie Commute Go! - 2018',1,3,2018,2999.99),(252,'Electra Townie Commute Go! Ladies\' - 2018',1,3,2018,2999.99),(253,'Electra Townie Go! 8i Ladies\' - 2018',1,3,2018,2599.99),(254,'Electra Townie Balloon 3i EQ - 2017/2018',1,3,2018,749.99),(255,'Electra Townie Balloon 7i EQ Ladies\' - 2017/2018',1,3,2018,899.99),(256,'Electra Townie Commute 27D - 2018',1,3,2018,899.99),(257,'Electra Amsterdam Fashion 3i Ladies\' - 2017/2018',1,3,2018,899.99),(258,'Electra Amsterdam Royal 8i - 2017/2018',1,3,2018,1259.90),(259,'Electra Amsterdam Royal 8i Ladies - 2018',1,3,2018,1199.99),(260,'Electra Townie Balloon 3i EQ Ladies\' - 2018',1,3,2018,799.99),(261,'Electra Townie Balloon 7i EQ - 2018',1,3,2018,899.99),(262,'Trek MT 201 - 2018',9,1,2018,249.99),(263,'Strider Classic 12 Balance Bike - 2018',6,1,2018,89.99),(264,'Strider Sport 16 - 2018',6,1,2018,249.99),(265,'Strider Strider 20 Sport - 2018',6,1,2018,289.99),(266,'Trek Superfly 20 - 2018',9,1,2018,399.99),(267,'Trek Precaliber 12 Girl\'s - 2018',9,1,2018,199.99),(268,'Trek Kickster - 2018',9,1,2018,159.99),(269,'Trek Precaliber 12 Boy\'s - 2018',9,1,2018,199.99),(270,'Trek Precaliber 16 Boy\'s - 2018',9,1,2018,209.99),(271,'Trek Precaliber 16 Girl\'s - 2018',9,1,2018,209.99),(272,'Trek Precaliber 20 6-speed Boy\'s - 2018',9,1,2018,289.99),(273,'Trek Precaliber 20 6-speed Girl\'s - 2018',9,1,2018,289.99),(274,'Trek Precaliber 20 Boy\'s - 2018',9,1,2018,229.99),(275,'Trek Precaliber 20 Girl\'s - 2018',9,1,2018,229.99),(276,'Trek Precaliber 24 (7-Speed) - Boys - 2018',9,1,2018,319.99),(277,'Trek Precaliber 24 21-speed Boy\'s - 2018',9,1,2018,369.99),(278,'Trek Precaliber 24 21-speed Girl\'s - 2018',9,1,2018,369.99),(279,'Trek Precaliber 24 7-speed Girl\'s - 2018',9,1,2018,319.99),(280,'Trek Superfly 24 - 2017/2018',9,1,2018,489.99),(281,'Electra Cruiser 7D (24-Inch) Ladies\' - 2016/2018',1,1,2018,319.99),(282,'Electra Cyclosaurus 1 (16-inch) - Boy\'s - 2018',1,1,2018,279.99),(283,'Electra Heartchya 1 (20-inch) - Girl\'s - 2018',1,1,2018,319.99),(284,'Electra Savannah 1 (20-inch) - Girl\'s - 2018',1,1,2018,319.99),(285,'Electra Soft Serve 1 (16-inch) - Girl\'s - 2018',1,1,2018,279.99),(286,'Electra Starship 1 16\" - 2018',1,1,2018,279.99),(287,'Electra Straight 8 1 (16-inch) - Boy\'s - 2018',1,1,2018,279.99),(288,'Electra Straight 8 1 (20-inch) - Boy\'s - 2018',1,1,2018,389.99),(289,'Electra Superbolt 1 20\" - 2018',1,1,2018,319.99),(290,'Electra Superbolt 3i 20\" - 2018',1,1,2018,369.99),(291,'Electra Sweet Ride 1 (20-inch) - Girl\'s - 2018',1,1,2018,319.99),(292,'Electra Sweet Ride 3i (20-inch) - Girls\' - 2018',1,1,2018,369.99),(293,'Electra Tiger Shark 1 (20-inch) - Boys\' - 2018',1,1,2018,319.99),(294,'Electra Tiger Shark 3i (20-inch) - Boys\' - 2018',1,1,2018,369.99),(295,'Electra Treasure 1 20\" - 2018',1,1,2018,319.99),(296,'Electra Treasure 3i 20\" - 2018',1,1,2018,369.99),(297,'Electra Under-The-Sea 1 16\" - 2018',1,1,2018,279.99),(298,'Electra Water Lily 1 (16-inch) - Girl\'s - 2018',1,1,2018,279.99),(299,'Electra Townie Original 21D - 2018',1,2,2018,559.99),(300,'Electra Townie Balloon 3i EQ Ladies\' - 2018',1,2,2018,799.99),(301,'Electra Townie Balloon 7i EQ - 2018',1,2,2018,899.99),(302,'Electra Townie Original 1 - 2018',1,2,2018,449.99),(303,'Electra Townie Go! 8i - 2017/2018',1,2,2018,2599.99),(304,'Electra Townie Original 21D EQ - 2017/2018',1,2,2018,679.99),(305,'Electra Townie Balloon 3i EQ - 2017/2018',1,2,2018,749.99),(306,'Electra Townie Balloon 7i EQ Ladies\' - 2017/2018',1,2,2018,899.99),(307,'Electra Townie Balloon 8D EQ - 2016/2017/2018',1,2,2018,749.99),(308,'Electra Townie Balloon 8D EQ Ladies\' - 2016/2017/2018',1,2,2018,749.99),(309,'Electra Townie Commute 27D - 2018',1,2,2018,899.99),(310,'Electra Townie Commute 27D Ladies - 2018',1,2,2018,899.99),(311,'Electra Townie Commute 8D - 2018',1,2,2018,749.99),(312,'Electra Townie Commute 8D Ladies\' - 2018',1,2,2018,699.99),(313,'Electra Townie Original 1 Ladies\' - 2018',1,2,2018,449.99),(314,'Electra Townie Original 21D EQ Ladies\' - 2018',1,2,2018,679.99),(315,'Electra Townie Original 21D Ladies\' - 2018',1,2,2018,559.99),(316,'Trek Checkpoint ALR 4 Women\'s - 2019',9,7,2019,1699.99),(317,'Trek Checkpoint ALR 5 - 2019',9,7,2019,1999.99),(318,'Trek Checkpoint ALR 5 Women\'s - 2019',9,7,2019,1999.99),(319,'Trek Checkpoint SL 5 Women\'s - 2019',9,7,2019,2799.99),(320,'Trek Checkpoint SL 6 - 2019',9,7,2019,3799.99),(321,'Trek Checkpoint ALR Frameset - 2019',9,7,2019,3199.99);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stocks`
--

DROP TABLE IF EXISTS `stocks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stocks` (
  `stock_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`stock_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `stocks_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=940 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stocks`
--

LOCK TABLES `stocks` WRITE;
/*!40000 ALTER TABLE `stocks` DISABLE KEYS */;
INSERT INTO `stocks` VALUES (1,1,1,27),(2,1,2,5),(3,1,3,6),(4,1,4,23),(5,1,5,22),(6,1,6,0),(7,1,7,8),(8,1,8,0),(9,1,9,11),(10,1,10,15),(11,1,11,8),(12,1,12,16),(13,1,13,13),(14,1,14,8),(15,1,15,3),(16,1,16,4),(17,1,17,2),(18,1,18,16),(19,1,19,4),(20,1,20,26),(21,1,21,24),(22,1,22,29),(23,1,23,9),(24,1,24,10),(25,1,25,10),(26,1,26,16),(27,1,27,21),(28,1,28,20),(29,1,29,13),(30,1,30,30),(31,1,31,2),(32,1,32,0),(33,1,33,10),(34,1,34,2),(35,1,35,18),(36,1,36,26),(37,1,37,12),(38,1,38,13),(39,1,39,2),(40,1,40,24),(41,1,41,10),(42,1,42,0),(43,1,43,2),(44,1,44,1),(45,1,45,15),(46,1,46,19),(47,1,47,21),(48,1,48,5),(49,1,49,8),(50,1,50,29),(51,1,51,2),(52,1,52,18),(53,1,53,17),(54,1,54,11),(55,1,55,11),(56,1,56,15),(57,1,57,1),(58,1,58,1),(59,1,59,22),(60,1,60,19),(61,1,61,30),(62,1,62,21),(63,1,63,4),(64,1,64,30),(65,1,65,10),(66,1,66,12),(67,1,67,19),(68,1,68,30),(69,1,69,4),(70,1,70,3),(71,1,71,25),(72,1,72,9),(73,1,73,7),(74,1,74,9),(75,1,75,23),(76,1,76,15),(77,1,77,16),(78,1,78,13),(79,1,79,13),(80,1,80,11),(81,1,81,25),(82,1,82,1),(83,1,83,13),(84,1,84,11),(85,1,85,23),(86,1,86,19),(87,1,87,27),(88,1,88,7),(89,1,89,9),(90,1,90,4),(91,1,91,8),(92,1,92,0),(93,1,93,22),(94,1,94,6),(95,1,95,25),(96,1,96,20),(97,1,97,20),(98,1,98,28),(99,1,99,28),(100,1,100,15),(101,1,101,17),(102,1,102,9),(103,1,103,13),(104,1,104,25),(105,1,105,7),(106,1,106,30),(107,1,107,20),(108,1,108,15),(109,1,109,30),(110,1,110,1),(111,1,111,11),(112,1,112,17),(113,1,113,24),(114,1,114,3),(115,1,115,10),(116,1,116,24),(117,1,117,15),(118,1,118,12),(119,1,119,17),(120,1,120,23),(121,1,121,19),(122,1,122,22),(123,1,123,8),(124,1,124,23),(125,1,125,22),(126,1,126,28),(127,1,127,12),(128,1,128,11),(129,1,129,21),(130,1,130,22),(131,1,131,20),(132,1,132,1),(133,1,133,9),(134,1,134,26),(135,1,135,15),(136,1,136,12),(137,1,137,12),(138,1,138,6),(139,1,139,17),(140,1,140,3),(141,1,141,21),(142,1,142,22),(143,1,143,19),(144,1,144,7),(145,1,145,5),(146,1,146,6),(147,1,147,8),(148,1,148,6),(149,1,149,1),(150,1,150,22),(151,1,151,24),(152,1,152,12),(153,1,153,25),(154,1,154,13),(155,1,155,8),(156,1,156,13),(157,1,157,25),(158,1,158,11),(159,1,159,18),(160,1,160,0),(161,1,161,17),(162,1,162,14),(163,1,163,0),(164,1,164,15),(165,1,165,16),(166,1,166,23),(167,1,167,28),(168,1,168,0),(169,1,169,25),(170,1,170,14),(171,1,171,3),(172,1,172,3),(173,1,173,2),(174,1,174,26),(175,1,175,2),(176,1,176,11),(177,1,177,19),(178,1,178,23),(179,1,179,16),(180,1,180,5),(181,1,181,19),(182,1,182,28),(183,1,183,11),(184,1,184,4),(185,1,185,3),(186,1,186,1),(187,1,187,16),(188,1,188,30),(189,1,189,6),(190,1,190,21),(191,1,191,21),(192,1,192,20),(193,1,193,30),(194,1,194,24),(195,1,195,1),(196,1,196,26),(197,1,197,22),(198,1,198,1),(199,1,199,2),(200,1,200,27),(201,1,201,16),(202,1,202,5),(203,1,203,4),(204,1,204,23),(205,1,205,9),(206,1,206,10),(207,1,207,27),(208,1,208,13),(209,1,209,22),(210,1,210,25),(211,1,211,13),(212,1,212,17),(213,1,213,14),(214,1,214,4),(215,1,215,1),(216,1,216,11),(217,1,217,11),(218,1,218,27),(219,1,219,30),(220,1,220,4),(221,1,221,7),(222,1,222,12),(223,1,223,3),(224,1,224,16),(225,1,225,24),(226,1,226,18),(227,1,227,19),(228,1,228,22),(229,1,229,27),(230,1,230,7),(231,1,231,25),(232,1,232,5),(233,1,233,5),(234,1,234,13),(235,1,235,7),(236,1,236,18),(237,1,237,26),(238,1,238,20),(239,1,239,28),(240,1,240,17),(241,1,241,17),(242,1,242,10),(243,1,243,11),(244,1,244,10),(245,1,245,3),(246,1,246,0),(247,1,247,15),(248,1,248,14),(249,1,249,27),(250,1,250,3),(251,1,251,2),(252,1,252,28),(253,1,253,16),(254,1,254,24),(255,1,255,13),(256,1,256,20),(257,1,257,17),(258,1,258,25),(259,1,259,10),(260,1,260,20),(261,1,261,3),(262,1,262,6),(263,1,263,21),(264,1,264,16),(265,1,265,28),(266,1,266,1),(267,1,267,27),(268,1,268,23),(269,1,269,22),(270,1,270,16),(271,1,271,6),(272,1,272,14),(273,1,273,20),(274,1,274,19),(275,1,275,28),(276,1,276,7),(277,1,277,13),(278,1,278,17),(279,1,279,17),(280,1,280,23),(281,1,281,11),(282,1,282,6),(283,1,283,10),(284,1,284,27),(285,1,285,20),(286,1,286,28),(287,1,287,2),(288,1,288,9),(289,1,289,2),(290,1,290,8),(291,1,291,9),(292,1,292,30),(293,1,293,18),(294,1,294,3),(295,1,295,24),(296,1,296,9),(297,1,297,22),(298,1,298,26),(299,1,299,18),(300,1,300,7),(301,1,301,10),(302,1,302,0),(303,1,303,12),(304,1,304,15),(305,1,305,23),(306,1,306,21),(307,1,307,17),(308,1,308,23),(309,1,309,7),(310,1,310,18),(311,1,311,20),(312,1,312,23),(313,1,313,14),(314,2,1,14),(315,2,2,16),(316,2,3,28),(317,2,4,2),(318,2,5,1),(319,2,6,11),(320,2,7,8),(321,2,8,1),(322,2,9,17),(323,2,10,13),(324,2,11,21),(325,2,12,2),(326,2,13,1),(327,2,14,18),(328,2,15,6),(329,2,16,20),(330,2,17,3),(331,2,18,13),(332,2,19,15),(333,2,20,20),(334,2,21,16),(335,2,22,0),(336,2,23,12),(337,2,24,16),(338,2,25,18),(339,2,26,2),(340,2,27,10),(341,2,28,25),(342,2,29,29),(343,2,30,17),(344,2,31,10),(345,2,32,13),(346,2,33,8),(347,2,34,24),(348,2,35,25),(349,2,36,15),(350,2,37,5),(351,2,38,18),(352,2,39,28),(353,2,40,15),(354,2,41,6),(355,2,42,16),(356,2,43,2),(357,2,44,24),(358,2,45,13),(359,2,46,18),(360,2,47,0),(361,2,48,20),(362,2,49,4),(363,2,50,7),(364,2,51,8),(365,2,52,23),(366,2,53,19),(367,2,54,6),(368,2,55,5),(369,2,56,20),(370,2,57,27),(371,2,58,15),(372,2,59,17),(373,2,60,1),(374,2,61,20),(375,2,62,4),(376,2,63,5),(377,2,64,30),(378,2,65,16),(379,2,66,22),(380,2,67,8),(381,2,68,23),(382,2,69,22),(383,2,70,6),(384,2,71,30),(385,2,72,1),(386,2,73,20),(387,2,74,23),(388,2,75,11),(389,2,76,20),(390,2,77,25),(391,2,78,4),(392,2,79,29),(393,2,80,27),(394,2,81,19),(395,2,82,4),(396,2,83,21),(397,2,84,22),(398,2,85,6),(399,2,86,24),(400,2,87,14),(401,2,88,8),(402,2,89,8),(403,2,90,26),(404,2,91,0),(405,2,92,22),(406,2,93,22),(407,2,94,2),(408,2,95,10),(409,2,96,22),(410,2,97,15),(411,2,98,14),(412,2,99,24),(413,2,100,12),(414,2,101,4),(415,2,102,12),(416,2,103,1),(417,2,104,26),(418,2,105,3),(419,2,106,7),(420,2,107,29),(421,2,108,29),(422,2,109,25),(423,2,110,7),(424,2,111,6),(425,2,112,1),(426,2,113,7),(427,2,114,12),(428,2,115,19),(429,2,116,17),(430,2,117,18),(431,2,118,25),(432,2,119,23),(433,2,120,16),(434,2,121,3),(435,2,122,11),(436,2,123,18),(437,2,124,4),(438,2,125,10),(439,2,126,13),(440,2,127,12),(441,2,128,28),(442,2,129,21),(443,2,130,17),(444,2,131,9),(445,2,132,6),(446,2,133,28),(447,2,134,13),(448,2,135,30),(449,2,136,8),(450,2,137,1),(451,2,138,16),(452,2,139,24),(453,2,140,13),(454,2,141,28),(455,2,142,24),(456,2,143,12),(457,2,144,4),(458,2,145,23),(459,2,146,3),(460,2,147,13),(461,2,148,27),(462,2,149,22),(463,2,150,7),(464,2,151,2),(465,2,152,21),(466,2,153,21),(467,2,154,9),(468,2,155,21),(469,2,156,8),(470,2,157,28),(471,2,158,0),(472,2,159,30),(473,2,160,4),(474,2,161,9),(475,2,162,18),(476,2,163,30),(477,2,164,9),(478,2,165,6),(479,2,166,27),(480,2,167,1),(481,2,168,29),(482,2,169,1),(483,2,170,2),(484,2,171,28),(485,2,172,16),(486,2,173,17),(487,2,174,8),(488,2,175,0),(489,2,176,26),(490,2,177,9),(491,2,178,1),(492,2,179,16),(493,2,180,3),(494,2,181,29),(495,2,182,21),(496,2,183,26),(497,2,184,0),(498,2,185,4),(499,2,186,16),(500,2,187,10),(501,2,188,27),(502,2,189,13),(503,2,190,18),(504,2,191,15),(505,2,192,0),(506,2,193,21),(507,2,194,15),(508,2,195,19),(509,2,196,28),(510,2,197,10),(511,2,198,0),(512,2,199,13),(513,2,200,11),(514,2,201,24),(515,2,202,1),(516,2,203,7),(517,2,204,25),(518,2,205,13),(519,2,206,9),(520,2,207,8),(521,2,208,12),(522,2,209,11),(523,2,210,10),(524,2,211,4),(525,2,212,22),(526,2,213,10),(527,2,214,7),(528,2,215,11),(529,2,216,19),(530,2,217,22),(531,2,218,26),(532,2,219,16),(533,2,220,6),(534,2,221,12),(535,2,222,30),(536,2,223,7),(537,2,224,4),(538,2,225,11),(539,2,226,5),(540,2,227,12),(541,2,228,7),(542,2,229,29),(543,2,230,25),(544,2,231,8),(545,2,232,11),(546,2,233,25),(547,2,234,12),(548,2,235,4),(549,2,236,7),(550,2,237,30),(551,2,238,6),(552,2,239,17),(553,2,240,19),(554,2,241,24),(555,2,242,2),(556,2,243,18),(557,2,244,1),(558,2,245,18),(559,2,246,10),(560,2,247,16),(561,2,248,26),(562,2,249,10),(563,2,250,23),(564,2,251,0),(565,2,252,20),(566,2,253,29),(567,2,254,7),(568,2,255,12),(569,2,256,8),(570,2,257,5),(571,2,258,10),(572,2,259,16),(573,2,260,20),(574,2,261,4),(575,2,262,8),(576,2,263,4),(577,2,264,13),(578,2,265,4),(579,2,266,18),(580,2,267,21),(581,2,268,3),(582,2,269,4),(583,2,270,15),(584,2,271,26),(585,2,272,1),(586,2,273,28),(587,2,274,15),(588,2,275,3),(589,2,276,9),(590,2,277,4),(591,2,278,8),(592,2,279,18),(593,2,280,11),(594,2,281,3),(595,2,282,8),(596,2,283,28),(597,2,284,6),(598,2,285,22),(599,2,286,3),(600,2,287,15),(601,2,288,13),(602,2,289,5),(603,2,290,29),(604,2,291,22),(605,2,292,22),(606,2,293,12),(607,2,294,7),(608,2,295,15),(609,2,296,8),(610,2,297,7),(611,2,298,27),(612,2,299,0),(613,2,300,13),(614,2,301,26),(615,2,302,6),(616,2,303,23),(617,2,304,6),(618,2,305,21),(619,2,306,17),(620,2,307,18),(621,2,308,15),(622,2,309,9),(623,2,310,5),(624,2,311,27),(625,2,312,2),(626,2,313,24),(627,3,1,14),(628,3,2,24),(629,3,3,0),(630,3,4,11),(631,3,5,3),(632,3,6,27),(633,3,7,12),(634,3,8,12),(635,3,9,23),(636,3,10,21),(637,3,11,30),(638,3,12,30),(639,3,13,19),(640,3,14,4),(641,3,15,22),(642,3,16,19),(643,3,17,22),(644,3,18,5),(645,3,19,24),(646,3,20,19),(647,3,21,8),(648,3,22,20),(649,3,23,8),(650,3,24,18),(651,3,25,15),(652,3,26,27),(653,3,27,21),(654,3,28,20),(655,3,29,11),(656,3,30,23),(657,3,31,10),(658,3,32,14),(659,3,33,14),(660,3,34,6),(661,3,35,3),(662,3,36,28),(663,3,37,30),(664,3,38,23),(665,3,39,22),(666,3,40,2),(667,3,41,25),(668,3,42,9),(669,3,43,26),(670,3,44,26),(671,3,45,1),(672,3,46,16),(673,3,47,14),(674,3,48,2),(675,3,49,4),(676,3,50,25),(677,3,51,2),(678,3,52,8),(679,3,53,6),(680,3,54,13),(681,3,55,5),(682,3,56,19),(683,3,57,9),(684,3,58,27),(685,3,59,0),(686,3,60,7),(687,3,61,28),(688,3,62,4),(689,3,63,8),(690,3,64,22),(691,3,65,1),(692,3,66,3),(693,3,67,6),(694,3,68,18),(695,3,69,29),(696,3,70,2),(697,3,71,13),(698,3,72,6),(699,3,73,3),(700,3,74,17),(701,3,75,29),(702,3,76,23),(703,3,77,23),(704,3,78,19),(705,3,79,29),(706,3,80,22),(707,3,81,18),(708,3,82,7),(709,3,83,23),(710,3,84,15),(711,3,85,15),(712,3,86,27),(713,3,87,16),(714,3,88,28),(715,3,89,22),(716,3,90,9),(717,3,91,8),(718,3,92,28),(719,3,93,18),(720,3,94,15),(721,3,95,14),(722,3,96,1),(723,3,97,28),(724,3,98,5),(725,3,99,19),(726,3,100,28),(727,3,101,17),(728,3,102,22),(729,3,103,10),(730,3,104,22),(731,3,105,1),(732,3,106,1),(733,3,107,11),(734,3,108,23),(735,3,109,24),(736,3,110,11),(737,3,111,29),(738,3,112,24),(739,3,113,23),(740,3,114,12),(741,3,115,25),(742,3,116,30),(743,3,117,23),(744,3,118,9),(745,3,119,29),(746,3,120,25),(747,3,121,4),(748,3,122,8),(749,3,123,15),(750,3,124,11),(751,3,125,2),(752,3,126,5),(753,3,127,4),(754,3,128,20),(755,3,129,10),(756,3,130,20),(757,3,131,23),(758,3,132,16),(759,3,133,16),(760,3,134,17),(761,3,135,15),(762,3,136,4),(763,3,137,17),(764,3,138,17),(765,3,139,21),(766,3,140,3),(767,3,141,4),(768,3,142,29),(769,3,143,9),(770,3,144,9),(771,3,145,11),(772,3,146,9),(773,3,147,3),(774,3,148,6),(775,3,149,1),(776,3,150,21),(777,3,151,1),(778,3,152,1),(779,3,153,7),(780,3,154,22),(781,3,155,25),(782,3,156,14),(783,3,157,12),(784,3,158,17),(785,3,159,6),(786,3,160,27),(787,3,161,11),(788,3,162,11),(789,3,163,11),(790,3,164,18),(791,3,165,19),(792,3,166,27),(793,3,167,8),(794,3,168,23),(795,3,169,3),(796,3,170,13),(797,3,171,11),(798,3,172,22),(799,3,173,15),(800,3,174,1),(801,3,175,3),(802,3,176,6),(803,3,177,2),(804,3,178,12),(805,3,179,20),(806,3,180,6),(807,3,181,8),(808,3,182,28),(809,3,183,26),(810,3,184,21),(811,3,185,15),(812,3,186,30),(813,3,187,2),(814,3,188,29),(815,3,189,20),(816,3,190,20),(817,3,191,23),(818,3,192,10),(819,3,193,5),(820,3,194,20),(821,3,195,20),(822,3,196,25),(823,3,197,8),(824,3,198,27),(825,3,199,5),(826,3,200,29),(827,3,201,30),(828,3,202,11),(829,3,203,6),(830,3,204,16),(831,3,205,3),(832,3,206,29),(833,3,207,29),(834,3,208,12),(835,3,209,1),(836,3,210,22),(837,3,211,3),(838,3,212,23),(839,3,213,10),(840,3,214,30),(841,3,215,12),(842,3,216,5),(843,3,217,4),(844,3,218,21),(845,3,219,29),(846,3,220,0),(847,3,221,25),(848,3,222,12),(849,3,223,29),(850,3,224,23),(851,3,225,12),(852,3,226,14),(853,3,227,22),(854,3,228,29),(855,3,229,7),(856,3,230,29),(857,3,231,6),(858,3,232,16),(859,3,233,9),(860,3,234,24),(861,3,235,1),(862,3,236,3),(863,3,237,16),(864,3,238,12),(865,3,239,29),(866,3,240,26),(867,3,241,8),(868,3,242,5),(869,3,243,7),(870,3,244,5),(871,3,245,10),(872,3,246,7),(873,3,247,3),(874,3,248,11),(875,3,249,6),(876,3,250,16),(877,3,251,10),(878,3,252,27),(879,3,253,15),(880,3,254,4),(881,3,255,17),(882,3,256,1),(883,3,257,25),(884,3,258,10),(885,3,259,0),(886,3,260,5),(887,3,261,24),(888,3,262,29),(889,3,263,21),(890,3,264,7),(891,3,265,22),(892,3,266,18),(893,3,267,12),(894,3,268,17),(895,3,269,26),(896,3,270,6),(897,3,271,23),(898,3,272,12),(899,3,273,19),(900,3,274,7),(901,3,275,23),(902,3,276,14),(903,3,277,26),(904,3,278,15),(905,3,279,15),(906,3,280,1),(907,3,281,2),(908,3,282,18),(909,3,283,1),(910,3,284,26),(911,3,285,2),(912,3,286,7),(913,3,287,26),(914,3,288,2),(915,3,289,2),(916,3,290,6),(917,3,291,10),(918,3,292,16),(919,3,293,14),(920,3,294,13),(921,3,295,9),(922,3,296,12),(923,3,297,22),(924,3,298,14),(925,3,299,29),(926,3,300,3),(927,3,301,29),(928,3,302,6),(929,3,303,13),(930,3,304,23),(931,3,305,11),(932,3,306,7),(933,3,307,17),(934,3,308,9),(935,3,309,30),(936,3,310,8),(937,3,311,23),(938,3,312,18),(939,3,313,0);
/*!40000 ALTER TABLE `stocks` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 11:28:03
