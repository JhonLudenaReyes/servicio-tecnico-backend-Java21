-- MySQL dump 10.13  Distrib 8.0.31, for Win64 (x86_64)
--
-- Host: localhost    Database: db_servicio_tecnico
-- ------------------------------------------------------
-- Server version	8.0.31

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
-- Table structure for table `ciudades`
--

DROP TABLE IF EXISTS `ciudades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ciudades` (
  `id_ciudad` int NOT NULL AUTO_INCREMENT,
  `ciudad` varchar(45) NOT NULL,
  `estado` varchar(1) NOT NULL DEFAULT 'A',
  PRIMARY KEY (`id_ciudad`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ciudades`
--

LOCK TABLES `ciudades` WRITE;
/*!40000 ALTER TABLE `ciudades` DISABLE KEYS */;
INSERT INTO `ciudades` VALUES (1,'Quito','A'),(2,'Guayaquil','A'),(3,'Cuenca','A'),(4,'Santo Domingo','A'),(5,'Machala','A'),(6,'Manta','A'),(7,'Portoviejo','A'),(8,'Loja','A'),(9,'Ambato','A'),(10,'Riobamba','A'),(11,'Esmeraldas','A'),(12,'Ibarra','A'),(13,'Quevedo','A'),(14,'Milagro','A'),(15,'Babahoyo','A'),(16,'Latacunga','A'),(17,'Tulcán','A'),(18,'Santa Elena','A'),(19,'Nueva Loja','A'),(20,'El Coca','A'),(21,'Azogues','A'),(22,'Puyo','A'),(23,'Tena','A'),(24,'Guaranda','A'),(25,'Macas','A'),(26,'Zamora','A'),(27,'Puerto Baquerizo Moreno','A'),(28,'Puerto Ayora','A'),(29,'La Libertad','A'),(30,'Salinas','A'),(31,'Durán','A'),(32,'Samborondón','A'),(33,'Daule','A'),(34,'Chone','A'),(35,'Jipijapa','A'),(36,'Bahía de Caráquez','A'),(37,'Pasaje','A'),(38,'Santa Rosa','A'),(39,'Huaquillas','A'),(40,'Otavalo','A'),(41,'Cayambe','A'),(42,'Pelileo','A'),(43,'Baños de Agua Santa','A'),(44,'Yaguachi','A'),(45,'Naranjal','A'),(46,'Ventanas','A'),(47,'Vinces','A'),(48,'Playas','A'),(49,'Pedernales','A'),(50,'Montecristi','A');
/*!40000 ALTER TABLE `ciudades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipos`
--

DROP TABLE IF EXISTS `equipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipos` (
  `id_equipo` int NOT NULL AUTO_INCREMENT,
  `id_tipo` int NOT NULL,
  `marca` varchar(45) NOT NULL,
  `modelo` varchar(45) NOT NULL,
  `serie` varchar(45) NOT NULL,
  `mainboard` varchar(45) DEFAULT NULL,
  `procesador` varchar(45) DEFAULT NULL,
  `memoria` varchar(45) DEFAULT NULL,
  `disco_duro` varchar(45) DEFAULT NULL,
  `fuente` varchar(45) DEFAULT NULL,
  `case` varchar(45) DEFAULT NULL,
  `estado` char(1) NOT NULL DEFAULT 'A',
  PRIMARY KEY (`id_equipo`),
  KEY `fk_equipos_tipos_idx` (`id_tipo`),
  CONSTRAINT `fk_equipos_tipos` FOREIGN KEY (`id_tipo`) REFERENCES `tipos` (`id_tipo`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipos`
--

LOCK TABLES `equipos` WRITE;
/*!40000 ALTER TABLE `equipos` DISABLE KEYS */;
INSERT INTO `equipos` VALUES (1,1,'Dell','Latitude','2548GDA8','ASUS Prime Z690','Core i7 12th Gen','16GB DDR4','SSD 512GB NVMe',NULL,NULL,'A'),(2,2,'Lenovo','ThinkPad','2868GCA9','ASUS Prime Z690','Core i5 9th Gen','8GB DDR4','SSD 512GB NVMe',NULL,NULL,'A');
/*!40000 ALTER TABLE `equipos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estados_orden`
--

DROP TABLE IF EXISTS `estados_orden`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estados_orden` (
  `id_estado_orden` int NOT NULL AUTO_INCREMENT,
  `estado_orden` varchar(45) NOT NULL,
  `descripcion` varchar(150) DEFAULT NULL,
  `estado` char(1) NOT NULL DEFAULT 'A',
  PRIMARY KEY (`id_estado_orden`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estados_orden`
--

LOCK TABLES `estados_orden` WRITE;
/*!40000 ALTER TABLE `estados_orden` DISABLE KEYS */;
INSERT INTO `estados_orden` VALUES (1,'RECIBIDO','El equipo ha ingresado al taller técnico y espera asignación.','A'),(2,'DIAGNOSTICO','El técnico está revisando el equipo para detectar la falla.','A'),(3,'REPARADO','El trabajo técnico ha concluido con éxito.','A'),(4,'ENTREGADO','El equipo ha sido devuelto al cliente final.','A'),(5,'RECHAZADO','El cliente no aceptó el presupuesto o el equipo no tiene reparación.','A');
/*!40000 ALTER TABLE `estados_orden` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ordenes`
--

DROP TABLE IF EXISTS `ordenes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ordenes` (
  `id_orden` int NOT NULL AUTO_INCREMENT,
  `id_persona` int NOT NULL,
  `id_usuario` int NOT NULL,
  `id_equipo` int NOT NULL,
  `id_estado_orden` int NOT NULL,
  `fecha_recepcion` datetime NOT NULL,
  `posible_problema` varchar(255) NOT NULL,
  `trabajo_realizar` varchar(255) NOT NULL,
  `observaciones` varchar(255) NOT NULL,
  `condicion_fisica_ingreso` varchar(150) DEFAULT NULL,
  `fecha_reparacion` datetime DEFAULT NULL,
  `fecha_aproximada` datetime DEFAULT NULL,
  `fecha_entrega` datetime DEFAULT NULL,
  `reporte_tecnico` text,
  `estado` char(1) NOT NULL DEFAULT 'A',
  PRIMARY KEY (`id_orden`),
  KEY `fk_ordenes_equipos_idx` (`id_equipo`),
  KEY `fk_ordenes_personas_idx` (`id_persona`),
  KEY `fk_ordenes_usuarios_idx` (`id_usuario`),
  KEY `fk_ordenes_estados_idx` (`id_estado_orden`),
  CONSTRAINT `fk_ordenes_equipos` FOREIGN KEY (`id_equipo`) REFERENCES `equipos` (`id_equipo`) ON DELETE RESTRICT,
  CONSTRAINT `fk_ordenes_estados` FOREIGN KEY (`id_estado_orden`) REFERENCES `estados_orden` (`id_estado_orden`) ON DELETE RESTRICT,
  CONSTRAINT `fk_ordenes_personas` FOREIGN KEY (`id_persona`) REFERENCES `personas` (`id_persona`),
  CONSTRAINT `fk_ordenes_usuarios` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ordenes`
--

LOCK TABLES `ordenes` WRITE;
/*!40000 ALTER TABLE `ordenes` DISABLE KEYS */;
/*!40000 ALTER TABLE `ordenes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permisos`
--

DROP TABLE IF EXISTS `permisos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permisos` (
  `id_permiso` int NOT NULL AUTO_INCREMENT,
  `permiso` varchar(100) NOT NULL,
  `estado` varchar(255) DEFAULT 'A',
  PRIMARY KEY (`id_permiso`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permisos`
--

LOCK TABLES `permisos` WRITE;
/*!40000 ALTER TABLE `permisos` DISABLE KEYS */;
INSERT INTO `permisos` VALUES (1,'LISTAR ROLES','A'),(2,'REGISTRAR ROL','A'),(3,'ACTUALIZAR ROL','A'),(4,'ELIMINAR ROL','A'),(5,'BUSCAR ROL','A'),(6,'LISTAR CIUDADES','A'),(7,'REGISTRAR CIUDAD','A'),(8,'ACTUALIZAR CIUDAD','A'),(9,'ELIMINAR CIUDAD','A'),(10,'BUSCAR CIUDAD','A');
/*!40000 ALTER TABLE `permisos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personas`
--

DROP TABLE IF EXISTS `personas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personas` (
  `id_persona` int NOT NULL AUTO_INCREMENT,
  `id_ciudad` int NOT NULL,
  `nombres` varchar(45) NOT NULL,
  `apellidos` varchar(45) NOT NULL,
  `cedula` varchar(10) NOT NULL,
  `ruc` varchar(13) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `celular` varchar(45) NOT NULL,
  `email` varchar(45) DEFAULT NULL,
  `telefono` varchar(10) DEFAULT NULL,
  `telefono_adicional` varchar(10) DEFAULT NULL,
  `estado` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_persona`),
  UNIQUE KEY `cedula_UNIQUE` (`cedula`),
  KEY `fk_personas_ciudades_idx` (`id_ciudad`),
  CONSTRAINT `fk_personas_ciudades` FOREIGN KEY (`id_ciudad`) REFERENCES `ciudades` (`id_ciudad`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personas`
--

LOCK TABLES `personas` WRITE;
/*!40000 ALTER TABLE `personas` DISABLE KEYS */;
INSERT INTO `personas` VALUES (1,30,'JHON JEFFERSON','LUDEÑA REYES','2400095622','2400095622001','SALINAS J.L.T BARRIO 6 DE JUNIO','0962992443','jhon.ludena.r@gmail.com','042930355',NULL,'A'),(2,21,'JOSE LUIS','MORA ROCA','0956485978','0956485978001','MARISCAL ALVAREZ ICAZA','0964987856','moraroca@gmail.com','046895612',NULL,'A'),(3,18,'VERONICA FERNANDA','CASTRO LOPEZ','2456894895','2456894895001','RIO SAN CARLOS AJUSTINO','0984562378','verofer@outlook.com','042985615',NULL,'A'),(4,14,'Fernanda Valeria','Astudillo Castro','0400078958','0400078958001','SAN MARCO DE PORRES','0965987845','fervast@gmail.com','042788945',NULL,'A'),(14,9,'Gabriela Sofia','Vera Mora','2400065987','2400065987001','Ambato barrio artesanal','0965988754','gabsofver@gmail.com','042358978','042795642','A');
/*!40000 ALTER TABLE `personas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id_rol` int NOT NULL AUTO_INCREMENT,
  `rol` varchar(45) NOT NULL,
  `estado` varchar(1) NOT NULL DEFAULT 'A',
  PRIMARY KEY (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'ADMINISTRADOR','A'),(2,'GERENTE','A'),(3,'EMPLEADO','A'),(4,'CLIENTE','A');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles_permisos`
--

DROP TABLE IF EXISTS `roles_permisos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles_permisos` (
  `id_rol` int NOT NULL,
  `id_permiso` int NOT NULL,
  PRIMARY KEY (`id_rol`,`id_permiso`),
  KEY `fk_rol_permiso_rol_idx` (`id_rol`),
  KEY `fk_rol_permiso_permiso_idx` (`id_permiso`),
  CONSTRAINT `fk_rol_permiso_permiso` FOREIGN KEY (`id_permiso`) REFERENCES `permisos` (`id_permiso`),
  CONSTRAINT `fk_rol_permiso_rol` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles_permisos`
--

LOCK TABLES `roles_permisos` WRITE;
/*!40000 ALTER TABLE `roles_permisos` DISABLE KEYS */;
INSERT INTO `roles_permisos` VALUES (1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(1,8),(1,9),(1,10);
/*!40000 ALTER TABLE `roles_permisos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipos`
--

DROP TABLE IF EXISTS `tipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipos` (
  `id_tipo` int NOT NULL AUTO_INCREMENT,
  `tipo` varchar(45) NOT NULL,
  `estado` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_tipo`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipos`
--

LOCK TABLES `tipos` WRITE;
/*!40000 ALTER TABLE `tipos` DISABLE KEYS */;
INSERT INTO `tipos` VALUES (1,'Laptop','A'),(2,'Computadora de Escritorio','A'),(3,'Monitor','A'),(4,'Impresora Láser','A'),(5,'Impresora Inyección','A'),(6,'Servidor','A'),(7,'UPS / Regulador','A'),(8,'Tablet','A'),(9,'Consola de Videojuegos','A'),(10,'Fuente de Poder (Externo)','A'),(11,'Laptop','A'),(12,'Computadora de Escritorio','A'),(13,'Monitor','A'),(14,'Impresora Láser','A'),(15,'Impresora Inyección','A'),(16,'Servidor','A'),(17,'UPS / Regulador','A'),(18,'Tablet','A'),(19,'Consola de Videojuegos','A'),(20,'Fuente de Poder (Externo)','A'),(21,'Smart Tv','A'),(22,'SmartTV','I'),(23,'Phone','A'),(24,'Lavadora','A'),(25,'xdfgxdfgfd','A');
/*!40000 ALTER TABLE `tipos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `id_persona` int NOT NULL,
  `usuario` varchar(45) NOT NULL,
  `contrasenia` varchar(100) NOT NULL,
  `estado` varchar(1) NOT NULL DEFAULT 'A',
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `usuario_UNIQUE` (`usuario`),
  KEY `fk_usuarios_personas` (`id_persona`),
  CONSTRAINT `fk_usuarios_personas` FOREIGN KEY (`id_persona`) REFERENCES `personas` (`id_persona`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,1,'ADMINIST','$2a$10$KJt0t6XzmISHLl6XyATtp.3PlYmFm6LJaB72PdovLT6D.OYoxGV22','A'),(2,2,'JOSELMOR','$2a$10$W0WSWkcwtoQ9rYFTc4RlCu5h4PvJx3kb7FfOHRTPlWWgBhCoawjqe','A'),(3,3,'VERFERLO','$2a$10$7F1ockHh6VpUySenj95rwexMLLxNi8vqDvpE5ALn5ZhepCCE3Nnti','A'),(4,4,'FernandaAstudillo','$2a$10$PHlmgZAxCc4xOn7TqsmRYeaXjQekvFjZKR6uPyFJ.s4XiGeyKeRuu','A'),(5,14,'GabrielaVera','$2a$10$m3rHE9N7iRTQQCRyNEoXCexacHhhoUyA/Z3aSEfw4fSIyu.fKpHyW','A');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios_roles`
--

DROP TABLE IF EXISTS `usuarios_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios_roles` (
  `id_usuario` int NOT NULL,
  `id_rol` int NOT NULL,
  PRIMARY KEY (`id_usuario`,`id_rol`),
  KEY `fk_usuarios_roles_roles` (`id_rol`),
  CONSTRAINT `fk_usuarios_roles_roles` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`),
  CONSTRAINT `fk_usuarios_roles_usuarios` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios_roles`
--

LOCK TABLES `usuarios_roles` WRITE;
/*!40000 ALTER TABLE `usuarios_roles` DISABLE KEYS */;
INSERT INTO `usuarios_roles` VALUES (1,1),(1,2),(2,4),(3,4),(4,4),(5,4);
/*!40000 ALTER TABLE `usuarios_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'db_servicio_tecnico'
--

--
-- Dumping routines for database 'db_servicio_tecnico'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-29 21:02:17
