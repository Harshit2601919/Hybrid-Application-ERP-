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
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `customer_id` int NOT NULL,
  `customer_name` varchar(50) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(30) NOT NULL,
  `address` varchar(500) DEFAULT NULL,
  `loyalty_points` int DEFAULT NULL,
  `purchase_history` int DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  CONSTRAINT `customer_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (3,'john_doe',NULL,'john.doe@example.com',NULL,NULL,NULL),(4,'jane_smith',NULL,'jane.smith@example.com',NULL,NULL,NULL),(5,'amy_clark',NULL,'amy.clark@example.com',NULL,10,2),(6,'olivia_user',NULL,'olivia.user@example.com',NULL,NULL,NULL),(7,'david_king',NULL,'david.king@example.com',NULL,NULL,NULL),(8,'ryan_walker',NULL,'ryan.walker@example.com',NULL,NULL,NULL),(9,'isabella_adams',NULL,'isabella.adams@example.com',NULL,NULL,NULL),(10,'emily_gonzalez',NULL,'emily.gonzalez@example.com',NULL,NULL,NULL),(11,'daniel_thomas',NULL,'daniel.thomas@example.com',NULL,NULL,NULL),(12,'shyama',NULL,'kevin.moore@example.com',NULL,NULL,NULL),(13,'tommy1',NULL,'tommy211@gmail.com',NULL,NULL,NULL),(14,'adi',NULL,'aditya@gmail.com',NULL,NULL,NULL),(15,'harshu',NULL,'harshu@gmail.com',NULL,NULL,NULL),(16,'Harshit Shah',NULL,'harshitshah2601@gmail.com',NULL,NULL,NULL),(17,'Harshit Shah',NULL,'123@gmail.com',NULL,NULL,NULL),(18,'1234',NULL,'1234@gmail.com',NULL,NULL,NULL),(19,'ram',NULL,'ram@gmail.com',NULL,6,5);
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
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
