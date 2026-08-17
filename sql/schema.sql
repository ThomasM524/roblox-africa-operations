CREATE DATABASE  IF NOT EXISTS `roblox_workforce_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `roblox_workforce_db`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: roblox_workforce_db
-- ------------------------------------------------------
-- Server version	9.7.1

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

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'd38be7d9-73a0-11f1-b8e3-b0227af86189:1-1495';

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `department_code` varchar(10) NOT NULL,
  `department_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`department_code`),
  UNIQUE KEY `uq_department_name` (`department_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `department_performance`
--

DROP TABLE IF EXISTS `department_performance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department_performance` (
  `DepartmentId` bigint NOT NULL,
  `Department` varchar(100) DEFAULT NULL,
  `Year` bigint DEFAULT NULL,
  `Average_Performance_Score` double DEFAULT NULL,
  `Total_Revenue_Generated` bigint DEFAULT NULL,
  `Total_Cost` bigint DEFAULT NULL,
  `Training_Hours_Completed` bigint DEFAULT NULL,
  PRIMARY KEY (`DepartmentId`),
  KEY `fk_deptperf_department` (`Department`),
  CONSTRAINT `fk_deptperf_department` FOREIGN KEY (`Department`) REFERENCES `department` (`department_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `education`
--

DROP TABLE IF EXISTS `education`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `education` (
  `Education Record_id` bigint DEFAULT NULL,
  `employee_id` bigint NOT NULL,
  `Institution Country` text,
  `Education Level` text,
  `institution Name` text,
  `Degree Title` text,
  `Field of Study` text,
  `Graduation Date` datetime DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  CONSTRAINT `fk_education_employee` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`EmployeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `EmployeeID` bigint NOT NULL,
  `Other Names` text,
  `Last Name` text,
  `Age` bigint DEFAULT NULL,
  `Position` text,
  `Date Joined` date DEFAULT NULL,
  `Phone Number` text,
  `Gender` text,
  `employee_status` text,
  `Department Code` varchar(10) DEFAULT NULL,
  `Email Address` text,
  PRIMARY KEY (`EmployeeID`),
  KEY `fk_employee_department` (`Department Code`),
  CONSTRAINT `fk_employee_department` FOREIGN KEY (`Department Code`) REFERENCES `department` (`department_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `employee_performance`
--

DROP TABLE IF EXISTS `employee_performance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_performance` (
  `EmployeeID` bigint NOT NULL,
  `Year` bigint NOT NULL,
  `Performance_Score` double DEFAULT NULL,
  `Projects_Completed` bigint DEFAULT NULL,
  `Training_Hours` bigint DEFAULT NULL,
  `Attendance_Rate (%)` double DEFAULT NULL,
  `Bonus_Awarded` text,
  PRIMARY KEY (`EmployeeID`,`Year`),
  CONSTRAINT `fk_empperf_employee` FOREIGN KEY (`EmployeeID`) REFERENCES `employee` (`EmployeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `finance`
--

DROP TABLE IF EXISTS `finance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `finance` (
  `FinanceID` text,
  `Basic Salary` bigint DEFAULT NULL,
  `TaxID` text,
  `Account Number` bigint DEFAULT NULL,
  `StaffID` bigint NOT NULL,
  `Allowances` bigint DEFAULT NULL,
  `Bank Name` text,
  PRIMARY KEY (`StaffID`),
  CONSTRAINT `fk_finance_employee` FOREIGN KEY (`StaffID`) REFERENCES `employee` (`EmployeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `health`
--

DROP TABLE IF EXISTS `health`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `health` (
  `Health Id` text,
  `Employee ID` bigint NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `Updated_at` datetime DEFAULT NULL,
  `Medical_leave_eligible` text,
  `Insurance_status` text,
  `Insurance_provider` text,
  `Policy_number` text,
  `Insurance_plan_type` text,
  `Medical_leave_balance` bigint DEFAULT NULL,
  PRIMARY KEY (`Employee ID`),
  CONSTRAINT `fk_health_employee` FOREIGN KEY (`Employee ID`) REFERENCES `employee` (`EmployeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `vw_compensation_by_department`
--

DROP TABLE IF EXISTS `vw_compensation_by_department`;
/*!50001 DROP VIEW IF EXISTS `vw_compensation_by_department`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_compensation_by_department` AS SELECT 
 1 AS `department_name`,
 1 AS `headcount`,
 1 AS `avg_basic_salary`,
 1 AS `avg_allowances`,
 1 AS `total_compensation_cost`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_department_performance_summary`
--

DROP TABLE IF EXISTS `vw_department_performance_summary`;
/*!50001 DROP VIEW IF EXISTS `vw_department_performance_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_department_performance_summary` AS SELECT 
 1 AS `department_name`,
 1 AS `Year`,
 1 AS `Average_Performance_Score`,
 1 AS `Total_Revenue_Generated`,
 1 AS `Total_Cost`,
 1 AS `cost_to_revenue_ratio`,
 1 AS `Training_Hours_Completed`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_education_vs_compensation`
--

DROP TABLE IF EXISTS `vw_education_vs_compensation`;
/*!50001 DROP VIEW IF EXISTS `vw_education_vs_compensation`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_education_vs_compensation` AS SELECT 
 1 AS `department_name`,
 1 AS `Education Level`,
 1 AS `Field of Study`,
 1 AS `employee_count`,
 1 AS `avg_total_compensation`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_health_risk`
--

DROP TABLE IF EXISTS `vw_health_risk`;
/*!50001 DROP VIEW IF EXISTS `vw_health_risk`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_health_risk` AS SELECT 
 1 AS `department_name`,
 1 AS `Insurance_status`,
 1 AS `Insurance_plan_type`,
 1 AS `Medical_leave_eligible`,
 1 AS `employee_count`,
 1 AS `avg_leave_balance`,
 1 AS `avg_performance_score`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_workforce_composition`
--

DROP TABLE IF EXISTS `vw_workforce_composition`;
/*!50001 DROP VIEW IF EXISTS `vw_workforce_composition`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_workforce_composition` AS SELECT 
 1 AS `department_name`,
 1 AS `Position`,
 1 AS `Gender`,
 1 AS `headcount`,
 1 AS `avg_age`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'roblox_workforce_db'
--

--
-- Final view structure for view `vw_compensation_by_department`
--

/*!50001 DROP VIEW IF EXISTS `vw_compensation_by_department`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_compensation_by_department` AS select `d`.`department_name` AS `department_name`,count(0) AS `headcount`,round(avg(`f`.`Basic Salary`),2) AS `avg_basic_salary`,round(avg(`f`.`Allowances`),2) AS `avg_allowances`,round(sum((`f`.`Basic Salary` + `f`.`Allowances`)),2) AS `total_compensation_cost` from ((`employee` `e` join `department` `d` on((`e`.`Department Code` = `d`.`department_code`))) join `finance` `f` on((`e`.`EmployeeID` = `f`.`StaffID`))) group by `d`.`department_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_department_performance_summary`
--

/*!50001 DROP VIEW IF EXISTS `vw_department_performance_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_department_performance_summary` AS select `department_performance`.`Department` AS `department_name`,`department_performance`.`Year` AS `Year`,`department_performance`.`Average_Performance_Score` AS `Average_Performance_Score`,`department_performance`.`Total_Revenue_Generated` AS `Total_Revenue_Generated`,`department_performance`.`Total_Cost` AS `Total_Cost`,round((`department_performance`.`Total_Cost` / nullif(`department_performance`.`Total_Revenue_Generated`,0)),3) AS `cost_to_revenue_ratio`,`department_performance`.`Training_Hours_Completed` AS `Training_Hours_Completed` from `department_performance` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_education_vs_compensation`
--

/*!50001 DROP VIEW IF EXISTS `vw_education_vs_compensation`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_education_vs_compensation` AS select `d`.`department_name` AS `department_name`,`edu`.`Education Level` AS `Education Level`,`edu`.`Field of Study` AS `Field of Study`,count(0) AS `employee_count`,round(avg((`f`.`Basic Salary` + `f`.`Allowances`)),2) AS `avg_total_compensation` from (((`employee` `e` join `department` `d` on((`e`.`Department Code` = `d`.`department_code`))) join `education` `edu` on((`e`.`EmployeeID` = `edu`.`employee_id`))) join `finance` `f` on((`e`.`EmployeeID` = `f`.`StaffID`))) group by `d`.`department_name`,`edu`.`Education Level`,`edu`.`Field of Study` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_health_risk`
--

/*!50001 DROP VIEW IF EXISTS `vw_health_risk`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_health_risk` AS select `d`.`department_name` AS `department_name`,`h`.`Insurance_status` AS `Insurance_status`,`h`.`Insurance_plan_type` AS `Insurance_plan_type`,`h`.`Medical_leave_eligible` AS `Medical_leave_eligible`,count(0) AS `employee_count`,round(avg(`h`.`Medical_leave_balance`),1) AS `avg_leave_balance`,round(avg(`ep`.`Performance_Score`),2) AS `avg_performance_score` from (((`employee` `e` join `department` `d` on((`e`.`Department Code` = `d`.`department_code`))) join `health` `h` on((`e`.`EmployeeID` = `h`.`Employee ID`))) left join `employee_performance` `ep` on(((`e`.`EmployeeID` = `ep`.`EmployeeID`) and (`ep`.`Year` = (select max(`employee_performance`.`Year`) from `employee_performance`))))) group by `d`.`department_name`,`h`.`Insurance_status`,`h`.`Insurance_plan_type`,`h`.`Medical_leave_eligible` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_workforce_composition`
--

/*!50001 DROP VIEW IF EXISTS `vw_workforce_composition`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_workforce_composition` AS select `d`.`department_name` AS `department_name`,`e`.`Position` AS `Position`,`e`.`Gender` AS `Gender`,count(0) AS `headcount`,round(avg(`e`.`Age`),1) AS `avg_age` from (`employee` `e` join `department` `d` on((`e`.`Department Code` = `d`.`department_code`))) group by `d`.`department_name`,`e`.`Position`,`e`.`Gender` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-17 20:47:24
