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
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `user_name` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `email` varchar(30) NOT NULL,
  `role` varchar(50) DEFAULT 'customer',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'tommy1','41194e0f3d47af7c8232f27d05da895d','tommy1@gmail.com','customer'),(2,'shinde','cc03e747a6afbbcbf8be7668acfebee5','shinde@gmail.com','admin'),(3,'john_doe','482c811da5d5b4bc6d497ffa98491e38','john.doe@example.com','customer'),(4,'jane_smith','98452a706c0fb12cd2208cf203845e91','jane.smith@example.com','customer'),(5,'amy_clark','f27c6285d87daec7c967823184d39164','amy.clark@example.com','customer'),(6,'olivia_user','069876d3a9a8be38c5b54c6a371860ce','olivia.user@example.com','customer'),(7,'david_king','040173afc2e9520e65a1773779691d3e','david.king@example.com','customer'),(8,'ryan_walker','d37288d6cbf3ad2d255025b040530da2','ryan.walker@example.com','customer'),(9,'isabella_adams','703de4b2655b43b216237c9d46ff202f','isabella.adams@example.com','customer'),(10,'emily_gonzalez','bd5e46c558440a098bd586e99bda31da','emily.gonzalez@example.com','customer'),(11,'daniel_thomas','967d2818852420efa1d72704705c27b6','daniel.thomas@example.com','customer'),(12,'shyama','7ed1ef687820129ee6eb075be3a04eb4','kevin.moore@example.com','customer'),(13,'tommy1','41194e0f3d47af7c8232f27d05da895d','tommy211@gmail.com','customer'),(14,'adi','202cb962ac59075b964b07152d234b70','aditya@gmail.com','customer'),(15,'harshu','1630937c3d00b4f4b153599d93469963','harshu@gmail.com','customer'),(16,'Harshit Shah','202cb962ac59075b964b07152d234b70','harshitshah2601@gmail.com','customer'),(17,'Harshit Shah','202cb962ac59075b964b07152d234b70','123@gmail.com','customer'),(18,'1234','81dc9bdb52d04dc20036dbd8313ed055','1234@gmail.com','customer'),(19,'ram','4641999a7679fcaef2df0e26d11e3c72','ram@gmail.com','customer'),(20,'harshit','202cb962ac59075b964b07152d234b70','harshit@gmail.com','admin');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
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
