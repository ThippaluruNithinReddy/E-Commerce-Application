CREATE DATABASE  IF NOT EXISTS `ecommerce_app` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ecommerce_app`;
-- MySQL dump 10.13  Distrib 8.0.36, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: ecommerce_app
-- ------------------------------------------------------
-- Server version	8.0.42-0ubuntu0.22.04.2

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
-- Table structure for table `addresses`
--

DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `type` enum('HOME','SHIPPING','BILLING','WORK') NOT NULL,
  `line1` varchar(255) NOT NULL,
  `line2` varchar(255) DEFAULT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `zip_code` varchar(20) NOT NULL,
  `country` varchar(100) NOT NULL,
  `is_default` tinyint(1) DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_addresses_user_id` (`user_id`),
  KEY `idx_addresses_type` (`type`),
  CONSTRAINT `addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addresses`
--

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
INSERT INTO `addresses` VALUES (1,1,'HOME','123 Admin Street','Apt 1A','Admin City','Admin State','12345','USA',1,'2025-07-23 16:15:45','2025-07-23 16:15:45'),(2,1,'BILLING','456 Billing Ave',NULL,'Billing City','Billing State','67890','USA',0,'2025-07-23 16:15:45','2025-07-23 16:15:45'),(3,2,'HOME','789 User Road',NULL,'User City','User State','54321','USA',1,'2025-07-23 16:15:45','2025-07-23 16:15:45'),(4,3,'WORK','321 Business Plaza','Suite 100','Business City','Business State','98765','USA',1,'2025-07-23 16:15:45','2025-07-23 16:15:45'),(5,3,'SHIPPING','654 Warehouse St',NULL,'Warehouse City','Warehouse State','13579','USA',0,'2025-07-23 16:15:45','2025-07-23 16:15:45');
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `resource_type` varchar(50) NOT NULL,
  `resource_id` varchar(100) DEFAULT NULL,
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `timestamp` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_audit_logs_user_id` (`user_id`),
  KEY `idx_audit_logs_action` (`action`),
  KEY `idx_audit_logs_resource` (`resource_type`,`resource_id`(50)),
  KEY `idx_audit_logs_timestamp` (`timestamp`),
  CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text,
  `parent_id` bigint DEFAULT NULL,
  `sort_order` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_categories_parent` (`parent_id`),
  KEY `idx_categories_active` (`is_active`),
  CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Electronics','electronics','Electronic items',NULL,1,1,'2025-07-29 13:22:29','2025-07-29 13:22:29'),(2,'Mobiles','mobiles','Smartphones and mobile devices',NULL,2,1,'2025-07-29 13:22:29','2025-07-29 13:22:29');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discounts`
--

