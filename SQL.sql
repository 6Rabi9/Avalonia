-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: ana
-- ------------------------------------------------------
-- Server version	26.10.0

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

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '1346e591-ec8e-11f1-aa10-d843ae84eb6b:1-94';

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int unsigned NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Детская обувь'),(2,'Женская обувь'),(3,'Мужская обувь');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manufacturers`
--

DROP TABLE IF EXISTS `manufacturers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manufacturers` (
  `id` int unsigned NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manufacturers`
--

LOCK TABLES `manufacturers` WRITE;
/*!40000 ALTER TABLE `manufacturers` DISABLE KEYS */;
INSERT INTO `manufacturers` VALUES (15,'Азимут'),(10,'Барбари'),(16,'Берестов'),(6,'Весна'),(7,'Здоровый шаг'),(8,'Карапуз'),(13,'Кожевенные традиции'),(3,'Лапушка'),(9,'Маленький франт'),(1,'Малыш-Спорт'),(14,'Модный силуэт'),(5,'Северята'),(12,'Стиль и комфорт'),(11,'Твой комфорт'),(4,'Тёплые ножки'),(2,'Топ-Топ');
/*!40000 ALTER TABLE `manufacturers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned NOT NULL,
  `product_id` int unsigned NOT NULL,
  `size` decimal(4,1) NOT NULL,
  `quantity` int unsigned NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_oi_order` (`order_id`),
  KEY `fk_oi_prod` (`product_id`),
  CONSTRAINT `fk_oi_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_oi_prod` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_number` int unsigned NOT NULL,
  `order_date` datetime NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `user_id` int unsigned DEFAULT NULL,
  `total` decimal(12,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_number` (`order_number`),
  KEY `fk_orders_user` (`user_id`),
  CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_stock`
--

DROP TABLE IF EXISTS `product_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_stock` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `size` float NOT NULL,
  `quantity` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `product_stock_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=259 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_stock`
--

LOCK TABLES `product_stock` WRITE;
/*!40000 ALTER TABLE `product_stock` DISABLE KEYS */;
INSERT INTO `product_stock` VALUES (1,2,20,13),(2,2,21,20),(3,2,22,20),(4,2,23,20),(5,2,24,20),(6,2,25,20),(7,2,26,20),(8,2,27,20),(9,2,28,20),(10,2,29,20),(11,2,30,20),(12,2,31,20),(13,3,33,4294967294),(14,3,34,1),(15,4,19,25),(16,4,20,30),(17,4,25,30),(18,4,26,30),(19,5,19,15),(20,5,20,15),(21,5,26,15),(22,5,30,15),(23,5,32,15),(24,6,21,0),(25,6,26,5),(26,7,27,4),(27,7,28,4),(28,7,29,4),(29,8,21,3),(30,8,22,3),(31,8,23,3),(32,8,24,3),(33,9,27,7),(34,9,28,7),(35,9,29,7),(36,9,30,7),(37,10,18,7),(38,10,19,7),(39,10,20,7),(40,10,21,7),(41,10,22,7),(42,10,23,7),(43,11,36,12),(44,11,37,12),(45,12,39,2),(46,12,40,2),(47,13,37,5),(48,13,39,5),(49,13,40,5),(50,13,41,5),(51,14,36,10),(52,14,37,10),(53,14,38,10),(54,14,39,10),(55,14,40,10),(56,15,35,3),(57,16,37,23),(58,16,39,23),(59,16,40,23),(60,17,36,25),(61,17,37,25),(62,17,38,25),(63,17,39,25),(64,17,40,25),(65,17,41,25),(66,18,36,2),(67,18,38,2),(68,18,39,2),(69,18,40,2),(70,19,35,9),(71,19,36,9),(72,19,39,9),(73,20,35,3),(74,20,36,3),(75,21,37,5),(76,21,37.5,5),(77,21,38,5),(78,21,38.5,5),(79,22,35,16),(80,22,36,16),(81,22,37,16),(82,22,38,16),(83,22,39,16),(84,22,40,16),(85,23,35,3),(86,23,38,3),(87,24,41.5,18),(88,24,42,18),(89,24,42.5,18),(90,24,43,18),(91,24,44,18),(92,24,45,18),(93,25,35,50),(94,25,36,50),(95,25,36.5,50),(96,25,37,50),(97,25,37.5,50),(98,25,38,50),(99,25,38.5,50),(100,25,39,50),(101,25,39.5,50),(102,25,40,50),(103,25,41,50),(104,25,42,50),(105,25,43,50),(106,25,44,50),(107,25,45,50),(111,27,40,23),(112,27,41,23),(113,27,42,23),(114,27,43,23),(115,27,44,23),(116,27,45,23),(117,28,42,15),(118,28,43,15),(119,28,44,15),(120,29,44,2),(123,31,40,20),(124,31,42,20),(125,31,44,20),(126,32,42,30),(127,32,44,30),(128,32,45,30);
/*!40000 ALTER TABLE `product_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int unsigned NOT NULL,
  `subcategory_id` int unsigned NOT NULL,
  `manufacture_id` int unsigned NOT NULL,
  `image` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text,
  `composition` text,
  `price` decimal(10,2) NOT NULL,
  `size_range` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,1,1,'','чтото','Новый товар','Не указано',1000.00,'38-42'),(2,1,1,1,'IMG_KS_195217.png','Кроссовки детские «Звёздочка» экокожа','Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск','Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ',2190.00,'20-31'),(3,1,1,2,'IMG_KS_195213.png','Кроссовки детские «Гонщик» экокожа','Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров','Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — ТЭП',2490.00,'22-34'),(4,1,1,3,'IMG_KS_195222.png','Кроссовки детские «Радуга» экокожа перфорированная','Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда','Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА',1990.00,'19-30'),(5,1,2,4,'IMG_KB_185501.png','Сапожки детские «Снежинка» зимние на меху','Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск','Верх — экокожа морозостойкая, утеплитель — искусственный мех, подкладка — флис, подошва — ТЭП',3490.00,'19-32'),(6,1,2,5,'IMG_KB_164816.png','Сапожки детские «Медвежонок» демисезонные непромокаемые','Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск','Верх — плащёвая ткань с водоотталкивающей пропиткой, отделка — экокожа, подкладка — микрофибра, мембрана AirTex, подошва — резина',3190.00,'21-33'),(7,1,2,6,'IMG_KB_164811.png','Сапожки детские «Принцесса» кожаные','Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула','Верх — натуральная кожа (КРС), подкладка — шерсть натуральная 70%, байка 30%, стелька — войлочная, подошва — полиуретан',4290.00,'18-29'),(8,1,3,7,'IMG_KSd_195207.png','Сандалии детские «Пчёлка» ортопедические летние','Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж','Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором, подошва — каучук',2790.00,'18-28'),(9,1,3,8,'IMG_KSd_185508.png','Сандалии детские «Морячок» текстильные с фиксатором','Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар','Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая',1690.00,'19-30'),(10,1,4,9,'IMG_KSho_185512.png','Туфли детские «Бантик» лаковые праздничные','Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва','Верх — искусственная лаковая кожа (ПВХ), носок усиленный — ТПУ, подкладка — кожа искусственная дышащая, стелька — анатомическая, подошва — полиуретан',2390.00,'18-28'),(11,2,5,10,'IMG_WB_170905.png','Сапоги зимние натуральная кожа','Сапоги женские зимние, нескользящая устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина',25000.00,'36-41'),(12,2,5,10,'IMG_WB_170859.png','Сапоги осенние натуральная кожа','Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР',15000.00,'36-41'),(13,2,5,11,'IMG_WB_170906.png','Сапоги трубы демисезонные замшевые','Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль','Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина',17000.00,'36-41'),(14,2,6,12,'IMG_WSd_174332.png','Босоножки «Песчаный берег» коричневые','Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа',7500.00,'36-40'),(15,2,6,13,'IMG_WSd_185156.png','Женские босоножки «Черный кофе» со скульптурным каблуком','Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва. Производитель: ЗАО «Кожевенные традиции», г. Вятка','Верх — кожа собственного производства, подкладка — кожа; подошва: резина',5600.00,'35-39'),(16,2,6,14,'IMG_WSd_185551.png','Босоножки женские «Летний бриз»','Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома','Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа',7130.00,'36-40'),(17,2,7,14,'IMG_WSho_174409.png','Демисезонные туфли натуральная кожа','Комфортные лаконичные лодочки, классический дизайн с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома','Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина',12340.00,'36-41'),(18,2,7,13,'IMG_WSho_185202.png','Туфли женские натуральная кожа с металлическими вставками','Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка','Верх — натуральная телячья кожа, металлическая пряжка, подкладка и стелька — натуральная овечья кожа, подошва — резина',7757.00,'36-40'),(19,2,7,12,'IMG_WSho_185545.png','Туфли классические лодочки натуральная кожа','Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит',7550.00,'35-40'),(20,2,8,2,'IMG_WS_174110.png','Кроссовки белые с оранжевым и красным','Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров','Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина',9450.00,'35-40'),(21,2,8,2,'IMG_WS_185528.png','Кроссовки летние кожаные','Уверенность на каждом шагу. Производитель: Фабрика «Топ-Топ», г. Киров','Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик',8565.00,'35-40'),(22,2,8,12,'IMG_WS_185535.png','Кроссовки кожаные','Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан',8765.00,'35-40'),(23,2,8,12,'IMG_WS_185538.png','Кроссовки «Стиль и комфорт»','Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ',7795.00,'35-40'),(24,3,9,15,'IMG_MS_185531.png','Кроссовки для бега «Драйв»','Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург','Верх — сетка, подкладка — текстиль, подошва — резина',6550.00,'39-45'),(25,3,9,15,'IMG_MS_185532.png','Кроссовки «Азимут Бег»','Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург','Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина',7890.00,'35-45'),(27,3,10,10,'IMG_MSho_190514.png','Черные туфли в классическом стиле — база для деловых образов','Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина',24569.00,'40-45'),(28,3,10,16,'IMG_MSho_190518.png','Туфли мужские светлые классика демисезонные','Туфли на низком каблуке кожаные','Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП',10155.00,'40-44'),(29,3,10,16,'IMG_MSho_191612.png','Туфли из натуральной кожи','Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Берестов», г. Москва','Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина',25625.00,'41-44'),(31,3,11,13,'IMG_MB_191200.png','Ботинки черные из натуральной кожи','Ботинки из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка','Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит',14567.00,'39-45'),(32,3,11,10,'IMG_MB_191205.png','Ботинки зимние классические','Натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП',15670.00,'39-45');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subcategories`
--

DROP TABLE IF EXISTS `subcategories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subcategories` (
  `id` int unsigned NOT NULL,
  `category_id` int unsigned NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_subcat` (`category_id`,`name`),
  CONSTRAINT `fk_subcat_cat` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subcategories`
--

LOCK TABLES `subcategories` WRITE;
/*!40000 ALTER TABLE `subcategories` DISABLE KEYS */;
INSERT INTO `subcategories` VALUES (3,1,'Босоножки'),(1,1,'Кроссовки'),(2,1,'Сапоги'),(4,1,'Туфли'),(6,2,'Босоножки'),(8,2,'Кроссовки'),(5,2,'Сапоги'),(7,2,'Туфли'),(11,3,'Ботинки'),(9,3,'Кроссовки'),(10,3,'Туфли');
/*!40000 ALTER TABLE `subcategories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role` (
  `id` int unsigned NOT NULL,
  `role` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `role` (`role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role`
--

LOCK TABLES `user_role` WRITE;
/*!40000 ALTER TABLE `user_role` DISABLE KEYS */;
INSERT INTO `user_role` VALUES (3,'Авторизованный пользователь'),(1,'Администратор'),(2,'Менеджер');
/*!40000 ALTER TABLE `user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int unsigned NOT NULL,
  `lastname` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `firstname` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `middlename` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `login` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `role_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `login` (`login`),
  KEY `fk_users_role` (`role_id`),
  CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `user_role` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Иванов','Иван','Сергеевич','isivanov',1),(2,'Петров','Пётр','Алексеевич','papetrov',2),(3,'Сидорова','Анна','Дмитриевна','asidorova',3),(4,'Кузнецова','Екатерина','Андреевна','ekuznetsova',2),(5,'Смирнов','Дмитрий','Владимирович','dsmirnov',3),(6,'Попов','Алексей','Николаевич','apopov',1),(7,'Васильева','Ольга','Игоревна','ovasileva',3),(8,'Соколов','Павел','Викторович','psokolov',2),(9,'Михайлова','Татьяна','Юрьевна','tmikhailova',3),(10,'Новикова','Наталья','Сергеевна','nnovikova',2),(11,'Фёдоров','Андрей','Максимович','afedorov',1),(12,'Морозов','Сергей','Павлович','smorozov',3),(13,'Волкова','Юлия','Александровна','jvolkova',2),(14,'Алексеев','Артём','Евгеньевич','aalekseev',3),(15,'Лебедева','Ирина','Владимировна','ilebedeva',3),(16,'Егоров','Никита','Денисович','negorov',2),(17,'Павлова','Елена','Петровна','epavlova',3),(18,'Козлов','Роман','Олегович','rkozlov',1),(19,'Степанова','Виктория','Романовна','vstepanova',2),(20,'Николаев','Владимир','Иванович','vnikolaev',3),(21,'Николь','Николь','—','ANA',1),(22,'1','1','1','a',2);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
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

-- Dump completed on 2026-12-14 16:57:04
