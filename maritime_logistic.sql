-- MySQL dump 10.13  Distrib 8.0.44, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: maritime_logistics_db
-- ------------------------------------------------------
-- Server version	9.5.0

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

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '251e6c12-bb3b-11f0-9a45-e3c533abc1c6:1-217';

--
-- Table structure for table `BOOKING`
--

DROP TABLE IF EXISTS `BOOKING`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BOOKING` (
  `BOOKING_ID` varchar(20) NOT NULL,
  `CUSTOMER_ID` varchar(20) DEFAULT NULL,
  `BOOKING_DATE` date DEFAULT NULL,
  `TOTAL_FEE` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`BOOKING_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BOOKING`
--

LOCK TABLES `BOOKING` WRITE;
/*!40000 ALTER TABLE `BOOKING` DISABLE KEYS */;
INSERT INTO `BOOKING` VALUES ('B001','CUST01','2026-01-01',15000.00),('B002','CUST02','2026-01-03',22000.50),('B003','CUST03','2026-01-05',18000.00),('B004','CUST04','2026-01-07',30500.75),('B005','CUST05','2026-01-09',9500.00);
/*!40000 ALTER TABLE `BOOKING` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_booking_fee_check` BEFORE INSERT ON `booking` FOR EACH ROW BEGIN
    IF NEW.TOTAL_FEE <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Booking fee must be greater than zero';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `CARGO`
--

DROP TABLE IF EXISTS `CARGO`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CARGO` (
  `CARGO_ID` varchar(20) NOT NULL,
  `WEIGHT` decimal(12,2) DEFAULT NULL,
  `VOLUME` decimal(12,2) DEFAULT NULL,
  `VOYAGE_ID` varchar(20) DEFAULT NULL,
  `BOOKING_ID` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`CARGO_ID`),
  KEY `VOYAGE_ID` (`VOYAGE_ID`),
  KEY `BOOKING_ID` (`BOOKING_ID`),
  CONSTRAINT `cargo_ibfk_1` FOREIGN KEY (`VOYAGE_ID`) REFERENCES `VOYAGE` (`VOYAGE_ID`),
  CONSTRAINT `cargo_ibfk_2` FOREIGN KEY (`BOOKING_ID`) REFERENCES `BOOKING` (`BOOKING_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CARGO`
--

LOCK TABLES `CARGO` WRITE;
/*!40000 ALTER TABLE `CARGO` DISABLE KEYS */;
INSERT INTO `CARGO` VALUES ('CRG001',1200.50,300.00,'V001','B001'),('CRG002',4500.00,900.00,'V002','B002'),('CRG003',3200.75,650.00,'V003','B003'),('CRG004',3000.00,1400.00,'V004','B004'),('CRG005',2500.00,500.00,'V005','B005');
/*!40000 ALTER TABLE `CARGO` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_cargo_weight_limit` BEFORE INSERT ON `cargo` FOR EACH ROW BEGIN
    IF NEW.WEIGHT > 5000 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cargo weight exceeds allowed limit';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `CONTAINER_SHIP`
--

DROP TABLE IF EXISTS `CONTAINER_SHIP`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CONTAINER_SHIP` (
  `IMO_NO` varchar(20) NOT NULL,
  `TEU_CAPACITY` int DEFAULT NULL,
  PRIMARY KEY (`IMO_NO`),
  CONSTRAINT `container_ship_ibfk_1` FOREIGN KEY (`IMO_NO`) REFERENCES `SHIP` (`IMO_NO`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CONTAINER_SHIP`
--

