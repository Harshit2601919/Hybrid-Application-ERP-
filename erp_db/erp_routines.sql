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
-- Temporary view structure for view `product_sales_summary`
--

DROP TABLE IF EXISTS `product_sales_summary`;
/*!50001 DROP VIEW IF EXISTS `product_sales_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `product_sales_summary` AS SELECT 
 1 AS `product_id`,
 1 AS `product_name`,
 1 AS `month`,
 1 AS `total_quantity_sold`,
 1 AS `avg_price`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `product_forecast_view`
--

DROP TABLE IF EXISTS `product_forecast_view`;
/*!50001 DROP VIEW IF EXISTS `product_forecast_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `product_forecast_view` AS SELECT 
 1 AS `product_id`,
 1 AS `product_name`,
 1 AS `forecast_month`,
 1 AS `forecast_quantity`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `product_sales_summary`
--

/*!50001 DROP VIEW IF EXISTS `product_sales_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `product_sales_summary` AS select `p`.`product_id` AS `product_id`,`p`.`product_name` AS `product_name`,date_format(`s`.`sales_date`,'%Y-%m') AS `month`,sum(`s`.`quantity`) AS `total_quantity_sold`,avg(`p`.`selling_price`) AS `avg_price` from (`sales` `s` join `product` `p` on((`s`.`product_id` = `p`.`product_id`))) group by `p`.`product_id`,date_format(`s`.`sales_date`,'%Y-%m') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `product_forecast_view`
--

/*!50001 DROP VIEW IF EXISTS `product_forecast_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `product_forecast_view` AS select `p`.`product_id` AS `product_id`,`p`.`product_name` AS `product_name`,(last_day(str_to_date(concat(convert(`s`.`month` using utf8mb4),'-01'),'%Y-%m-%d')) + interval 1 month) AS `forecast_month`,round(avg(`s`.`total_quantity_sold`) OVER (PARTITION BY `p`.`product_id` ORDER BY `s`.`month` ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) ,0) AS `forecast_quantity` from (`product_sales_summary` `s` join `product` `p` on((`s`.`product_id` = `p`.`product_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-31 16:03:45
