-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: ia-database.cgck0upkbdml.us-east-1.rds.amazonaws.com    Database: db_lavanderia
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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '';

--
-- Table structure for table `TBL_LAVANDERIA_CITAS`
--

DROP TABLE IF EXISTS `TBL_LAVANDERIA_CITAS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TBL_LAVANDERIA_CITAS` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ID_CLIENTE` int NOT NULL,
  `NOMBRE_COMPLETO` varchar(255) NOT NULL,
  `FECHA_SERVICIO` date NOT NULL,
  `HORA_SERVICIO` time NOT NULL,
  `TIPO_SERVICIO` enum('lavado','planchado') NOT NULL,
  `CANTIDAD_PRENDAS` int NOT NULL,
  `PRECIO_BASE` decimal(10,2) NOT NULL,
  `DESCUENTO` decimal(10,2) DEFAULT '0.00',
  `PRECIO_FINAL` decimal(10,2) NOT NULL,
  `PROMOCION_APLICADA` varchar(50) DEFAULT NULL,
  `ESTADO` enum('pendiente','confirmada','completada','cancelada') DEFAULT 'pendiente',
  `FECHA_CREACION` datetime DEFAULT CURRENT_TIMESTAMP,
  `ARCHIVADO` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`ID`),
  KEY `ID_CLIENTE` (`ID_CLIENTE`),
  CONSTRAINT `TBL_LAVANDERIA_CITAS_ibfk_1` FOREIGN KEY (`ID_CLIENTE`) REFERENCES `TBL_LAVANDERIA_CLIENTES` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TBL_LAVANDERIA_CITAS`
--

