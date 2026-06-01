-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: realestatedb
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `agent`
--

DROP TABLE IF EXISTS `agent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agent` (
  `Agent_ID` int NOT NULL,
  `Agent_Name` varchar(50) DEFAULT NULL,
  `Phone` varchar(15) DEFAULT NULL,
  `Email` varchar(50) DEFAULT NULL,
  `Commission_Percentage` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`Agent_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agent`
--

LOCK TABLES `agent` WRITE;
/*!40000 ALTER TABLE `agent` DISABLE KEYS */;
INSERT INTO `agent` VALUES (101,'Rahul Patil','9876543210','rahul@gmail.com',2.50),(102,'Amit Sharma','9876543211','amit@gmail.com',3.00),(103,'Sneha Joshi','9876543212','sneha@gmail.com',2.00),(104,'Kiran More','9876543213','kiran@gmail.com',2.50),(105,'Pooja Deshmukh','9876543214','pooja@gmail.com',2.20),(106,'Rakesh Singh','9876543215','rakesh@gmail.com',3.10),(107,'Neha Jain','9876543216','neha@gmail.com',2.80),(108,'Vikas Gupta','9876543217','vikas@gmail.com',2.40),(109,'Ajay Kumar','9876543218','ajay@gmail.com',2.90),(110,'Sonal Patil','9876543219','sonal@gmail.com',2.30);
/*!40000 ALTER TABLE `agent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `Booking_ID` int NOT NULL,
  `Buyer_ID` int DEFAULT NULL,
  `Property_ID` int DEFAULT NULL,
  `Booking_Date` date DEFAULT NULL,
  PRIMARY KEY (`Booking_ID`),
  KEY `Buyer_ID` (`Buyer_ID`),
  KEY `Property_ID` (`Property_ID`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`Buyer_ID`) REFERENCES `buyer` (`Buyer_ID`),
  CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`Property_ID`) REFERENCES `property` (`Property_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` VALUES (401,201,301,'2025-05-01'),(402,202,302,'2025-05-05'),(403,203,303,'2025-05-10'),(404,204,304,'2025-05-04'),(405,205,305,'2025-05-05'),(406,206,306,'2025-05-06'),(407,207,307,'2025-05-07'),(408,208,308,'2025-05-08'),(409,209,309,'2025-05-09'),(410,210,310,'2025-05-10'),(411,201,311,'2025-05-11'),(412,202,312,'2025-05-12');
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `buyer`
--

DROP TABLE IF EXISTS `buyer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `buyer` (
  `Buyer_ID` int NOT NULL,
  `Buyer_Name` varchar(50) DEFAULT NULL,
  `Phone` varchar(15) DEFAULT NULL,
  `City` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`Buyer_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buyer`
--

LOCK TABLES `buyer` WRITE;
/*!40000 ALTER TABLE `buyer` DISABLE KEYS */;
INSERT INTO `buyer` VALUES (201,'Bhushan Bhoi','9876500001','Pune'),(202,'Rohan Gupta','9876500002','Mumbai'),(203,'Priya Singh','9876500003','Nashik'),(204,'Akash Patil','9876500004','Pune'),(205,'Sakshi Jain','9876500005','Nagpur'),(206,'Omkar More','9876500006','Kolhapur'),(207,'Pallavi Joshi','9876500007','Mumbai'),(208,'Yash Desai','9876500008','Pune'),(209,'Anjali Sharma','9876500009','Nashik'),(210,'Kunal Verma','9876500010','Thane');
/*!40000 ALTER TABLE `buyer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pro_payment`
--

DROP TABLE IF EXISTS `pro_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pro_payment` (
  `Payment_ID` int NOT NULL,
  `Booking_ID` int DEFAULT NULL,
  `Amount` decimal(12,2) DEFAULT NULL,
  `Payment_Date` date DEFAULT NULL,
  PRIMARY KEY (`Payment_ID`),
  KEY `Booking_ID` (`Booking_ID`),
  CONSTRAINT `pro_payment_ibfk_1` FOREIGN KEY (`Booking_ID`) REFERENCES `booking` (`Booking_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pro_payment`
--

LOCK TABLES `pro_payment` WRITE;
/*!40000 ALTER TABLE `pro_payment` DISABLE KEYS */;
INSERT INTO `pro_payment` VALUES (501,401,50000.00,'2025-05-02'),(502,402,100000.00,'2025-05-06'),(503,403,95000.00,'2025-05-11'),(504,404,55000.00,'2025-05-04'),(505,405,85000.00,'2025-05-05'),(506,406,98000.00,'2025-05-06'),(507,407,60000.00,'2025-05-07'),(508,408,75000.00,'2025-05-08'),(509,409,65000.00,'2025-05-09'),(510,410,90000.00,'2025-05-10'),(511,411,99000.00,'2025-05-11'),(512,412,70000.00,'2025-05-12');
/*!40000 ALTER TABLE `pro_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `property`
--

DROP TABLE IF EXISTS `property`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `property` (
  `Property_ID` int NOT NULL,
  `Property_Name` varchar(50) DEFAULT NULL,
  `Location` varchar(50) DEFAULT NULL,
  `Price` decimal(12,2) DEFAULT NULL,
  `Type_ID` int DEFAULT NULL,
  `Agent_ID` int DEFAULT NULL,
  PRIMARY KEY (`Property_ID`),
  KEY `Type_ID` (`Type_ID`),
  KEY `Agent_ID` (`Agent_ID`),
  CONSTRAINT `property_ibfk_1` FOREIGN KEY (`Type_ID`) REFERENCES `property_type` (`Type_ID`),
  CONSTRAINT `property_ibfk_2` FOREIGN KEY (`Agent_ID`) REFERENCES `agent` (`Agent_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `property`
--

LOCK TABLES `property` WRITE;
/*!40000 ALTER TABLE `property` DISABLE KEYS */;
INSERT INTO `property` VALUES (301,'Green Residency','Pune',55000.00,1,101),(302,'Sky Villa','Mumbai',95000.00,2,102),(303,'Business Hub','Pune',85000.00,3,103),(304,'Sunshine Apartment','Nagpur',50000.00,1,104),(305,'Royal Villa','Nashik',75000.00,2,105),(306,'Tech Park','Mumbai',100000.00,3,106),(307,'Dream Plot','Pune',60000.00,4,107),(308,'Nature Farm','Satara',80000.00,5,108),(309,'Elite Residency','Thane',65000.00,1,109),(310,'Luxury Villa','Pune',98000.00,2,110),(311,'Commercial Plaza','Nagpur',92000.00,3,101),(312,'Future Plot','Kolhapur',58000.00,4,102),(313,'Green Farm House','Nashik',87000.00,5,103),(314,'City Apartment','Mumbai',70000.00,1,104),(315,'Mega Mall Space','Pune',99000.00,3,105);
/*!40000 ALTER TABLE `property` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `property_type`
--

DROP TABLE IF EXISTS `property_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `property_type` (
  `Type_ID` int NOT NULL,
  `Type_Name` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`Type_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `property_type`
--

LOCK TABLES `property_type` WRITE;
/*!40000 ALTER TABLE `property_type` DISABLE KEYS */;
INSERT INTO `property_type` VALUES (1,'Apartment'),(2,'Villa'),(3,'Commercial'),(4,'Plot'),(5,'Farm House');
/*!40000 ALTER TABLE `property_type` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-01 17:04:07
