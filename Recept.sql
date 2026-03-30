CREATE DATABASE  IF NOT EXISTS `endopdracht_api_basis` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `endopdracht_api_basis`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: endopdracht_api_basis
-- ------------------------------------------------------
-- Server version	9.2.0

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
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Italiaans','2026-03-25 18:59:22','2026-03-25 18:59:22'),(2,'Pasta','2026-03-25 18:59:22','2026-03-25 18:59:22'),(3,'Ontbijt','2026-03-25 18:59:23','2026-03-25 18:59:23'),(4,'Zoet','2026-03-25 18:59:23','2026-03-25 18:59:23'),(5,'Salade','2026-03-25 18:59:23','2026-03-25 18:59:23'),(6,'Gezond','2026-03-25 18:59:23','2026-03-25 18:59:23'),(7,'Soep','2026-03-25 18:59:23','2026-03-25 18:59:23'),(8,'Vegetarisch','2026-03-25 18:59:23','2026-03-25 18:59:23'),(9,'Hoofdgerecht','2026-03-25 18:59:23','2026-03-25 18:59:23'),(10,'Vlees','2026-03-25 18:59:23','2026-03-25 18:59:23'),(11,'Curry','2026-03-25 18:59:23','2026-03-25 18:59:23'),(12,'Dessert','2026-03-25 18:59:23','2026-03-25 18:59:23'),(13,'Hartig','2026-03-25 18:59:23','2026-03-25 18:59:23');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingredients`
--

DROP TABLE IF EXISTS `ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredients` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ingredients_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredients`
--

LOCK TABLES `ingredients` WRITE;
/*!40000 ALTER TABLE `ingredients` DISABLE KEYS */;
INSERT INTO `ingredients` VALUES (1,'Spaghetti','2026-03-25 18:59:22','2026-03-25 18:59:22'),(2,'Spek','2026-03-25 18:59:22','2026-03-25 18:59:22'),(3,'Parmezaanse kaas','2026-03-25 18:59:22','2026-03-25 18:59:22'),(4,'Bloem','2026-03-25 18:59:22','2026-03-25 18:59:22'),(5,'Melk','2026-03-25 18:59:22','2026-03-25 18:59:22'),(6,'Ei','2026-03-25 18:59:22','2026-03-25 18:59:22'),(7,'Kipfilet','2026-03-25 18:59:23','2026-03-25 18:59:23'),(8,'Sla','2026-03-25 18:59:23','2026-03-25 18:59:23'),(9,'Croutons','2026-03-25 18:59:23','2026-03-25 18:59:23'),(10,'Tomaten','2026-03-25 18:59:23','2026-03-25 18:59:23'),(11,'Ui','2026-03-25 18:59:23','2026-03-25 18:59:23'),(12,'Knoflook','2026-03-25 18:59:23','2026-03-25 18:59:23'),(13,'Biefstuk','2026-03-25 18:59:23','2026-03-25 18:59:23'),(14,'Paprika','2026-03-25 18:59:23','2026-03-25 18:59:23'),(15,'Courgette','2026-03-25 18:59:23','2026-03-25 18:59:23'),(16,'Kokosmelk','2026-03-25 18:59:23','2026-03-25 18:59:23'),(17,'Cacao','2026-03-25 18:59:23','2026-03-25 18:59:23'),(18,'Suiker','2026-03-25 18:59:23','2026-03-25 18:59:23'),(19,'Rundergehakt','2026-03-25 18:59:23','2026-03-25 18:59:23'),(20,'Tomatensaus','2026-03-25 18:59:23','2026-03-25 18:59:23'),(21,'Wortel','2026-03-25 18:59:23','2026-03-25 18:59:23'),(22,'Prei','2026-03-25 18:59:23','2026-03-25 18:59:23'),(23,'Selderij','2026-03-25 18:59:23','2026-03-25 18:59:23'),(24,'Deeg','2026-03-25 18:59:23','2026-03-25 18:59:23'),(25,'Eieren','2026-03-25 18:59:23','2026-03-25 18:59:23'),(26,'hee','2026-03-30 05:00:25','2026-03-30 05:00:25');
/*!40000 ALTER TABLE `ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_03_25_175000_create_receptens_table',1),(5,'2026_03_25_175311_create_personal_access_tokens_table',1),(6,'2026_03_25_182625_create_ingredients_table',1),(7,'2026_03_25_182713_create_recipe_ingredient_table',1),(8,'2026_03_25_182801_create_categories_table',1),(9,'2026_03_25_182901_create_recipe_category_table',1),(10,'2026_03_25_182958_create_steps_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipe_category`
--

DROP TABLE IF EXISTS `recipe_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipe_category` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `recipe_id` bigint unsigned NOT NULL,
  `category_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `recipe_category_recipe_id_foreign` (`recipe_id`),
  KEY `recipe_category_category_id_foreign` (`category_id`),
  CONSTRAINT `recipe_category_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `recipe_category_recipe_id_foreign` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipe_category`
