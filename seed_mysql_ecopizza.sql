-- MySQL dump 10.13  Distrib 26.10.0, for macos15.8 (arm64)
--
-- Host: localhost    Database: ecopizza_bd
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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '6c6cb5dc-cdb5-11f1-ac56-a97c73cba2ca:1-296';

--
-- Table structure for table `addresses`
--

DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `city` varchar(255) DEFAULT NULL,
  `createdAt` datetime(6) DEFAULT NULL,
  `deletedAt` datetime(6) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `isDefault` bit(1) DEFAULT NULL,
  `line1` varchar(255) DEFAULT NULL,
  `reference` varchar(255) DEFAULT NULL,
  `updatedAt` datetime(6) DEFAULT NULL,
  `userId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addresses`
--

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_settings`
--

DROP TABLE IF EXISTS `app_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_settings` (
  `setting_key` varchar(100) NOT NULL,
  `setting_value` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_settings`
--

LOCK TABLES `app_settings` WRITE;
/*!40000 ALTER TABLE `app_settings` DISABLE KEYS */;
INSERT INTO `app_settings` VALUES ('DELIVERY_FEE','5.00','Tarifa estandar de envio a domicilio (PEN)','2026-12-02 18:27:32');
/*!40000 ALTER TABLE `app_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action_type` enum('CREATE','DELETE','EXPORT','FAILED_LOGIN','LOGIN','LOGOUT','UPDATE','VIEW') NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `description` text,
  `entity_id` int DEFAULT NULL,
  `entity_type` varchar(50) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `old_values` json DEFAULT NULL,
  `request_method` varchar(10) DEFAULT NULL,
  `request_url` varchar(500) DEFAULT NULL,
  `status` enum('FAILED','SUCCESS','WARNING') NOT NULL,
  `user_agent` text,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` VALUES (1,'LOGIN','2026-12-02 18:29:29.758568','Usuario inicio sesion exitosamente',NULL,NULL,'0:0:0:0:0:0:0:1',NULL,NULL,NULL,NULL,'SUCCESS','curl/8.7.1',1),(2,'LOGIN','2026-12-02 18:35:21.177692','Usuario inicio sesion exitosamente',NULL,NULL,'0:0:0:0:0:0:0:1',NULL,NULL,NULL,NULL,'SUCCESS','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15',1);
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `createdAt` datetime(6) NOT NULL,
  `deletedAt` datetime(6) DEFAULT NULL,
  `description` text,
  `displayOrder` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `updatedAt` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKt8o6pivur7nn124jehx7cygw5` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'2026-12-02 18:27:19.000000',NULL,'Nuestras recetas más queridas de siempre',1,'Pizzas Clásicas','2026-12-02 18:27:19.000000'),(2,'2026-12-02 18:27:19.000000',NULL,'Combinaciones irresistibles y sabores únicos',2,'Pizzas Especiales','2026-12-02 18:27:19.000000'),(3,'2026-12-02 18:27:19.000000',NULL,'Ideales para compartir momentos inolvidables',3,'Pizzas Familiares','2026-12-02 18:27:19.000000');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `extras`
--

DROP TABLE IF EXISTS `extras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `extras` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category` enum('BEBIDA','COMPLEMENTO','ENTRADA','POSTRE') NOT NULL,
  `createdAt` datetime(6) NOT NULL,
  `deletedAt` datetime(6) DEFAULT NULL,
  `description` text,
  `displayOrder` int NOT NULL,
  `imageUrl` varchar(500) DEFAULT NULL,
  `isAvailable` bit(1) NOT NULL,
  `minStock` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stockQuantity` int NOT NULL,
  `unitCost` decimal(10,2) NOT NULL,
  `updatedAt` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKb7dsh3db614xicbnhjadge7g` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `extras`
--

LOCK TABLES `extras` WRITE;
/*!40000 ALTER TABLE `extras` DISABLE KEYS */;
INSERT INTO `extras` VALUES (1,'BEBIDA','2026-12-02 18:28:54.000000',NULL,'Gaseosa helada Coca-Cola 1.5 litros',1,'combo1.webp',_binary '',10,'Coca-Cola 1.5L',9.90,100,5.50,'2026-12-02 18:28:54.000000'),(2,'BEBIDA','2026-12-02 18:28:54.000000',NULL,'Gaseosa helada Inca Kola 1.5 litros',2,'combo2.webp',_binary '',10,'Inca Kola 1.5L',9.90,100,5.50,'2026-12-02 18:28:54.000000'),(3,'ENTRADA','2026-12-02 18:28:54.000000',NULL,'Palitos de masa suave horneados con mantequilla de ajo y orégano',1,'combo3.webp',_binary '',10,'Palitos de Ajo',12.90,100,4.50,'2026-12-02 18:28:54.000000'),(4,'POSTRE','2026-12-02 18:28:54.000000',NULL,'Deliciosos rollos dulces bañados en glaseado de vainilla',1,'combo4.webp',_binary '',10,'Rollitos de Canela',14.90,100,5.00,'2026-12-02 18:28:54.000000');
/*!40000 ALTER TABLE `extras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favorites`
--

DROP TABLE IF EXISTS `favorites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorites` (
  `pizzaId` int NOT NULL,
  `userId` int NOT NULL,
  `createdAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`pizzaId`,`userId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favorites`
--

LOCK TABLES `favorites` WRITE;
/*!40000 ALTER TABLE `favorites` DISABLE KEYS */;
/*!40000 ALTER TABLE `favorites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingredients`
--

DROP TABLE IF EXISTS `ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `allowAsExtra` bit(1) NOT NULL,
  `createdAt` datetime(6) NOT NULL,
  `deletedAt` datetime(6) DEFAULT NULL,
  `extraCost` decimal(10,2) NOT NULL,
  `extraPortionQuantity` decimal(10,2) NOT NULL,
  `isAvailable` bit(1) NOT NULL,
  `minStock` decimal(12,2) NOT NULL,
  `name` varchar(100) NOT NULL,
  `stockQuantity` decimal(12,2) NOT NULL,
  `unit` varchar(20) NOT NULL,
  `unitCost` decimal(10,4) NOT NULL,
  `updatedAt` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKj6tsl15xx76y4kv41yxr4uxab` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredients`
--

LOCK TABLES `ingredients` WRITE;
/*!40000 ALTER TABLE `ingredients` DISABLE KEYS */;
INSERT INTO `ingredients` VALUES (1,_binary '','2026-12-02 18:27:32.000000',NULL,4.50,50.00,_binary '',500.00,'Queso Mozzarella Extra',20000.00,'g',0.0450,'2026-12-02 18:27:32.000000'),(2,_binary '','2026-12-02 18:27:32.000000',NULL,5.00,40.00,_binary '',400.00,'Pepperoni Americano',20000.00,'g',0.0600,'2026-12-02 18:27:32.000000'),(3,_binary '','2026-12-02 18:27:32.000000',NULL,3.50,40.00,_binary '',300.00,'Champiñones Frescos',20000.00,'g',0.0350,'2026-12-02 18:27:32.000000'),(4,_binary '','2026-12-02 18:27:32.000000',NULL,5.50,35.00,_binary '',300.00,'Tocino Crocante',20000.00,'g',0.0700,'2026-12-02 18:27:32.000000'),(5,_binary '','2026-12-02 18:27:32.000000',NULL,3.00,50.00,_binary '',300.00,'Piña en Almíbar',20000.00,'g',0.0250,'2026-12-02 18:27:32.000000'),(6,_binary '','2026-12-02 18:27:32.000000',NULL,3.00,30.00,_binary '',200.00,'Aceitunas Negras',20000.00,'g',0.0300,'2026-12-02 18:27:32.000000');
/*!40000 ALTER TABLE `ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item_extras`
--

DROP TABLE IF EXISTS `order_item_extras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_item_extras` (
  `id` int NOT NULL AUTO_INCREMENT,
  `createdAt` datetime(6) DEFAULT NULL,
  `extraCost` decimal(38,2) DEFAULT NULL,
  `ingredientId` int DEFAULT NULL,
  `ingredientName` varchar(255) DEFAULT NULL,
  `orderItemId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item_extras`
--

LOCK TABLES `order_item_extras` WRITE;
/*!40000 ALTER TABLE `order_item_extras` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_item_extras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `createdAt` datetime(6) DEFAULT NULL,
  `extraId` int DEFAULT NULL,
  `item_type` varchar(255) DEFAULT NULL,
  `lineCost` decimal(10,2) NOT NULL,
  `lineTotal` decimal(38,2) DEFAULT NULL,
  `orderId` int DEFAULT NULL,
  `pizzaId` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `sizeExtra` decimal(38,2) DEFAULT NULL,
  `sizeId` int DEFAULT NULL,
  `unitCost` decimal(10,2) NOT NULL,
  `unitPrice` decimal(38,2) DEFAULT NULL,
  `updatedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_tracking`
--

DROP TABLE IF EXISTS `order_tracking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_tracking` (
  `id` int NOT NULL AUTO_INCREMENT,
  `createdAt` datetime(6) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `orderId` int DEFAULT NULL,
  `status` enum('CANCELLED','CONFIRMED','DELIVERED','OUT_FOR_DELIVERY','PENDING','PREPARING') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_tracking`
--

LOCK TABLES `order_tracking` WRITE;
/*!40000 ALTER TABLE `order_tracking` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_tracking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `addressId` int DEFAULT NULL,
  `boleta_cdr_url` varchar(500) DEFAULT NULL,
  `boleta_cliente_direccion` varchar(255) DEFAULT NULL,
  `boleta_cliente_dni` varchar(15) DEFAULT NULL,
  `boleta_cliente_nombre` varchar(200) DEFAULT NULL,
  `boleta_emitida_at` datetime(6) DEFAULT NULL,
  `boleta_enlace` varchar(500) DEFAULT NULL,
  `boleta_error` varchar(500) DEFAULT NULL,
  `boleta_estado` varchar(40) DEFAULT NULL,
  `boleta_hash` varchar(255) DEFAULT NULL,
  `boleta_numero` int DEFAULT NULL,
  `boleta_pdf_url` varchar(500) DEFAULT NULL,
  `boleta_qr` varchar(500) DEFAULT NULL,
  `boleta_serie` varchar(10) DEFAULT NULL,
  `boleta_tipo_comprobante` int DEFAULT NULL,
  `boleta_total_gravada` decimal(38,2) DEFAULT NULL,
  `boleta_total_igv` decimal(38,2) DEFAULT NULL,
  `boleta_xml_url` varchar(500) DEFAULT NULL,
  `createdAt` datetime(6) DEFAULT NULL,
  `deliveryFee` decimal(38,2) DEFAULT NULL,
  `delivery_type` enum('DELIVERY','PICKUP') DEFAULT NULL,
  `discount` decimal(38,2) DEFAULT NULL,
  `estimatedDelivery` datetime(6) DEFAULT NULL,
  `nc_cdr_url` varchar(500) DEFAULT NULL,
  `nc_emitida_at` datetime(6) DEFAULT NULL,
  `nc_enlace` varchar(500) DEFAULT NULL,
  `nc_error` varchar(500) DEFAULT NULL,
  `nc_estado` varchar(40) DEFAULT NULL,
  `nc_hash` varchar(255) DEFAULT NULL,
  `nc_motivo` varchar(255) DEFAULT NULL,
  `nc_numero` int DEFAULT NULL,
  `nc_pdf_url` varchar(500) DEFAULT NULL,
  `nc_qr` varchar(500) DEFAULT NULL,
  `nc_serie` varchar(10) DEFAULT NULL,
  `nc_tipo_nota` int DEFAULT NULL,
  `nc_xml_url` varchar(500) DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `paymentMethodId` int DEFAULT NULL,
  `promo_code` varchar(255) DEFAULT NULL,
  `promotionId` int DEFAULT NULL,
  `status` enum('CANCELLED','CONFIRMED','DELIVERED','OUT_FOR_DELIVERY','PENDING','PREPARING') DEFAULT NULL,
  `stockSettled` varchar(20) DEFAULT NULL,
  `subtotal` decimal(38,2) DEFAULT NULL,
  `total` decimal(38,2) DEFAULT NULL,
  `updatedAt` datetime(6) DEFAULT NULL,
  `userId` int DEFAULT NULL,
  `wants_boleta` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_methods`
--

DROP TABLE IF EXISTS `payment_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_methods` (
  `id` int NOT NULL AUTO_INCREMENT,
  `isActive` bit(1) NOT NULL,
  `createdAt` datetime(6) NOT NULL,
  `deletedAt` datetime(6) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `displayOrder` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `updatedAt` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKkxvufx13wi6icen4i2wltdj02` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_methods`
--

LOCK TABLES `payment_methods` WRITE;
/*!40000 ALTER TABLE `payment_methods` DISABLE KEYS */;
INSERT INTO `payment_methods` VALUES (1,_binary '','2026-12-02 18:28:54.000000',NULL,'Visa, Mastercard, American Express',1,'Tarjeta de Crédito / Débito','2026-12-02 18:28:54.000000'),(2,_binary '','2026-12-02 18:28:54.000000',NULL,'Pago rápido con código QR',2,'Billetera Digital (Yape / Plin)','2026-12-02 18:28:54.000000'),(3,_binary '','2026-12-02 18:28:54.000000',NULL,'Paga al momento de recibir tu pedido',3,'Efectivo contra entrega','2026-12-02 18:28:54.000000');
/*!40000 ALTER TABLE `payment_methods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `amount` decimal(38,2) DEFAULT NULL,
  `createdAt` datetime(6) DEFAULT NULL,
  `orderId` int DEFAULT NULL,
  `paymentMethodId` int DEFAULT NULL,
  `status` enum('FAILED','PAID','PENDING','REFUNDED') DEFAULT NULL,
  `transactionId` varchar(255) DEFAULT NULL,
  `updatedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pizza_ingredients`
--

DROP TABLE IF EXISTS `pizza_ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pizza_ingredients` (
  `createdAt` datetime(6) NOT NULL,
  `isDefault` bit(1) NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `ingredientId` int NOT NULL,
  `pizzaId` int NOT NULL,
  PRIMARY KEY (`ingredientId`,`pizzaId`),
  KEY `FKms1ccmkgoa8fxtsgtdp114a0l` (`pizzaId`),
  CONSTRAINT `FKbtsefhbc83ftgi3y4bc37lfgj` FOREIGN KEY (`ingredientId`) REFERENCES `ingredients` (`id`),
  CONSTRAINT `FKms1ccmkgoa8fxtsgtdp114a0l` FOREIGN KEY (`pizzaId`) REFERENCES `pizzas` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pizza_ingredients`
--

LOCK TABLES `pizza_ingredients` WRITE;
/*!40000 ALTER TABLE `pizza_ingredients` DISABLE KEYS */;
INSERT INTO `pizza_ingredients` VALUES ('2026-12-02 18:31:39.000000',_binary '',100.00,1,1),('2026-12-02 18:31:39.000000',_binary '',100.00,1,2),('2026-12-02 18:31:39.000000',_binary '',100.00,1,3),('2026-12-02 18:31:39.000000',_binary '',100.00,1,4),('2026-12-02 18:31:39.000000',_binary '',150.00,1,5),('2026-12-02 18:31:39.000000',_binary '',150.00,1,6),('2026-12-02 18:31:39.000000',_binary '',80.00,2,1),('2026-12-02 18:31:39.000000',_binary '',60.00,2,2),('2026-12-02 18:31:39.000000',_binary '',60.00,2,4),('2026-12-02 18:31:39.000000',_binary '',80.00,2,6),('2026-12-02 18:31:39.000000',_binary '',60.00,3,2),('2026-12-02 18:31:39.000000',_binary '',60.00,4,4),('2026-12-02 18:31:39.000000',_binary '',80.00,5,3),('2026-12-02 18:31:39.000000',_binary '',50.00,6,6);
/*!40000 ALTER TABLE `pizza_ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pizzas`
--

DROP TABLE IF EXISTS `pizzas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pizzas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `createdAt` datetime(6) NOT NULL,
  `deletedAt` datetime(6) DEFAULT NULL,
  `description` text,
  `imageUrl` varchar(500) DEFAULT NULL,
  `isAvailable` bit(1) NOT NULL,
  `isPopular` bit(1) NOT NULL,
  `name` varchar(150) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `updatedAt` datetime(6) NOT NULL,
  `categoryId` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK39756oe9v3gtu3nabl2ivmfoj` (`categoryId`),
  CONSTRAINT `FK39756oe9v3gtu3nabl2ivmfoj` FOREIGN KEY (`categoryId`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pizzas`
--

LOCK TABLES `pizzas` WRITE;
/*!40000 ALTER TABLE `pizzas` DISABLE KEYS */;
INSERT INTO `pizzas` VALUES (1,'2026-12-02 18:28:54.000000',NULL,'Salsa de tomate casera, queso mozzarella fundido y abundante pepperoni crocante.','combo1.webp',_binary '',_binary '','Pizza Pepperoni Suprema',29.90,'2026-12-02 18:28:54.000000',1),(2,'2026-12-02 18:28:54.000000',NULL,'Carne selecta, salchicha italiana, pepperoni, champiñones frescos y pimientos verdes.','combo2.webp',_binary '',_binary '','Pizza Suprema Especial',34.90,'2026-12-02 18:28:54.000000',2),(3,'2026-12-02 18:28:54.000000',NULL,'El clásico equilibrio dulce y salado: jamón seleccionado y jugosos trozos de piña.','combo3.webp',_binary '',_binary '\0','Pizza Hawaiana',28.90,'2026-12-02 18:28:54.000000',1),(4,'2026-12-02 18:28:54.000000',NULL,'Abundante pepperoni, carne, jamón, salchicha y tocino dorado.','combo4.webp',_binary '',_binary '','Pizza Carnívora Meat Lovers',36.90,'2026-12-02 18:28:54.000000',2),(5,'2026-12-02 18:28:54.000000',NULL,'Mezcla perfecta de quesos mozzarella, cheddar, parmesano y provolone.','combo5.webp',_binary '',_binary '\0','Pizza Cuatro Quesos',31.90,'2026-12-02 18:28:54.000000',1),(6,'2026-12-02 18:28:54.000000',NULL,'Masa artesanal gruesa con doble porción de queso e ingredientes al gusto.','combo1.webp',_binary '',_binary '','Pizza Familiar Especial',44.90,'2026-12-02 18:28:54.000000',3);
/*!40000 ALTER TABLE `pizzas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_losses`
--

DROP TABLE IF EXISTS `product_losses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_losses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category` enum('CANCELLED_ORDER','DAMAGED','EXPIRED','KITCHEN_ERROR','OTHER') NOT NULL,
  `createdAt` datetime(6) NOT NULL,
  `extraId` int DEFAULT NULL,
  `ingredientId` int DEFAULT NULL,
  `itemName` varchar(150) NOT NULL,
  `itemType` enum('EXTRA','INGREDIENT','PIZZA','SIZE') NOT NULL,
  `lossDate` datetime(6) NOT NULL,
  `orderId` int DEFAULT NULL,
  `pizzaId` int DEFAULT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `reportedByUserId` int DEFAULT NULL,
  `sizeId` int DEFAULT NULL,
  `totalLossCost` decimal(12,2) NOT NULL,
  `unit` varchar(20) NOT NULL,
  `unitCost` decimal(10,4) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_losses`
--

LOCK TABLES `product_losses` WRITE;
/*!40000 ALTER TABLE `product_losses` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_losses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotions`
--

DROP TABLE IF EXISTS `promotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `applicable_to` enum('ALL','EXTRAS','PIZZAS','SPECIFIC') NOT NULL,
  `code` varchar(50) NOT NULL,
  `createdAt` datetime(6) NOT NULL,
  `deletedAt` datetime(6) DEFAULT NULL,
  `description` text,
  `discount_type` enum('BUNDLE','FIXED_AMOUNT','PERCENTAGE') NOT NULL,
  `discount_value` decimal(10,2) DEFAULT NULL,
  `end_date` datetime(6) NOT NULL,
  `final_price` decimal(10,2) DEFAULT NULL,
  `is_active` bit(1) NOT NULL,
  `max_discount` decimal(10,2) DEFAULT NULL,
  `min_purchase` decimal(10,2) DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `start_date` datetime(6) NOT NULL,
  `updatedAt` datetime(6) NOT NULL,
  `usage_count` int NOT NULL,
  `usage_limit` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKjdho73ymbyu46p2hh562dk4kk` (`code`),
  KEY `idx_promo_active` (`is_active`,`deletedAt`),
  KEY `idx_promo_dates` (`start_date`,`end_date`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotions`
--

LOCK TABLES `promotions` WRITE;
/*!40000 ALTER TABLE `promotions` DISABLE KEYS */;
INSERT INTO `promotions` VALUES (1,'ALL','PIZZAFIESTA20','2026-12-02 18:28:54.000000',NULL,'Aplica 20% de descuento en el total de tu orden','PERCENTAGE',20.00,'2026-12-31 23:59:59.000000',NULL,_binary '',NULL,NULL,'20% de Descuento','2026-01-01 00:00:00.000000','2026-12-02 18:28:54.000000',0,NULL),(2,'ALL','PIZZALOVER10','2026-12-02 18:28:54.000000',NULL,'Ahorra S/ 10 en compras superiores a S/ 30','FIXED_AMOUNT',10.00,'2026-12-31 23:59:59.000000',NULL,_binary '',NULL,NULL,'S/ 10 de Descuento Fijo','2026-01-01 00:00:00.000000','2026-12-02 18:28:54.000000',0,NULL);
/*!40000 ALTER TABLE `promotions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` int NOT NULL AUTO_INCREMENT,
  `active` bit(1) DEFAULT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `createdAt` datetime(6) DEFAULT NULL,
  `deleted_at` datetime(6) DEFAULT NULL,
  `orderId` int DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `updatedAt` datetime(6) DEFAULT NULL,
  `userId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `session_logs`
--

DROP TABLE IF EXISTS `session_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `session_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `browser` varchar(50) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `device_type` varchar(50) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `is_active` bit(1) NOT NULL,
  `location` varchar(100) DEFAULT NULL,
  `login_time` datetime(6) NOT NULL,
  `logout_reason` enum('FORCED','MANUAL','SECURITY','TIMEOUT','TOKEN_EXPIRED') DEFAULT NULL,
  `logout_time` datetime(6) DEFAULT NULL,
  `session_token` varchar(512) DEFAULT NULL,
  `user_agent` text,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `session_logs`
--

LOCK TABLES `session_logs` WRITE;
/*!40000 ALTER TABLE `session_logs` DISABLE KEYS */;
INSERT INTO `session_logs` VALUES (1,'Other','2026-12-02 18:29:29.771863','Desktop','0:0:0:0:0:0:0:1',_binary '',NULL,'2026-12-02 18:29:29.771853',NULL,NULL,'eyJhbGciOiJIUzM4NCJ9.eyJzdWIiOiJhZG1pbkBwaXp6YWh1dC5jb20iLCJpZCI6MSwicm9sZSI6IkFETUlOIiwibmFtZSI6IkFkbWluIEVjb1BpenphIiwiZW1haWwiOiJhZG1pbkBwaXp6YWh1dC5jb20iLCJ0b2tlblZlcnNpb24iOjAsImlhdCI6MTc5NjI1NDE2OSwiZXhwIjoxNzk2MjU1MDY5fQ.ufpJE4lxTJxt6va2eoRbOJV7eOWogyJlqOdOXBYf2fyK_q6SVgS5kGDC0iITqzZJ','curl/8.7.1',1),(2,'Safari','2026-12-02 18:35:21.194154','Desktop','0:0:0:0:0:0:0:1',_binary '',NULL,'2026-12-02 18:35:21.194137',NULL,NULL,'eyJhbGciOiJIUzM4NCJ9.eyJzdWIiOiJhZG1pbkBwaXp6YWh1dC5jb20iLCJpZCI6MSwicm9sZSI6IkFETUlOIiwibmFtZSI6IkFkbWluIEVjb1BpenphIiwiZW1haWwiOiJhZG1pbkBwaXp6YWh1dC5jb20iLCJ0b2tlblZlcnNpb24iOjAsImlhdCI6MTc5NjI1NDUyMSwiZXhwIjoxNzk2MjU1NDIxfQ.9pG4V8jYAfmT8GwwZCRXhXCQ7k4NlvH8U19f-g_wT5NfVqvOEOxQzySSfxNmszj-','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15',1);
/*!40000 ALTER TABLE `session_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sizes`
--

DROP TABLE IF EXISTS `sizes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sizes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `createdAt` datetime(6) DEFAULT NULL,
  `deletedAt` datetime(6) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `displayOrder` int DEFAULT NULL,
  `extraCost` decimal(38,2) DEFAULT NULL,
  `minStock` int NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `recipeMultiplier` decimal(5,2) NOT NULL,
  `stockQuantity` int NOT NULL,
  `updatedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sizes`
--

LOCK TABLES `sizes` WRITE;
/*!40000 ALTER TABLE `sizes` DISABLE KEYS */;
INSERT INTO `sizes` VALUES (1,'2026-12-02 18:28:54.000000',NULL,'4 porciones individuales',1,0.00,10,'Personal',1.00,200,'2026-12-02 18:28:54.000000'),(2,'2026-12-02 18:28:54.000000',NULL,'8 porciones para compartir',2,5.00,10,'Mediana',1.50,200,'2026-12-02 18:28:54.000000'),(3,'2026-12-02 18:28:54.000000',NULL,'12 porciones gigantes',3,10.00,10,'Familiar',2.00,200,'2026-12-02 18:28:54.000000');
/*!40000 ALTER TABLE `sizes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_movements`
--

DROP TABLE IF EXISTS `stock_movements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_movements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `createdAt` datetime(6) NOT NULL,
  `extraId` int DEFAULT NULL,
  `ingredientId` int DEFAULT NULL,
  `itemType` enum('EXTRA','INGREDIENT','SIZE') NOT NULL,
  `movementType` enum('ADJUSTMENT','LOSS','PURCHASE','RETURN','SALE') NOT NULL,
  `newStock` decimal(12,2) NOT NULL,
  `previousStock` decimal(12,2) NOT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `referenceId` int DEFAULT NULL,
  `referenceType` varchar(30) DEFAULT NULL,
  `sizeId` int DEFAULT NULL,
  `totalCost` decimal(12,2) NOT NULL,
  `unitCost` decimal(10,4) NOT NULL,
  `userId` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_movements`
--

LOCK TABLES `stock_movements` WRITE;
/*!40000 ALTER TABLE `stock_movements` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_movements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `age_verified` bit(1) NOT NULL,
  `auth_provider` varchar(30) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `deleted_at` datetime(6) DEFAULT NULL,
  `dni` varchar(15) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `google_linked` bit(1) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `locked_until` datetime(6) DEFAULT NULL,
  `login_attempts` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `password_set` bit(1) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `refresh_token` varchar(512) DEFAULT NULL,
  `refresh_token_expiry` datetime(6) DEFAULT NULL,
  `role` enum('ADMIN','CUSTOMER') NOT NULL,
  `ruc` varchar(15) DEFAULT NULL,
  `ruc_direccion` varchar(300) DEFAULT NULL,
  `ruc_razon_social` varchar(255) DEFAULT NULL,
  `ruc_verified` bit(1) NOT NULL,
  `token_version` int NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,_binary '',NULL,'2026-12-02 18:27:32.000000',NULL,NULL,'admin@pizzahut.com',_binary '\0','2026-12-02 18:35:21.138579',NULL,0,'Admin EcoPizza','$2a$10$388vUdkhczTbdeZKPK2pV.BecOmzYtkczQ43M6ozhFnhZildNof4G',_binary '',NULL,'eyJhbGciOiJIUzM4NCJ9.eyJzdWIiOiJhZG1pbkBwaXp6YWh1dC5jb20iLCJpZCI6MSwicm9sZSI6IkFETUlOIiwibmFtZSI6IkFkbWluIEVjb1BpenphIiwiZW1haWwiOiJhZG1pbkBwaXp6YWh1dC5jb20iLCJ0eXBlIjoicmVmcmVzaCIsImlhdCI6MTc5NjI1NDUyMSwiZXhwIjoxNzk2MzQwOTIxfQ.x50pU5bO7-Q-FypeeXm6yGLjMEZ9MxepuVkjr4k8AtjbLaUjY8g6ij67PUWik_uv','2026-12-09 18:35:21.128951','ADMIN',NULL,NULL,NULL,_binary '\0',0,'2026-12-02 18:35:21.142142');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'ecopizza_bd'
--
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-02 18:38:14
