-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: nailart
-- ------------------------------------------------------
-- Server version	26.10.0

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
-- Table structure for table `eszkozok`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eszkozok` (
  `eszkoz_id` int NOT NULL AUTO_INCREMENT,
  `telephely_id` int DEFAULT NULL,
  `eszkoz_nev` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `eszkoz_tipus` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `modell` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `funkcio` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`eszkoz_id`),
  UNIQUE KEY `eszkoz_nev` (`eszkoz_nev`),
  KEY `telephely_id` (`telephely_id`),
  CONSTRAINT `eszkozok_ibfk_1` FOREIGN KEY (`telephely_id`) REFERENCES `telephelyek` (`telephely_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eszkozok`
--

LOCK TABLES `eszkozok` WRITE;
/*!40000 ALTER TABLE `eszkozok` DISABLE KEYS */;
INSERT INTO `eszkozok` VALUES (1,1,'Miskolc-R','Router','Cisco 2911','Kozponti forgalomiranyitas, NAT, VPN'),(2,1,'Core-SW1','L3 Switch','Cisco 3560','HSRP, LACP, VLAN routing'),(3,1,'Core-SW2','L3 Switch','Cisco 3560','Redundans kozponti switch'),(4,1,'Miskolc-SW','L2 Switch','Cisco 2960','Hozzaferesi switch'),(5,1,'Miskolc-Tuzfal','Tuzfal','Cisco ASA','ADMIN halozat vedelme'),(6,1,'Network Controller','Controller','Network Controller','REST API automatizalas'),(7,2,'Tvaros-R','Router','Cisco 2911','Telephelyi forgalomiranyitas'),(8,2,'Tvaros-SW','L2 Switch','Cisco 2960','Hozzaferesi switch'),(9,3,'Barcika-R','Router','Cisco 2911','Telephelyi routing, VPN'),(10,3,'Barcika-SW','L2 Switch','Cisco 2960','Hozzaferesi switch'),(11,NULL,'ISP1','Router','Cisco 2911','Internetszolgaltato, WAN kapcsolat'),(12,NULL,'ISP2','Router','Cisco 2911','Internetszolgaltato, redundans WAN kapcsolat'),(13,1,'Miskolc-AP','Access Point',NULL,'SSID: NailArt-Miskolc; 2.4 GHz; CH1; WPA2-PSK; AES; 140 m'),(14,3,'Barcika-AP','Access Point',NULL,'SSID: NailArt-Barcika; 2.4 GHz; CH6; WPA2-PSK; AES; 140 m'),(15,2,'Tvaros-AP','Access Point',NULL,'SSID: NailArt-Tvaros; 2.4 GHz; CH11; WPA2-PSK; AES; 140 m');
/*!40000 ALTER TABLE `eszkozok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `felhasznalok`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `felhasznalok` (
  `felhasznalo_id` int NOT NULL AUTO_INCREMENT,
  `telephely_id` int NOT NULL,
  `szerver_id` int NOT NULL,
  `felhasznalonev` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tartomany` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `szervezeti_egyseg` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `biztonsagi_csoport` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`felhasznalo_id`),
  UNIQUE KEY `felhasznalonev` (`felhasznalonev`),
  KEY `telephely_id` (`telephely_id`),
  KEY `szerver_id` (`szerver_id`),
  CONSTRAINT `felhasznalok_ibfk_1` FOREIGN KEY (`telephely_id`) REFERENCES `telephelyek` (`telephely_id`),
  CONSTRAINT `felhasznalok_ibfk_2` FOREIGN KEY (`szerver_id`) REFERENCES `szerverek` (`szerver_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `felhasznalok`
--

LOCK TABLES `felhasznalok` WRITE;
/*!40000 ALTER TABLE `felhasznalok` DISABLE KEYS */;
INSERT INTO `felhasznalok` VALUES (1,1,4,'miskolc','nailart.test','Miskolc','GG_Miskolc'),(2,2,4,'tiszaujvaros','nailart.test','Tiszaujvaros','GG_Tiszaujvaros'),(3,3,4,'barcika','nailart.test','Kazincbarcika','GG_Kazincbarcika');
/*!40000 ALTER TABLE `felhasznalok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hibajegyek`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hibajegyek` (
  `hiba_id` int NOT NULL AUTO_INCREMENT,
  `teszt_id` int DEFAULT NULL,
  `hiba_nev` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hiba_leiras` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `megoldas` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `allapot` enum('Nyitott','Megoldott','Korlatozas') COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`hiba_id`),
  KEY `teszt_id` (`teszt_id`),
  CONSTRAINT `hibajegyek_ibfk_1` FOREIGN KEY (`teszt_id`) REFERENCES `tesztelesek` (`teszt_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hibajegyek`
--

LOCK TABLES `hibajegyek` WRITE;
/*!40000 ALTER TABLE `hibajegyek` DISABLE KEYS */;
INSERT INTO `hibajegyek` VALUES (1,5,'Vendeg IPv4 ACL','Az ACL hozzarendelese hianyzik a VLAN40 interfeszrol','Ujrakonfiguralas sikertelen, tovabbi vizsgalat szukseges','Nyitott'),(2,1,'OSPF IPv6 utvonalhiany','Atmeneti IPv6 eleresi problema','Packet Tracer fajl ujranyitasa utan helyreallt','Megoldott'),(3,12,'Windows Server elerhetetlenseg','A virtualis szerver atmenetileg nem volt elerheto','Ujrainditas es fokozatos VM inditas','Megoldott'),(4,8,'Controller eszkoztamogatas','A Controller nem kezeli az osszes halozati eszkozt','Harom access switch kezelese igazolt','Korlatozas'),(5,7,'IPv6 redundancia','Nincs IPv6 HSRP megvalositas','Tovabbfejlesztesi lehetoseg','Korlatozas'),(6,13,'Biztonsagi mentes','A mentes nem teljes rendszermentes','Kulon mentési cel kialakitasa javasolt','Korlatozas'),(7,11,'Nyomtato teszteles','Fizikai nyomtatas nem kerult tesztelesre','Virtualis nyomtato csatlakoztatasa igazolt','Korlatozas');
/*!40000 ALTER TABLE `hibajegyek` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ip_cimek`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ip_cimek` (
  `ip_id` int NOT NULL AUTO_INCREMENT,
  `eszkoz_id` int DEFAULT NULL,
  `vlan_id` int DEFAULT NULL,
  `interfesz` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_cim` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_verzio` enum('IPv4','IPv6') COLLATE utf8mb4_unicode_ci NOT NULL,
  `prefix_hossz` int NOT NULL,
  `megjegyzes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ip_id`),
  KEY `eszkoz_id` (`eszkoz_id`),
  KEY `vlan_id` (`vlan_id`),
  CONSTRAINT `ip_cimek_ibfk_1` FOREIGN KEY (`eszkoz_id`) REFERENCES `eszkozok` (`eszkoz_id`),
  CONSTRAINT `ip_cimek_ibfk_2` FOREIGN KEY (`vlan_id`) REFERENCES `vlanok` (`vlan_id`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ip_cimek`
--

LOCK TABLES `ip_cimek` WRITE;
/*!40000 ALTER TABLE `ip_cimek` DISABLE KEYS */;
INSERT INTO `ip_cimek` VALUES (1,2,10,'Vlan10','192.168.10.2','IPv4',24,'Core-SW1'),(2,3,10,'Vlan10','192.168.10.3','IPv4',24,'Core-SW2'),(3,2,20,'Vlan20','192.168.20.2','IPv4',24,'Core-SW1'),(4,3,20,'Vlan20','192.168.20.3','IPv4',24,'Core-SW2'),(5,2,30,'Vlan30','192.168.30.2','IPv4',24,'Core-SW1'),(6,3,30,'Vlan30','192.168.30.3','IPv4',24,'Core-SW2'),(7,2,40,'Vlan40','192.168.40.2','IPv4',24,'Core-SW1'),(8,3,40,'Vlan40','192.168.40.3','IPv4',24,'Core-SW2'),(9,2,50,'Vlan50','192.168.50.2','IPv4',24,'Core-SW1'),(10,3,50,'Vlan50','192.168.50.3','IPv4',24,'Core-SW2'),(11,2,99,'Vlan99','192.168.99.2','IPv4',24,'Core-SW1'),(12,3,99,'Vlan99','192.168.99.3','IPv4',24,'Core-SW2'),(13,6,99,NULL,'192.168.99.10','IPv4',24,'Network Controller'),(14,5,80,'Vlan1','192.168.80.1','IPv4',24,'ASA inside'),(15,5,90,NULL,'192.168.90.250','IPv4',24,'ASA outside'),(16,1,NULL,'GigabitEthernet0/1','10.255.0.1','IPv4',30,'Miskolc - ISP1'),(17,11,NULL,'GigabitEthernet0/0','10.255.0.2','IPv4',30,'ISP1 - Miskolc'),(18,1,NULL,'GigabitEthernet0/0','10.255.1.1','IPv4',30,'Miskolc - Core-SW1'),(19,1,NULL,'GigabitEthernet0/2','10.255.1.5','IPv4',30,'Miskolc - Core-SW2'),(20,1,NULL,'GigabitEthernet0/0','2001:DB8:100:7::1','IPv6',64,'Miskolc - Core-SW1'),(21,1,NULL,'GigabitEthernet0/1','2001:DB8:100:1::1','IPv6',64,'Miskolc - ISP1'),(22,1,NULL,'GigabitEthernet0/2','2001:DB8:100:8::1','IPv6',64,'Miskolc - Core-SW2'),(23,11,NULL,'GigabitEthernet0/1','10.255.0.6','IPv4',30,'ISP1 - Barcika'),(24,11,NULL,'GigabitEthernet0/2','10.255.0.9','IPv4',30,'ISP1 - ISP2'),(25,11,NULL,'GigabitEthernet0/0','2001:DB8:100:1::2','IPv6',64,'ISP1 - Miskolc'),(26,11,NULL,'GigabitEthernet0/1','2001:DB8:100:2::2','IPv6',64,'ISP1 - Barcika'),(27,11,NULL,'GigabitEthernet0/2','2001:DB8:100:3::1','IPv6',64,'ISP1 - ISP2'),(28,12,NULL,'GigabitEthernet0/0','10.255.0.10','IPv4',30,'ISP2 - ISP1'),(29,12,NULL,'GigabitEthernet0/1','10.255.0.14','IPv4',30,'ISP2 - Tvaros'),(30,12,NULL,'GigabitEthernet0/2','203.0.113.1','IPv4',24,'Internet'),(31,12,NULL,'GigabitEthernet0/0','2001:DB8:100:3::2','IPv6',64,'ISP2 - ISP1'),(32,12,NULL,'GigabitEthernet0/1','2001:DB8:100:4::2','IPv6',64,'ISP2 - Tvaros'),(33,12,NULL,'GigabitEthernet0/2','2001:DB8:100:6::1','IPv6',64,'Internet'),(34,9,60,'GigabitEthernet0/0','192.168.60.1','IPv4',24,'Barcika LAN atjaro'),(35,9,NULL,'GigabitEthernet0/1','10.255.0.5','IPv4',30,'Barcika - ISP1'),(36,9,NULL,'GigabitEthernet0/2','10.255.0.17','IPv4',30,'Barcika - Tvaros'),(37,9,60,'GigabitEthernet0/0','2001:DB8:60::1','IPv6',64,'Barcika LAN atjaro'),(38,9,NULL,'GigabitEthernet0/1','2001:DB8:100:2::1','IPv6',64,'Barcika - ISP1'),(39,9,NULL,'GigabitEthernet0/2','2001:DB8:100:5::1','IPv6',64,'Barcika - Tvaros'),(40,7,70,'GigabitEthernet0/0','192.168.70.1','IPv4',24,'Tvaros LAN atjaro'),(41,7,NULL,'GigabitEthernet0/1','10.255.0.13','IPv4',30,'Tvaros - ISP2'),(42,7,NULL,'GigabitEthernet0/2','10.255.0.18','IPv4',30,'Tvaros - Barcika'),(43,7,70,'GigabitEthernet0/0','2001:DB8:70::1','IPv6',64,'Tvaros LAN atjaro'),(44,7,NULL,'GigabitEthernet0/1','2001:DB8:100:4::1','IPv6',64,'Tvaros - ISP2'),(45,7,NULL,'GigabitEthernet0/2','2001:DB8:100:5::2','IPv6',64,'Tvaros - Barcika'),(46,2,NULL,'FastEthernet0/24','10.255.1.2','IPv4',30,'Core-SW1 - Miskolc-R'),(47,2,90,'Vlan90','192.168.90.2','IPv4',24,'ASA-TRANSIT'),(48,2,NULL,'FastEthernet0/24','2001:DB8:100:7::2','IPv6',64,'Core-SW1 - Miskolc-R'),(49,2,10,'Vlan10','2001:DB8:10::2','IPv6',64,'HOME atjaro'),(50,2,20,'Vlan20','2001:DB8:20::2','IPv6',64,'BUSINESS atjaro'),(51,2,30,'Vlan30','2001:DB8:30::2','IPv6',64,'SERVERS atjaro'),(52,2,40,'Vlan40','2001:DB8:40::2','IPv6',64,'GUEST atjaro'),(53,2,50,'Vlan50','2001:DB8:50::2','IPv6',64,'IOT atjaro'),(54,2,99,'Vlan99','2001:DB8:99::2','IPv6',64,'MANAGEMENT atjaro'),(55,3,NULL,'FastEthernet0/24','10.255.1.6','IPv4',30,'Core-SW2 - Miskolc-R'),(56,3,90,'Vlan90','192.168.90.3','IPv4',24,'ASA-TRANSIT'),(57,3,NULL,'FastEthernet0/24','2001:DB8:100:8::2','IPv6',64,'Core-SW2 - Miskolc-R'),(58,3,10,'Vlan10','2001:DB8:10::3','IPv6',64,'HOME tartalek atjaro'),(59,3,20,'Vlan20','2001:DB8:20::3','IPv6',64,'BUSINESS'),(60,3,30,'Vlan30','2001:DB8:30::3','IPv6',64,'SERVERS'),(61,3,40,'Vlan40','2001:DB8:40::3','IPv6',64,'GUEST'),(62,3,50,'Vlan50','2001:DB8:50::3','IPv6',64,'IOT'),(63,3,99,'Vlan99','2001:DB8:99::3','IPv6',64,'MANAGEMENT'),(64,4,99,'Vlan99','192.168.99.11','IPv4',24,'Miskolc-SW management'),(65,10,60,'Vlan60','192.168.60.2','IPv4',24,'Barcika-SW management'),(66,8,70,'Vlan70','192.168.70.2','IPv4',24,'Tvaros-SW management'),(67,11,NULL,'Loopback100','198.51.100.1','IPv4',32,'STATIC-ROUTE-TEST');
/*!40000 ALTER TABLE `ip_cimek` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jogosultsagok`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jogosultsagok` (
  `jogosultsag_id` int NOT NULL AUTO_INCREMENT,
  `felhasznalo_id` int NOT NULL,
  `eroforras` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hozzaferes` enum('Olvasas','Olvasas/iras','Tiltva') COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`jogosultsag_id`),
  UNIQUE KEY `felhasznalo_id` (`felhasznalo_id`,`eroforras`),
  CONSTRAINT `jogosultsagok_ibfk_1` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`felhasznalo_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jogosultsagok`
--

LOCK TABLES `jogosultsagok` WRITE;
/*!40000 ALTER TABLE `jogosultsagok` DISABLE KEYS */;
INSERT INTO `jogosultsagok` VALUES (1,1,'Miskolc','Olvasas/iras'),(2,1,'Tiszaujvaros','Tiltva'),(3,1,'Kazincbarcika','Tiltva'),(4,1,'Kozos','Olvasas/iras'),(5,2,'Miskolc','Tiltva'),(6,2,'Tiszaujvaros','Olvasas/iras'),(7,2,'Kazincbarcika','Tiltva'),(8,2,'Kozos','Olvasas/iras'),(9,3,'Miskolc','Tiltva'),(10,3,'Tiszaujvaros','Tiltva'),(11,3,'Kazincbarcika','Olvasas/iras'),(12,3,'Kozos','Olvasas/iras');
/*!40000 ALTER TABLE `jogosultsagok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `szerverek`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `szerverek` (
  `szerver_id` int NOT NULL AUTO_INCREMENT,
  `telephely_id` int DEFAULT NULL,
  `szerver_nev` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `operacios_rendszer` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ipv4_cim` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kornyezet` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `funkcio` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ipv6_cim` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ipv4_atjaro` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ipv6_atjaro` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`szerver_id`),
  UNIQUE KEY `szerver_nev` (`szerver_nev`,`kornyezet`),
  KEY `telephely_id` (`telephely_id`),
  CONSTRAINT `szerverek_ibfk_1` FOREIGN KEY (`telephely_id`) REFERENCES `telephelyek` (`telephely_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `szerverek`
--

LOCK TABLES `szerverek` WRITE;
/*!40000 ALTER TABLE `szerverek` DISABLE KEYS */;
INSERT INTO `szerverek` VALUES (1,1,'Windows',NULL,'192.168.30.10','Packet Tracer','DHCP, DNS','2001:DB8:30::10','192.168.30.1','2001:DB8:30::2'),(2,1,'Linux',NULL,'192.168.30.20','Packet Tracer','Belso webszerver','2001:DB8:30::20','192.168.30.1','2001:DB8:30::2'),(3,1,'Public-Web',NULL,'192.168.30.30','Packet Tracer','Nyilvanos webszerver',NULL,'192.168.30.1',NULL),(4,1,'NAILART-DC01','Windows Server 2022 Standard','192.168.30.10','VirtualBox','AD, DNS, DHCP, SMB, GPO, Print Server','2001:DB8:30::10',NULL,NULL),(5,1,'nailart-linux','Ubuntu 26.04.1 LTS','192.168.30.20','VirtualBox','Apache2, HTTP, HTTPS, SSH, Backup','2001:DB8:30::20',NULL,NULL),(6,NULL,'Internet',NULL,'203.0.113.10','Packet Tracer','Internet szimulacio, kulso tesztkiszolgalo','2001:DB8:100:6::10','203.0.113.1','2001:DB8:100:6::1');
/*!40000 ALTER TABLE `szerverek` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `szolgaltatasok`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `szolgaltatasok` (
  `szolgaltatas_id` int NOT NULL AUTO_INCREMENT,
  `szerver_id` int NOT NULL,
  `szolgaltatas_nev` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `protokoll` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `port` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `leiras` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`szolgaltatas_id`),
  UNIQUE KEY `szerver_id` (`szerver_id`,`szolgaltatas_nev`),
  CONSTRAINT `szolgaltatasok_ibfk_1` FOREIGN KEY (`szerver_id`) REFERENCES `szerverek` (`szerver_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `szolgaltatasok`
--

LOCK TABLES `szolgaltatasok` WRITE;
/*!40000 ALTER TABLE `szolgaltatasok` DISABLE KEYS */;
INSERT INTO `szolgaltatasok` VALUES (1,1,'DHCP','UDP','67/68','Automatikus IP-cim kiosztas'),(2,1,'DNS','TCP/UDP','53','Nevfeloldas'),(3,2,'HTTP','TCP','80','Belso weboldal'),(4,2,'HTTPS','TCP','443','Titkositott webeleres'),(5,3,'HTTP','TCP','80','Nyilvanos weboldal'),(6,3,'HTTPS','TCP','443','Titkositott nyilvanos webeleres'),(7,4,'Active Directory','TCP/UDP','389/88','Tartomanyi hitelesites'),(8,4,'DNS','TCP/UDP','53','Tartomanyi nevfeloldas'),(9,4,'DHCP','UDP','67/68','Automatikus IP-cim kiosztas'),(10,4,'SMB','TCP','445','Fajlmegosztas'),(11,4,'Print Server',NULL,NULL,'Nyomtato megosztasa'),(12,4,'GPO',NULL,NULL,'Csoporthazirend kezelese'),(13,4,'Software Deployment',NULL,NULL,'Automatikus 7-Zip telepites'),(14,5,'HTTP','TCP','80','Apache2 webszerver'),(15,5,'HTTPS','TCP','443','Titkositott weboldal'),(16,5,'SSH','TCP','22','Tavoli szerveradminisztracio'),(17,5,'Cron Backup',NULL,NULL,'Automatizalt biztonsagi mentes');
/*!40000 ALTER TABLE `szolgaltatasok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `telephelyek`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `telephelyek` (
  `telephely_id` int NOT NULL AUTO_INCREMENT,
  `nev` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `varos` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `szerepkor` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`telephely_id`),
  UNIQUE KEY `nev` (`nev`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `telephelyek`
--

LOCK TABLES `telephelyek` WRITE;
/*!40000 ALTER TABLE `telephelyek` DISABLE KEYS */;
INSERT INTO `telephelyek` VALUES (1,'Miskolc','Miskolc','Kozponti telephely'),(2,'Tiszaujvaros','Tiszaújváros','Fioktelephely'),(3,'Kazincbarcika','Kazincbarcika','Fioktelephely');
/*!40000 ALTER TABLE `telephelyek` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tesztelesek`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tesztelesek` (
  `teszt_id` int NOT NULL AUTO_INCREMENT,
  `teszt_kod` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `teszt_nev` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kornyezet` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `eredmeny` enum('Sikeres','Reszben sikeres','Sikertelen') COLLATE utf8mb4_unicode_ci NOT NULL,
  `megjegyzes` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`teszt_id`),
  UNIQUE KEY `teszt_kod` (`teszt_kod`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tesztelesek`
--

LOCK TABLES `tesztelesek` WRITE;
/*!40000 ALTER TABLE `tesztelesek` DISABLE KEYS */;
INSERT INTO `tesztelesek` VALUES (1,'40/A','IPv4 es IPv6 kapcsolat','Packet Tracer','Sikeres','Telephelyek kozotti kapcsolat mukodik'),(2,'40/B','DHCP es DNS','Packet Tracer','Sikeres','Automatikus IP-kiosztas es nevfeloldas'),(3,'40/C','Routing','Packet Tracer','Sikeres','OSPF, ECMP, statikus utvonal'),(4,'40/D','NAT es PAT','Packet Tracer','Sikeres','Cimforditas mukodik'),(5,'40/E','ACL es ASA','Packet Tracer','Reszben sikeres','Vendeg IPv4 szures hibaja'),(6,'40/F','Site-to-site VPN','Packet Tracer','Sikeres','7 titkositott es 7 visszafejtett csomag'),(7,'40/G','Halozati redundancia','Packet Tracer','Sikeres','LACP, RSTP, HSRP es WAN'),(8,'40/H','Python automatizalas','Packet Tracer','Sikeres','HTTP 200, 3 kezelt switch'),(9,'41/A','AD, DHCP, DNS','VirtualBox','Sikeres','Tartomanyi tagsag es nevfeloldas'),(10,'41/B','Fajlmegosztas','VirtualBox','Sikeres','Korabbi teszt alapjan, vegso ujrateszt nem igazolt'),(11,'41/C-E','Nyomtato es GPO','VirtualBox','Sikeres','Nyomtato csatlakozik, 7-Zip telepitve'),(12,'42','HTTP es HTTPS','VirtualBox','Sikeres','Ujrainditas utan mukodik, visszajelzes alapjan'),(13,'38','Automatikus mentes','VirtualBox','Sikeres','3 mentes, egyezo SHA256');
/*!40000 ALTER TABLE `tesztelesek` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vlanok`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vlanok` (
  `vlan_id` int NOT NULL,
  `telephely_id` int NOT NULL,
  `vlan_nev` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ipv4_halozat` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ipv6_halozat` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ipv4_atjaro` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`vlan_id`),
  KEY `telephely_id` (`telephely_id`),
  CONSTRAINT `vlanok_ibfk_1` FOREIGN KEY (`telephely_id`) REFERENCES `telephelyek` (`telephely_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vlanok`
--

LOCK TABLES `vlanok` WRITE;
/*!40000 ALTER TABLE `vlanok` DISABLE KEYS */;
INSERT INTO `vlanok` VALUES (10,1,'HOME','192.168.10.0/24','2001:DB8:10::/64','192.168.10.1'),(20,1,'BUSINESS','192.168.20.0/24','2001:DB8:20::/64','192.168.20.1'),(30,1,'SERVERS','192.168.30.0/24','2001:DB8:30::/64','192.168.30.1'),(40,1,'GUEST','192.168.40.0/24','2001:DB8:40::/64','192.168.40.1'),(50,1,'IOT','192.168.50.0/24','2001:DB8:50::/64','192.168.50.1'),(60,3,'BARCIKA','192.168.60.0/24','2001:DB8:60::/64','192.168.60.1'),(70,2,'TVAROS','192.168.70.0/24','2001:DB8:70::/64','192.168.70.1'),(80,1,'ADMIN','192.168.80.0/24',NULL,'192.168.80.1'),(90,1,'ASA-TRANSIT','192.168.90.0/24',NULL,'192.168.90.1'),(99,1,'MANAGEMENT','192.168.99.0/24','2001:DB8:99::/64','192.168.99.1');
/*!40000 ALTER TABLE `vlanok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'nailart'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-15 22:07:14