--

LOCK TABLES `recipe_category` WRITE;
/*!40000 ALTER TABLE `recipe_category` DISABLE KEYS */;
INSERT INTO `recipe_category` VALUES (1,1,1),(2,1,2),(3,2,3),(4,2,4),(5,3,5),(6,3,6),(7,4,7),(8,4,8),(9,5,9),(10,5,10),(11,6,9),(12,6,8),(13,6,11),(14,7,12),(15,7,4),(16,8,1),(17,8,2),(18,8,9),(19,9,7),(20,9,8),(21,10,9),(22,10,13);
/*!40000 ALTER TABLE `recipe_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipe_ingredient`
--

DROP TABLE IF EXISTS `recipe_ingredient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipe_ingredient` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `recipe_id` bigint unsigned NOT NULL,
  `ingredient_id` bigint unsigned NOT NULL,
  `amount` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `recipe_ingredient_recipe_id_foreign` (`recipe_id`),
  KEY `recipe_ingredient_ingredient_id_foreign` (`ingredient_id`),
  CONSTRAINT `recipe_ingredient_ingredient_id_foreign` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `recipe_ingredient_recipe_id_foreign` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipe_ingredient`
--

LOCK TABLES `recipe_ingredient` WRITE;
/*!40000 ALTER TABLE `recipe_ingredient` DISABLE KEYS */;
INSERT INTO `recipe_ingredient` VALUES (1,1,1,'200','gram','2026-03-25 18:59:22','2026-03-25 18:59:22'),(2,1,2,'150','gram','2026-03-25 18:59:22','2026-03-25 18:59:22'),(3,1,3,'50','gram','2026-03-25 18:59:22','2026-03-25 18:59:22'),(4,2,4,'200','gram','2026-03-25 18:59:22','2026-03-25 18:59:22'),(5,2,5,'300','ml','2026-03-25 18:59:22','2026-03-25 18:59:22'),(6,2,6,'2','stuks','2026-03-25 18:59:23','2026-03-25 18:59:23'),(7,3,7,'200','gram','2026-03-25 18:59:23','2026-03-25 18:59:23'),(8,3,8,'150','gram','2026-03-25 18:59:23','2026-03-25 18:59:23'),(9,3,9,'50','gram','2026-03-25 18:59:23','2026-03-25 18:59:23'),(10,4,10,'500','gram','2026-03-25 18:59:23','2026-03-25 18:59:23'),(11,4,11,'1','stuk','2026-03-25 18:59:23','2026-03-25 18:59:23'),(12,4,12,'2','teentjes','2026-03-25 18:59:23','2026-03-25 18:59:23'),(13,5,13,'300','gram','2026-03-25 18:59:23','2026-03-25 18:59:23'),(14,5,14,'1','stuk','2026-03-25 18:59:23','2026-03-25 18:59:23'),(15,5,15,'1','stuk','2026-03-25 18:59:23','2026-03-25 18:59:23'),(16,6,14,'1','stuk','2026-03-25 18:59:23','2026-03-25 18:59:23'),(17,6,15,'1','stuk','2026-03-25 18:59:23','2026-03-25 18:59:23'),(18,6,16,'200','ml','2026-03-25 18:59:23','2026-03-25 18:59:23'),(19,7,4,'200','gram','2026-03-25 18:59:23','2026-03-25 18:59:23'),(20,7,17,'50','gram','2026-03-25 18:59:23','2026-03-25 18:59:23'),(21,7,18,'150','gram','2026-03-25 18:59:23','2026-03-25 18:59:23'),(22,8,1,'300','gram','2026-03-25 18:59:23','2026-03-25 18:59:23'),(23,8,19,'400','gram','2026-03-25 18:59:23','2026-03-25 18:59:23'),(24,8,20,'300','ml','2026-03-25 18:59:23','2026-03-25 18:59:23'),(25,9,21,'2','stuks','2026-03-25 18:59:23','2026-03-25 18:59:23'),(26,9,22,'1','stuk','2026-03-25 18:59:23','2026-03-25 18:59:23'),(27,9,23,'1','stengel','2026-03-25 18:59:23','2026-03-25 18:59:23'),(28,10,24,'1','rol','2026-03-25 18:59:23','2026-03-25 18:59:23'),(29,10,2,'150','gram','2026-03-25 18:59:23','2026-03-25 18:59:23'),(30,10,25,'3','stuks','2026-03-25 18:59:23','2026-03-25 18:59:23');
/*!40000 ALTER TABLE `recipe_ingredient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recipes`
--

DROP TABLE IF EXISTS `recipes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recipes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prep_time` int DEFAULT NULL,
  `cook_time` int DEFAULT NULL,
  `servings` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recipes`
--

LOCK TABLES `recipes` WRITE;
/*!40000 ALTER TABLE `recipes` DISABLE KEYS */;
INSERT INTO `recipes` VALUES (1,'Pasta Carbonara','Heerlijk Italiaans recept met spek en kaas',NULL,10,20,2,'2026-03-25 18:59:22','2026-03-25 18:59:22'),(2,'Pannenkoeken','Lekkere zoete pannenkoeken voor ontbijt',NULL,5,15,4,'2026-03-25 18:59:22','2026-03-25 18:59:22'),(3,'Caesar Salad','Klassieke salade met kip en croutons',NULL,15,0,2,'2026-03-25 18:59:23','2026-03-25 18:59:23'),(4,'Tomatensoep','Heerlijke romige tomatensoep',NULL,10,25,4,'2026-03-25 18:59:23','2026-03-25 18:59:23'),(5,'Biefstuk met groenten','Malse biefstuk met gegrilde groenten',NULL,10,15,2,'2026-03-25 18:59:23','2026-03-25 18:59:23'),(6,'Groentecurry','Milde curry met groenten en kokosmelk',NULL,15,25,3,'2026-03-25 18:59:23','2026-03-25 18:59:23'),(7,'Chocoladetaart','Heerlijke smeuïge chocoladetaart',NULL,20,30,8,'2026-03-25 18:59:23','2026-03-25 18:59:23'),(8,'Spaghetti Bolognese','Klassiek Italiaans pastagerecht',NULL,15,40,4,'2026-03-25 18:59:23','2026-03-25 18:59:23'),(9,'Groentesoep','Simpele soep met seizoensgroenten',NULL,10,20,4,'2026-03-25 18:59:23','2026-03-25 18:59:23'),(10,'Quiche Lorraine','Hartige quiche met spek en kaas',NULL,20,35,4,'2026-03-25 18:59:23','2026-03-25 18:59:23'),(11,'Rijst met kip','Heerlijk rijst',NULL,NULL,NULL,NULL,'2026-03-29 09:55:19','2026-03-29 09:55:19'),(12,'rijst','hahah',NULL,NULL,NULL,NULL,'2026-03-29 10:24:25','2026-03-29 10:24:25'),(13,'rijst','hahah',NULL,NULL,NULL,NULL,'2026-03-29 10:24:47','2026-03-29 10:24:47'),(14,'rijst','rijst',NULL,NULL,NULL,NULL,'2026-03-29 10:25:42','2026-03-29 10:25:42'),(15,'Rijst met kippen','Heerlijk rijst',NULL,NULL,NULL,NULL,'2026-03-30 04:53:34','2026-03-30 04:53:34');
/*!40000 ALTER TABLE `recipes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('43YpdhnmiXCyKlTFVQgxv4Vzbd7okIH0UK5mCWDf',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0','eyJfdG9rZW4iOiJQMkpnSG02VE1DN2xGOFZSSGxHR21UemtVMGZibTNYQ1A4YVRIa2x1IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1774785262),('Gdll6X98u1eRq0hubci4BTUHMtQyZFHiNTYLWQQu',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0','eyJfdG9rZW4iOiJ6ZUQzdjFQRVNSR3dMZXRQM0pqR1dlTVBrcW9aRURSWXFWQVNmeHloIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1774612193),('hjtc83Nq0ooUn9GyR0MG1N3meJQJD6gMr1qDag12',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0','eyJfdG9rZW4iOiJaY2ZXTnBVb0t0RUV0SzdYZTY1QmJCUWIxMzB2Ym9PWVJqQUI1Y1VxIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1774526713),('OLHhd5Du2r4LgiWtvKgRMU5CnvdoMuipQ0QfhJqk',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0','eyJfdG9rZW4iOiJwT3hPRkRBSURMdGRSeXJjUGM2cmNjaUN1UkFkRTluSG1GNUtTZ09IIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1774853483);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `steps`
--

DROP TABLE IF EXISTS `steps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `steps` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `recipe_id` bigint unsigned NOT NULL,
  `step_number` int NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `steps_recipe_id_foreign` (`recipe_id`),
  CONSTRAINT `steps_recipe_id_foreign` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `steps`
--

LOCK TABLES `steps` WRITE;
/*!40000 ALTER TABLE `steps` DISABLE KEYS */;
INSERT INTO `steps` VALUES (1,1,1,'Kook de pasta volgens de verpakking.','2026-03-25 18:59:22','2026-03-25 18:59:22'),(2,1,2,'Bak het spek krokant in een pan.','2026-03-25 18:59:22','2026-03-25 18:59:22'),(3,1,3,'Meng de pasta met spek en kaas.','2026-03-25 18:59:22','2026-03-25 18:59:22'),(4,2,1,'Meng bloem, melk en eieren tot een glad beslag.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(5,2,2,'Verhit een koekenpan en bak de pannenkoeken goudbruin.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(6,3,1,'Bak de kipfilet en snijd in stukjes.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(7,3,2,'Meng alle ingrediënten in een kom.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(8,3,3,'Voeg dressing naar smaak toe.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(9,4,1,'Snijd tomaten, ui en knoflook.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(10,4,2,'Bak ui en knoflook in een pan.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(11,4,3,'Voeg tomaten toe en laat 20 minuten koken.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(12,4,4,'Pureer de soep en breng op smaak.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(13,5,1,'Gril de biefstuk naar wens.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(14,5,2,'Snijd en bak de groenten.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(15,5,3,'Serveer samen op een bord.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(16,6,1,'Snijd groenten in stukjes.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(17,6,2,'Bak groenten in pan met kruiden.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(18,6,3,'Voeg kokosmelk toe en laat 15 minuten pruttelen.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(19,7,1,'Meng droge ingrediënten.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(20,7,2,'Voeg boter en eieren toe.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(21,7,3,'Bak 30 minuten in oven van 180°C.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(22,8,1,'Bak gehakt rul.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(23,8,2,'Voeg tomatensaus toe en laat sudderen.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(24,8,3,'Kook spaghetti en serveer samen.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(25,9,1,'Snijd alle groenten.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(26,9,2,'Bak kort in pan en voeg water toe.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(27,9,3,'Laat 20 minuten koken en serveer.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(28,10,1,'Bekleed een bakvorm met deeg.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(29,10,2,'Meng eieren en spek en giet in de vorm.','2026-03-25 18:59:23','2026-03-25 18:59:23'),(30,10,3,'Bak 35 minuten in oven van 180°C.','2026-03-25 18:59:23','2026-03-25 18:59:23');
/*!40000 ALTER TABLE `steps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Test User','test@example.com','2026-03-25 18:59:22','$2y$12$1dPI39d6wf/IqrUq.OdVTeXeIbuJmxFZTh8E4DIAKjVkJLedUEana','WRTCd0qD2W','2026-03-25 18:59:22','2026-03-25 18:59:22');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-30 10:22:17