LOCK TABLES `CONTAINER_SHIP` WRITE;
/*!40000 ALTER TABLE `CONTAINER_SHIP` DISABLE KEYS */;
INSERT INTO `CONTAINER_SHIP` VALUES ('9000001',12000),('9000003',18000),('9000006',15000),('9000007',20000),('9000008',14000),('9000011',22000);
/*!40000 ALTER TABLE `CONTAINER_SHIP` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `CREW_MEMBER`
--

DROP TABLE IF EXISTS `CREW_MEMBER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CREW_MEMBER` (
  `TC_ID` char(11) NOT NULL,
  `NAME` varchar(50) DEFAULT NULL,
  `SURNAME` varchar(50) DEFAULT NULL,
  `GENDER` varchar(10) DEFAULT NULL,
  `AGE` int DEFAULT NULL,
  `POSITION` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`TC_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CREW_MEMBER`
--

LOCK TABLES `CREW_MEMBER` WRITE;
/*!40000 ALTER TABLE `CREW_MEMBER` DISABLE KEYS */;
INSERT INTO `CREW_MEMBER` VALUES ('10000000001','Ahmet','Yilmaz','Male',45,'Captain'),('10000000002','Mehmet','Kaya','Male',38,'Chief Engineer'),('10000000003','Ayse','Demir','Female',34,'Second Officer'),('10000000004','Ali','Can','Male',29,'Third Officer'),('10000000005','Mustafa','Aydin','Male',41,'Boatswain'),('10000000006','Kemal','Sari','Male',36,'Engineer'),('10000000007','Emre','Polat','Male',28,'Engineer'),('10000000008','Burak','Arslan','Male',25,'Cadet'),('10000000009','Zeynep','Kurt','Female',32,'Chief Steward'),('10000000010','Elif','Tas','Female',27,'Steward'),('10000000011','Fatma','Yildiz','Female',35,'Cook'),('10000000012','Hakan','Oz','Male',39,'Able Seaman'),('10000000013','Serkan','Gunes','Male',31,'Able Seaman'),('10000000014','Onur','Celik','Male',26,'Cadet'),('10000000015','Murat','Dogan','Male',23,'Intern'),('10000000016','Deniz','Aksoy','Female',22,'Intern'),('10000000017','Can','Eren','Male',24,'Intern'),('10000000018','Selin','Yavuz','Female',21,'Intern'),('10000000019','Ibrahim','Toprak','Male',44,'Captain'),('10000000020','Volkan','Kilic','Male',37,'Chief Engineer'),('10000000021','Seda','Acar','Female',33,'Second Officer'),('10000000022','Berk','Ozturk','Male',28,'Third Officer'),('10000000023','Tolga','Sezer','Male',40,'Boatswain'),('10000000024','Yusuf','Kaplan','Male',35,'Able Seaman'),('10000000025','Okan','Uslu','Male',27,'Cadet'),('10000000026','Ece','Karaca','Female',29,'Steward'),('10000000027','Neslihan','Cetin','Female',31,'Cook'),('10000000028','Furkan','Demirel','Male',22,'Intern'),('10000000029','Kaan','Simsek','Male',24,'Intern'),('10000000030','Melis','Koc','Female',23,'Intern'),('10000000031','Baris','Aydogan','Male',34,'Officer'),('10000000032','Cem','Ucar','Male',36,'Engineer'),('10000000033','Pinar','Sahin','Female',30,'Steward'),('10000000034','Tolunay','Keskin','Male',41,'Able Seaman'),('10000000035','Ismail','Karaman','Male',38,'Boatswain'),('10000000036','Derya','Mutlu','Female',28,'Cadet'),('10000000037','Omer','Tasci','Male',33,'Engineer'),('10000000038','Esra','Bulut','Female',26,'Intern'),('10000000039','Sinan','Erdem','Male',35,'Officer'),('10000000040','Buse','Kilic','Female',24,'Intern'),('10000000041','Levent','Cakir','Male',42,'Captain'),('10000000042','Gokhan','Ates','Male',39,'Chief Engineer'),('10000000043','Sibel','Yalcin','Female',31,'Second Officer'),('10000000044','Umut','Kose','Male',27,'Third Officer'),('10000000045','Harun','Demirci','Male',36,'Engineer'),('10000000046','Aylin','Cetin','Female',29,'Steward'),('10000000047','Recep','Orhan','Male',41,'Able Seaman'),('10000000048','Nihan','Ekinci','Female',34,'Cook'),('10000000049','Kerem','Bozkurt','Male',28,'Cadet'),('10000000050','Asli','Guler','Female',25,'Intern'),('10000000051','Metin','Kurtulus','Male',37,'Officer'),('10000000052','Zeki','Kapici','Male',40,'Boatswain'),('10000000053','Cansu','Yigit','Female',32,'Steward'),('10000000054','Batuhan','Ozer','Male',26,'Cadet'),('10000000055','Ferhat','Akin','Male',35,'Engineer'),('10000000056','Gizem','Turan','Female',27,'Intern'),('10000000057','Halil','Savas','Male',43,'Able Seaman'),('10000000058','Ekin','Soylu','Female',24,'Intern'),('10000000059','Ozgur','Deniz','Male',38,'Officer'),('10000000060','Selma','Kaya','Female',34,'Cook'),('10000000061','Ilker','Yaman','Male',41,'Captain'),('10000000062','Serap','Efe','Female',29,'Steward'),('10000000063','Tayfun','Arda','Male',36,'Engineer'),('10000000064','Naz','Uslu','Female',23,'Intern'),('10000000065','Mert','Aydin','Male',27,'Cadet'),('10000000066','Pelin','Savas','Female',31,'Second Officer'),('10000000067','Huseyin','Celik','Male',44,'Boatswain'),('10000000068','Burcu','Demir','Female',28,'Steward'),('10000000069','Kadir','Gok','Male',35,'Able Seaman'),('10000000070','Yasemin','Topal','Female',26,'Intern'),('10000000071','Suat','Yoruk','Male',39,'Chief Engineer'),('10000000072','Zuhal','Akinci','Female',33,'Officer'),('10000000073','Enes','Bulbul','Male',24,'Intern'),('10000000074','Erdal','Kilic','Male',42,'Captain'),('10000000075','Damla','Ceylan','Female',29,'Steward'),('10000000076','Serdar','Polat','Male',37,'Engineer'),('10000000077','Filiz','Korkmaz','Female',35,'Cook'),('10000000078','Oguz','Sahin','Male',28,'Cadet'),('10000000079','Alican','Guler','Male',31,'Officer'),('10000000080','Merve','Altin','Female',25,'Intern'),('10000000081','Erol','Keser','Male',43,'Able Seaman'),('10000000082','Bahar','Uysal','Female',34,'Steward'),('10000000083','Sami','Tunc','Male',38,'Engineer'),('10000000084','Hande','Kose','Female',27,'Intern'),('10000000085','Volkan','Sahin','Male',41,'Boatswain'),('10000000086','Sinem','Arici','Female',30,'Second Officer'),('10000000087','Emrah','Aydemir','Male',36,'Officer'),('10000000088','Irem','Tok','Female',24,'Intern'),('10000000089','Koray','Yildirim','Male',35,'Able Seaman'),('10000000090','Dilan','Karakas','Female',28,'Steward'),('10000000091','Nuri','Akbulut','Male',44,'Captain'),('10000000092','Selcuk','Gunes','Male',39,'Chief Engineer'),('10000000093','Suna','Erdogan','Female',32,'Cook'),('10000000094','Cihan','Oztas','Male',27,'Cadet'),('10000000095','Asena','Yurt','Female',29,'Steward'),('10000000096','Baran','Kilic','Male',34,'Officer'),('10000000097','Elvan','Tekin','Female',26,'Intern'),('10000000098','Yavuz','Acar','Male',40,'Boatswain'),('10000000099','Nalan','Cicek','Female',31,'Second Officer'),('10000000100','Oytun','Demir','Male',23,'Intern'),('20000000001','Kemal','Yoruk','Male',46,'Captain'),('20000000002','Serhat','Akman','Male',39,'Chief Engineer'),('20000000003','Duygu','Sari','Female',35,'Second Officer'),('20000000004','Eren','Tas','Male',28,'Third Officer'),('20000000005','Orhan','Kaplan','Male',42,'Boatswain'),('20000000006','Tolga','Bingol','Male',34,'Engineer'),('20000000007','Ulas','Genc','Male',31,'Engineer'),('20000000008','Sena','Aydemir','Female',24,'Cadet'),('20000000009','Aysun','Erdal','Female',33,'Chief Steward'),('20000000010','Nergis','Kara','Female',27,'Steward'),('20000000011','Rasim','Kurt','Male',38,'Cook'),('20000000012','Salih','Ugur','Male',41,'Able Seaman'),('20000000013','Fikret','Bozan','Male',36,'Able Seaman'),('20000000014','Yigit','Korkut','Male',26,'Cadet'),('20000000016','Eylul','Savas','Female',23,'Intern'),('20000000017','Bora','Yaman','Male',25,'Intern'),('20000000018','Cansu','Altin','Female',24,'Intern'),('20000000019','Levent','Durmus','Male',44,'Captain'),('20000000020','Oguz','Ersoy','Male',37,'Chief Engineer'),('20000000021','Hande','Uslu','Female',32,'Second Officer'),('20000000022','Baris','Yildirim','Male',29,'Third Officer'),('20000000023','Cem','Polat','Male',40,'Boatswain'),('20000000024','Ismail','Arda','Male',35,'Able Seaman'),('20000000025','Kerem','Sahin','Male',27,'Cadet'),('20000000026','Melike','Gur','Female',30,'Steward'),('20000000027','Sibel','Ozkan','Female',34,'Cook'),('20000000028','Huseyin','Tekin','Male',22,'Intern'),('20000000029','Batuhan','Sevim','Male',24,'Intern'),('20000000030','Dilara','Gok','Female',23,'Intern'),('20000000031','Kadir','Cetin','Male',45,'Captain'),('20000000032','Volkan','Demir','Male',38,'Chief Engineer'),('20000000033','Zehra','Aksoy','Female',36,'Second Officer'),('20000000034','Mert','Acar','Male',28,'Third Officer'),('20000000035','Recep','Topal','Male',41,'Boatswain'),('20000000036','Burhan','Sancak','Male',34,'Engineer'),('20000000037','Onat','Bulut','Male',32,'Engineer'),('20000000038','Irem','Keskin','Female',25,'Cadet'),('20000000039','Pinar','Tuna','Female',33,'Chief Steward'),('20000000040','Selcuk','Yalcin','Male',39,'Cook'),('20000000041','Mevlut','Guler','Male',42,'Able Seaman'),('20000000042','Nihat','Sarac','Male',35,'Able Seaman'),('20000000043','Emir','Koc','Male',26,'Cadet'),('20000000044','Suat','Karaman','Male',23,'Intern'),('20000000045','Zeynep','Balci','Female',24,'Intern'),('20000000046','Omer','Caliskan','Male',37,'Engineer'),('20000000047','Feride','Cakir','Female',31,'Steward'),('20000000048','Umut','Gokce','Male',29,'Third Officer'),('20000000049','Yasemin','Demirel','Female',34,'Cook'),('20000000050','Halil','Yavuz','Male',40,'Able Seaman'),('20000000051','Faruk','Erdogan','Male',46,'Captain'),('20000000052','Sinan','Korkmaz','Male',39,'Chief Engineer'),('20000000053','Derya','Ozturk','Female',35,'Second Officer'),('20000000054','Tolunay','Kaplan','Male',30,'Third Officer'),('20000000055','Hasan','Boztepe','Male',43,'Boatswain'),('20000000056','Serdar','Ince','Male',34,'Engineer'),('20000000057','Yigit','Baysal','Male',28,'Engineer'),('20000000058','Nazli','Ekinci','Female',26,'Cadet'),('20000000059','Gul','Sari','Female',33,'Chief Steward'),('20000000060','Tuncay','Altuntas','Male',41,'Cook'),('20000000061','Orhan','Mutlu','Male',38,'Able Seaman'),('20000000062','Salih','Cakmak','Male',36,'Able Seaman'),('20000000063','Eren','Kilic','Male',24,'Cadet'),('20000000064','Berke','Tas','Male',22,'Intern'),('20000000065','Asli','Ozen','Female',23,'Intern'),('20000000066','Murat','Bayram','Male',45,'Engineer'),('20000000067','Sema','Dogan','Female',31,'Steward'),('20000000068','Ilker','Yildiz','Male',29,'Third Officer'),('20000000069','Bahar','Genc','Female',34,'Cook'),('20000000070','Riza','Demirci','Male',42,'Able Seaman'),('20000000071','Kemal','Sezgin','Male',47,'Captain'),('20000000072','Levent','Akman','Male',40,'Chief Engineer'),('20000000073','Aylin','Coban','Female',37,'Second Officer'),('20000000074','Furkan','Kaya','Male',28,'Third Officer'),('20000000075','Iskender','Ucar','Male',44,'Boatswain'),('20000000076','Hakan','Ozdemir','Male',35,'Engineer'),('20000000077','Cihan','Torun','Male',33,'Engineer'),('20000000078','Eda','Guler','Female',25,'Cadet'),('20000000079','Merve','Akbulut','Female',32,'Chief Steward'),('20000000080','Kamil','Soylemez','Male',39,'Cook'),('20000000081','Vedat','Aydemir','Male',41,'Able Seaman'),('20000000082','Ramazan','Tosun','Male',36,'Able Seaman'),('20000000083','Burcu','Yesil','Female',27,'Cadet'),('20000000084','Samet','Arikan','Male',23,'Intern'),('20000000085','Nisan','Uysal','Female',22,'Intern'),('20000000086','Engin','Efe','Male',34,'Engineer'),('20000000087','Pelin','Arda','Female',30,'Steward'),('20000000088','Kaan','Ozsoy','Male',31,'Third Officer'),('20000000089','Leyla','Kurtoglu','Female',35,'Cook'),('20000000090','Sadik','Polat','Male',43,'Able Seaman'),('20000000091','Yavuz','Karadag','Male',48,'Captain'),('20000000092','Okan','Bilgin','Male',41,'Chief Engineer'),('20000000093','Sevda','Tasci','Female',38,'Second Officer'),('20000000094','Arda','Sisman','Male',29,'Third Officer'),('20000000095','Cengiz','Boran','Male',45,'Boatswain'),('20000000096','Ugur','Bayindir','Male',36,'Engineer'),('20000000097','Zilan','Aslan','Female',28,'Cadet'),('20000000098','Taylan','Oner','Male',24,'Intern'),('20000000099','Esra','Bulbul','Female',23,'Intern'),('20000000100','Metin','Celik','Male',40,'Able Seaman');
/*!40000 ALTER TABLE `CREW_MEMBER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MAINTENANCE`
--

DROP TABLE IF EXISTS `MAINTENANCE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MAINTENANCE` (
  `MAINTENANCE_ID` varchar(20) NOT NULL,
  `SERVICE_DATE` date DEFAULT NULL,
  `DESCRIPTION` text,
  `SHIP_IMO_NO` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`MAINTENANCE_ID`),
  KEY `SHIP_IMO_NO` (`SHIP_IMO_NO`),
  CONSTRAINT `maintenance_ibfk_1` FOREIGN KEY (`SHIP_IMO_NO`) REFERENCES `SHIP` (`IMO_NO`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MAINTENANCE`
--

LOCK TABLES `MAINTENANCE` WRITE;
/*!40000 ALTER TABLE `MAINTENANCE` DISABLE KEYS */;
/*!40000 ALTER TABLE `MAINTENANCE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PORT`
--

DROP TABLE IF EXISTS `PORT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PORT` (
  `PORT_CODE` varchar(10) NOT NULL,
  `NAME` varchar(100) NOT NULL,
  `COUNTRY` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`PORT_CODE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PORT`
--

LOCK TABLES `PORT` WRITE;
/*!40000 ALTER TABLE `PORT` DISABLE KEYS */;
INSERT INTO `PORT` VALUES ('AEJEA','Jebel Ali Port','UAE'),('AUSYD','Sydney Port','Australia'),('BEANR','Antwerp Port','Belgium'),('BRSSZ','Santos Port','Brazil'),('CATOR','Toronto Port','Canada'),('CNHKG','Hong Kong Port','China'),('CNSHG','Shanghai Port','China'),('DEHAM','Hamburg Port','Germany'),('ESBCN','Barcelona Port','Spain'),('FRMRS','Marseille Port','France'),('GBLON','London Port','United Kingdom'),('GRPIR','Piraeus Port','Greece'),('GRTHS','Thessaloniki Port','Greece'),('INMUM','Mumbai Port','India'),('ITGEN','Genoa Port','Italy'),('ITNAP','Naples Port','Italy'),('JPTYO','Tokyo Port','Japan'),('KRBSN','Busan Port','South Korea'),('MXVER','Veracruz Port','Mexico'),('NLRTM','Rotterdam Port','Netherlands'),('NZAKL','Auckland Port','New Zealand'),('SGSIN','Singapore Port','Singapore'),('TRIST','Istanbul Port','Turkey'),('TRIZM','Izmir Port','Turkey'),('TRMER','Mersin Port','Turkey'),('TRSAM','Samsun Port','Turkey'),('USLAX','Los Angeles Port','USA'),('USNYC','New York Port','USA'),('USSEA','Seattle Port','USA'),('ZADUR','Durban Port','South Africa');
/*!40000 ALTER TABLE `PORT` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SHIP`
--

DROP TABLE IF EXISTS `SHIP`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SHIP` (
  `IMO_NO` varchar(20) NOT NULL,
  `NAME` varchar(100) NOT NULL,
  `YEAR_BUILT` int DEFAULT NULL,
  `GROSS_TONNAGE` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`IMO_NO`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SHIP`
--

LOCK TABLES `SHIP` WRITE;
/*!40000 ALTER TABLE `SHIP` DISABLE KEYS */;
INSERT INTO `SHIP` VALUES ('9000001','Black Sea Star',2010,45000.00),('9000002','Ocean Eagle',2014,62000.00),('9000003','Mediterranean Wind',2018,78000.00),('9000004','Blue Horizon',2020,91000.00),('9000005','Anatolian Pearl',2016,55000.00),('9000006','Northern Voyager',2019,68000.00),('9000007','Atlantic Pioneer',2021,84000.00),('9000008','Pacific Trader',2017,73000.00),('9000009','Baltic Carrier',2015,60000.00),('9000010','Red Sea Falcon',2013,52000.00),('9000011','Arctic Explorer',2022,88000.00),('9000012','Indian Ocean Queen',2011,48000.00);
/*!40000 ALTER TABLE `SHIP` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `TANKER`
--

DROP TABLE IF EXISTS `TANKER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TANKER` (
  `IMO_NO` varchar(20) NOT NULL,
  `LIQUID_VOLUME` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`IMO_NO`),
  CONSTRAINT `tanker_ibfk_1` FOREIGN KEY (`IMO_NO`) REFERENCES `SHIP` (`IMO_NO`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TANKER`
--

LOCK TABLES `TANKER` WRITE;
/*!40000 ALTER TABLE `TANKER` DISABLE KEYS */;
INSERT INTO `TANKER` VALUES ('9000002',75000.00),('9000004',98000.00),('9000005',65000.00),('9000009',70000.00),('9000010',60000.00),('9000012',68000.00);
/*!40000 ALTER TABLE `TANKER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `VOYAGE`
--

DROP TABLE IF EXISTS `VOYAGE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `VOYAGE` (
  `VOYAGE_ID` varchar(20) NOT NULL,
  `START_DATE` date DEFAULT NULL,
  `ESTIMATED_ARR` date DEFAULT NULL,
  `SHIP_IMO_NO` varchar(20) DEFAULT NULL,
  `DEPARTS_FROM_CODE` varchar(10) DEFAULT NULL,
  `ARRIVE_AT_CODE` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`VOYAGE_ID`),
  KEY `SHIP_IMO_NO` (`SHIP_IMO_NO`),
  KEY `DEPARTS_FROM_CODE` (`DEPARTS_FROM_CODE`),
  KEY `ARRIVE_AT_CODE` (`ARRIVE_AT_CODE`),
  CONSTRAINT `voyage_ibfk_1` FOREIGN KEY (`SHIP_IMO_NO`) REFERENCES `SHIP` (`IMO_NO`),
  CONSTRAINT `voyage_ibfk_2` FOREIGN KEY (`DEPARTS_FROM_CODE`) REFERENCES `PORT` (`PORT_CODE`),
  CONSTRAINT `voyage_ibfk_3` FOREIGN KEY (`ARRIVE_AT_CODE`) REFERENCES `PORT` (`PORT_CODE`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `VOYAGE`
--

LOCK TABLES `VOYAGE` WRITE;
/*!40000 ALTER TABLE `VOYAGE` DISABLE KEYS */;
INSERT INTO `VOYAGE` VALUES ('V001','2026-01-10','2026-01-25','9000001','TRIST','NLRTM'),('V002','2026-01-12','2026-01-30','9000002','USNYC','DEHAM'),('V003','2026-01-15','2026-02-05','9000003','ITGEN','SGSIN'),('V004','2026-01-18','2026-02-08','9000004','GRPIR','USNYC'),('V005','2026-01-20','2026-02-01','9000005','TRMER','ITGEN'),('V006','2026-01-22','2026-02-10','9000006','NLRTM','TRSAM'),('V007','2026-01-25','2026-02-12','9000007','DEHAM','GRPIR');
/*!40000 ALTER TABLE `VOYAGE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `WORKS_AT`
--

DROP TABLE IF EXISTS `WORKS_AT`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WORKS_AT` (
  `TC_ID` char(11) NOT NULL,
  `SHIP_IMO_NO` varchar(20) NOT NULL,
  PRIMARY KEY (`TC_ID`,`SHIP_IMO_NO`),
  KEY `SHIP_IMO_NO` (`SHIP_IMO_NO`),
  CONSTRAINT `works_at_ibfk_1` FOREIGN KEY (`TC_ID`) REFERENCES `CREW_MEMBER` (`TC_ID`),
  CONSTRAINT `works_at_ibfk_2` FOREIGN KEY (`SHIP_IMO_NO`) REFERENCES `SHIP` (`IMO_NO`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `WORKS_AT`
--

LOCK TABLES `WORKS_AT` WRITE;
/*!40000 ALTER TABLE `WORKS_AT` DISABLE KEYS */;
INSERT INTO `WORKS_AT` VALUES ('10000000001','9000001'),('10000000002','9000001'),('10000000003','9000001'),('10000000004','9000001'),('10000000005','9000001'),('10000000006','9000001'),('10000000007','9000001'),('10000000008','9000001'),('10000000009','9000001'),('10000000010','9000001'),('10000000011','9000001'),('10000000012','9000001'),('10000000013','9000001'),('10000000014','9000001'),('10000000015','9000002'),('10000000016','9000002'),('10000000017','9000002'),('10000000018','9000002'),('10000000019','9000002'),('10000000020','9000002'),('10000000021','9000002'),('10000000022','9000002'),('10000000023','9000002'),('10000000024','9000002'),('10000000025','9000002'),('10000000026','9000002'),('10000000027','9000002'),('10000000028','9000002'),('10000000029','9000003'),('10000000030','9000003'),('10000000031','9000003'),('10000000032','9000003'),('10000000033','9000003'),('10000000034','9000003'),('10000000035','9000003'),('10000000036','9000003'),('10000000037','9000003'),('10000000038','9000003'),('10000000039','9000003'),('10000000040','9000003'),('10000000041','9000003'),('10000000042','9000003'),('10000000043','9000004'),('10000000044','9000004'),('10000000045','9000004'),('10000000046','9000004'),('10000000047','9000004'),('10000000048','9000004'),('10000000049','9000004'),('10000000050','9000004'),('10000000051','9000004'),('10000000052','9000004'),('10000000053','9000004'),('10000000054','9000004'),('10000000055','9000004'),('10000000056','9000004'),('10000000057','9000005'),('10000000058','9000005'),('10000000059','9000005'),('10000000060','9000005'),('10000000061','9000005'),('10000000062','9000005'),('10000000063','9000005'),('10000000064','9000005'),('10000000065','9000005'),('10000000066','9000005'),('10000000067','9000005'),('10000000068','9000005'),('10000000069','9000005'),('10000000070','9000005'),('10000000071','9000006'),('10000000072','9000006'),('10000000073','9000006'),('10000000074','9000006'),('10000000075','9000006'),('10000000076','9000006'),('10000000077','9000006'),('10000000078','9000006'),('10000000079','9000006'),('10000000080','9000006'),('10000000081','9000006'),('10000000082','9000006'),('10000000083','9000006'),('10000000084','9000006'),('10000000085','9000007'),('10000000086','9000007'),('10000000087','9000007'),('10000000088','9000007'),('10000000089','9000007'),('10000000090','9000007'),('10000000091','9000007'),('10000000092','9000007'),('10000000093','9000007'),('10000000094','9000007'),('10000000095','9000007'),('10000000096','9000007'),('10000000097','9000007'),('10000000098','9000007'),('10000000099','9000008'),('10000000100','9000008'),('20000000001','9000008'),('20000000002','9000008'),('20000000003','9000008'),('20000000004','9000008'),('20000000005','9000008'),('20000000006','9000008'),('20000000007','9000008'),('20000000008','9000008'),('20000000009','9000008'),('20000000010','9000008'),('20000000011','9000008'),('20000000012','9000008'),('20000000013','9000009'),('20000000014','9000009'),('20000000016','9000009'),('20000000017','9000009'),('20000000018','9000009'),('20000000019','9000009'),('20000000020','9000009'),('20000000021','9000009'),('20000000022','9000009'),('20000000023','9000009'),('20000000024','9000009'),('20000000025','9000009'),('20000000026','9000009'),('20000000027','9000009'),('20000000028','9000010'),('20000000029','9000010'),('20000000030','9000010'),('20000000031','9000010'),('20000000032','9000010'),('20000000033','9000010'),('20000000034','9000010'),('20000000035','9000010'),('20000000036','9000010'),('20000000037','9000010'),('20000000038','9000010'),('20000000039','9000010'),('20000000040','9000010'),('20000000041','9000010'),('20000000042','9000011'),('20000000043','9000011'),('20000000044','9000011'),('20000000045','9000011'),('20000000046','9000011'),('20000000047','9000011'),('20000000048','9000011'),('20000000049','9000011'),('20000000050','9000011'),('20000000051','9000011'),('20000000052','9000011'),('20000000053','9000011'),('20000000054','9000011'),('20000000055','9000011'),('20000000056','9000012'),('20000000057','9000012'),('20000000058','9000012'),('20000000059','9000012'),('20000000060','9000012'),('20000000061','9000012'),('20000000062','9000012'),('20000000063','9000012'),('20000000064','9000012'),('20000000065','9000012'),('20000000066','9000012'),('20000000067','9000012'),('20000000068','9000012'),('20000000069','9000012');
/*!40000 ALTER TABLE `WORKS_AT` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-22 19:26:34
