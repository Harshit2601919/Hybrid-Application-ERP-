-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: erp
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) NOT NULL,
  `cost` decimal(10,2) NOT NULL,
  `selling_price` decimal(10,2) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `expiry_date` datetime DEFAULT NULL,
  `reorder_level` int DEFAULT NULL,
  `supplier_info` varchar(100) DEFAULT NULL,
  `sales_data` int DEFAULT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=83 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (16,'Lipstick ',19.99,39.99,120,'cosmetics','2025-06-30 00:00:00',25,'Glamour Corp',700),(17,'Tennis Racket',39.99,89.99,39,'sports','2028-12-31 00:00:00',10,'Sports Gear',181),(18,'Colored Pencils',4.99,12.99,150,'stationery','2026-12-31 00:00:00',30,'Art Supplies',600),(19,'Blender',49.99,99.99,44,'kitchenware','2027-12-31 00:00:00',10,'Kitchen Pro',221),(21,'Bookshelf',89.99,179.99,25,'furniture','2030-12-31 00:00:00',5,'Home Furniture',90),(22,'Winter Jacket',79.99,159.99,80,'clothing','2026-12-31 00:00:00',20,'Winter Wear',320),(23,'Olive Oil',9.99,19.99,150,'groceries','2025-06-30 00:00:00',30,'Gourmet Foods',900),(24,'Science Fiction Novel',12.99,24.99,90,'books','2030-12-31 00:00:00',20,'SciFi Publishing',380),(25,'Building Blocks',14.99,29.99,70,'toys','2027-12-31 00:00:00',15,'Kids Joy',420),(26,'Facial Serum',29.99,59.99,100,'cosmetics','2025-12-31 00:00:00',20,'Skin Care Plus',600),(27,'Basketball',19.99,39.99,60,'sports','2026-12-31 00:00:00',15,'Sports World',280),(28,'Gel Pens',2.99,6.99,200,'stationery','2026-06-30 00:00:00',40,'Write Right',800),(29,'Cooking Pot Set',69.99,139.99,35,'kitchenware','2028-12-31 00:00:00',8,'Cook Pro',140),(30,'Laptop',599.99,999.99,29,'electronics','2026-12-31 00:00:00',8,'Tech Solutions',181),(31,'Sofa Set',699.99,1399.99,10,'furniture','2030-12-31 00:00:00',3,'Luxury Furniture',25),(32,'Running Shoes',49.99,99.99,100,'clothing','2026-12-31 00:00:00',20,'Sports Wear',450),(33,'Protein Powder',29.99,59.99,120,'groceries','2025-09-30 00:00:00',25,'Health Foods',720),(34,'Cookbook',19.99,39.99,85,'books','2030-12-31 00:00:00',20,'Food Publishing',340),(35,'Board Game',24.99,44.99,65,'toys','2028-12-31 00:00:00',15,'Game World',260),(36,'Shampoo',8.99,17.99,180,'cosmetics','2025-03-31 00:00:00',40,'Hair Care Co',1080),(37,'Dumbbells',34.99,69.99,50,'sports','2027-12-31 00:00:00',12,'Fitness Gear',200),(38,'Desk Calendar',5.99,12.99,150,'stationery','2025-12-31 00:00:00',30,'Time Products',600),(39,'Coffee Maker',79.99,159.99,40,'kitchenware','2027-06-30 00:00:00',10,'Kitchen Appliances',160),(40,'Tablet',299.99,499.99,43,'electronics','2026-12-31 00:00:00',10,'Tab Tech',272),(41,'Study Table',119.99,239.99,20,'furniture','2030-12-31 00:00:00',5,'Student Furniture',80),(42,'Dress Shirt',34.99,69.99,120,'clothing','2026-06-30 00:00:00',25,'Fashion House',480),(43,'Green Tea',4.99,9.99,250,'groceries','2025-12-31 00:00:00',50,'Tea Imports',1500),(44,'Mystery Novel',11.99,22.99,95,'books','2030-12-31 00:00:00',20,'Mystery Books',380),(45,'Toy Car Set',16.99,34.99,75,'toys','2027-12-31 00:00:00',15,'Mini Motors',300),(46,'Face Mask',2.99,5.99,300,'cosmetics','2025-06-30 00:00:00',60,'Beauty Basic',1800),(47,'Jump Rope',9.99,19.99,100,'sports','2026-12-31 00:00:00',20,'Fitness Plus',400),(48,'Sticky Notes',1.99,4.99,250,'stationery','2026-06-30 00:00:00',50,'Note It',1000),(49,'Knife Set',89.99,179.99,30,'kitchenware','2028-12-31 00:00:00',8,'Sharp Edge',120),(50,'Bluetooth Speaker',39.99,79.99,84,'electronics','2026-06-30 00:00:00',20,'Sound Tech',341),(51,'Bean Bag',49.99,99.99,35,'furniture','2030-12-31 00:00:00',8,'Comfy Living',140),(52,'Sports Shorts',19.99,39.99,150,'clothing','2026-12-31 00:00:00',30,'Active Wear',600),(53,'Energy Bars',1.99,3.99,400,'groceries','2025-03-31 00:00:00',80,'Health Snacks',2400),(54,'Self-Help Book',15.99,29.99,80,'books','2030-12-31 00:00:00',20,'Mind Books',320),(55,'Puzzle Set',12.99,24.99,90,'toys','2027-12-31 00:00:00',20,'Brain Games',360),(56,'Hair Gel',6.99,13.99,160,'cosmetics','2025-12-31 00:00:00',35,'Style Pro',640),(57,'Resistance Bands',14.99,29.99,120,'sports','2026-12-31 00:00:00',25,'Home Fitness',480),(58,'File Folder',2.99,6.99,200,'stationery','2026-12-31 00:00:00',40,'Office Supply',800),(59,'Food Container Set',19.99,39.99,75,'kitchenware','2027-12-31 00:00:00',15,'Storage Pro',300),(60,'Security Camera',89.99,179.99,40,'electronics','2026-12-31 00:00:00',10,'Safe Tech',160),(61,'TV Stand',129.99,259.99,25,'furniture','2030-12-31 00:00:00',5,'Media Furniture',100),(62,'Wool Sweater',44.99,89.99,70,'clothing','2026-12-31 00:00:00',15,'Winter Fashion',280),(63,'Granola Bars',3.99,7.99,250,'groceries','2025-06-30 00:00:00',50,'Healthy Bites',1000),(64,'Children Book',9.99,20.00,100,'books','2030-12-31 00:00:00',25,'Kids Books',400),(65,'Action Figure',15.99,29.99,80,'toys','2027-06-30 00:00:00',20,'Hero Toys',320),(66,'Nail Polish',5.99,11.99,180,'cosmetics','2025-12-31 00:00:00',40,'Nail Art',720),(67,'Gym Bag',29.99,59.99,60,'sports','2026-12-31 00:00:00',15,'Sport Style',240),(68,'Printer Paper',8.99,17.99,150,'stationery','2026-06-30 00:00:00',30,'Paper Pro',600),(69,'Measuring Cups',11.99,23.99,90,'kitchenware','2028-12-31 00:00:00',20,'Kitchen Tools',360),(70,'Wireless Mouse',19.99,39.99,120,'electronics','2026-12-31 00:00:00',25,'Computer Acc',480),(71,'Wall Shelf',34.99,69.99,45,'furniture','2030-12-31 00:00:00',10,'Wall Decor',180),(72,'Redmi',12000.00,13000.00,10,'electronics','2025-01-24 00:00:00',0,'0',0),(73,'toy',12.00,13.00,2,'toys','2025-01-30 00:00:00',32,'rgsg',32),(74,'toy',12.00,13.00,2,'toys','2025-01-30 00:00:00',32,'rgsg',32),(82,'mobile',12.00,13.00,2,'toys','2025-02-21 00:00:00',32,'rgfgv',32);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-31 16:03:45