/*!40000 ALTER TABLE `TBL_LAVANDERIA_CITAS` DISABLE KEYS */;
INSERT INTO `TBL_LAVANDERIA_CITAS` VALUES (2,1,'Erick Samperio','2028-11-25','11:40:00','lavado',3,150.00,50.00,100.00,'2x1','pendiente','2025-11-28 06:44:47',0),(3,1,'Erick','2029-11-25','11:50:00','lavado',6,300.00,0.00,300.00,NULL,'pendiente','2025-11-28 06:51:22',0),(4,1,'Erick','2029-11-25','14:30:00','lavado',2,100.00,0.00,100.00,NULL,'pendiente','2025-11-28 06:55:37',0),(5,1,'Erick','2029-11-25','14:30:00','',2,100.00,0.00,100.00,NULL,'pendiente','2025-11-28 07:02:09',0),(6,1,'Rick','2015-06-25','14:30:00','',3,90.00,0.00,90.00,NULL,'pendiente','2025-11-28 07:04:53',0),(7,1,'Erick','2015-09-28','14:50:00','',3,150.00,50.00,100.00,'2x1','pendiente','2025-11-28 07:08:52',0),(8,1,'Erick','2029-11-25','13:00:00','lavado',2,100.00,0.00,100.00,NULL,'pendiente','2025-11-28 07:44:05',0),(9,1,'Erick','2028-11-25','10:00:00','lavado',2,100.00,50.00,50.00,'2x1','pendiente','2025-11-28 22:05:56',0),(10,1,'Erick','2028-11-25','10:00:00','lavado',3,150.00,50.00,100.00,'2x1','pendiente','2025-11-28 22:20:26',0),(11,1,'Erick','2028-11-25','10:00:00','lavado',3,150.00,50.00,100.00,'2x1','pendiente','2025-11-28 22:25:03',0),(12,1,'Eric','2028-11-25','15:50:00','lavado',3,150.00,50.00,100.00,'2x1','pendiente','2025-11-28 22:28:55',0),(13,1,'Erick','2028-11-25','15:50:00','lavado',2,100.00,50.00,50.00,'2x1','pendiente','2025-11-28 22:30:43',0),(14,3,'Isabela Vargas','2028-11-25','17:20:00','lavado',2,100.00,50.00,50.00,'2x1','pendiente','2025-11-28 23:19:23',0),(15,1,'Erick','2029-11-25','11:00:00','lavado',2,100.00,0.00,100.00,NULL,'pendiente','2025-11-28 23:24:00',0),(16,4,'Ramiro','2029-11-25','14:00:00','lavado',4,200.00,0.00,200.00,NULL,'pendiente','2025-11-28 23:25:58',0),(17,4,'Ramiro','2029-11-25','14:00:00','lavado',4,200.00,0.00,200.00,NULL,'pendiente','2025-11-28 23:29:11',0),(18,5,'Erick','2029-11-25','12:20:00','lavado',2,100.00,0.00,100.00,NULL,'pendiente','2025-11-28 23:33:40',0),(19,6,'Erick','2029-11-25','14:00:00','lavado',3,150.00,0.00,150.00,NULL,'pendiente','2025-11-29 00:58:48',0),(20,8,'Isabel Camargo','2001-12-25','17:00:00','planchado',10,300.00,0.00,300.00,NULL,'pendiente','2025-11-29 01:01:44',0),(21,9,'Mary Isabel','2029-11-25','12:00:00','planchado',5,150.00,0.00,150.00,NULL,'pendiente','2025-11-29 01:13:47',0),(22,10,'Erick Natanael Samperio','2028-11-24','14:30:00','lavado',6,300.00,50.00,250.00,'3x2','pendiente','2025-11-29 22:44:47',0),(23,11,'Yuki Suou','2001-12-25','15:00:00','planchado',3,90.00,0.00,90.00,NULL,'pendiente','2025-11-29 23:29:58',0),(24,12,'Alisa kujou','2025-12-01','17:40:00','lavado',3,150.00,0.00,150.00,'','pendiente','2025-11-29 23:44:00',0),(25,13,'Alisa Kujou','2025-12-01','15:00:00','lavado',6,300.00,0.00,300.00,'','pendiente','2025-11-29 23:47:02',0),(26,14,'Masha Kujou','2001-12-25','11:30:00','planchado',4,120.00,0.00,120.00,NULL,'pendiente','2025-11-30 00:21:34',0),(27,15,'Teodoro Palacios','2025-12-01','14:30:00','planchado',4,120.00,0.00,120.00,'','pendiente','2025-11-30 00:45:31',0),(28,16,'Maribel Maldonado','2025-12-01','15:30:00','lavado',12,600.00,0.00,600.00,'','pendiente','2025-11-30 01:13:06',0),(29,17,'Tabatha Gonzalez','2025-12-03','14:00:00','lavado',12,600.00,0.00,600.00,'','pendiente','2025-12-03 03:09:05',0),(30,18,'Lucio Sanchez','2025-12-03','14:00:00','lavado',2,100.00,0.00,100.00,'','pendiente','2025-12-03 03:16:33',0),(31,19,'Ramiro Sanchez Badillo','2025-12-03','15:00:00','planchado',3,150.00,50.00,100.00,'Promoción ','pendiente','2025-12-03 04:19:11',0),(32,20,'Humberto Palacios Gomez','2025-12-10','15:00:00','planchado',10,300.00,90.00,210.00,'3x2','pendiente','2025-12-03 05:24:11',0),(33,21,'Pablo Gomez Rocha','2025-12-11','17:00:00','lavado',6,180.00,0.00,180.00,'','pendiente','2025-12-03 05:28:10',0),(34,22,'Pablo Gomez Rocha','2025-12-13','09:00:00','lavado',10,500.00,250.00,250.00,'2x1','pendiente','2025-12-03 06:00:07',0),(35,23,'Pablo Gomez Rocha','2025-12-13','09:00:00','lavado',10,500.00,250.00,250.00,'2x1','pendiente','2025-12-03 06:00:10',0),(36,24,'Agustin Tellez Perez','2025-12-04','15:00:00','lavado',10,500.00,0.00,500.00,'','pendiente','2025-12-04 03:03:14',0),(37,25,'Agustin Tellez Perez','2025-12-04','15:00:00','lavado',10,500.00,0.00,500.00,'','pendiente','2025-12-04 03:06:28',0),(38,26,'Agustin Tellez Perez','2025-12-04','15:00:00','lavado',10,500.00,150.00,350.00,'3x2','pendiente','2025-12-04 03:10:20',0),(39,27,'Ulises Sanchez Perez','2025-12-05','15:00:00','planchado',6,180.00,90.00,90.00,'2x1','pendiente','2025-12-04 03:13:57',0),(40,28,'Fernando Soto Gomez','2025-12-05','15:00:00','lavado',8,400.00,200.00,200.00,'Promoción 2x1 los viernes','pendiente','2025-12-04 03:31:08',0),(41,29,'Ronnie Ramirez Roche','2025-12-09','14:45:00','lavado',9,450.00,0.00,450.00,'','pendiente','2025-12-04 03:39:01',0),(42,30,'Cuchurrimino Ochoa','2026-01-04','10:00:00','planchado',15,450.00,0.00,450.00,'','pendiente','2025-12-04 04:07:48',0);
/*!40000 ALTER TABLE `TBL_LAVANDERIA_CITAS` ENABLE KEYS */;

--
-- Table structure for table `TBL_LAVANDERIA_CLIENTES`
--

