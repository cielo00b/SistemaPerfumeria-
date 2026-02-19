CREATE DATABASE  IF NOT EXISTS `perfumeria_tablas` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `perfumeria_tablas`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: perfumeria_tablas
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `ID_categoria` int NOT NULL AUTO_INCREMENT,
  `Nombre_categoria` varchar(50) NOT NULL,
  PRIMARY KEY (`ID_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,'Perfumería'),(2,'Cuidado Personal');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `ultima_compra` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Maria Gómez','1138234567','maria.gomez@gmail.com','2024-04-19'),(2,'Javier Ríos','1143216547','javier.rios@gmail.com','2024-04-17'),(3,'Laura Torres','1192349876','laura.torres@gmail.com','2024-04-09'),(4,'Carlos Rivera','1148765432','carlos.rivera@gmail.com','2024-04-07');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `familia_olfativa`
--

DROP TABLE IF EXISTS `familia_olfativa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `familia_olfativa` (
  `ID_familia` int NOT NULL AUTO_INCREMENT,
  `Nombre_familia` varchar(50) NOT NULL,
  `Descripcion` text,
  PRIMARY KEY (`ID_familia`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `familia_olfativa`
--

LOCK TABLES `familia_olfativa` WRITE;
/*!40000 ALTER TABLE `familia_olfativa` DISABLE KEYS */;
INSERT INTO `familia_olfativa` VALUES (1,'Oriental','Fragancia cálida'),(2,'Floral','Esencia de flores'),(3,'Frutal Dulce','Notas de frutas'),(4,'Amaderado','Notas de madera');
/*!40000 ALTER TABLE `familia_olfativa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marca`
--

DROP TABLE IF EXISTS `marca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marca` (
  `ID_marca` int NOT NULL AUTO_INCREMENT,
  `Nombre_marca` varchar(50) NOT NULL,
  `Pais_origen` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID_marca`),
  KEY `Pais_origen` (`Pais_origen`),
  CONSTRAINT `marca_ibfk_1` FOREIGN KEY (`Pais_origen`) REFERENCES `pais_origen` (`Pais_origen`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marca`
--

LOCK TABLES `marca` WRITE;
/*!40000 ALTER TABLE `marca` DISABLE KEYS */;
INSERT INTO `marca` VALUES (1,'Ciel','Argentina'),(2,'Natura','Brasil'),(3,'Avon','Estados Unidos'),(4,'Kevin','Argentina'),(5,'Cher','Argentina');
/*!40000 ALTER TABLE `marca` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notas_config`
--

DROP TABLE IF EXISTS `notas_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notas_config` (
  `id` int NOT NULL,
  `contenido` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notas_config`
--

LOCK TABLES `notas_config` WRITE;
/*!40000 ALTER TABLE `notas_config` DISABLE KEYS */;
INSERT INTO `notas_config` VALUES (1,'Escribe aquí tus notas...');
/*!40000 ALTER TABLE `notas_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pais_origen`
--

DROP TABLE IF EXISTS `pais_origen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pais_origen` (
  `Pais_origen` varchar(50) NOT NULL,
  PRIMARY KEY (`Pais_origen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pais_origen`
--

LOCK TABLES `pais_origen` WRITE;
/*!40000 ALTER TABLE `pais_origen` DISABLE KEYS */;
INSERT INTO `pais_origen` VALUES ('Argentina'),('Brasil'),('Estados Unidos');
/*!40000 ALTER TABLE `pais_origen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `cliente` varchar(100) DEFAULT NULL,
  `productos` text,
  `estado` varchar(20) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `total` double DEFAULT NULL,
  PRIMARY KEY (`id_pedido`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (1,'Laura Méndez','CIEL Noir 80ml (x1)','Pendiente','2026-02-09',21000),(2,'Carlos Ruiz','Natura Frutos Rojos (x2)','Completado','2026-02-09',54000),(3,'Elena Torres','Avon Attraction (x1)','Pendiente','2026-02-09',60000),(4,'Pedro Gómez','Kevin Absolute (x1)','Completado','2026-02-09',24000),(5,'Pedro Gómez','Kevin Absolute (x1)','Completado','2026-02-09',24000);
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `perfil`
--

DROP TABLE IF EXISTS `perfil`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `perfil` (
  `ID_perfil` int NOT NULL AUTO_INCREMENT,
  `Descripcion` varchar(50) NOT NULL,
  PRIMARY KEY (`ID_perfil`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `perfil`
--

LOCK TABLES `perfil` WRITE;
/*!40000 ALTER TABLE `perfil` DISABLE KEYS */;
INSERT INTO `perfil` VALUES (1,'Vendedor'),(2,'Encargado'),(3,'Vendedor');
/*!40000 ALTER TABLE `perfil` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `ID_producto` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `Descripcion` text,
  `Precio_venta` decimal(10,2) DEFAULT NULL,
  `imagen_ruta` varchar(255) DEFAULT NULL,
  `Precio_costo` decimal(10,2) DEFAULT NULL,
  `Concentracion` varchar(50) DEFAULT NULL,
  `Volumen` varchar(20) DEFAULT NULL,
  `Stock` int DEFAULT '0',
  `ID_marca` int DEFAULT NULL,
  `ID_categoria` int DEFAULT NULL,
  `ID_familia` int DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  PRIMARY KEY (`ID_producto`),
  KEY `ID_marca` (`ID_marca`),
  KEY `ID_categoria` (`ID_categoria`),
  KEY `ID_familia` (`ID_familia`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`ID_marca`) REFERENCES `marca` (`ID_marca`),
  CONSTRAINT `producto_ibfk_2` FOREIGN KEY (`ID_categoria`) REFERENCES `categoria` (`ID_categoria`),
  CONSTRAINT `producto_ibfk_3` FOREIGN KEY (`ID_familia`) REFERENCES `familia_olfativa` (`ID_familia`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'CIEL - Noir','Fragancia femenina de la familia floriental, moderna, romántica y sofisticada. Se destaca por ser un aroma intenso y envolvente, ideal para el uso nocturno o climas frescos debido a su marcado carácter sensual.',21000.00,'ciel_noir.png',12600.00,NULL,'80 ml',10,1,1,1,NULL),(2,'CIEL - Original','Fragancia fresca y elegante, ideal para el día a día. Notas suaves y equilibradas que transmiten limpieza y seguridad.',17000.00,'ciel_original.png',10800.00,NULL,'50 ml',8,1,1,2,NULL),(3,'CIEL - Nuit','Intensa y seductora. Perfecta para la noche, con un aroma profundo que deja huella.',18000.00,'ciel_nuit.png',10200.00,NULL,'50 ml',5,1,1,3,NULL),(4,'CIEL - D\'Or','Sofisticada y luminosa. Una fragancia refinada con un toque cálido y envolvente.',10000.00,'ciel_dor.png',6000.00,NULL,'50 ml',6,1,1,1,NULL),(5,'Natura - Tododia Frutos Rojos','Dulce y vibrante. Aroma frutal con notas jugosas que aportan frescura y energía.',27000.00,'natura_frutosrojos.png',16200.00,NULL,'200 ml',10,2,2,3,NULL),(6,'Natura - Tododia Cereza y Avellana','Irresistiblemente dulce y cremosa. Combina la intensidad de la cereza con la suavidad de la avellana.',25500.00,'natura_cereza.png',15300.00,NULL,'200 ml',12,2,2,3,NULL),(7,'Natura - Tododia Ciruela y Flor','Equilibrio perfecto entre lo frutal y lo floral. Delicada, femenina y envolvente.',16000.00,'natura_ciruela.png',9600.00,NULL,'200 ml',15,2,2,3,NULL),(8,'Black Suede Secret','Elegante y misteriosa. Una fragancia intensa con carácter masculino y sofisticado.',32200.00,'avon_black.png',19320.00,NULL,'100 ml',10,3,1,4,NULL),(9,'Segno','Moderna y segura. Aroma masculino con personalidad, ideal para hombres decididos.',30000.00,'avon_segno.png',18000.00,NULL,'100 ml',5,3,1,4,NULL),(10,'Attraction Clásico','Seductora y magnética. Diseñada para destacar y dejar una impresión inolvidable.',60000.00,'avon_attraction.png',36000.00,NULL,'75 ml',4,3,1,1,NULL),(11,'Secret Fantasy Dreams','Dulce y encantadora. Fragancia juvenil con un toque soñador y femenino.',21000.00,'avon_fantasy.png',12600.00,NULL,'50 ml',20,3,1,2,NULL),(12,'Kevin Absolute','Aroma fuerte y elegante. Ideal para hombres que buscan presencia y seguridad.',24000.00,'kevin_absolute.png',14400.00,NULL,'100 ml',15,4,1,4,NULL),(13,'Kevin Red','Intenso y apasionado. Fragancia vibrante con carácter moderno.',31500.00,'kevin_red.png',18900.00,NULL,'100 ml',10,4,1,1,NULL),(14,'Cher Mix Be Bold','Atrevida y energética. Una fragancia juvenil que transmite actitud y confianza.',32000.00,'cher_mixbe.png',19200.00,NULL,'75 ml',6,5,1,3,NULL),(15,'Cher Mix We Matter','Fresca y auténtica. Aroma moderno que refleja personalidad y estilo propio.',33000.00,'cher_mixwe.png',19800.00,NULL,'75 ml',7,5,1,2,NULL);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `ID_usuario` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(50) NOT NULL,
  `Apellido` varchar(50) DEFAULT NULL,
  `Contraseña` varchar(255) NOT NULL,
  `ID_perfil` int DEFAULT NULL,
  PRIMARY KEY (`ID_usuario`),
  KEY `ID_perfil` (`ID_perfil`),
  CONSTRAINT `usuario_ibfk_1` FOREIGN KEY (`ID_perfil`) REFERENCES `perfil` (`ID_perfil`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'ana_v','Lopez','123',1);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ventas`
--

DROP TABLE IF EXISTS `ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ventas` (
  `id_venta` int NOT NULL AUTO_INCREMENT,
  `total_venta` decimal(10,2) DEFAULT NULL,
  `fecha_venta` date DEFAULT NULL,
  PRIMARY KEY (`id_venta`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ventas`
--

LOCK TABLES `ventas` WRITE;
/*!40000 ALTER TABLE `ventas` DISABLE KEYS */;
INSERT INTO `ventas` VALUES (1,1500.50,'2026-02-09');
/*!40000 ALTER TABLE `ventas` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-19  1:17:12