DROP TABLE IF EXISTS `discounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discounts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  `type` enum('PERCENT','AMOUNT') NOT NULL,
  `value` decimal(10,2) NOT NULL,
  `start_date` timestamp NOT NULL,
  `end_date` timestamp NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_discounts_dates_active` (`start_date`,`end_date`,`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discounts`
--

LOCK TABLES `discounts` WRITE;
/*!40000 ALTER TABLE `discounts` DISABLE KEYS */;
INSERT INTO `discounts` VALUES (1,'New Year Offer','10% off on selected items','PERCENT',10.00,'2025-07-29 13:22:29','2025-08-28 13:22:29',1,'2025-07-29 13:22:29','2025-07-29 13:22:29');
/*!40000 ALTER TABLE `discounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_verification_tokens`
--

DROP TABLE IF EXISTS `email_verification_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_verification_tokens` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `token` varchar(191) NOT NULL,
  `user_id` bigint NOT NULL,
  `expires_at` datetime NOT NULL,
  `verified` tinyint(1) DEFAULT '0',
  `verified_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_token` (`token`),
  KEY `idx_email_verification_tokens_user_id` (`user_id`),
  CONSTRAINT `email_verification_tokens_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_verification_tokens`
--

LOCK TABLES `email_verification_tokens` WRITE;
/*!40000 ALTER TABLE `email_verification_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_verification_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login_attempts`
--

DROP TABLE IF EXISTS `login_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_attempts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(100) NOT NULL,
  `user_id` bigint DEFAULT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `attempt_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `success` tinyint(1) NOT NULL,
  `failure_reason` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `idx_login_attempts_email` (`email`),
  KEY `idx_login_attempts_ip` (`ip_address`),
  KEY `idx_login_attempts_time` (`attempt_time`),
  KEY `idx_login_attempts_success` (`success`),
  CONSTRAINT `login_attempts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login_attempts`
--

LOCK TABLES `login_attempts` WRITE;
/*!40000 ALTER TABLE `login_attempts` DISABLE KEYS */;
/*!40000 ALTER TABLE `login_attempts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `token` varchar(191) NOT NULL,
  `user_id` bigint NOT NULL,
  `expires_at` datetime NOT NULL,
  `used` tinyint(1) DEFAULT '0',
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_token` (`token`),
  KEY `idx_password_reset_tokens_user_id` (`user_id`),
  KEY `idx_password_reset_tokens_expires_at` (`expires_at`),
  CONSTRAINT `password_reset_tokens_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
INSERT INTO `password_reset_tokens` VALUES (1,'ETct9IQZF1KMCqsZjuYAu6YbxRuLlQ4hUo3hXKJdP3w',6,'2025-07-24 11:01:28',0,NULL,'2025-07-23 11:01:28','2025-07-23 11:01:28');
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_images` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `is_primary` tinyint(1) DEFAULT '0',
  `sort_order` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_product_images_product_primary` (`product_id`,`is_primary`),
  KEY `idx_product_images_product_order` (`product_id`,`sort_order`),
  CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
INSERT INTO `product_images` VALUES (1,1,'https://example.com/images/iphone14-front.jpg','Front view',1,1,'2025-07-29 13:22:29'),(2,1,'https://example.com/images/iphone14-back.jpg','Back view',0,2,'2025-07-29 13:22:29');
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_ratings`
--

DROP TABLE IF EXISTS `product_ratings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_ratings` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `user_id` varchar(100) NOT NULL,
  `rating` int NOT NULL,
  `comment` text,
  `is_verified` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_product_rating` (`product_id`,`user_id`),
  KEY `idx_product_ratings_product` (`product_id`),
  KEY `idx_product_ratings_user` (`user_id`),
  CONSTRAINT `product_ratings_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_ratings_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_ratings`
--

LOCK TABLES `product_ratings` WRITE;
/*!40000 ALTER TABLE `product_ratings` DISABLE KEYS */;
INSERT INTO `product_ratings` VALUES (1,1,'user1',5,'Amazing product. Worth the price.',1,'2025-07-29 13:22:29','2025-07-29 13:22:29'),(2,1,'user2',4,'Very good, but could be cheaper.',1,'2025-07-29 13:22:29','2025-07-29 13:22:29');
/*!40000 ALTER TABLE `product_ratings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_tags`
--

DROP TABLE IF EXISTS `product_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_tags` (
  `product_id` bigint NOT NULL,
  `tag_id` bigint NOT NULL,
  PRIMARY KEY (`product_id`,`tag_id`),
  KEY `tag_id` (`tag_id`),
  CONSTRAINT `product_tags_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_tags`
--

LOCK TABLES `product_tags` WRITE;
/*!40000 ALTER TABLE `product_tags` DISABLE KEYS */;
INSERT INTO `product_tags` VALUES (1,1),(1,2),(1,3);
/*!40000 ALTER TABLE `product_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text,
  `sku` varchar(100) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `brand` varchar(100) DEFAULT NULL,
  `weight` decimal(8,2) DEFAULT NULL,
  `dimensions` varchar(100) DEFAULT NULL,
  `category_id` bigint NOT NULL,
  `discount_id` bigint DEFAULT NULL,
  `average_rating` decimal(3,2) DEFAULT '0.00',
  `total_ratings` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` varchar(100) DEFAULT NULL,
  `last_modified_by` varchar(100) DEFAULT NULL,
  `version` int DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `sku` (`sku`),
  UNIQUE KEY `slug` (`slug`),
  KEY `discount_id` (`discount_id`),
  KEY `idx_products_category_active` (`category_id`,`is_active`),
  KEY `idx_products_price_active` (`price`,`is_active`),
  KEY `idx_products_stock_active` (`stock`,`is_active`),
  KEY `idx_products_created_at` (`created_at` DESC),
  KEY `idx_products_slug` (`slug`),
  KEY `idx_products_sku` (`sku`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  CONSTRAINT `products_ibfk_2` FOREIGN KEY (`discount_id`) REFERENCES `discounts` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'iPhone 14 Pro','Latest Apple flagship smartphone','IPH14PRO','iphone-14-pro',1299.99,50,'Apple',0.45,'146.7x71.5x7.85mm',2,1,4.50,10,1,'2025-07-29 13:22:29','2025-07-29 13:22:29','admin','admin',1);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refresh_tokens`
--

DROP TABLE IF EXISTS `refresh_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refresh_tokens` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `token` varchar(1024) NOT NULL,
  `expires_at` datetime NOT NULL,
  `revoked` tinyint(1) DEFAULT '0',
  `revoked_at` datetime DEFAULT NULL,
  `revoked_reason` varchar(255) DEFAULT NULL,
  `user_id` bigint NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_refresh_tokens_user_id` (`user_id`),
  KEY `idx_refresh_tokens_token` (`token`(191)),
  KEY `idx_refresh_tokens_expires_at` (`expires_at`),
  CONSTRAINT `refresh_tokens_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refresh_tokens`
--

LOCK TABLES `refresh_tokens` WRITE;
/*!40000 ALTER TABLE `refresh_tokens` DISABLE KEYS */;
INSERT INTO `refresh_tokens` VALUES (1,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJmZDQ1YjZmNy1hMjhhLTQ5YzctOGVkNS1hMGVjMjVhMDI4ZTEiLCJpYXQiOjE3NTMzNDMxMDIsImV4cCI6MTc1Mzk0NzkwMiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.k3hOZTXMGm98024Z2L_upV0gOSNgfIeNxj55rjamE-XooFHHrTqFOIn6L_F0H3gNcyVeAfxqJpp6l43QAHHeerrWJUpdMmGF6ZbLAST-rT2pCv4TvRN50Fqf4YAHylx9YiIZwveyjidW5DpSrpPkhina6USE0Gqmik9ZapD_ajFHn1iJQ8I2H5Efx-KrpavhIHBvxaPTv_ap6kgajRe7Xl7Dk1-g_IHVcEDe3mcmT5CNp7vLAZM1kf7TsKib7y5dL4r2Cwjg0XljP6ETsl8j_KEuMmQtg7NnNPF3jNSk8vNNY1S9vWuR-deBKypU_wzQAKwRRVitOm3lgZWfCo8WJg','2025-07-31 07:45:02',0,NULL,NULL,12,'2025-07-24 07:45:02','2025-07-24 07:45:02'),(2,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJkMjJlZjg0OC1jYWE1LTQxZDEtYWQxZi02ZGY1MGFjMjJkNjMiLCJpYXQiOjE3NTMzNTAyMzMsImV4cCI6MTc1Mzk1NTAzMywidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.fWrPYrQaxpiajNdE9E7TLXnFOv8diHZXXaLLVKaTXfoucoSbq-MdWeu_xwZg1shcXkPzeaQcApSg3jfx-R_bOP86p6815C1fghhPGadqLjzYiptJQjgZljWyqvBr1mcVR0HY1LcV1s1vS16_fdZBDm4rsN6eb4DuWhxtF4HgUf-KgePDPxdUhdG58YsfciN5ozyh7i9YmkmaZFX_wWI92UGSv8SvJypiLtSY75AJlql86tnOe5ib6jZcAEZLRlEB2W1xTr2SbX5ONeYxBeyCm0wQ_cZUorV6tljfHE83COZ0cY3j9V9ssN3G62VW2BBEHPMIhvtwmZdOPXwWujzDYA','2025-07-31 09:43:54',0,NULL,NULL,12,'2025-07-24 09:43:54','2025-07-24 09:43:54'),(3,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJlZDkzMjc4MS1iMWJjLTQ1ODYtYjNmYy01YWQ0MDIyN2MxOTMiLCJpYXQiOjE3NTMzNTEyNDUsImV4cCI6MTc1Mzk1NjA0NSwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.HPMJ1-ClX9wshwYY0l8EhQ0rxIxVMSlpQdM2We6AEqWyA4nkq-TWZj_deB8FCBn8-Bv6-5DtkVWLhLlopp0MTO5VdDTlsxiv2XDXsHPq3OuAnOhMZxBilSYeTa3Gr9zUg38u9a6oJB1YuUIszAajAJ47c9ZdqNYY_dkp68gS6RV4uS90NrxPxFTJnrYLrbC8_-7NGGmmTHr6C7Es9VHTbF4X3Tm6joKZSRRrzFtrcnyB8t_9bet3_qeTmHqHwytuR_iB99RPrpsAueSgcjCH7GPmseO03NU3mTqdMbPE3OSmOUfDvRr6dY63hFKCPIeZQXhfKtfAiNoWlfhCF4xtoA','2025-07-31 10:00:45',0,NULL,NULL,12,'2025-07-24 10:00:45','2025-07-24 10:00:45'),(4,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI5NGE2NWZmMC0xOTgxLTQ1NWEtOWVkMi04OTZhZTE5Y2FlYzYiLCJpYXQiOjE3NTM0MjIzODYsImV4cCI6MTc1NDAyNzE4NiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.O5iOwZP9qkb-55tkwh1trY4xqlLDCE-zJFL1l5wZSe7sqNzzYrWRgBJzG4LrZc6YH2ga8vZwe8sRP9dfv3wHcA7TjJU60TCUsUnnDpOiJg-i-p70Sb7P4e170eu66Tr9fhNvpEFYDUtkd2KEVR2ESQDZ-zbbAdi8uDg0wD1aMdNn0ZyPZpbyxDV8Ep4c4KdudS0lxwrVj8nW3J1NZo1x7uqUCPBZ_N0Y-LOvYqDwAiai2Yvi7geCV-_E8uoVfHaq0jY8YVxie-pi_qT1SmMNlITgAkRUX4EuKJ8vPmB75wcCsZygNabl1MAUqa0kUtJm-4koTIBjnrpapHbL8RoutQ','2025-08-01 05:46:26',0,NULL,NULL,12,'2025-07-25 05:46:26','2025-07-25 05:46:26'),(5,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJhZG1pbkBlY29tbWVyY2UuY29tIiwianRpIjoiMDcwNzM0MTMtOTgzNC00YTBkLTljZGYtODMzYmFhOGQwNjczIiwiaWF0IjoxNzUzNDIzMDM0LCJleHAiOjE3NTQwMjc4MzQsInRva2VuX3R5cGUiOiJyZWZyZXNoIn0.J9RtMasQuebS8FngNFIrgvtMAOvRyt83NUGBeKY2LH2eJ67hxXmsy3nXvudFKEzLWD_qMaQ1xDFqDEO474s3fJvY6ZR0HUmIpTsTuU96kR6HEUa38iNrYUODjQq4DnE-Bemsgj-1Hxt5CE8giNU6k4ez_0u_quJuev9t1LCEEEfTWehcZK_OsCd-X5mar6bbD5CsEsjJts5AouXIrlQljM2mu0eweg-bPJPRVgeu8CQvdANuwpkPlwfBmPSNN5oZo1xumGrOMxYkBc08yrrcKh3IxYmV_aZtPEGM3EG-fjy78ShUOLqXX0JkeFKMrE9AfYJDnmprzujZB-bKN-g2xw','2025-08-01 05:57:15',0,NULL,NULL,1,'2025-07-25 05:57:15','2025-07-25 05:57:15'),(6,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJhZG1pbkBlY29tbWVyY2UuY29tIiwianRpIjoiOWU3MDUzNjQtMGE4Yy00MDE3LTgyODctZTRiMGM3Y2M0YjMzIiwiaWF0IjoxNzUzNDI0MDk4LCJleHAiOjE3NTQwMjg4OTgsInRva2VuX3R5cGUiOiJyZWZyZXNoIn0.RHkaGwg6nMRZHDWE4vu_95QdJJyvEi5D1ie65PB_B59RHdAiVhDeBvUFJ0bXr-4OmOUKTUgwxlsNMnz4jKqxkdHYzlO_3Hwr8ShqtO4T3qvYasH9KHT_XS_DTuKOEpP3_U4PgCG69mJOvtWu2wYk_TcewrTZjYP_A33JUriUGGIBxZGIHqAQzUwHAQBBsETNYFycef6ZCENfjPauu9U2rfQwGZpNboxZhTQf9WgdkRtNxOXtrBJHXGtmO4k182ZRvY_NuxJewuYWC41YU8xwmGr_Di6Q26TwqngHg5in2h7aBv51xXeQQVztkRteNR4PGQu-WGyjxyGXby3DMPAL1g','2025-08-01 06:14:59',0,NULL,NULL,1,'2025-07-25 06:14:59','2025-07-25 06:14:59'),(7,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJiNTljZmJkMC1jMmM2LTRjNDQtODczMS1lMDQ3NjNmYTQxMTciLCJpYXQiOjE3NTM2NzYwMDcsImV4cCI6MTc1NDI4MDgwNywidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.i3rw8kQQmu5ejmSIesdbDaIOkdqVDB6q_p8qoYryfDlMuhvrhGA1vLJe5gEA3fU35rhneN1Y0DxRX7ckglwOjxzjLxWbyfAbaCtbhDGeVdfTygq2YnFEMi9acksS7fL_B-ZfMgMNf2Ap0Ml-HkPrY2rB54gl81rvzTDPLbceWslKk95EWyrA_EF6pNSDKTlnSn4t1xGkPAh5obMybYCutmRIuL_vjlmBJskoojZo-YFhPt7ozjXOBlrcc6cX2yMt3tEceyFfkFaIDMCDCZPN0pUltj20tntacoDvlc2omvtVW9GjC28v46OFQHrK60yQil7NnQ80KRgfLbni8UbZew','2025-08-04 04:13:28',0,NULL,NULL,12,'2025-07-28 04:13:28','2025-07-28 04:13:28'),(8,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIwZWFiN2UyYy0wNTZkLTQyMjItOTZiOS0wMzc5ZjBjZmRjZTAiLCJpYXQiOjE3NTM2NzYxMzQsImV4cCI6MTc1NDI4MDkzNCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.FvbSeiL_DpKMZF5-fV7jRv_R-MBX0TCiMEFDAmoybL4FfWY_mTfTvP_YhQMKN2hAFJLUWRhBwg_j326l9lvBHc4bzGbz4ioEsR-xWo-WVXlempgqvDMvRddRMjk-L2VCp3aV9C515ppDShwXXyhRXkzCiV_iVXIjvArfdY7CZ9XutKvhcieaQWAsZNjUN_cMyZFddAY2d-YJNVuNlrwwDGTZkTiqfL0ze9ZJlpgQY1K20NtnpJyqA_ysuvvrd1a6XtrumQLTTbQOWyvlutXPYtsNdjRb3xDeKZSdOwn05yYnvH7dBh9HFpdXP9-OK-mKPI5g65R5U-f4MjVahbI7gQ','2025-08-04 04:15:35',0,NULL,NULL,12,'2025-07-28 04:15:35','2025-07-28 04:15:35'),(9,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJkMDUxMzQzNi1iNDY3LTQyZGEtYmMzNS03ZDU3MWU3ZTIzMzEiLCJpYXQiOjE3NTM2NzY2MzYsImV4cCI6MTc1NDI4MTQzNiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.JHIfV8Ukqkug7zGeE7G_m2WvX9dQNQPmTp2uJpAd5g2c4ny-HiWv1dRzNLWG-Jen4pXz_8DJ7kr15LoQn77uTlgKOI47tLxz2smtzPB9Cl6_fCO_zfeIyIWQD1Witw2qeMKQ2o7fURKphFkm8Awouxdildb3FRnnDxcOWn9NqTXRXzGyxFp9JRxQLdHb0xVPCPOmg5XMbnsz6x0pWY6Ihbrl-JfiRz77u7-fkL7LHfDULRK6HWOjXSANtjn2yzLghohu2hbJzSd7agyWqma68DeSI7rzLE-tJi5EuYf8ySkVno_c_5CaX3G-Upw2z219E_5sUla_3vDDLaoYR_3vnQ','2025-08-04 04:23:56',0,NULL,NULL,12,'2025-07-28 04:23:57','2025-07-28 04:23:57'),(10,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJkYzZlM2IwNi1jYjkzLTQ1MjAtYjJhYi0zOTFlZTM3OGM5MWEiLCJpYXQiOjE3NTM2NzY5NTksImV4cCI6MTc1NDI4MTc1OSwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.cD6nyw9wktJg2g38hnHHWCjPwlIFwGHaK417vAOdda2SVqcig70pl16U_4edE3fUkJdcQGTTOF7DAtw7MNkdsQHWAI0Ldg0KTCWF7ohZIXK-runTYsWjzAyIl6f_JC4aqXa-pGGwmozytRNeWXmqtNPSmjfrIsSGzIXXs6qLybLFGmPng9g2uCQhStyH1jIsfzea6XBt0nRKC06Cj7pi_piGdbjaYfi3iat7fgMhjA0nZWJ608BliuXOaSs9GELFwJom9YSapgmoFIntvGFTw_dFEwlYly7eoxsRMW1bNGKu8C0rZuuWfFB9BdYxe6fI6cPz_9TSZ35PzpRpC2havw','2025-08-04 04:29:19',0,NULL,NULL,12,'2025-07-28 04:29:19','2025-07-28 04:29:19'),(11,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJjZTFhYjk0MC0zMzEyLTQ1MDEtODYzNi0wZGY5ZDg4YTA5MTIiLCJpYXQiOjE3NTM2OTUyMTcsImV4cCI6MTc1NDMwMDAxNywidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.XfSoXeaAJ7T4vE4jw8N43At6rTztjzi9CKrI-c2z7lk1qDSYuXw97M9423mpryxmxpdutsYq_rVuLB3JOJPPf3Mz_ZGk5_RsZXGP3431FypQnc74xxpiz7FIAFA8eDUTcPhnqaPEmnOMeRTI1lIeCE17ykOXdqZN2NRr6AP5gszDHh8O8FkPoW7yY4HTXI-_MsGgko4G5UI7CvzGsU4LWAUm6I6IgxMSyfFASybbRzQ0_sQeQQIxIE21m3xrgLnUrTpWzrIoo2Sk5g6Kvvg-Pze2MPgmmxz2Rxyvb5Ij_YVkEv0TJSEHf5KLgrhbZpWULNs0IjlMfItpJ-jUxEAydA','2025-08-04 09:33:38',0,NULL,NULL,12,'2025-07-28 09:33:38','2025-07-28 09:33:38'),(12,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJjYzQ4YjM3Yy0wM2JjLTRkYmQtOWNkMi1hNzhlZDUyNjk0Y2IiLCJpYXQiOjE3NTM2OTUzODIsImV4cCI6MTc1NDMwMDE4MiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.Y4s8xE3nVxALiYflR2B_MMatkwk5YOhJlO09EcFYC3fEraZbodzFfR2aiKGWLXzcN4T1rzoUIkQaFEhL0lHKcM1ceYJwlsTM8yeOuyKlfji9dIdKm6TeMT2R1foQyLuK4bTTAPoIbRvXdDS-q2nXvrltHTAYt9XajIbysFCUHoLnDCxaiQ87ACvH_DpxnJvpRBR5ZrerIeBYL0lDtVSqIXbbmsZvlQHI6VgN81XTSpCKIrguCIn1O4dIIGdPT_1hqmzdWxlkw6t08ZxiOGLKnS07asm7BS5CCn8NlpW2rJ5IjYIoRRAOR8EoDVMKsBbuf5s6OtP32Sat7oOoEfrCnw','2025-08-04 09:36:22',0,NULL,NULL,12,'2025-07-28 09:36:22','2025-07-28 09:36:22'),(13,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI4ZDBlY2NiMy03NWYyLTRlOGQtODRlOC1jN2U4NTkzZDU1OGUiLCJpYXQiOjE3NTM2OTYxMzQsImV4cCI6MTc1NDMwMDkzNCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.GBdJWeAS7vXE1MEtJvwQ77TS-DyESiLfaP7ETjcbBiDeSmBT1UCYsSplSCDsj2mL5oo4JU8dsb9n7bIiGNTP5BgWKfe_CobyaKwaTs6lkFrMFOdN0_OSXMik3QGAe3w0B2p-ayv9gY2C3O08zbC03jcqSDi6lZUQs1S8S9Fra--8OEu5cPom12ocztzBssHMBiYJxNzlTTv4MJ4mohzB8yZJbKZEEJ6WevBWx4ehzFRFpVkEUDLMTOhZqetolwojHSZnVSfc6vB3LGb1xfuaQed9svYUiL-p0gKSDyiiXMZR_UNVCzUqiQKZbaqqseloyIiGms9Pbs55my3SypGT-A','2025-08-04 09:48:54',0,NULL,NULL,12,'2025-07-28 09:48:54','2025-07-28 09:48:54'),(14,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIwZmEwMDg2YS04NzhiLTQ0ZWItODQ5My1kYWE1MTZiMzdjN2EiLCJpYXQiOjE3NTM2OTY2NzgsImV4cCI6MTc1NDMwMTQ3OCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.dy_oljYz8dfQoGTxaSD-hODRVvuH3AZJgKZ1hja-xNwkRoeN9xx1-8i9Xgp4ValyxVDMJ2coYZA2jlDuRyHLXWC0MlF96YBUtfVo70m9CLB_dcDBbPbxyKClhl0OPYpw5dHvh2tMZobmD1bx45ZHiUxmPkx05_lighTadRcrkRYateqw5ThpoAgS5Axl0rtHuK0UuBLq21O5sxa3eBBuhdCL3i9sr6NsGmy7bQ-LWn2B77qg4CDm-2-1TzLRMmnD5nt5txpfDMbw4ctceVku5ttCCgFzDgTSA-r9ZP3VjVu_tdtcDcRSKW4KjfRKD7ofqxlIfnMx59GwOxrzcw02gw','2025-08-04 09:57:58',0,NULL,NULL,12,'2025-07-28 09:57:58','2025-07-28 09:57:58'),(15,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJmOWNhMjQ0Yy00Y2RiLTQ4MzAtYTExZi01ZWJkMTViZDE0MTciLCJpYXQiOjE3NTM2OTY2OTcsImV4cCI6MTc1NDMwMTQ5NywidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.MAShxA3eIF02lpsRxmVx9nCJGdGi6pWs2thYkHtCNMXQ5E_lH12zTffE6LFNUUBxXo40487Zt6Knfg9A1xwZbToEBJyeGUIbi1yhkOFdVXxZscoCvJhxoHVcaAFTX0jxFjDJQQDTKi0Tm5K0Z25bRZOaV-8JiaihYsE6_fP8csYm0GAqfYuF-AbUV0cbrXMJERjrlFs_Wmo9t1ILh8aQTyvBTKK04oaDn1R1Pe2SumDnn3WUgRxn9D7JEg8nU-4XrouRiCx0c8GpTuUgTtD6T8BIxBTJKm0GLmUwzQzDFkQTzuTiWmbWlaXUi15UZRggjUpeaq99ELXPYgZrLl2Sfg','2025-08-04 09:58:18',0,NULL,NULL,12,'2025-07-28 09:58:18','2025-07-28 09:58:18'),(16,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJhN2MwNWEyZi1kNjkyLTQ3YWQtOGMyZC1hMWZhOTIxMWIzOWUiLCJpYXQiOjE3NTM2OTY3ODQsImV4cCI6MTc1NDMwMTU4NCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.HwWxzEdJQvMVIsgNsDNQaJtb-owUaaNcqUxN2vbsXBWvdPAnABjwwQyRivbCxblmSq7SWK_CiLWpKhoQmC8VcWd6qQEJZLNaz1vS-_gM8LHn4wTbe_CjyBsbfKzZsK36T-aHzY-KyP9Lj02kYYb45peSKgR7IL8xhcood0iVVNxngoxFYvCcByX1LhVWh67_OK2lnnviE2DP0D7bzpD9n1TBcVXBv_sXUCGPtqIqCJfrPO9_bD2huqpKA6XrPQO1gT2oDRDE4QLA-SrDhcAc-oQmZUwUdD5zycLKTsC4Y0_69t0MpurOIBMxybuWCi04PUO74zF5he-7PTqn7p11Fw','2025-08-04 09:59:44',0,NULL,NULL,12,'2025-07-28 09:59:44','2025-07-28 09:59:44'),(17,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI2NTU0NDQxOC1mZDhkLTRmMDgtOWEzZC1jNmEyZTFhNzE0YzQiLCJpYXQiOjE3NTM2OTY4NTAsImV4cCI6MTc1NDMwMTY1MCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.h68JKZXqV-YNcT931q86s_Vw7_eYRZTQ5hGbFGK1IjDM8tNr8_sq1GVdTDUfIHx_hrNFZz4Ssik_Jlfw2YeDIrNvE7tKlT77VBzKA__jtjrnu1y8481HyCwdwdfkysTEtf36sGoTq50BM57FuykhngWwzpQamlwjIETpEH-x732tttDUcOWgCfj9kqYLn-BnCzqQ0305Yj8i78pszRgAkHNLu8xGV0UViNI82vwMBn692W67iLNvOuQKOZrhezWuhieDrRIbCrOhn5OZlsNqQAVWskXrVVNtitZECqpNEI3aYAZMooJjT2zgf2DcsrGZwOcjNsgt9E8SRvLuQu1eXw','2025-08-04 10:00:50',0,NULL,NULL,12,'2025-07-28 10:00:50','2025-07-28 10:00:50'),(18,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI2ODlmYWE1OS03ZWI5LTRmOWYtOThjNS1jNzI0NjRiYTBjZjQiLCJpYXQiOjE3NTM2OTY4NjQsImV4cCI6MTc1NDMwMTY2NCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.Ka9yxtd-h9I58jOHGvDYtDIbTyfS9mXPg-7yKdkd3IxAZGyvVi1BSMWkVSV5uq3MdGiVsdX8BlTNFb095BsPquQ0Nv7O58LAQxQWQklrRZULN9FSEhAU853wsoEszxj9nsY3w5SngG8V0T71Da1IZBH-JIgdep80wcYEtRoeNnYE598Eol-Mvj-RYseHakYTIpbuH8Y9-xHIcPFNMWhVjTufmIr28C5F0GjktBvaMd0aue5OHAhL6B4j5J0AyVpUS6_Q095XbRzZQHt1JSK7sfK1kpOjWEwNncEoEcI44Hvc3swlb4b4JVmvM3-ZFaCZH1S-RtON3g14npcf2JlnsA','2025-08-04 10:01:04',0,NULL,NULL,12,'2025-07-28 10:01:04','2025-07-28 10:01:04'),(19,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIxZjhjOTJiMy1jYzlkLTRlOGUtOTBjZi03OTA5ZDcyMjU2N2YiLCJpYXQiOjE3NTM2OTY5MTcsImV4cCI6MTc1NDMwMTcxNywidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.hqcmtW2qaEB1QvZCLmma3nTtY-ir3R7KlafGL_uxnU3u8WGmrdeEP9_WgOf_oXnx15C8wKx8dKQcQEQtsl9-ZOWEcyYPIzaB66A_kY7-FbVNMV-yzF6kLMd3BfzEtJgo2uZ2re5y5Zhk_NLT_YSfmctnlrvxh6-OaBwDnUc1raFmGXn0VZRzY1MEg9eY1WDkK6h3IJS54C5C1MBrlTCk834KAjIG8AjyurNGRgWcPENuVi3k_7cmx-SmM56_GPNXvDGzezVAxSrggrXVdsw5KU447HOyGR1h6yF7e0bGOvy1nmbg5PGCxniaL87lP-jf0OZ2psc1FeDCYPqkoSL_zw','2025-08-04 10:01:58',0,NULL,NULL,12,'2025-07-28 10:01:58','2025-07-28 10:01:58'),(20,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJjOTJjNmQ2MS0yODkyLTQ2YzgtYmNjNy0yNzI0ZDUyZGI4YzMiLCJpYXQiOjE3NTM2OTY5MjQsImV4cCI6MTc1NDMwMTcyNCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.EgiTeYvimajRBGzZME3rmgk-gRM2lFuXOfBPBm4GdHVg4TDamOeVpmr59-CieTnvGo6h2XyGM24aIXmMnbBfkbBNDeWG7gxEpxjsYtcXjUs5D49fTrlAFBRcU3V-vNB-8maoQXzjBGaPaxeFZKEnY955wmH2wbSflaC5vhvho1hWTDc_MbugG5pvGYqhjkjMzDpVH8ANkn4iqiT4g3ephBMA8ugEjndZpc3foKVhFopf-FX5iTAbBjYwivdA9aL0fCrH_BBgew1T_3AAxYZOqwAkJZmE46l-hlgIg-K3RbvvHlNOkmh4XsDc6Rc6kTzyRgW_HO2sAQgwhntiML1-lA','2025-08-04 10:02:05',0,NULL,NULL,12,'2025-07-28 10:02:05','2025-07-28 10:02:05'),(21,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI1ODVmNzljNi0zNGJiLTQ2ZTUtYTUzOC04Y2Q5ZmYzOWFjNTUiLCJpYXQiOjE3NTM2OTY5MzksImV4cCI6MTc1NDMwMTczOSwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.A34u5mc41p2DCNwtWHkwEus6_Lgb3R3J13mQiXlV0M2j7XIUiSOGcXNOlARmFFa17ObJh8424SOjIgXj3adA-cH9sq4S_7cQ3rGyChK_nEFUXfUnTGIdQNJ6mEc0Y5slt460s9a1ugSCafMtCer3DGx63gLzI7IZPeb54QBmSh5TNcNwjiaV4qg2MoQ3QGkEfD4DBDOMztVugWoxFw3Vy9PWFsU02KEo7nyLlEflOhpMgyEy_dmYHfOTy9xiJf2m5q15rkW5rcuABbJtprvGy0i0Ih8n8WqtBaIX2wiyBnScVBV5SyR5f3n1B5RtKXiSVPjaSDTXAeW_u4UPyqcn6A','2025-08-04 10:02:20',0,NULL,NULL,12,'2025-07-28 10:02:20','2025-07-28 10:02:20'),(22,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJkMmFhMjlkNS0zMzYyLTQ5ODItOTdlNC1iNzcwYjhjYzRkNzMiLCJpYXQiOjE3NTM2OTY5NjcsImV4cCI6MTc1NDMwMTc2NywidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.af4zagypNd0VW7fm3JNJFjjed-GKhJLXoPnrjm6RYEyePw0dg6GN_4TXdKPXXcNeW0rj7FovU4qGUqgD53y23ryzSz2C9odyuhF8N9oE8EX3RyXqHoWk8YghWVEbH17DreoijOlH8kxa6AUPkPiYNlXsdUNJ5ZbNUSvuqF8b2EvmzK92C9DuNMdiymz4YbuoxzAIJHsZA7CKeZZEAr2S4wcIAEspfp6PqgJdCtTJ9wcf0ayREqFPrhbcoB6gzxMRfWSOzrzKZyu_GZrd7tP3pRNZ1ksOD0LTc8HhwxhjXGccRm8TsrAEhULkd5rfrRa1cKk9Q3oODtEddet8NsmJxA','2025-08-04 10:02:48',0,NULL,NULL,12,'2025-07-28 10:02:48','2025-07-28 10:02:48'),(23,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI2YTAwYjk0NC02NTdiLTQ5YWItOTQyYi1lOTFjMTQ3MjhiYWUiLCJpYXQiOjE3NTM2OTY5NjksImV4cCI6MTc1NDMwMTc2OSwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.GKN18mRZaEwvYqgV1FFohgykhWjX2ALZhQHeSTAMME-idKynz3P2ylSXyx3m_--O1ndtoxv5oLwp2q5YQgiOoGG0l9Z9hfblFTMwY5j5yqm5uComB-6rCZtapao3J6fck40Nu_mLSIswdrkQgxHoPeLCAWR94JhnLx0R8_p7UDYERkSmgRn6NNe7gNK72Uvdz6GbgArpc5Ipotkd1hLu9na7-Xd7t58vMIxL1-xRQg-u8tMyickyCa9vWggOvcQFdhIpf9dimGYEDbaGqoiqTT9xVrZdcwMQjtl9X0w3CkIqLO5Ol1-fivlxb8NitIfA_0c5s6j_w2nDeolsbgvavA','2025-08-04 10:02:49',0,NULL,NULL,12,'2025-07-28 10:02:49','2025-07-28 10:02:49'),(24,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJhMjE1NDhjYS0xZGUyLTQxY2MtOTU5OC1iYWQ1ZmUwZmFmZjIiLCJpYXQiOjE3NTM2OTY5NzAsImV4cCI6MTc1NDMwMTc3MCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.iQfbgca0XQ-FrrSW-JsBN3QeO4EPH3iomSUxvdf3r78ru-VGFkdH_VXR6QY8sA5g8xANfJvUjssDadHK8E7mH-Ph4QpJWp1SGjz-vC16sl-y3QwxHy9A1i8iI-FSC1ohtznPC9FkfRlZg_p-lCNxx_PVIywZpkaeSgxA0eRt-kWOZhpuUU_XynDVLCFrcEGf-5wVy3j8yWFbkYprvnGyohqjnGh68IVSIQU1pLOvR5vfayZShjLhZgemw0p7eqpmwGsbgIUdMoqb1a1xW0mIgE9VtbahxFjRLge2KmXJn4DE8-ABy_0w3S6oQ_4g-Hf8mBeO8cEL-oF7BaZwb4GSdQ','2025-08-04 10:02:50',0,NULL,NULL,12,'2025-07-28 10:02:50','2025-07-28 10:02:50'),(25,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI5MjA0NWY0Yi02NTQ2LTRjNWYtOGFjMS1lYTNlOTRhMDgyYjUiLCJpYXQiOjE3NTM2OTY5NzEsImV4cCI6MTc1NDMwMTc3MSwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.asYySmwfz97E0e0XQUR6UVim4m2veBMNmKwxWZycTX-RVuee1wYZUJCS3514luZ8zAlGlTxd6Oe_m4NGlaugXALDmJUXrDLmFGGJz8N0gOGMlgSwO0_QQvVMa43p6TmQkQoqP9owktpVz7bRqkdaZ5I1mwLk16OXqOiawYNbXtmMBhB9meO_gCw3zz6ao2ZTt2vPMjXG8oTk0olkMyYiJnqa-S3HexBrPvs9jGnV9yuonVNSgQhuVC8GBdPAiQzpavwk0UtdR1XcmpxQF5d7HtKNgd8jNS_B6DgcNEI8-kcusUl5__niMd2VJ0b5tsD74dzAhWBmtXEmyia-MuebaA','2025-08-04 10:02:51',0,NULL,NULL,12,'2025-07-28 10:02:51','2025-07-28 10:02:51'),(26,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI3YTUyMzMwNy0xNGRmLTRhMjEtYTk1Mi01NTI0ODc5ODUxZmQiLCJpYXQiOjE3NTM2OTY5NzIsImV4cCI6MTc1NDMwMTc3MiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.MKXDIwiN4hD8QXCOTx4CmE4oRRq90WP959qfLwNQYERdtM4x5wLfL8hW6d-27FcpDqD6fv0hLrVPSluqWTo3TdCYhyPANQDIy4R79lqNbTV408jla9O_B4g6Ll6piDFSP6X_IgnfofZBCFiDV7WNmDTSA_axzDK0iboDNan-EtzgXfikdz-3Zpn-zHH2NXabCWJ7IPANA8m3OsTgfJpwQUDhWaM7v4V_yZdipJODkXmKgghzyZ_H16ucFWxlmOd_42RrH_L4rFFGk7aPmcQPPFhYpUsznlrLpbZOw0_C5iX6JTJ4_QsM25tGoTwWjDJixJxDt6459TK3yUr0raAs7Q','2025-08-04 10:02:52',0,NULL,NULL,12,'2025-07-28 10:02:52','2025-07-28 10:02:52'),(27,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJlOGI5MTllNi1kOGIzLTQ1MzYtODBhMC03OTlmMWI3M2I3YjciLCJpYXQiOjE3NTM2OTY5NzMsImV4cCI6MTc1NDMwMTc3MywidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.HEmimTWvKcQrli2tfv6VrM-lEEbYNtc9WuaLkRynHD-R-I1d8Pvj_2xxGPMerCWdCXFyElBcYemOwpn6WJqKNg4nfZJPuNcle8W3CRiyVeptirQCqjRr0MHq8Pkv1xvKtzmJT_tUUMr9iJZTRg6CqCzX-J_YS9PHBTecT2hMra7XSo0UBl4boeS9543cxDu5UjiuVqJxtmDBH7NznDPQ5HdDCi9pNAsZ2CDZYDtgePFGzacdLCNOT8gcHJIPJRCja9kcqn7_9mlLZB8iF4iBNkCe8REvys841hdPT3FBrkqpggs_DC1P78oBZgattbIlhtBW_o9zBc5uLtjNdWsZEA','2025-08-04 10:02:53',0,NULL,NULL,12,'2025-07-28 10:02:53','2025-07-28 10:02:53'),(28,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI4ZTVmNDk4Yy1kY2M4LTRmOGEtYmVmMC1mYjczNTc2M2I2MzgiLCJpYXQiOjE3NTM2OTY5NzQsImV4cCI6MTc1NDMwMTc3NCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.fTvffY8DmGsqAi6V-M1MeBesQP0rE0z-PiZYZ7iPAjjKFnTexxbp1bF5c8CDvv6B3J8ZdSZnVbXoOsRKLngLItX-44_Z73tcErUM_AiLnL_X_34evmt57-jJ93PrQ5Xf605J32AbL6F2zqq626n1FDT-iw4WZhDm-0HT-tNgBx_KJHi5jOHO_PpNPYxhnb0GltuIxo_DeueIQNugfBoi7cCZYcW2ZS7gzw9j-BaSAT6B0RDVhjDHsb6qm4HdLFxdDvea0uf7gvJRHh0yX9rYsBHQS9mGupe8A2RTUw1VciSnW3PGj_Mc9vzQhZPepxjxZoK3tSUl7ipDsFZGFL9iMg','2025-08-04 10:02:54',0,NULL,NULL,12,'2025-07-28 10:02:54','2025-07-28 10:02:54'),(29,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIzODk4OTY5NS03ZWNhLTQ4NmYtOGQxZC0zMDZjOTNmMTYyY2QiLCJpYXQiOjE3NTM2OTY5ODAsImV4cCI6MTc1NDMwMTc4MCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.Vk20ERz_3Irs1Rp2Am0GtmPbWvLxco0fj-1h6Yj4Pekx0ECAW45e2KNhBV-EKRayxvcO58cP96jNdxhk6Ic5k-e6QcWEwzKsmkA7HtQgAZ1ZWY_n6ko4J9a4rkPnDWHtk6pF984fY1WjYfUOR5Bs8kw6Kht6pl72VQSoJRDfW6ZxgxKRBMn3qDc5J46FWa4uZuK1QgjUzouJW7v1GpsBYGR0gO-FSPZNnk1g4AG9COTgYBTsSNlhF5MhIe0vEawJn4fWwHLZw-BG8NgTnqmNfs5fYWqMtL365gepDYjI3VfVurGOszgLFcJJaUAhKkgn6WBMtqAmjTs4mAoVhTYpjw','2025-08-04 10:03:01',0,NULL,NULL,12,'2025-07-28 10:03:01','2025-07-28 10:03:01'),(30,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI2NWY3OWZlZS0yYjJjLTQxYjEtOWYyZi0wOGJkNGFjMmM5YzQiLCJpYXQiOjE3NTM2OTcwNDIsImV4cCI6MTc1NDMwMTg0MiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.YoZZCD8EcK5IcWoK-N8Fp0OV5Gvkyx12v-0r3984tenm2JfNCSZzxHxGq-ERdO2ZTMb2vdRUoSjLUq9OBy1Qpp3nElfdZh9hdkhEV7AUYEZZQJ52i46anjT5J2dVZCRd5fXWoeR_rtSTwNatXqQ602ngz6eHkn8zPbF4wDW00EPEaHn-_GET4wqajmdZjD5IDfvlr_kAobJG0isLBSLxsP8aRthnupln9LFI6Ib2oFQPtOXoAmsrGX3TCuqUmrZNZjPN-q1u1ZNVbn2U6aJF6xkfWkymdxI2-5Oik5vdAEAIeWxJZ-bHGMHKKm6iqxpS09H1CN3K2NOU9UpqtBrxyw','2025-08-04 10:04:02',0,NULL,NULL,12,'2025-07-28 10:04:02','2025-07-28 10:04:02'),(31,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIwMDY3MDYzNi0xNjI3LTQwYjktYTFlNC03ZjQzNGFkYTdkZWYiLCJpYXQiOjE3NTM2OTcwOTYsImV4cCI6MTc1NDMwMTg5NiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.ZDy6XyWVYDQbV3ffwVcYVdbZWtY9zmKTqVr0SImOL5U-ORRdDBbtr6-yUDd-vx_hJMPOqwBkeqoh1ntu0Uxl_4OLhQHXOTjbYsmjTAL9OY5vw4jpvH36HITHIjwK0d5nVEbG85rSUFJmKgWcsn2mScWyWFUXb3GSCZ-V3M9Hr4KswZoGiPjekpxYN_aoLNCn3rb7wdONMfZibUfX9kSPC075Q3KitNLy3RYN2upVqCR_-S7WhBMj3n4IxBHe7jM96xclknmFRLnbB4cUlqr9zEK2fEpClEOogB27j1AcfmFqhWOBIHImQJEyUfWBVb6IHbmJm3WR9Oi5_7Y52TVtew','2025-08-04 10:04:56',0,NULL,NULL,12,'2025-07-28 10:04:56','2025-07-28 10:04:56'),(32,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIyZGZjZDUxOC1lNTg3LTRjNjMtYWU5Yi1kZmVjMTI3ZGFiOGIiLCJpYXQiOjE3NTM2OTczNjYsImV4cCI6MTc1NDMwMjE2NiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.Pr88dU5OGx13ZTs8u_pebe9Ok9N4BQ7IX-3wS_ScM95n1Ka1o6YxxMty7_8m5kp6LZhjSYKCR6uUmXJFLEgRUY4S4C85-cN7xpV4y1lTu8akAE5oZVI-9FoK8tuB-ep55bjauXBaLWaqetEcRalCrmdf32EhnTV7F6gwpAa348d5ZLjQ-lBjpdlDmAHdSYDMIN1QCExB0JFZ3UmNJbVlXPdRJc944y0LBSyGXwOo98genowxkXCTmxkR3gErMbyvM26ILs-QkD7591l5n7qYDuUmHQOCcRIaAHcxaYSpKS35iKozKeX2YL6h2epCRKw_2lqXdmu1rxxM8uwrEfHDZA','2025-08-04 10:09:26',0,NULL,NULL,12,'2025-07-28 10:09:26','2025-07-28 10:09:26'),(33,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJhZG1pbkBlY29tbWVyY2UuY29tIiwianRpIjoiYjE1NTAxNWQtOTU4Mi00ZjRjLWJjY2ItNWUyYmFkYjc2OWNmIiwiaWF0IjoxNzUzNjk4NjE5LCJleHAiOjE3NTQzMDM0MTksInRva2VuX3R5cGUiOiJyZWZyZXNoIn0.HeVvFytaUUAnR4vYkGnsZoFqgscLBzWv7zs-C5XTn3xdtEvUzFgd0dUCPQ3uOGejM47og5hfUf_p9w1ONW_ov3sn0F4pilASI9FWLFIn_ijx6v6jOWs0g_vN3opSti0CRUXFApGI-68WoE8c4SKXQGpQrwolHjT3x2NNJ28UubNvwVAouhVabg2qd5hlDNLSar_NPQL7UlcPISnK1Wkzbf5y4i1SWPLyZFwX28OK5bBoMsOS3o6IOOCRnbNOHQG5wNxfikByxSU8y-RHmidHCYWQrF3oE8kgc3ytUcRhtOoT86CkY4bhUDYto2n9vsDEKKW3rrU34IMlZUg_uG1l_w','2025-08-04 10:30:20',0,NULL,NULL,1,'2025-07-28 10:30:20','2025-07-28 10:30:20'),(34,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJhZG1pbkBlY29tbWVyY2UuY29tIiwianRpIjoiMDAxZGMxMjMtNzJlOC00NmU2LWJjM2ItNTFmZmZjOWNmNTc2IiwiaWF0IjoxNzUzNzA1Njg5LCJleHAiOjE3NTQzMTA0ODksInRva2VuX3R5cGUiOiJyZWZyZXNoIn0.bu5o6gPA4sxfIMryPHgFTWa1p-_pi4Q3XjOsb7QK7tjvw01uMEi1t2XlQ8GKKw2W_7mLBKJofObbcXc-f5tN0wKzmCzaDaMDFm0ycCOO3ty1afUCmQyL5LEXa-grF8SpksAFBmAFQLl93pV8Gnw0WQoxvR2vUvaBOLKenk44UfVrto_YUM8tqKJiomMTsaZby9XVJ9cc_NUSFpSPQbRGIj3-JCbAZnyPEsGGy6E6kyk95vm-xGidSBek17wLEhxOipUltDNHoFc6y4MuMGVk21X9DE8jjlhKbXJ7B3nymKfkVNUT046lykw5JTxhsX9YFPA2E54VJ1q7zlMFDFhoPg','2025-08-04 12:28:09',0,NULL,NULL,1,'2025-07-28 12:28:09','2025-07-28 12:28:09'),(35,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJhZG1pbkBlY29tbWVyY2UuY29tIiwianRpIjoiNTk1NWFlMDQtYTRjZi00NTVjLWI3M2EtODQ5NGI2MDcyNTJlIiwiaWF0IjoxNzUzNzA3NDI5LCJleHAiOjE3NTQzMTIyMjksInRva2VuX3R5cGUiOiJyZWZyZXNoIn0.F_uFu-Ihg3DzOoff1GRFwelxeg6egHH_gV371s2hHmgQdYTShJXmIlly7Ffi1uFW8x0II0oMKOFJ3aTdGYQaAerPxY-DVolW5XQldf2HJfqvrV5G637Znxvm8ZdrEhkivw119zDrEeieOqD-BnZdogFfPi7jsz3pgXKhemfRZK6eq3_8ME3f1z4hme78xoVAjNCqL22RzyFYYgEPwPLgHC5XDjJseEUSAdE31atbSzqzkZduaWvbN45UWezzWU9b1yl3scV98LfEdhe6yRy5RUUP5xn5bwkm5xJiKVHI9GGB0A1ThnbnZLWnw4ka8aXyrF-RovicX5JQIchC1IYqkg','2025-08-04 12:57:10',0,NULL,NULL,1,'2025-07-28 12:57:10','2025-07-28 12:57:10'),(36,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJkNDNmMmRhZS02OTE2LTQyMzMtOWQ1Ni0yMTI5NWFjYzFmMDMiLCJpYXQiOjE3NTM3MDc1NzAsImV4cCI6MTc1NDMxMjM3MCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.a-E5Teb9Q3mZ6UT2bZh9dZyTqAejuqDZvloIzEyDtOubhOQdV45A6j1fNSVho1fMqj6EUugCtlhIxDvJ0eRbJhgQ-PkUlCQuKbVnmYRb61unxXOj0Ok8p9UbhSknSBjExzuF5loSqZ5zwMNsh34jsrx2kYI8kPZjYVcDDPw5DJje7iOxLkV2CfqZysdaC9J-WUq-yxzQzg0RQp9NJm_6bOGP8rbfpEaj92GdRE4oW8wJ4f0UMt3XSuxAD-2cHY2y-sBzGr2Ji_uRxU8HneMHlgz-T_Uyp6ho_xefn556zqX3SLTs2zUbg5qfQfg5adehCe91Z9-5AJZRnNKczO664A','2025-08-04 12:59:30',0,NULL,NULL,12,'2025-07-28 12:59:30','2025-07-28 12:59:30'),(37,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIxZTQwZDFlNS1hNGExLTQ1ZWItOWZkYi1lZDQ0MjZjNWY2ZDEiLCJpYXQiOjE3NTM3MDc1NzQsImV4cCI6MTc1NDMxMjM3NCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.iVnF4UCGAdUbu8Bhv665hC9kN_JNZ_QtkW6nnfkMzcDyZJ_BWeHe7X5vOoZFhe4Q-qcw0aSOYRsyO4rytpFEm069ad9aftoRLJtOEoECC3b2NbSFxdEbcPk_XDTLVfMK5Zy5Kf6HtlfsRwkZCHTN8uWxyKHPQuRr6QWanqrkfO0OOMB8VYu2KJM-AENEUoXdD0lDlcilDdYfhzL76Bum5HYOSA9KXNwYuD66pwPoFDLyNUEClFWxgPwbcrSQABv7Vah1TlxhOqbSf-EJpaKO8PHj2Wn6GYVwgr7v5c55RKb8E_ra7-_cz7jlUCJw03bMySAJGtvLgXLk6_rHP2t3sQ','2025-08-04 12:59:35',0,NULL,NULL,12,'2025-07-28 12:59:35','2025-07-28 12:59:35'),(38,'eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJhMzg5YTA3Yi02YzhhLTQ3YTgtOTc3ZS03OTJkMDdkMDAxZGEiLCJpYXQiOjE3NTM3MDc2NzYsImV4cCI6MTc1NDMxMjQ3NiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.FcgQtqOnbhqeOJlj2tHOQztNFaDXTaKCXnXD1qnSbae7FQMOFNKmV7l18wxkzOA-c65xW_sF0lBrSxdn8QN757---Tb9BvfSTAqlpoMhLWIn45d97F8m62TelKQiLcjwZDfEUEfJ_AnyoxhHj-MfHfkSEj6J7snvJtHu9TYqpz8qWOp1d0JwrRJnQgfmy7E8SPWbRyi1GgKZ3Myg0iyeXLoJDkdEhzv8SzEon_hfb0eueTWvH2xeq2pYlHbK1xXTMR4kizW4ytmKUJ86vDoGpwHzlWsXCDanHZ4BmtNOsxOdp7cSUgE8SmLCklvcKhmUPsRSARPIIs0OvOvzXmb1Ug','2025-08-04 13:01:16',0,NULL,NULL,12,'2025-07-28 13:01:16','2025-07-28 13:01:16');
/*!40000 ALTER TABLE `refresh_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` enum('ROLE_USER','ROLE_ADMIN','ROLE_SELLER','ROLE_MODERATOR') NOT NULL,
  `user_id` bigint NOT NULL,
  `assigned_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `assigned_by` bigint DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_role` (`user_id`,`name`),
  KEY `assigned_by` (`assigned_by`),
  KEY `idx_roles_user_id` (`user_id`),
  KEY `idx_roles_name` (`name`),
  CONSTRAINT `roles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `roles_ibfk_2` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'ROLE_ADMIN',1,'2025-07-23 16:15:45',NULL,'2025-07-23 16:15:45','2025-07-23 16:15:45'),(2,'ROLE_USER',1,'2025-07-23 16:15:45',NULL,'2025-07-23 16:15:45','2025-07-23 16:15:45'),(3,'ROLE_USER',2,'2025-07-23 16:15:45',NULL,'2025-07-23 16:15:45','2025-07-23 16:15:45'),(4,'ROLE_SELLER',3,'2025-07-23 16:15:45',NULL,'2025-07-23 16:15:45','2025-07-23 16:15:45'),(5,'ROLE_USER',3,'2025-07-23 16:15:45',NULL,'2025-07-23 16:15:45','2025-07-23 16:15:45'),(6,'ROLE_USER',4,'2025-07-23 16:21:12',NULL,'2025-07-23 16:21:12','2025-07-23 16:21:12'),(7,'ROLE_USER',5,'2025-07-23 16:28:58',NULL,'2025-07-23 16:28:58','2025-07-23 16:28:58'),(8,'ROLE_USER',6,'2025-07-23 16:29:32',NULL,'2025-07-23 16:29:32','2025-07-23 16:29:32'),(9,'ROLE_USER',7,'2025-07-23 16:32:40',NULL,'2025-07-23 16:32:40','2025-07-23 16:32:40'),(10,'ROLE_USER',8,'2025-07-23 16:34:11',NULL,'2025-07-23 16:34:11','2025-07-23 16:34:11'),(11,'ROLE_USER',9,'2025-07-23 16:37:40',NULL,'2025-07-23 16:37:40','2025-07-23 16:37:40'),(12,'ROLE_USER',10,'2025-07-23 16:55:55',NULL,'2025-07-23 11:25:55','2025-07-23 11:25:55'),(13,'ROLE_USER',11,'2025-07-23 17:58:21',NULL,'2025-07-23 12:28:22','2025-07-23 12:28:22'),(14,'ROLE_USER',12,'2025-07-24 12:51:59',NULL,'2025-07-24 07:22:00','2025-07-24 07:22:00');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rsa_keys`
--

DROP TABLE IF EXISTS `rsa_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rsa_keys` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `key_id` varchar(100) NOT NULL,
  `public_key` text NOT NULL,
  `private_key` text NOT NULL,
  `algorithm` varchar(20) DEFAULT 'RSA',
  `key_size` int DEFAULT '2048',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `expires_at` datetime DEFAULT NULL,
  `created_by` varchar(100) DEFAULT 'system',
  PRIMARY KEY (`id`),
  UNIQUE KEY `key_id` (`key_id`),
  KEY `idx_rsa_keys_key_id` (`key_id`),
  KEY `idx_rsa_keys_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rsa_keys`
--

LOCK TABLES `rsa_keys` WRITE;
/*!40000 ALTER TABLE `rsa_keys` DISABLE KEYS */;
INSERT INTO `rsa_keys` VALUES (1,'default','-----BEGIN PUBLIC KEY-----\nMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA3I4Q8dJ5J3J5J3J5J3J5\n-----END PUBLIC KEY-----','-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDcjhDx0nkncnkn\n-----END PRIVATE KEY-----','RSA',2048,1,'2025-07-23 16:15:45','2025-07-23 16:15:45',NULL,'system'),(2,'authorization','-----BEGIN PUBLIC KEY-----\nMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAlm0Y9L0/HBywsNewqwfs\nsqscRidwZsr04o/CEjEP+AqtMoWw4Ej/xwVkcKmuxhvFvsIqtqJiYfzCK9++imb3\nopN3VMzWPJyhNCx5yIz3qX1V9nEqlb+yk4DG54cRo7LwmdkLmaOz9TkhSv54jwIu\n0y580Oy9YvuvdKIHoL9fxrOJQTUCpDu4ucFx4Tr8TeE2rwKSSt87VVI+H0oWm5wP\nUY0wExoKYSc2hJkJVvU13OgqKJiaRNHwR/f2RNajd3d2wbMLD/Rix8Xa5xCOG+fu\nrKDpxh9HejBzg8b6cI8GzM8fTSAe6O+9x49Tuba0MucRGHQSpdqE/uttHiEBeUz3\nfQIDAQAB\n-----END PUBLIC KEY-----','-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCWbRj0vT8cHLCw\n17CrB+yyqxxGJ3BmyvTij8ISMQ/4Cq0yhbDgSP/HBWRwqa7GG8W+wiq2omJh/MIr\n376KZveik3dUzNY8nKE0LHnIjPepfVX2cSqVv7KTgMbnhxGjsvCZ2QuZo7P1OSFK\n/niPAi7TLnzQ7L1i+690ogegv1/Gs4lBNQKkO7i5wXHhOvxN4TavApJK3ztVUj4f\nShabnA9RjTATGgphJzaEmQlW9TXc6CoomJpE0fBH9/ZE1qN3d3bBswsP9GLHxdrn\nEI4b5+6soOnGH0d6MHODxvpwjwbMzx9NIB7o773Hj1O5trQy5xEYdBKl2oT+620e\nIQF5TPd9AgMBAAECggEACtBY+kRzOarOVkg13nW5YbbErOkU6YQu9UKZvwO2lCxK\n+yt6kFpvGM2dxNj4mYFRm+m1dwpWwZiRajoG0UhJsRmiJdR76kDloyyMrLWFmwee\n8GfTmeRStXaNK1kdvtjpobBlZxbKTxdbpK/agYgJ+bXefzPQVuylAQt3j5THu9mm\nsAXrAX1e4Bae670Z8LTYFUudECjRQ/NRdKsCdvkpxXNAK+1IisjcU1u5cttQTN6h\nioqoJ84rcwYHBMwS1LeG7mPJwDdA4cXZtfKwbpLpzjEXjACNIkPKy2qU7Gwwn/OG\nx1a0eNC2ZXCbfePrYarr4+cR+sTK0eA065o+bSxHOQKBgQC62WsaniLNJ1wd1TQp\nbfow92nVdVNn8R4Os26XJ8sAkBGdS1LgOOJc1HkMpsQVye2qflv7RJWgQ8D7wPFN\nzB5l3u8yaJW9E+K6fIf8yF5VVfAMEe05KMxNFdjnlBqyZw8ZmNhR0STlKriju+4U\nH9yVjXbk+U8pYhsmpTFSIfLlDwKBgQDOGNu+1RCa2zwfSMY3X1WlWhS3H3zAVOvp\nucmmZRfor7/gor/uM6PFbS3ROSb98MScOAJxS+Qun/kkBSifx0H5RZVKN9DElTOJ\njRs4ixsFQ7JUR8UHwM3nqKXb/6P7D0YDl6egM0uF3f0SPe70Ubq9ZBFTZIYgrMTk\nyOS1D2hSswKBgHogqhTXz79wPpFxTYrWy3U+Afr3mPCTdSX+ugYqiFFx2VGKbj0I\ncUxjxEs0pW3ocmPB+7UcewApyPXEgvRqumOzd3znRxgy6zshMnFTNfVpGmGJRhja\nRc8MvJ2A/IInQoNkl9/CZ+8yIUVEDLUyridCM7guDEPsT/rOdpJMhkqZAoGBAKV5\nKf33PgTHn2cS3CsbPT2srNM20cfupxealsAljOPDMFDg+y76gTSDa3T/6UGcbY9s\nHPHwV/3jbXqxNaPLrTnB15Kma9VaYe2/wKpObdx1NRocIaMO94NXUgvoHjX2VmWN\n/wVOCgYqbQWXemLpuABV9t8458QWU2PJtG93NnCnAoGAPeMiDKw7WskkGIqXwUzc\nWSDnaNF2syAcFIJHOE5+iDPh97bXbctk8IIjbcQwyiD4g2a7EJVz18SO0+DJ4rH4\nN21xPTpqpZmE7xRQH42YlcabuUhzxvCKAEiJR1Zrf4CsFpltwXPWW7N3FaoiTnJ3\nT7GcVPhcEqWKWT/g5yf/xhM=\n-----END PRIVATE KEY-----','RSA',2048,1,'2025-07-23 16:18:15','2025-07-23 16:18:15',NULL,'system');
/*!40000 ALTER TABLE `rsa_keys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seller_category_access`
--

DROP TABLE IF EXISTS `seller_category_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seller_category_access` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `category_id` bigint NOT NULL,
  `granted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `granted_by` bigint DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_category` (`user_id`,`category_id`),
  KEY `granted_by` (`granted_by`),
  KEY `idx_seller_category_user_id` (`user_id`),
  KEY `idx_seller_category_category_id` (`category_id`),
  CONSTRAINT `seller_category_access_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `seller_category_access_ibfk_2` FOREIGN KEY (`granted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seller_category_access`
--

LOCK TABLES `seller_category_access` WRITE;
/*!40000 ALTER TABLE `seller_category_access` DISABLE KEYS */;
/*!40000 ALTER TABLE `seller_category_access` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `color` varchar(7) DEFAULT '#000000',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
INSERT INTO `tags` VALUES (1,'Smartphone','smartphone','#ff0000','2025-07-29 13:22:29','2025-07-29 13:22:29'),(2,'Apple','apple','#00ff00','2025-07-29 13:22:29','2025-07-29 13:22:29'),(3,'Flagship','flagship','#0000ff','2025-07-29 13:22:29','2025-07-29 13:22:29');
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token_blacklist`
--

DROP TABLE IF EXISTS `token_blacklist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `token_blacklist` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `token_id` varchar(191) NOT NULL,
  `username` varchar(100) NOT NULL,
  `token_type` enum('ACCESS','REFRESH') NOT NULL,
  `blacklisted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `expires_at` datetime NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_token_id` (`token_id`),
  KEY `idx_blacklist_username` (`username`),
  KEY `idx_blacklist_expires_at` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token_blacklist`
--

LOCK TABLES `token_blacklist` WRITE;
/*!40000 ALTER TABLE `token_blacklist` DISABLE KEYS */;
INSERT INTO `token_blacklist` VALUES (1,'6851e489-1ca2-4b45-9609-46f404712bb7','nithinreddy@gmail.com','ACCESS','2025-07-28 15:35:58','2025-07-29 10:04:56',NULL,'2025-07-28 15:35:58','2025-07-28 15:35:58'),(2,'527609bd-b6ee-4912-b3a7-ebf493658cc5','nithinreddy@gmail.com','ACCESS','2025-07-28 15:40:10','2025-07-29 10:09:26',NULL,'2025-07-28 15:40:10','2025-07-28 15:40:10'),(3,'591e5f30-889d-4f06-bf23-0c00c9983bee','admin@ecommerce.com','ACCESS','2025-07-28 18:26:39','2025-07-29 12:28:08',NULL,'2025-07-28 18:26:39','2025-07-28 18:26:39');
/*!40000 ALTER TABLE `token_blacklist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_sessions`
--

DROP TABLE IF EXISTS `user_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_sessions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `session_token` varchar(255) NOT NULL,
  `jwt_token` varchar(1000) NOT NULL,
  `refresh_token` varchar(1000) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `device_info` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `expires_at` datetime NOT NULL,
  `last_accessed_at` datetime DEFAULT NULL,
  `logged_out_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_sessions_user_id` (`user_id`),
  KEY `idx_user_sessions_token` (`session_token`(190)),
  KEY `idx_user_sessions_jwt_token` (`jwt_token`(190)),
  KEY `idx_user_sessions_active` (`is_active`),
  KEY `idx_user_sessions_expires_at` (`expires_at`),
  CONSTRAINT `user_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_sessions`
--

LOCK TABLES `user_sessions` WRITE;
/*!40000 ALTER TABLE `user_sessions` DISABLE KEYS */;
INSERT INTO `user_sessions` VALUES (1,12,'6ac0686f-6ca0-4114-b817-314952d4f638','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI2YWMwNjg2Zi02Y2EwLTQxMTQtYjgxNy0zMTQ5NTJkNGY2MzgiLCJpYXQiOjE3NTM2OTY5MTcsImV4cCI6MTc1Mzc4MzMxNywicm9sZXMiOlsiUk9MRV9VU0VSIl19.AB5_jfF96V2jCyEsa09jO1byyPdVakHFCwcDZrvJlqg6egyNYWj7BPerB4iD1ePWRsU7g5JKsMAit8j_IHgNLmPEFmH1mrzMRfth4_I6zk7wss97i7mbNGyNfLUFQXxTG0iTt06zn9zPPerVPYMiztG8AqXeJQ_tmvvqcFE0fQqRSfcEajVXZpLYrvgIjxkTTl1_5u9oxmg3pD-KZaVo1h3-TnVXIyECIhCPSLQXodO13U0KOBNwksBlyLqFIisUVItsIj3JdDcAAqMGFnUuQ8d6CN0rRadjuU5hdi6X7Dpx0T2_PKLI8NWetebIok2z9RmOOnmQ2-uptu6J7wjxWw','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIxZjhjOTJiMy1jYzlkLTRlOGUtOTBjZi03OTA5ZDcyMjU2N2YiLCJpYXQiOjE3NTM2OTY5MTcsImV4cCI6MTc1NDMwMTcxNywidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.hqcmtW2qaEB1QvZCLmma3nTtY-ir3R7KlafGL_uxnU3u8WGmrdeEP9_WgOf_oXnx15C8wKx8dKQcQEQtsl9-ZOWEcyYPIzaB66A_kY7-FbVNMV-yzF6kLMd3BfzEtJgo2uZ2re5y5Zhk_NLT_YSfmctnlrvxh6-OaBwDnUc1raFmGXn0VZRzY1MEg9eY1WDkK6h3IJS54C5C1MBrlTCk834KAjIG8AjyurNGRgWcPENuVi3k_7cmx-SmM56_GPNXvDGzezVAxSrggrXVdsw5KU447HOyGR1h6yF7e0bGOvy1nmbg5PGCxniaL87lP-jf0OZ2psc1FeDCYPqkoSL_zw',NULL,NULL,NULL,1,'2025-07-29 10:01:57','2025-07-28 10:01:58',NULL,'2025-07-28 10:01:58','2025-07-28 10:01:58'),(2,12,'1594ac02-ef73-4e28-9bad-a292ba0166f9','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIxNTk0YWMwMi1lZjczLTRlMjgtOWJhZC1hMjkyYmEwMTY2ZjkiLCJpYXQiOjE3NTM2OTY5MjQsImV4cCI6MTc1Mzc4MzMyNCwicm9sZXMiOlsiUk9MRV9VU0VSIl19.WV9JYSb_9_wnI7sjTKU6v0b4uoQGzL8tl9vbrBs0mmBFM1FBT0Aqxl6747_l8VC07Tt0e2gMDcYjmgMI9_1UT61yYhED6yaSJcaJ7dskCHGmtzz85YYNSzLjJmRUOj1vJsZbp9i-evg0DRlwS1vMzGxHZsXMGw2RvXxMJZcvtqaFFgl4zw-X4xX4FtfsLVCan60EbuVxE8bbNuohoIQp23aZIw4tniAo_Bfb-XR-Rx1tvjhafxXAgPySVbbMaTLFWpRmwqWXrwqGayLWHt01jn2R7BVt3sijfW9P7P7rZfA2VWcwYkTQZU284Ew0A0d-Svo7wlBP1aXRXhCXf7dCtQ','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJjOTJjNmQ2MS0yODkyLTQ2YzgtYmNjNy0yNzI0ZDUyZGI4YzMiLCJpYXQiOjE3NTM2OTY5MjQsImV4cCI6MTc1NDMwMTcyNCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.EgiTeYvimajRBGzZME3rmgk-gRM2lFuXOfBPBm4GdHVg4TDamOeVpmr59-CieTnvGo6h2XyGM24aIXmMnbBfkbBNDeWG7gxEpxjsYtcXjUs5D49fTrlAFBRcU3V-vNB-8maoQXzjBGaPaxeFZKEnY955wmH2wbSflaC5vhvho1hWTDc_MbugG5pvGYqhjkjMzDpVH8ANkn4iqiT4g3ephBMA8ugEjndZpc3foKVhFopf-FX5iTAbBjYwivdA9aL0fCrH_BBgew1T_3AAxYZOqwAkJZmE46l-hlgIg-K3RbvvHlNOkmh4XsDc6Rc6kTzyRgW_HO2sAQgwhntiML1-lA',NULL,NULL,NULL,1,'2025-07-29 10:02:04','2025-07-28 10:02:05',NULL,'2025-07-28 10:02:05','2025-07-28 10:02:05'),(3,12,'b87961c6-d9bf-432a-abd3-5fc61670e425','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJiODc5NjFjNi1kOWJmLTQzMmEtYWJkMy01ZmM2MTY3MGU0MjUiLCJpYXQiOjE3NTM2OTY5MzksImV4cCI6MTc1Mzc4MzMzOSwicm9sZXMiOlsiUk9MRV9VU0VSIl19.fz1d7ozcP4JX4PGnyqmgoCCCNj4A4pI09T8T5CU-zLu5yNHSsA_18zqO3--ZS6Qc34LdlEEYunxVKzQ_SpJpe_BAZkZfsU7P907Nd5WzheUqmhSjnLW7wisB9M4Hlabw_lSrerUb08Yws66cAkq0PviFDO_4t3Fx2zmKBUEbLC5jiYMhfd5up3xuZzfiw5nz3PnuCcANoH7XvGEZzAGXnQ8t2Jh4SzffwN-SfAr-FwcD3QqJn_Cv5__wvE5hs0cvK3eytfRgzQNMmsT1yqMquLGJ7RpJCSHiZsJTCEbGtBfY4Yh_igRhmptryEA21N_ObWoIt7lVLkvZpzj7ZZ6MKQ','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI1ODVmNzljNi0zNGJiLTQ2ZTUtYTUzOC04Y2Q5ZmYzOWFjNTUiLCJpYXQiOjE3NTM2OTY5MzksImV4cCI6MTc1NDMwMTczOSwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.A34u5mc41p2DCNwtWHkwEus6_Lgb3R3J13mQiXlV0M2j7XIUiSOGcXNOlARmFFa17ObJh8424SOjIgXj3adA-cH9sq4S_7cQ3rGyChK_nEFUXfUnTGIdQNJ6mEc0Y5slt460s9a1ugSCafMtCer3DGx63gLzI7IZPeb54QBmSh5TNcNwjiaV4qg2MoQ3QGkEfD4DBDOMztVugWoxFw3Vy9PWFsU02KEo7nyLlEflOhpMgyEy_dmYHfOTy9xiJf2m5q15rkW5rcuABbJtprvGy0i0Ih8n8WqtBaIX2wiyBnScVBV5SyR5f3n1B5RtKXiSVPjaSDTXAeW_u4UPyqcn6A',NULL,NULL,NULL,1,'2025-07-29 10:02:19','2025-07-28 10:02:20',NULL,'2025-07-28 10:02:20','2025-07-28 10:02:20'),(4,12,'d5a6eb9e-e0df-44e1-b51d-38d46fe7ec44','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJkNWE2ZWI5ZS1lMGRmLTQ0ZTEtYjUxZC0zOGQ0NmZlN2VjNDQiLCJpYXQiOjE3NTM2OTY5NjcsImV4cCI6MTc1Mzc4MzM2Nywicm9sZXMiOlsiUk9MRV9VU0VSIl19.BHAEGfGqy5YMAcsxNDSBvddhKdrsYIEcVsb6aIWRx7i_t1QLCLfcpv2a6zx1lcL3mbj7uCDtTUhVOw7pvJ3H6QTMw74aU7It_Y9JW3eNCPQJPORNHt9MmbUdXouWlqCxMlaPsz4oPh-sAyiteiyACYnXkbOLJSl7AqaG3OkmpOhelPCK6NHc2BS9Us4cgnfBgBTVWvBNa_skKtrXkF17rmsPLP6ZiSRR04BuItsYICMeyBf32LyI1dGAXha0BjNI-yJ2s9K7_FSjIEdBdRUZRXTnLoV5f2h8XeVZHaCcsRvjIMWW71YiaFoARjkKgNxPWJTZ12wC3Y8dZptIwIONCA','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJkMmFhMjlkNS0zMzYyLTQ5ODItOTdlNC1iNzcwYjhjYzRkNzMiLCJpYXQiOjE3NTM2OTY5NjcsImV4cCI6MTc1NDMwMTc2NywidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.af4zagypNd0VW7fm3JNJFjjed-GKhJLXoPnrjm6RYEyePw0dg6GN_4TXdKPXXcNeW0rj7FovU4qGUqgD53y23ryzSz2C9odyuhF8N9oE8EX3RyXqHoWk8YghWVEbH17DreoijOlH8kxa6AUPkPiYNlXsdUNJ5ZbNUSvuqF8b2EvmzK92C9DuNMdiymz4YbuoxzAIJHsZA7CKeZZEAr2S4wcIAEspfp6PqgJdCtTJ9wcf0ayREqFPrhbcoB6gzxMRfWSOzrzKZyu_GZrd7tP3pRNZ1ksOD0LTc8HhwxhjXGccRm8TsrAEhULkd5rfrRa1cKk9Q3oODtEddet8NsmJxA',NULL,NULL,NULL,1,'2025-07-29 10:02:47','2025-07-28 10:02:48',NULL,'2025-07-28 10:02:48','2025-07-28 10:02:48'),(5,12,'c6c624b9-d1d4-46a7-b641-b059275375fe','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJjNmM2MjRiOS1kMWQ0LTQ2YTctYjY0MS1iMDU5Mjc1Mzc1ZmUiLCJpYXQiOjE3NTM2OTY5NjksImV4cCI6MTc1Mzc4MzM2OSwicm9sZXMiOlsiUk9MRV9VU0VSIl19.P4rFgpnSHkASxh_YW0pjkNXcVfkcVcANY3Ba_iaH6VUS-ljNBhBEhnwvxZyu6-kEe9ggw1smYfT5kaByzTz1ylWW0JvePziB1VjTfuOyCjJ70d4TAml2SuAjKYjQKZDNlsT2lXcNbmMx7DyUrValIsnimIGhjSeW488WOvGIVVFsb7r6fNYYJvmZcRcghxSWDtlRuDwxElcrNukwPjUa8l2jA84aoNa7mzgNzDkQXfNAKCmB-SNS4hgirX6asEUdagH3AWyF1vGBp4JX44yCCcNAquZ5R_hygYNZjAwYUK2yZvXJIUi4ojrdeP-WAzWK1ihfquYTk4r_7LInXECyYg','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI2YTAwYjk0NC02NTdiLTQ5YWItOTQyYi1lOTFjMTQ3MjhiYWUiLCJpYXQiOjE3NTM2OTY5NjksImV4cCI6MTc1NDMwMTc2OSwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.GKN18mRZaEwvYqgV1FFohgykhWjX2ALZhQHeSTAMME-idKynz3P2ylSXyx3m_--O1ndtoxv5oLwp2q5YQgiOoGG0l9Z9hfblFTMwY5j5yqm5uComB-6rCZtapao3J6fck40Nu_mLSIswdrkQgxHoPeLCAWR94JhnLx0R8_p7UDYERkSmgRn6NNe7gNK72Uvdz6GbgArpc5Ipotkd1hLu9na7-Xd7t58vMIxL1-xRQg-u8tMyickyCa9vWggOvcQFdhIpf9dimGYEDbaGqoiqTT9xVrZdcwMQjtl9X0w3CkIqLO5Ol1-fivlxb8NitIfA_0c5s6j_w2nDeolsbgvavA',NULL,NULL,NULL,1,'2025-07-29 10:02:49','2025-07-28 10:02:49',NULL,'2025-07-28 10:02:49','2025-07-28 10:02:49'),(6,12,'9427aad1-0d44-4dc0-b4cb-cfc17dcab90a','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI5NDI3YWFkMS0wZDQ0LTRkYzAtYjRjYi1jZmMxN2RjYWI5MGEiLCJpYXQiOjE3NTM2OTY5NzAsImV4cCI6MTc1Mzc4MzM3MCwicm9sZXMiOlsiUk9MRV9VU0VSIl19.NmpO339hZA4iTbk7fS040b1enf_2qgNBWHXPRJy0A7GGr_F6YTNjFUyFO6cZmAnhdaIKKoEwmK4OgwqepiByhp3ybsdTqxycctY8EWZNKnxicpkwqwjhx3y7PQCnv2iB6Z5e4VncpF-IPFH8-W9KHy0XwsnbVGXoMJ2VNj6PKroJ4Me1DIJ89mKPUDa2JF0uBUCDcK9Yx1JSjW_3bcq42Kjcq2rSQda_XEtts8QpE1fqpIY8yExHYkoglnqwUgzbTB7ON-tkOWDQ9Tfupck9VEK5uhyE4WR0E4rdIZXZAUsQJCTbS7PlcBtTq-xCplKGVk0NRTPs_pWyoceuDw5jKA','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJhMjE1NDhjYS0xZGUyLTQxY2MtOTU5OC1iYWQ1ZmUwZmFmZjIiLCJpYXQiOjE3NTM2OTY5NzAsImV4cCI6MTc1NDMwMTc3MCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.iQfbgca0XQ-FrrSW-JsBN3QeO4EPH3iomSUxvdf3r78ru-VGFkdH_VXR6QY8sA5g8xANfJvUjssDadHK8E7mH-Ph4QpJWp1SGjz-vC16sl-y3QwxHy9A1i8iI-FSC1ohtznPC9FkfRlZg_p-lCNxx_PVIywZpkaeSgxA0eRt-kWOZhpuUU_XynDVLCFrcEGf-5wVy3j8yWFbkYprvnGyohqjnGh68IVSIQU1pLOvR5vfayZShjLhZgemw0p7eqpmwGsbgIUdMoqb1a1xW0mIgE9VtbahxFjRLge2KmXJn4DE8-ABy_0w3S6oQ_4g-Hf8mBeO8cEL-oF7BaZwb4GSdQ',NULL,NULL,NULL,1,'2025-07-29 10:02:50','2025-07-28 10:02:50',NULL,'2025-07-28 10:02:50','2025-07-28 10:02:50'),(7,12,'50600036-5790-46c2-8983-584e507c5681','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI1MDYwMDAzNi01NzkwLTQ2YzItODk4My01ODRlNTA3YzU2ODEiLCJpYXQiOjE3NTM2OTY5NzEsImV4cCI6MTc1Mzc4MzM3MSwicm9sZXMiOlsiUk9MRV9VU0VSIl19.ZNpqvBwFZ5VPQtdJvY94GjGMSLzg_fC54yzzpPMV5txpI6kE9OPi_Db-Gr4eHQgm_h-pspjwxcEtvpvTmJHqBUeYyswdW84JNFGfCgpidnmL48to2oIatPsE9xT0j1SJ895oxUZ6YGM1IhlYwL1WNY9oRath6199bCjqOzKxM0UUuSK9HEZ5dWbIajq9zOexVoMMehLo5Vm1fXYD9O3iEqZRaORCxaavDdKbOBuLHXqz6xcqjT8L4c-F1q-uTBzxowg6wzv-_DOSj8p4LZW0hPhBNu90ORq38ze2SQbwgoqB1Z3YZ9L6DXCzli1VIv7s2VZ8cnnlkg3XD1d1_BUdiA','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI5MjA0NWY0Yi02NTQ2LTRjNWYtOGFjMS1lYTNlOTRhMDgyYjUiLCJpYXQiOjE3NTM2OTY5NzEsImV4cCI6MTc1NDMwMTc3MSwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.asYySmwfz97E0e0XQUR6UVim4m2veBMNmKwxWZycTX-RVuee1wYZUJCS3514luZ8zAlGlTxd6Oe_m4NGlaugXALDmJUXrDLmFGGJz8N0gOGMlgSwO0_QQvVMa43p6TmQkQoqP9owktpVz7bRqkdaZ5I1mwLk16OXqOiawYNbXtmMBhB9meO_gCw3zz6ao2ZTt2vPMjXG8oTk0olkMyYiJnqa-S3HexBrPvs9jGnV9yuonVNSgQhuVC8GBdPAiQzpavwk0UtdR1XcmpxQF5d7HtKNgd8jNS_B6DgcNEI8-kcusUl5__niMd2VJ0b5tsD74dzAhWBmtXEmyia-MuebaA',NULL,NULL,NULL,1,'2025-07-29 10:02:51','2025-07-28 10:02:51',NULL,'2025-07-28 10:02:51','2025-07-28 10:02:51'),(8,12,'509f2ba5-bc62-488e-8ece-e82d24b54906','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI1MDlmMmJhNS1iYzYyLTQ4OGUtOGVjZS1lODJkMjRiNTQ5MDYiLCJpYXQiOjE3NTM2OTY5NzIsImV4cCI6MTc1Mzc4MzM3Miwicm9sZXMiOlsiUk9MRV9VU0VSIl19.I39SbkvouppUqaRFHOGTLa-dz0EZjNGqGoRwna6YKgebQGbDKlLLJ3Qipwpa-qztzK6pSf_FcWYuKRh5lNfrhaxLyGKL2u2jI3xMECDG2GJglYBfVn1FKrOULx21VyaazvE3ij6B6PL4IPZ3VTB9jCMO0G66JSv7d1HkuE9-sEUB7IWaGOSSzbegIu6ccP6sdFaEfKEU8JRgRE5ebPxS8a76Jlr1CNvtwOYT6mYiAsLkMZEoB_-t490RJhOTUMO4BT9Dc3la_g2qNLSfxMrQxVkioc_JME9oN8txll7k4Y_hm5ZqYoC4Gqenm8K2YvSRo782-pG_W9Lg7QUV9hbH_w','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI3YTUyMzMwNy0xNGRmLTRhMjEtYTk1Mi01NTI0ODc5ODUxZmQiLCJpYXQiOjE3NTM2OTY5NzIsImV4cCI6MTc1NDMwMTc3MiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.MKXDIwiN4hD8QXCOTx4CmE4oRRq90WP959qfLwNQYERdtM4x5wLfL8hW6d-27FcpDqD6fv0hLrVPSluqWTo3TdCYhyPANQDIy4R79lqNbTV408jla9O_B4g6Ll6piDFSP6X_IgnfofZBCFiDV7WNmDTSA_axzDK0iboDNan-EtzgXfikdz-3Zpn-zHH2NXabCWJ7IPANA8m3OsTgfJpwQUDhWaM7v4V_yZdipJODkXmKgghzyZ_H16ucFWxlmOd_42RrH_L4rFFGk7aPmcQPPFhYpUsznlrLpbZOw0_C5iX6JTJ4_QsM25tGoTwWjDJixJxDt6459TK3yUr0raAs7Q',NULL,NULL,NULL,1,'2025-07-29 10:02:52','2025-07-28 10:02:52',NULL,'2025-07-28 10:02:52','2025-07-28 10:02:52'),(9,12,'c9a058b9-b991-4a49-b9a2-68736b3f0ec8','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJjOWEwNThiOS1iOTkxLTRhNDktYjlhMi02ODczNmIzZjBlYzgiLCJpYXQiOjE3NTM2OTY5NzMsImV4cCI6MTc1Mzc4MzM3Mywicm9sZXMiOlsiUk9MRV9VU0VSIl19.ZzSNGEr-UJHlX8pBpUsRoI955rnWK_f9YU_eX-m8aRf7T7D7BdW9MqDMsFf_I7j4UvIw_GJVbHp-8FHTaKSAhg-D0RjbAEgixgrHYN-LQst2cIE--ja1-FxzkwWOM87wY_jSaBKiW1mdKkIYmgsnpE8n7YTFWk6oXqP9QVBPrH1QmmrxMKD0bH5j1AtCKywDaO_hFVQIaYF6x4Z5YKYnRg6ifXnyU3nBJ9qcBCmcwAz2aOawvCLRTHmzgH0hcxSJW2VbDRb1Sj8rpfEnvshIOHrhMdrOdxIpDqGE8-wCgDe5S_qT9YfkEf0ll0Jue42tiEl8ZKA3A_-3YTkM-GPYsg','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJlOGI5MTllNi1kOGIzLTQ1MzYtODBhMC03OTlmMWI3M2I3YjciLCJpYXQiOjE3NTM2OTY5NzMsImV4cCI6MTc1NDMwMTc3MywidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.HEmimTWvKcQrli2tfv6VrM-lEEbYNtc9WuaLkRynHD-R-I1d8Pvj_2xxGPMerCWdCXFyElBcYemOwpn6WJqKNg4nfZJPuNcle8W3CRiyVeptirQCqjRr0MHq8Pkv1xvKtzmJT_tUUMr9iJZTRg6CqCzX-J_YS9PHBTecT2hMra7XSo0UBl4boeS9543cxDu5UjiuVqJxtmDBH7NznDPQ5HdDCi9pNAsZ2CDZYDtgePFGzacdLCNOT8gcHJIPJRCja9kcqn7_9mlLZB8iF4iBNkCe8REvys841hdPT3FBrkqpggs_DC1P78oBZgattbIlhtBW_o9zBc5uLtjNdWsZEA',NULL,NULL,NULL,1,'2025-07-29 10:02:53','2025-07-28 10:02:53',NULL,'2025-07-28 10:02:53','2025-07-28 10:02:53'),(10,12,'29d8a5d1-0211-4bc7-b692-2c66e12a0d84','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIyOWQ4YTVkMS0wMjExLTRiYzctYjY5Mi0yYzY2ZTEyYTBkODQiLCJpYXQiOjE3NTM2OTY5NzQsImV4cCI6MTc1Mzc4MzM3NCwicm9sZXMiOlsiUk9MRV9VU0VSIl19.DWsKr9KxiV2R5d51EXJ8FF3-k_-UTc46TBVkDHhiASk5tqdsDOCYD2b9j3NF5zj6Zbsra3gwr7HVLiRnf13F8calQ1ceGmRTPcqB0zMBYOK1uVa5lqzY6j1S9667aaUiT-Jo25vDXIUb2t990yzU0V-EKTdzsq7ftIdSi1nwx5W4xWIBcuppvTKi1ppGfhB_xdDTKVVM_KYaPoAdFBQ-lrVsUO3VYattAuC8Q5PFbqw1rHp01kLaPKRybiz1RRztRiaP0b3UrXUdzaapv7Q3HZEbe1yjnBlg3uIK4rcOOQEkpUddL_Uxqwg3Zp8r0eOHHQy42BmchwE48H1KY4ERsQ','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI4ZTVmNDk4Yy1kY2M4LTRmOGEtYmVmMC1mYjczNTc2M2I2MzgiLCJpYXQiOjE3NTM2OTY5NzQsImV4cCI6MTc1NDMwMTc3NCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.fTvffY8DmGsqAi6V-M1MeBesQP0rE0z-PiZYZ7iPAjjKFnTexxbp1bF5c8CDvv6B3J8ZdSZnVbXoOsRKLngLItX-44_Z73tcErUM_AiLnL_X_34evmt57-jJ93PrQ5Xf605J32AbL6F2zqq626n1FDT-iw4WZhDm-0HT-tNgBx_KJHi5jOHO_PpNPYxhnb0GltuIxo_DeueIQNugfBoi7cCZYcW2ZS7gzw9j-BaSAT6B0RDVhjDHsb6qm4HdLFxdDvea0uf7gvJRHh0yX9rYsBHQS9mGupe8A2RTUw1VciSnW3PGj_Mc9vzQhZPepxjxZoK3tSUl7ipDsFZGFL9iMg',NULL,NULL,NULL,1,'2025-07-29 10:02:54','2025-07-28 10:02:54',NULL,'2025-07-28 10:02:54','2025-07-28 10:02:54'),(11,12,'c82fdf89-756b-455d-9931-4b99f4986f63','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJjODJmZGY4OS03NTZiLTQ1NWQtOTkzMS00Yjk5ZjQ5ODZmNjMiLCJpYXQiOjE3NTM2OTY5ODAsImV4cCI6MTc1Mzc4MzM4MCwicm9sZXMiOlsiUk9MRV9VU0VSIl19.H_r5Ohw3_oNlOGZKXR4GS4nuQERHelcqDTFQrVUv7kTxk0XvDNTG7w2veOUTuXqBzVR8N79V_sZG-py6sFjlSWPy9rjt99zhlJERQJdrmx4oZDqMJHM3lfAqSwsIBNb-tlNxT2ow6NZFayqjzC14fgXjhIL0HBcLYv8G9i6T3IbfpsRBdK59lGb6W1hSVGecMTipCYc0wgRXhryR4DSPIAL-rlh5ch9wmTrBN0q_0cfDZ7fV9BBNIz8VQMQgp0kWKDmvmkUpxROpI--dnH7b4BVFA7jTVjxfzBtsi1reE1vOoMAPDlzdLl41KfTHkmN8mlhtqojEAct6ubhL4A2d2A','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIzODk4OTY5NS03ZWNhLTQ4NmYtOGQxZC0zMDZjOTNmMTYyY2QiLCJpYXQiOjE3NTM2OTY5ODAsImV4cCI6MTc1NDMwMTc4MCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.Vk20ERz_3Irs1Rp2Am0GtmPbWvLxco0fj-1h6Yj4Pekx0ECAW45e2KNhBV-EKRayxvcO58cP96jNdxhk6Ic5k-e6QcWEwzKsmkA7HtQgAZ1ZWY_n6ko4J9a4rkPnDWHtk6pF984fY1WjYfUOR5Bs8kw6Kht6pl72VQSoJRDfW6ZxgxKRBMn3qDc5J46FWa4uZuK1QgjUzouJW7v1GpsBYGR0gO-FSPZNnk1g4AG9COTgYBTsSNlhF5MhIe0vEawJn4fWwHLZw-BG8NgTnqmNfs5fYWqMtL365gepDYjI3VfVurGOszgLFcJJaUAhKkgn6WBMtqAmjTs4mAoVhTYpjw',NULL,NULL,NULL,1,'2025-07-29 10:03:00','2025-07-28 10:03:01',NULL,'2025-07-28 10:03:01','2025-07-28 10:03:01'),(12,12,'d6793a69-df19-44c9-af7b-b855fd8dd5b5','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJkNjc5M2E2OS1kZjE5LTQ0YzktYWY3Yi1iODU1ZmQ4ZGQ1YjUiLCJpYXQiOjE3NTM2OTcwNDIsImV4cCI6MTc1Mzc4MzQ0Miwicm9sZXMiOlsiUk9MRV9VU0VSIl19.MGQ-QVWJafLRoCvvgrmsB_LCkrRRSqzuuSEw03fPFzi7nhqpTGptpHS8WOyDnaGWfceww4KfJzgDznuJcU-E5rcuv60T_OK-ydVJtx-qe1ntBTRowv6fl02GDlmsVRrmLBbNx45iBOd2Crayes7OfHK5j-48ThwRWwzz1io6-ad5ReZn6zI0hbCP4KWwsEKdov-TXyZPMB0UtxRoy_knNlPw1uFMeWwfFCLOocYihn9kGOTmRG1y2aasvysIsUFxY2Fgd0XQ4Qo77aEld-rY0zfZHxygHXk1vXZb_kZwEAcDUPhv5unvt-WtY21lhmkGB2sMHej6A9KxPUIZ0AlGcA','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI2NWY3OWZlZS0yYjJjLTQxYjEtOWYyZi0wOGJkNGFjMmM5YzQiLCJpYXQiOjE3NTM2OTcwNDIsImV4cCI6MTc1NDMwMTg0MiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.YoZZCD8EcK5IcWoK-N8Fp0OV5Gvkyx12v-0r3984tenm2JfNCSZzxHxGq-ERdO2ZTMb2vdRUoSjLUq9OBy1Qpp3nElfdZh9hdkhEV7AUYEZZQJ52i46anjT5J2dVZCRd5fXWoeR_rtSTwNatXqQ602ngz6eHkn8zPbF4wDW00EPEaHn-_GET4wqajmdZjD5IDfvlr_kAobJG0isLBSLxsP8aRthnupln9LFI6Ib2oFQPtOXoAmsrGX3TCuqUmrZNZjPN-q1u1ZNVbn2U6aJF6xkfWkymdxI2-5Oik5vdAEAIeWxJZ-bHGMHKKm6iqxpS09H1CN3K2NOU9UpqtBrxyw',NULL,NULL,NULL,1,'2025-07-29 10:04:02','2025-07-28 10:04:02',NULL,'2025-07-28 10:04:02','2025-07-28 10:04:02'),(13,12,'6851e489-1ca2-4b45-9609-46f404712bb7','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI2ODUxZTQ4OS0xY2EyLTRiNDUtOTYwOS00NmY0MDQ3MTJiYjciLCJpYXQiOjE3NTM2OTcwOTYsImV4cCI6MTc1Mzc4MzQ5Niwicm9sZXMiOlsiUk9MRV9VU0VSIl19.ThobX_H7IF1AACRo3-ktE0q45qHiVTXIORWYTp6eKJfpDLykgDUIwO8_DNjIdAzpjTn6CC5kLpQgK3iGZrXlvLR8ki7yeu7zkuWIaEMV3b2V8h9N06_zrg9qzQQS-h-3XvMBq4BNPmcfqoUEYNXsNss5BXPr5IdBtif3-BCQIagIsd1owERbTp_k5FDeom0RQdeUVDaDUgh0ryd1_9kq1w8PTHx6giOXrS1TCQVtPMMn9yjvNKhtMK5AL3LrGrKpla7ul1O2DX8Zi95v6A5Qq4T8tNMWlOw6B6X_FrfflQZbFvzl4v5KGtWfgu5exgbkNAJ2LleeAZf6GQiaa_-kNg','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIwMDY3MDYzNi0xNjI3LTQwYjktYTFlNC03ZjQzNGFkYTdkZWYiLCJpYXQiOjE3NTM2OTcwOTYsImV4cCI6MTc1NDMwMTg5NiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.ZDy6XyWVYDQbV3ffwVcYVdbZWtY9zmKTqVr0SImOL5U-ORRdDBbtr6-yUDd-vx_hJMPOqwBkeqoh1ntu0Uxl_4OLhQHXOTjbYsmjTAL9OY5vw4jpvH36HITHIjwK0d5nVEbG85rSUFJmKgWcsn2mScWyWFUXb3GSCZ-V3M9Hr4KswZoGiPjekpxYN_aoLNCn3rb7wdONMfZibUfX9kSPC075Q3KitNLy3RYN2upVqCR_-S7WhBMj3n4IxBHe7jM96xclknmFRLnbB4cUlqr9zEK2fEpClEOogB27j1AcfmFqhWOBIHImQJEyUfWBVb6IHbmJm3WR9Oi5_7Y52TVtew',NULL,NULL,NULL,0,'2025-07-29 10:04:56','2025-07-28 10:04:56','2025-07-28 10:05:59','2025-07-28 10:04:56','2025-07-28 10:05:59'),(14,12,'527609bd-b6ee-4912-b3a7-ebf493658cc5','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI1Mjc2MDliZC1iNmVlLTQ5MTItYjNhNy1lYmY0OTM2NThjYzUiLCJpYXQiOjE3NTM2OTczNjYsImV4cCI6MTc1Mzc4Mzc2Niwicm9sZXMiOlsiUk9MRV9VU0VSIl19.jKiBa7PfZYRwcr4UZUdJ06uhPgMQeuP0gDVJI5yimbiJTqmrFR2z85MCKrg92-j9AAZbArnzOxqoJcwRcvZsiYB_mxrDMmYa9qXfRuLm4iwromgQq5KRgcYdaSTmPt8KHeCOVsFNa_K-LoGh5kSTRtC_v_eqlyamYgwjWw07JRHzck3LLpJlcwjl404bzg9pxI9PlMCUx9qC0Y-R8h6ol6dYfwT-6zIXvQUIEGfriqEwEc4u7FNq5eS0OKMgLBkS6BwYijdhaBlonmYjRNTSuPRJ9a68K1jaYr4d1e8gptIIHoAzj0_Rh95lpU97GRMAlRx_60EuVqrNz4lTuAUyYQ','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIyZGZjZDUxOC1lNTg3LTRjNjMtYWU5Yi1kZmVjMTI3ZGFiOGIiLCJpYXQiOjE3NTM2OTczNjYsImV4cCI6MTc1NDMwMjE2NiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.Pr88dU5OGx13ZTs8u_pebe9Ok9N4BQ7IX-3wS_ScM95n1Ka1o6YxxMty7_8m5kp6LZhjSYKCR6uUmXJFLEgRUY4S4C85-cN7xpV4y1lTu8akAE5oZVI-9FoK8tuB-ep55bjauXBaLWaqetEcRalCrmdf32EhnTV7F6gwpAa348d5ZLjQ-lBjpdlDmAHdSYDMIN1QCExB0JFZ3UmNJbVlXPdRJc944y0LBSyGXwOo98genowxkXCTmxkR3gErMbyvM26ILs-QkD7591l5n7qYDuUmHQOCcRIaAHcxaYSpKS35iKozKeX2YL6h2epCRKw_2lqXdmu1rxxM8uwrEfHDZA',NULL,NULL,NULL,0,'2025-07-29 10:09:26','2025-07-28 10:09:26','2025-07-28 10:10:10','2025-07-28 10:09:26','2025-07-28 10:10:10'),(15,1,'ca1b3582-1f32-4aba-a35a-bbe98092b180','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJhZG1pbkBlY29tbWVyY2UuY29tIiwianRpIjoiY2ExYjM1ODItMWYzMi00YWJhLWEzNWEtYmJlOTgwOTJiMTgwIiwiaWF0IjoxNzUzNjk4NjE5LCJleHAiOjE3NTM3ODUwMTksInJvbGVzIjpbIlJPTEVfVVNFUiIsIlJPTEVfQURNSU4iXX0.a7SKb9WjtJFrBpyv2ygOf9CfBkPVCfxUsZq46YI61Skk5541SA3UKNqZ-Kw0kaVisw2CGigWbB841WC64iE0UvrbkaQn4_Ckf39w5kWDyXTifcuosDpCwFuVtXBpnus6E95XOQxCcLY7wv78buYzAe7GhUyTVYXLj9Lmj9DMfPXDizz54EGS5_jjYAgdOwqC6AYpUpcd-QVakav5fyN2iacGJE6XnX4KMAfChRLLto-BW9ETAMuzhMyPljvgc_-0nt2Z7I5WqCYIr90szwCYsP2PQcRhBelNob2GkmPF1Da1SLMRl7Gt8Zdb5-ne3ocqZ6zLAMgDltAr9VQO9y4U3A','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJhZG1pbkBlY29tbWVyY2UuY29tIiwianRpIjoiYjE1NTAxNWQtOTU4Mi00ZjRjLWJjY2ItNWUyYmFkYjc2OWNmIiwiaWF0IjoxNzUzNjk4NjE5LCJleHAiOjE3NTQzMDM0MTksInRva2VuX3R5cGUiOiJyZWZyZXNoIn0.HeVvFytaUUAnR4vYkGnsZoFqgscLBzWv7zs-C5XTn3xdtEvUzFgd0dUCPQ3uOGejM47og5hfUf_p9w1ONW_ov3sn0F4pilASI9FWLFIn_ijx6v6jOWs0g_vN3opSti0CRUXFApGI-68WoE8c4SKXQGpQrwolHjT3x2NNJ28UubNvwVAouhVabg2qd5hlDNLSar_NPQL7UlcPISnK1Wkzbf5y4i1SWPLyZFwX28OK5bBoMsOS3o6IOOCRnbNOHQG5wNxfikByxSU8y-RHmidHCYWQrF3oE8kgc3ytUcRhtOoT86CkY4bhUDYto2n9vsDEKKW3rrU34IMlZUg_uG1l_w',NULL,NULL,NULL,1,'2025-07-29 10:30:19','2025-07-28 10:30:20',NULL,'2025-07-28 10:30:20','2025-07-28 10:30:20'),(16,1,'591e5f30-889d-4f06-bf23-0c00c9983bee','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJhZG1pbkBlY29tbWVyY2UuY29tIiwianRpIjoiNTkxZTVmMzAtODg5ZC00ZjA2LWJmMjMtMGMwMGM5OTgzYmVlIiwiaWF0IjoxNzUzNzA1Njg4LCJleHAiOjE3NTM3OTIwODgsInJvbGVzIjpbIlJPTEVfVVNFUiIsIlJPTEVfQURNSU4iXX0.jzFqWTbRcVVxPOkLEELAD6SKmjGVXVbXu1j0_2udtsBGDK7ZaH9-GaE6_4gbRDu87h9OFdoYHxxFnUCKL_57ZPET6JyIIE3h-dUGMLJXQpx6unr7VQdiX0gPoCkzqtCc2F1jN567x8RApl4kY2Be8d9dR6gPTZF3eON9v5g3kuW0zC4a2g7ywvdptgNJwglc9t36vcUBCrTrODOT-Hkbk81lH9JAjVB4D-KcRVcSsNPn_3f4b5tuZKKjaP5kAD6bCk3Qi_2h6k1dTEAznwLwRH-gcb6M8vI5xfqtt5TUqhxC4X6jHuRrRolPXIFN1VmpIPf0j8YQNBPq-4M1U86PFQ','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJhZG1pbkBlY29tbWVyY2UuY29tIiwianRpIjoiMDAxZGMxMjMtNzJlOC00NmU2LWJjM2ItNTFmZmZjOWNmNTc2IiwiaWF0IjoxNzUzNzA1Njg5LCJleHAiOjE3NTQzMTA0ODksInRva2VuX3R5cGUiOiJyZWZyZXNoIn0.bu5o6gPA4sxfIMryPHgFTWa1p-_pi4Q3XjOsb7QK7tjvw01uMEi1t2XlQ8GKKw2W_7mLBKJofObbcXc-f5tN0wKzmCzaDaMDFm0ycCOO3ty1afUCmQyL5LEXa-grF8SpksAFBmAFQLl93pV8Gnw0WQoxvR2vUvaBOLKenk44UfVrto_YUM8tqKJiomMTsaZby9XVJ9cc_NUSFpSPQbRGIj3-JCbAZnyPEsGGy6E6kyk95vm-xGidSBek17wLEhxOipUltDNHoFc6y4MuMGVk21X9DE8jjlhKbXJ7B3nymKfkVNUT046lykw5JTxhsX9YFPA2E54VJ1q7zlMFDFhoPg',NULL,NULL,NULL,0,'2025-07-29 12:28:08','2025-07-28 12:28:09','2025-07-28 12:56:40','2025-07-28 12:28:09','2025-07-28 12:56:40'),(17,1,'fea89a9f-f3dd-40ff-a694-0dc54f55d212','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJhZG1pbkBlY29tbWVyY2UuY29tIiwianRpIjoiZmVhODlhOWYtZjNkZC00MGZmLWE2OTQtMGRjNTRmNTVkMjEyIiwiaWF0IjoxNzUzNzA3NDI5LCJleHAiOjE3NTM3OTM4MjksInJvbGVzIjpbIlJPTEVfVVNFUiIsIlJPTEVfQURNSU4iXX0.PhLYIeFhBl1lI3oijgWwPDZkRqE8eBIAHtCf4-cQemgbzxK0ow0L_ZlOxM-qgcshyGgisxKiVxNu9zmaw7Abm08Ld5D8N93GDi2CN8FUHUCdXgb-p0wymgzzY-iEMGVKyhTTeYvXLBPJtHxMXo3wbo6FWu5YsYVQy4JXqNXnkSwHtWW3c1PvS1H7R25UN3vnJp48rAWmRv_GxFvSdNcEKuNUTL6Wr1g-2FSOKmUxy7lh-V-ZTVBJk5hCWkeV6erCirePEmn3zk-f1YCGmaB3w11oea1Ib1BzamRva5QoNmSZDB_vcTry0jzI7E6hMgjiH4FCyHP2egQvk733_eZHYQ','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJhZG1pbkBlY29tbWVyY2UuY29tIiwianRpIjoiNTk1NWFlMDQtYTRjZi00NTVjLWI3M2EtODQ5NGI2MDcyNTJlIiwiaWF0IjoxNzUzNzA3NDI5LCJleHAiOjE3NTQzMTIyMjksInRva2VuX3R5cGUiOiJyZWZyZXNoIn0.F_uFu-Ihg3DzOoff1GRFwelxeg6egHH_gV371s2hHmgQdYTShJXmIlly7Ffi1uFW8x0II0oMKOFJ3aTdGYQaAerPxY-DVolW5XQldf2HJfqvrV5G637Znxvm8ZdrEhkivw119zDrEeieOqD-BnZdogFfPi7jsz3pgXKhemfRZK6eq3_8ME3f1z4hme78xoVAjNCqL22RzyFYYgEPwPLgHC5XDjJseEUSAdE31atbSzqzkZduaWvbN45UWezzWU9b1yl3scV98LfEdhe6yRy5RUUP5xn5bwkm5xJiKVHI9GGB0A1ThnbnZLWnw4ka8aXyrF-RovicX5JQIchC1IYqkg',NULL,NULL,NULL,1,'2025-07-29 12:57:09','2025-07-28 12:57:10',NULL,'2025-07-28 12:57:10','2025-07-28 12:57:10'),(18,12,'e892590b-07e6-42bc-8806-5dd0bf2c7357','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJlODkyNTkwYi0wN2U2LTQyYmMtODgwNi01ZGQwYmYyYzczNTciLCJpYXQiOjE3NTM3MDc1NzAsImV4cCI6MTc1Mzc5Mzk3MCwicm9sZXMiOlsiUk9MRV9VU0VSIl19.FHSgOI0-KSfEz_zQkpiv5bV7zEkB20_7KcAFiPfYXFFKzOzhvqYDhbKyx0CgL-EZe5T7u6UadpOPT5joVqXJURibXMPQrChCWjUnKNuMpIH09QPztes9M010-qKnvxm3NThOwGQKNMJTiMOSY5YOlMkte4o517Dgxmk8uy-AxyeDMjavur_TPmbhiZfQFmVJfROvRngTTySrzBu4QwafzK40rKsgvEc_4TMaeNKtxytvd5dCeibDfA9-5dWEHEi0JTBHAWm52xb7V2Z25AfKgafN7o7m2ptPlM1s-DKQcFuMCebdN7wMiXt-nUcUYPtnR9llgeVjD-VGTu6eLaRC5g','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJkNDNmMmRhZS02OTE2LTQyMzMtOWQ1Ni0yMTI5NWFjYzFmMDMiLCJpYXQiOjE3NTM3MDc1NzAsImV4cCI6MTc1NDMxMjM3MCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.a-E5Teb9Q3mZ6UT2bZh9dZyTqAejuqDZvloIzEyDtOubhOQdV45A6j1fNSVho1fMqj6EUugCtlhIxDvJ0eRbJhgQ-PkUlCQuKbVnmYRb61unxXOj0Ok8p9UbhSknSBjExzuF5loSqZ5zwMNsh34jsrx2kYI8kPZjYVcDDPw5DJje7iOxLkV2CfqZysdaC9J-WUq-yxzQzg0RQp9NJm_6bOGP8rbfpEaj92GdRE4oW8wJ4f0UMt3XSuxAD-2cHY2y-sBzGr2Ji_uRxU8HneMHlgz-T_Uyp6ho_xefn556zqX3SLTs2zUbg5qfQfg5adehCe91Z9-5AJZRnNKczO664A',NULL,NULL,NULL,1,'2025-07-29 12:59:30','2025-07-28 12:59:30',NULL,'2025-07-28 12:59:30','2025-07-28 12:59:30'),(19,12,'60026955-6075-467f-a8c1-193d96de24fc','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiI2MDAyNjk1NS02MDc1LTQ2N2YtYThjMS0xOTNkOTZkZTI0ZmMiLCJpYXQiOjE3NTM3MDc1NzQsImV4cCI6MTc1Mzc5Mzk3NCwicm9sZXMiOlsiUk9MRV9VU0VSIl19.Agw0e3eMWx04rAMcQi8v2vYKpp8XJHYeDgHRc-TIYzevYWOdUgtwNHF1sNYceU8MbiHaUUbvo2jG7GAuhjFVUW1b3YLtuuKjy5kNhcDs2h6bLeNRVse4Jcu2QNUCI9092_85CFK9YIkt9m3Z6FHKAZm7SsDnqXA9DGnHfW9b7vGbIEJvpcKCoYoFg0rLptbMFTGKzi3HiL2v8ej1qAt1ifM6oFdQ0uXTAUW0UAPTDXMuyzUHYiNugciEoy0h266LzsyjN9XbpqDiSua7WE2mDFHU5wGEMNYZuTp0-wiPu6cijvh5ck9pK-6EMpgh5MAyvCGIXGaxomjAOTCDfNwkvA','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIxZTQwZDFlNS1hNGExLTQ1ZWItOWZkYi1lZDQ0MjZjNWY2ZDEiLCJpYXQiOjE3NTM3MDc1NzQsImV4cCI6MTc1NDMxMjM3NCwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.iVnF4UCGAdUbu8Bhv665hC9kN_JNZ_QtkW6nnfkMzcDyZJ_BWeHe7X5vOoZFhe4Q-qcw0aSOYRsyO4rytpFEm069ad9aftoRLJtOEoECC3b2NbSFxdEbcPk_XDTLVfMK5Zy5Kf6HtlfsRwkZCHTN8uWxyKHPQuRr6QWanqrkfO0OOMB8VYu2KJM-AENEUoXdD0lDlcilDdYfhzL76Bum5HYOSA9KXNwYuD66pwPoFDLyNUEClFWxgPwbcrSQABv7Vah1TlxhOqbSf-EJpaKO8PHj2Wn6GYVwgr7v5c55RKb8E_ra7-_cz7jlUCJw03bMySAJGtvLgXLk6_rHP2t3sQ',NULL,NULL,NULL,1,'2025-07-29 12:59:34','2025-07-28 12:59:35',NULL,'2025-07-28 12:59:35','2025-07-28 12:59:35'),(20,12,'04fca915-029f-4b68-86f3-b5078d490481','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiIwNGZjYTkxNS0wMjlmLTRiNjgtODZmMy1iNTA3OGQ0OTA0ODEiLCJpYXQiOjE3NTM3MDc2NzYsImV4cCI6MTc1Mzc5NDA3Niwicm9sZXMiOlsiUk9MRV9VU0VSIl19.dIRSaH9d4E_Y2HH6vx6c0vR8FglAe1GLM6_3DwfSlNuisDomeqrYIaW9orZk5d9Hzcc44XLPYZCCRbe__fBj_O6_yyBkBuTk1qbt_MFQNJeJ5RCw5mZiYuaY7Be7QXjT2PzkEPCk6dyWQboWzCO_7eFlsQ9vNLnrlvGzyRES3yNt75kK3PfFGs8N50sUWv3wDqtMX2xKwtjTQm7rC_1mQZXfmnCQRqRJT7zAbBmTMBLq6r0I4988zcfff4J1tkIpLYroG0LYNLxexm0TL06Xq6FJQlse85RZOG9CHItlHajDYe0OjN7fpSZ1N5At8rOX7D_Y0ogdXsluHU546KxhzQ','eyJhbGciOiJSUzI1NiJ9.eyJzdWIiOiJuaXRoaW5yZWRkeUBnbWFpbC5jb20iLCJqdGkiOiJhMzg5YTA3Yi02YzhhLTQ3YTgtOTc3ZS03OTJkMDdkMDAxZGEiLCJpYXQiOjE3NTM3MDc2NzYsImV4cCI6MTc1NDMxMjQ3NiwidG9rZW5fdHlwZSI6InJlZnJlc2gifQ.FcgQtqOnbhqeOJlj2tHOQztNFaDXTaKCXnXD1qnSbae7FQMOFNKmV7l18wxkzOA-c65xW_sF0lBrSxdn8QN757---Tb9BvfSTAqlpoMhLWIn45d97F8m62TelKQiLcjwZDfEUEfJ_AnyoxhHj-MfHfkSEj6J7snvJtHu9TYqpz8qWOp1d0JwrRJnQgfmy7E8SPWbRyi1GgKZ3Myg0iyeXLoJDkdEhzv8SzEon_hfb0eueTWvH2xeq2pYlHbK1xXTMR4kizW4ytmKUJ86vDoGpwHzlWsXCDanHZ4BmtNOsxOdp7cSUgE8SmLCklvcKhmUPsRSARPIIs0OvOvzXmb1Ug',NULL,NULL,NULL,1,'2025-07-29 13:01:16','2025-07-28 13:01:16',NULL,'2025-07-28 13:01:16','2025-07-28 13:01:16');
/*!40000 ALTER TABLE `user_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `profile_image_url` varchar(255) DEFAULT NULL,
  `enabled` tinyint(1) DEFAULT '1',
  `email_verified` tinyint(1) DEFAULT '0',
  `account_locked` tinyint(1) DEFAULT '0',
  `failed_login_attempts` int DEFAULT '0',
  `last_login_at` datetime DEFAULT NULL,
  `password_changed_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_users_email` (`email`),
  KEY `idx_users_enabled` (`enabled`),
  KEY `idx_users_account_locked` (`account_locked`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'nithin_admin','admin@ecommerce.com','$2a$12$78f9o.ofbGtxuzgOg.hOrefSbEbkOFUHGk.9NwJCRjxP.yhB.lsRe','213123333',NULL,1,1,0,0,NULL,'2025-07-23 16:15:45','2025-07-23 16:15:45','2025-07-25 06:12:41'),(2,'John Doe','user@example.com','$2a$10$xEh1IjWRgxydj4A3F/LHoOBU.kD9UFjG7XMT2n/OA0W4n04GMGM0S','1234567890',NULL,1,1,0,0,NULL,'2025-07-23 16:15:45','2025-07-23 16:15:45','2025-07-23 16:15:45'),(3,'Jane Seller','seller@example.com','$2a$10$xEh1IjWRgxydj4A3F/LHoOBU.kD9UFjG7XMT2n/OA0W4n04GMGM0S','9876543210',NULL,1,1,0,0,NULL,'2025-07-23 16:15:45','2025-07-23 16:15:45','2025-07-23 16:15:45'),(4,'Test User','testuser@example.com','$2a$12$eznNx4PcANkVBagtuniO9Ocfa8gF7FANa6eEAVzYjw.YHljEJ5LBG','1234567890',NULL,1,0,0,0,NULL,NULL,'2025-07-23 10:51:12','2025-07-23 10:51:12'),(5,'New User 2025','newuser2025@example.com','$2a$12$Mm0.RAROrfL.Eq3.tSuoMOopfwupmkZQZ89d24EluMGq7UhYh9MqG',NULL,NULL,1,0,0,0,NULL,NULL,'2025-07-23 10:58:59','2025-07-23 10:58:59'),(6,'Test User 123','test123@example.com','$2a$12$iWRNiTb7q7nG7xhoLYQ/JesM4pu949hIzynZOkk3KodXEjFGIixCm',NULL,NULL,1,0,0,0,NULL,NULL,'2025-07-23 10:59:33','2025-07-23 10:59:33'),(7,'End To End User','endtoend@example.com','$2a$12$mhpAxLpvVFYrPNkx5r/yKOV2Ci79/8aJHX1Dxk5KLdBK2Qd9Fwht6',NULL,NULL,1,0,0,0,NULL,NULL,'2025-07-23 11:02:41','2025-07-23 11:02:41'),(8,'Test User','testlogin2025@example.com','$2a$12$uLeD/nHi6H4Roji3ngpy1.t.gxcAtWWDjLD2BVv/fXu0CbdKssek6',NULL,NULL,0,0,0,0,NULL,NULL,'2025-07-23 11:04:12','2025-07-28 12:36:38'),(9,'Quick Test','quicktest@example.com','$2a$12$Xxbn8p13r1GHEhvyz5bamu1VT4Q7TgeepdK.whInMLWr7uC5KH.Ia',NULL,NULL,0,0,0,0,NULL,NULL,'2025-07-23 11:07:40','2025-07-28 12:36:22'),(10,'Test User','test@example.com','$2a$12$HEE7uW3EBt1jeGle/dwAWeAqpTqoqkEvi.dfXTMwu.UATG1vKovKm','1234567890',NULL,1,0,0,0,NULL,NULL,'2025-07-23 11:25:55','2025-07-23 11:25:55'),(11,'Bob Wilson','bob.wilson@outlook.com','$2a$12$osLQJuaUD/f2HxQZqTrmi.IXIdAg0k/zp8.qc2fxXr.sDvtXmxiSy','7778889999',NULL,1,0,0,0,NULL,NULL,'2025-07-23 12:28:21','2025-07-23 12:28:21'),(12,'nithin','nithinreddy@gmail.com','$2a$12$yzSD8OJE4yfjluTBV3G54eGX3/Uvwa4tEF1y9oV4mJntXlvVmWqZO','1234567890',NULL,1,0,0,0,NULL,'2025-07-28 13:06:51','2025-07-24 07:22:00','2025-07-28 13:06:52');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'ecommerce_app'
--

--
-- Dumping routines for database 'ecommerce_app'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-07-29 19:00:23