DROP TABLE IF EXISTS `TBL_LAVANDERIA_CLIENTES`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TBL_LAVANDERIA_CLIENTES` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TELEGRAM_ID` varchar(50) NOT NULL,
  `NOMBRE_COMPLETO` varchar(255) DEFAULT NULL,
  `TELEFONO` varchar(20) DEFAULT NULL,
  `FECHA_REGISTRO` datetime DEFAULT CURRENT_TIMESTAMP,
  `ARCHIVADO` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TBL_LAVANDERIA_CLIENTES`
--

/*!40000 ALTER TABLE `TBL_LAVANDERIA_CLIENTES` DISABLE KEYS */;
INSERT INTO `TBL_LAVANDERIA_CLIENTES` VALUES (1,'5197226430','Erick','5567892010','2025-11-28 23:02:34',0),(2,'5197226430','Isabela Vargas','5567902453','2025-11-28 23:11:59',0),(3,'5197226430','Isabela Vargas','5567902453','2025-11-28 23:16:49',0),(4,'5197226430','Ramiro','5578902314','2025-11-28 23:25:57',0),(5,'5197226430','Erick','5567891034','2025-11-28 23:33:39',0),(6,'5197226430','Erick','5567892013','2025-11-29 00:58:47',0),(7,'5197226430','Erick','5567892013','2025-11-29 01:00:26',0),(8,'5197226430','Isabel Camargo','1234567890','2025-11-29 01:01:43',0),(9,'8437625772','Mary Isabel','5567891234','2025-11-29 01:13:46',0),(10,'5197226430','Erick Natanael Samperio','5567892010','2025-11-29 22:44:47',0),(11,'5197226430','Yuki Suou','5567289087','2025-11-29 23:29:57',0),(12,'5197226430','Alisa kujou','5567891023','2025-11-29 23:44:00',0),(13,'5197226430','Alisa Kujou','5564742809','2025-11-29 23:47:02',0),(14,'5197226430','Masha Kujou','6678902310','2025-11-30 00:21:34',0),(15,'5197226430','Teodoro Palacios','5564789206','2025-11-30 00:45:31',0),(16,'8437625772','Maribel Maldonado','5572783206','2025-11-30 01:13:06',0),(17,'5197226430','Tabatha Gonzalez','1234567890','2025-12-03 03:09:05',0),(18,'5197226430','Lucio Sanchez','1234567890','2025-12-03 03:16:33',0),(19,'5197226430','Ramiro Sanchez Badillo','1234567890','2025-12-03 04:19:11',0),(20,'5197226430','Humberto Palacios Gomez','1234567890','2025-12-03 05:24:11',0),(21,'5197226430','Pablo Gomez Rocha','1234567890','2025-12-03 05:28:10',0),(22,'5197226430','Pablo Gomez Rocha','5543780910','2025-12-03 06:00:07',0),(23,'5197226430','Pablo Gomez Rocha','5543780910','2025-12-03 06:00:10',0),(24,'5197226430','Agustin Tellez Perez','9876543210','2025-12-04 03:03:14',0),(25,'5197226430','Agustin Tellez Perez','9876543210','2025-12-04 03:06:28',0),(26,'5197226430','Agustin Tellez Perez','9876543210','2025-12-04 03:10:20',0),(27,'5197226430','Ulises Sanchez Perez','7715443206','2025-12-04 03:13:57',0),(28,'5197226430','Fernando Soto Gomez','9876543210','2025-12-04 03:31:08',0),(29,'5197226430','Ronnie Ramirez Roche','9876543210','2025-12-04 03:39:01',0),(30,'7182052442','Cuchurrimino Ochoa','8384848585','2025-12-04 04:07:48',0);
/*!40000 ALTER TABLE `TBL_LAVANDERIA_CLIENTES` ENABLE KEYS */;

--
-- Table structure for table `TBL_LAVANDERIA_CONFIG`
--

DROP TABLE IF EXISTS `TBL_LAVANDERIA_CONFIG`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TBL_LAVANDERIA_CONFIG` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TIPO` varchar(50) NOT NULL,
  `VALOR` text NOT NULL,
  `DESCRIPCION` text,
  `FECHA_ACTUALIZACION` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `TIPO` (`TIPO`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TBL_LAVANDERIA_CONFIG`
--

/*!40000 ALTER TABLE `TBL_LAVANDERIA_CONFIG` DISABLE KEYS */;
INSERT INTO `TBL_LAVANDERIA_CONFIG` VALUES (1,'precio_lavado','50','Precio por prenda de lavado','2025-11-28 04:27:31'),(2,'precio_planchado','30','Precio por prenda de planchado','2025-11-28 04:27:31'),(3,'horarios','Lunes-Viernes: 8:00 AM - 17:00 PM, Sábado: 9:00 AM - 14:00 PM, Domingo: Cerrado','Horarios de atención','2025-11-30 00:06:30'),(4,'promocion_miercoles','3x2','Promoción 3x2 los miércoles','2025-11-28 04:27:31'),(5,'promocion_viernes','2x1','Promoción 2x1 los viernes','2025-11-28 04:27:31');
/*!40000 ALTER TABLE `TBL_LAVANDERIA_CONFIG` ENABLE KEYS */;

--
-- Dumping routines for database 'db_lavanderia'
--
/*!50003 DROP PROCEDURE IF EXISTS `SP_LAVANDERIA_AGENDAR_SERVICIO` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`%` PROCEDURE `SP_LAVANDERIA_AGENDAR_SERVICIO`(
    IN p_telegram_id VARCHAR(50),
    IN p_nombre_completo VARCHAR(255),
    IN p_telefono VARCHAR(20),
    IN p_fecha_servicio DATE,
    IN p_hora_servicio TIME,
    IN p_tipo_servicio VARCHAR(20),
    IN p_cantidad_prendas INT,
    IN p_precio_base DECIMAL(10,2),
    IN p_descuento DECIMAL(10,2),
    IN p_precio_final DECIMAL(10,2),
    IN p_promocion_aplicada VARCHAR(255),
    OUT p_id_cliente INT,
    OUT p_id_cita INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    
    START TRANSACTION;
    
    -- ✅ AGREGA ESTA VALIDACIÓN AQUÍ (después de START TRANSACTION, antes del primer INSERT)
    IF EXISTS (
        SELECT 1 
        FROM TBL_LAVANDERIA_CITAS c
        INNER JOIN TBL_LAVANDERIA_CLIENTES cl ON c.ID_CLIENTE = cl.ID
        WHERE cl.TELEGRAM_ID = p_telegram_id 
          AND c.FECHA_SERVICIO = p_fecha_servicio 
          AND c.HORA_SERVICIO = p_hora_servicio
          AND c.FECHA_CREACION >= NOW() - INTERVAL 2 MINUTE
          AND c.ARCHIVADO = 0
    ) THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Ya existe una cita reciente con estos datos. Evitando duplicado.';
    END IF;
    -- ✅ FIN DE LA VALIDACIÓN
    
    INSERT INTO TBL_LAVANDERIA_CLIENTES (
        TELEGRAM_ID,
        NOMBRE_COMPLETO,
        TELEFONO,
        ARCHIVADO
    ) VALUES (
        p_telegram_id,
        p_nombre_completo,
        p_telefono,
        0
    );
    
    SET p_id_cliente = LAST_INSERT_ID();
    
    INSERT INTO TBL_LAVANDERIA_CITAS (
        ID_CLIENTE,
        NOMBRE_COMPLETO,
        FECHA_SERVICIO,
        HORA_SERVICIO,
        TIPO_SERVICIO,
        CANTIDAD_PRENDAS,
        PRECIO_BASE,
        DESCUENTO,
        PRECIO_FINAL,
        PROMOCION_APLICADA,
        ESTADO,
        ARCHIVADO
    ) VALUES (
        p_id_cliente,
        p_nombre_completo,
        p_fecha_servicio,
        p_hora_servicio,
        p_tipo_servicio,
        p_cantidad_prendas,
        p_precio_base,
        p_descuento,
        p_precio_final,
        p_promocion_aplicada,
        'pendiente',
        0
    );
    
    SET p_id_cita = LAST_INSERT_ID();
    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `SP_LAVANDERIA_OBTENER_HORARIOS` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`%` PROCEDURE `SP_LAVANDERIA_OBTENER_HORARIOS`()
BEGIN
    SELECT 
        TIPO,
        VALOR,
        DESCRIPCION
    FROM TBL_LAVANDERIA_CONFIG
    WHERE TIPO = 'horarios';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `SP_LAVANDERIA_OBTENER_PROMOCIONES` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`%` PROCEDURE `SP_LAVANDERIA_OBTENER_PROMOCIONES`()
BEGIN
    SELECT 
        TIPO,
        VALOR,
        DESCRIPCION
    FROM TBL_LAVANDERIA_CONFIG
    WHERE TIPO LIKE 'promocion_%'
    ORDER BY TIPO;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `SP_LAVANDERIA_OBTENER_TARIFAS` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`admin`@`%` PROCEDURE `SP_LAVANDERIA_OBTENER_TARIFAS`()
BEGIN
    SELECT 
        TIPO,
        VALOR,
        DESCRIPCION
    FROM TBL_LAVANDERIA_CONFIG
    WHERE TIPO IN ('precio_lavado', 'precio_planchado')
    ORDER BY TIPO;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-03 23:03:03
