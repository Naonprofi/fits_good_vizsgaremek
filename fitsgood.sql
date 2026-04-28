-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 28, 2026 at 09:09 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fitsgood`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('fitsgood-cache-boost:mcp:database-schema:mysql::1:0:0:0', 'a:2:{s:6:\"engine\";s:5:\"mysql\";s:6:\"tables\";a:25:{s:5:\"cache\";a:3:{s:3:\"key\";s:12:\"varchar(255)\";s:5:\"value\";s:10:\"mediumtext\";s:10:\"expiration\";s:7:\"int(11)\";}s:11:\"cache_locks\";a:3:{s:3:\"key\";s:12:\"varchar(255)\";s:5:\"owner\";s:12:\"varchar(255)\";s:10:\"expiration\";s:7:\"int(11)\";}s:10:\"categories\";a:5:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:4:\"name\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}s:9:\"customers\";a:8:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:12:\"cust_data_id\";s:19:\"bigint(20) unsigned\";s:13:\"membership_id\";s:19:\"bigint(20) unsigned\";s:15:\"cust_contact_id\";s:19:\"bigint(20) unsigned\";s:7:\"user_id\";s:19:\"bigint(20) unsigned\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}s:13:\"cust_contacts\";a:6:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:10:\"cust_email\";s:12:\"varchar(255)\";s:14:\"cust_phone_num\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}s:9:\"cust_data\";a:7:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:11:\"cust_gender\";s:29:\"enum(\'male\',\'female\',\'other\')\";s:9:\"cust_name\";s:12:\"varchar(255)\";s:8:\"cust_age\";s:7:\"int(11)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}s:16:\"cust_memberships\";a:5:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:4:\"type\";s:22:\"enum(\'none\',\'premium\')\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}s:11:\"failed_jobs\";a:7:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:4:\"uuid\";s:12:\"varchar(255)\";s:10:\"connection\";s:4:\"text\";s:5:\"queue\";s:4:\"text\";s:7:\"payload\";s:8:\"longtext\";s:9:\"exception\";s:8:\"longtext\";s:9:\"failed_at\";s:9:\"timestamp\";}s:4:\"food\";a:11:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:11:\"category_id\";s:19:\"bigint(20) unsigned\";s:4:\"name\";s:12:\"varchar(255)\";s:8:\"calories\";s:12:\"decimal(8,2)\";s:7:\"protein\";s:12:\"decimal(8,2)\";s:5:\"carbs\";s:12:\"decimal(8,2)\";s:3:\"fat\";s:12:\"decimal(8,2)\";s:5:\"price\";s:12:\"decimal(8,2)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}s:4:\"jobs\";a:7:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:5:\"queue\";s:12:\"varchar(255)\";s:7:\"payload\";s:8:\"longtext\";s:8:\"attempts\";s:19:\"tinyint(3) unsigned\";s:11:\"reserved_at\";s:16:\"int(10) unsigned\";s:12:\"available_at\";s:16:\"int(10) unsigned\";s:10:\"created_at\";s:16:\"int(10) unsigned\";}s:11:\"job_batches\";a:10:{s:2:\"id\";s:12:\"varchar(255)\";s:4:\"name\";s:12:\"varchar(255)\";s:10:\"total_jobs\";s:7:\"int(11)\";s:12:\"pending_jobs\";s:7:\"int(11)\";s:11:\"failed_jobs\";s:7:\"int(11)\";s:14:\"failed_job_ids\";s:8:\"longtext\";s:7:\"options\";s:10:\"mediumtext\";s:12:\"cancelled_at\";s:7:\"int(11)\";s:10:\"created_at\";s:7:\"int(11)\";s:11:\"finished_at\";s:7:\"int(11)\";}s:10:\"migrations\";a:3:{s:2:\"id\";s:16:\"int(10) unsigned\";s:9:\"migration\";s:12:\"varchar(255)\";s:5:\"batch\";s:7:\"int(11)\";}s:6:\"orders\";a:7:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:8:\"table_id\";s:19:\"bigint(20) unsigned\";s:12:\"total_amount\";s:13:\"decimal(10,2)\";s:14:\"payment_method\";s:12:\"varchar(255)\";s:7:\"is_paid\";s:10:\"tinyint(1)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:11:\"order_items\";a:7:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:8:\"order_id\";s:19:\"bigint(20) unsigned\";s:7:\"food_id\";s:19:\"bigint(20) unsigned\";s:8:\"quantity\";s:7:\"int(11)\";s:5:\"price\";s:13:\"decimal(10,2)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:21:\"password_reset_tokens\";a:3:{s:5:\"email\";s:12:\"varchar(255)\";s:5:\"token\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";}s:22:\"personal_access_tokens\";a:10:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:14:\"tokenable_type\";s:12:\"varchar(255)\";s:12:\"tokenable_id\";s:19:\"bigint(20) unsigned\";s:4:\"name\";s:4:\"text\";s:5:\"token\";s:11:\"varchar(64)\";s:9:\"abilities\";s:4:\"text\";s:12:\"last_used_at\";s:9:\"timestamp\";s:10:\"expires_at\";s:9:\"timestamp\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:12:\"reservations\";a:10:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:11:\"customer_id\";s:19:\"bigint(20) unsigned\";s:4:\"date\";s:4:\"date\";s:6:\"period\";s:8:\"datetime\";s:8:\"end_time\";s:8:\"datetime\";s:6:\"guests\";s:7:\"int(11)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";s:8:\"table_id\";s:19:\"bigint(20) unsigned\";}s:17:\"restaurant_tables\";a:6:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:12:\"table_number\";s:7:\"int(11)\";s:8:\"capacity\";s:7:\"int(11)\";s:6:\"status\";s:34:\"enum(\'free\',\'occupied\',\'reserved\')\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:8:\"sessions\";a:6:{s:2:\"id\";s:12:\"varchar(255)\";s:7:\"user_id\";s:19:\"bigint(20) unsigned\";s:10:\"ip_address\";s:11:\"varchar(45)\";s:10:\"user_agent\";s:4:\"text\";s:7:\"payload\";s:8:\"longtext\";s:13:\"last_activity\";s:7:\"int(11)\";}s:5:\"users\";a:9:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:4:\"name\";s:12:\"varchar(255)\";s:5:\"email\";s:12:\"varchar(255)\";s:17:\"email_verified_at\";s:9:\"timestamp\";s:8:\"password\";s:12:\"varchar(255)\";s:8:\"is_admin\";s:10:\"tinyint(1)\";s:14:\"remember_token\";s:12:\"varchar(100)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";}s:7:\"workers\";a:8:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:14:\"worker_data_id\";s:19:\"bigint(20) unsigned\";s:17:\"worker_contact_id\";s:19:\"bigint(20) unsigned\";s:11:\"schedule_id\";s:19:\"bigint(20) unsigned\";s:12:\"job_title_id\";s:19:\"bigint(20) unsigned\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}s:15:\"worker_contacts\";a:6:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:12:\"worker_email\";s:12:\"varchar(255)\";s:16:\"worker_phone_num\";s:12:\"varchar(255)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}s:11:\"worker_data\";a:7:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:13:\"worker_gender\";s:29:\"enum(\'male\',\'female\',\'other\')\";s:11:\"worker_name\";s:12:\"varchar(255)\";s:10:\"worker_age\";s:7:\"int(11)\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}s:17:\"worker_job_titles\";a:5:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:5:\"title\";s:41:\"enum(\'cashier\',\'cleaner\',\'cook\',\'waiter\')\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}s:16:\"worker_schedules\";a:5:{s:2:\"id\";s:19:\"bigint(20) unsigned\";s:5:\"shift\";s:25:\"enum(\'morning\',\'evening\')\";s:10:\"created_at\";s:9:\"timestamp\";s:10:\"updated_at\";s:9:\"timestamp\";s:10:\"deleted_at\";s:9:\"timestamp\";}}}', 1777108611),
('laravel-cache-elvis99@hotmail.com|127.0.0.1', 'i:1;', 1776263449),
('laravel-cache-elvis99@hotmail.com|127.0.0.1:timer', 'i:1776263449;', 1776263449),
('laravel-cache-nagyblanka0101@gmail.com|127.0.0.1', 'i:1;', 1776263236),
('laravel-cache-nagyblanka0101@gmail.com|127.0.0.1:timer', 'i:1776263236;', 1776263236);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Main Course', '2026-03-24 11:17:37', '2026-03-24 11:17:37', NULL),
(2, 'Dessert', '2026-03-24 11:17:37', '2026-03-24 11:17:37', NULL),
(3, 'Soup', '2026-03-24 11:17:37', '2026-03-24 11:17:37', NULL),
(4, 'Breakfast', '2026-03-24 11:17:37', '2026-03-24 11:17:37', NULL),
(5, 'Drink', '2026-03-24 11:17:37', '2026-03-24 11:17:37', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cust_data_id` bigint(20) UNSIGNED DEFAULT NULL,
  `membership_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cust_contact_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `cust_data_id`, `membership_id`, `cust_contact_id`, `user_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 1, 1, '2026-03-24 11:17:37', '2026-03-24 11:17:37', NULL),
(2, 2, 2, 2, NULL, '2026-03-24 11:17:38', '2026-04-08 12:44:58', '2026-04-08 12:44:58'),
(3, 3, 3, 3, 3, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(4, 4, 4, 4, 4, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(5, 5, 5, 5, 5, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(6, 6, 6, 6, 6, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(7, 7, 7, 7, 7, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(8, 8, 8, 8, 8, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(9, 9, 9, 9, 9, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(10, 10, 10, 10, NULL, '2026-03-24 11:17:38', '2026-04-24 15:18:08', '2026-04-24 15:18:08'),
(11, 11, 11, 11, NULL, '2026-03-24 11:17:39', '2026-04-08 10:48:27', '2026-04-08 10:48:27'),
(12, 12, 12, 12, 12, '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(13, 13, 13, 13, 13, '2026-04-15 14:30:49', '2026-04-15 14:30:49', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cust_contacts`
--

CREATE TABLE `cust_contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cust_email` varchar(255) NOT NULL,
  `cust_phone_num` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cust_contacts`
--

INSERT INTO `cust_contacts` (`id`, `cust_email`, `cust_phone_num`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'admin@gmail.com', '+36000000000', '2026-03-24 11:17:37', '2026-03-24 11:17:37', NULL),
(2, 'jasonm@gmail.com', '+18506396666', '2026-03-24 11:17:38', '2026-04-08 12:44:58', '2026-04-08 12:44:58'),
(3, 'myron.mckenzie@gmail.com', '+1.740.988.0000', '2026-03-24 11:17:38', '2026-04-24 15:17:47', NULL),
(4, 'orlo70@yahoo.com', '1-904-289-9226', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(5, 'holly62@quitzon.org', '+1-541-701-3817', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(6, 'freddie.bode@hotmail.com', '1-847-503-9012', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(7, 'reymundo39@hotmail.com', '726.578.1938', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(8, 'candace39@gmail.com', '+1-629-499-4024', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(9, 'waelchi.serenity@abbott.com', '281.705.0369', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(10, 'elvis99@hotmail.com', '+17605289427', '2026-03-24 11:17:38', '2026-04-24 15:18:08', '2026-04-24 15:18:08'),
(11, 'npouros@larkin.org', '+15403702136', '2026-03-24 11:17:39', '2026-04-08 10:48:27', '2026-04-08 10:48:27'),
(12, 'mv.tamas.attila@gmail.com', '+36306033792', '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(13, 'asd@gmail.com', '+36306033333', '2026-04-15 14:30:48', '2026-04-15 14:30:48', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cust_data`
--

CREATE TABLE `cust_data` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cust_gender` enum('male','female','other') NOT NULL,
  `cust_name` varchar(255) NOT NULL,
  `cust_age` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cust_data`
--

INSERT INTO `cust_data` (`id`, `cust_gender`, `cust_name`, `cust_age`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'male', 'Admin', 19, '2026-03-24 11:17:37', '2026-03-24 11:17:37', NULL),
(2, 'other', 'Jason McKenzi', 59, '2026-03-24 11:17:38', '2026-04-08 12:44:58', '2026-04-08 12:44:58'),
(3, 'male', 'Myron McKenzi', 61, '2026-03-24 11:17:38', '2026-04-28 12:53:22', NULL),
(4, 'female', 'Deborah Price', 25, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(5, 'male', 'Leonora Wunsch', 87, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(6, 'male', 'Prof. Lea Murphy', 67, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(7, 'other', 'Dr. Walton Eichmann Jr.', 81, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(8, 'female', 'Janae Wintheiser Jr.', 58, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(9, 'female', 'Harmony Leannon', 75, '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(10, 'female', 'Misael Mertz', 57, '2026-03-24 11:17:38', '2026-04-24 15:18:08', '2026-04-24 15:18:08'),
(11, 'other', 'Miss Heloise Monahan MD', 52, '2026-03-24 11:17:39', '2026-04-08 10:48:27', '2026-04-08 10:48:27'),
(12, 'male', 'Tamás Vittay', 19, '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(13, 'other', 'asd', 20, '2026-04-15 14:30:48', '2026-04-15 14:30:48', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cust_memberships`
--

CREATE TABLE `cust_memberships` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('none','premium') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cust_memberships`
--

INSERT INTO `cust_memberships` (`id`, `type`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'none', '2026-03-24 11:17:37', '2026-03-24 11:17:37', NULL),
(2, 'none', '2026-03-24 11:17:38', '2026-04-08 12:44:58', '2026-04-08 12:44:58'),
(3, 'none', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(4, 'premium', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(5, 'premium', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(6, 'none', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(7, 'premium', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(8, 'none', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(9, 'premium', '2026-03-24 11:17:38', '2026-03-24 11:17:38', NULL),
(10, 'none', '2026-03-24 11:17:38', '2026-04-24 15:18:08', '2026-04-24 15:18:08'),
(11, 'none', '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(12, 'premium', '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(13, 'none', '2026-04-15 14:30:48', '2026-04-15 14:30:48', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `food`
--

CREATE TABLE `food` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `calories` decimal(8,2) NOT NULL DEFAULT 0.00,
  `protein` decimal(8,2) NOT NULL DEFAULT 0.00,
  `carbs` decimal(8,2) NOT NULL DEFAULT 0.00,
  `fat` decimal(8,2) NOT NULL DEFAULT 0.00,
  `price` decimal(8,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `food`
--

INSERT INTO `food` (`id`, `category_id`, `name`, `calories`, `protein`, `carbs`, `fat`, `price`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'Baked chicken leg sided with red cabbage', 420.00, 35.00, 30.00, 13.00, 1890.00, '2026-04-08 13:00:41', '2026-04-23 19:45:33', NULL),
(2, 2, 'Somlói trifle', 160.00, 5.00, 26.00, 3.00, 1080.00, '2026-04-08 13:53:55', '2026-04-15 13:41:16', NULL),
(3, 1, 'Broccoli with sour cream and cheese, oven-baked (V)', 496.00, 27.00, 42.00, 22.00, 1750.00, '2026-04-08 14:44:57', '2026-04-15 13:38:04', NULL),
(4, 1, 'Almond-crusted fried chicken in fit breading, cinnamon apple', 841.00, 51.00, 112.00, 18.00, 1890.00, '2026-04-08 14:46:11', '2026-04-15 13:38:28', NULL),
(5, 1, 'Smoked cheese-stuffed turkey breast fillet, herbed butter vegetable mix', 898.00, 69.00, 24.00, 53.00, 2480.00, '2026-04-08 14:47:49', '2026-04-15 13:38:50', NULL),
(6, 1, 'American chicken leg, beetroot mashed potatoes', 664.00, 65.00, 55.00, 18.00, 1760.00, '2026-04-08 14:48:39', '2026-04-15 13:39:16', NULL),
(7, 1, 'Creamy vegetable chicken ragout with durum pasta', 680.00, 45.00, 85.00, 16.00, 1680.00, '2026-04-08 14:50:17', '2026-04-15 13:39:38', NULL),
(8, 1, 'Chicken breast filled with camembert and apricot, sided with rice', 513.00, 30.00, 79.00, 9.00, 1955.00, '2026-04-08 14:51:26', '2026-04-15 13:34:06', NULL),
(9, 1, 'Grilled goat cheese sided with rukkola salad', 350.00, 25.00, 20.00, 15.00, 2575.00, '2026-04-08 14:52:49', '2026-04-15 13:34:57', NULL),
(10, 1, 'Baked chicken breast with Lecsó sided with bulgur', 380.00, 30.00, 25.00, 10.00, 1850.00, '2026-04-08 14:53:37', '2026-04-15 13:36:13', NULL),
(11, 1, 'Creamy blue cheese chicken spaghetti (durum)', 805.00, 56.00, 86.00, 26.00, 1790.00, '2026-04-08 14:54:30', '2026-04-15 13:40:17', NULL),
(12, 2, 'Apple pie', 237.00, 7.00, 19.00, 14.00, 1050.00, '2026-04-08 14:55:41', '2026-04-15 13:41:33', NULL),
(13, 2, 'Red currant slice', 116.00, 4.00, 6.00, 8.00, 1050.00, '2026-04-08 14:56:18', '2026-04-15 13:41:52', NULL),
(14, 2, 'Ischler', 490.00, 15.00, 40.00, 31.00, 1055.00, '2026-04-08 14:57:01', '2026-04-24 15:19:19', NULL),
(15, 2, 'Cocoa slice', 247.00, 4.00, 13.00, 20.00, 1050.00, '2026-04-08 14:57:33', '2026-04-15 13:42:15', NULL),
(16, 3, 'Rich bone broth with vegetables and fine noodles', 194.00, 11.00, 24.00, 11.00, 920.00, '2026-04-08 14:59:44', '2026-04-15 13:43:24', NULL),
(17, 3, 'Summer fresh bean soup (V)', 449.00, 19.00, 64.00, 11.00, 1130.00, '2026-04-08 15:18:47', '2026-04-15 13:43:42', NULL),
(18, 3, 'Mediterranean cabbage soup with cheese dumplings (V)', 411.00, 16.00, 34.00, 22.00, 1195.00, '2026-04-08 15:19:40', '2026-04-15 13:43:58', NULL),
(19, 3, 'Frankfurt soup', 409.00, 16.00, 29.00, 24.00, 1120.00, '2026-04-08 15:20:15', '2026-04-15 13:44:16', NULL),
(20, 3, 'Farmhouse chicken soup', 265.00, 32.00, 20.00, 5.00, 1060.00, '2026-04-08 15:20:49', '2026-04-15 13:44:34', NULL),
(21, 3, 'Light vegetable soup (V)', 187.00, 9.00, 31.00, 2.00, 930.00, '2026-04-08 15:21:50', '2026-04-15 13:44:53', NULL),
(22, 3, 'Fit liver dumpling soup', 219.00, 14.00, 28.00, 5.00, 940.00, '2026-04-08 15:22:33', '2026-04-15 13:45:19', NULL),
(23, 3, 'Veal ragout soup with tarragon', 476.00, 25.00, 28.00, 29.00, 1070.00, '2026-04-08 15:23:33', '2026-04-15 13:45:36', NULL),
(24, 3, 'Cinnamon plum soup (V)', 327.00, 7.00, 62.00, 18.00, 1125.00, '2026-04-08 15:24:16', '2026-04-15 13:45:54', NULL),
(25, 3, 'Creamy forest fruit soup (V)', 200.00, 5.00, 57.00, 7.00, 1085.00, '2026-04-08 15:25:11', '2026-04-15 13:46:16', NULL),
(26, 5, 'Zero CocaCola', 1.00, 0.00, 0.00, 0.00, 500.00, '2026-04-08 15:26:53', '2026-04-08 15:26:53', NULL),
(27, 5, 'Zero lemonade (strawberry, lemon)', 30.00, 0.00, 5.00, 0.00, 1000.00, '2026-04-08 15:27:47', '2026-04-15 13:48:19', NULL),
(28, 5, 'Sparkling water', 0.00, 0.00, 0.00, 0.00, 500.00, '2026-04-08 15:28:08', '2026-04-15 13:49:42', NULL),
(29, 5, 'Mineral water', 0.00, 0.00, 0.00, 0.00, 500.00, '2026-04-08 15:28:39', '2026-04-15 13:50:31', NULL),
(30, 4, 'Scrambled eggs', 385.00, 38.50, 7.00, 22.50, 800.00, '2026-04-08 15:29:41', '2026-04-15 13:47:16', NULL),
(31, 4, 'Protein pancake', 292.00, 26.00, 41.00, 3.00, 800.00, '2026-04-08 15:30:18', '2026-04-15 13:46:36', NULL),
(32, 4, 'Egg with bacon', 378.00, 27.00, 5.00, 25.00, 1000.00, '2026-04-08 15:31:41', '2026-04-15 13:47:00', NULL),
(33, 4, 'Smoked salmon bagel', 400.00, 32.00, 40.00, 15.00, 1500.00, '2026-04-08 15:32:36', '2026-04-15 13:47:46', NULL),
(34, 5, 'Próba', 1.00, 1.00, 1.00, 1.00, 12.00, '2026-04-08 15:33:14', '2026-04-08 15:38:56', '2026-04-08 15:38:56');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_12_09_103641_create_cust_data_table', 1),
(5, '2025_12_09_103700_create_cust_contacts_table', 1),
(6, '2025_12_09_103720_create_cust_memberships_table', 1),
(7, '2025_12_09_103747_create_customers_table', 1),
(8, '2025_12_09_103748_create_reservations_table', 1),
(9, '2025_12_09_103811_create_worker_data_table', 1),
(10, '2025_12_09_103827_create_worker_contacts_table', 1),
(11, '2025_12_09_103840_create_worker_schedules_table', 1),
(12, '2025_12_09_103901_create_worker_job_titles_table', 1),
(13, '2025_12_09_103902_create_workers_table', 1),
(14, '2026_02_13_151801_create_personal_access_tokens_table', 1),
(15, '2026_02_13_160133_create_categories_table', 1),
(16, '2026_02_13_160250_create_food_table', 1),
(17, '2026_02_16_182253_add_is_admin_to_users_table', 1),
(18, '2026_04_14_151425_change_column_type_in_your_table', 2),
(19, '2026_04_22_155624_create_restaurant_tables_table', 3),
(20, '2026_04_22_155718_create_orders_table', 3),
(21, '2026_04_22_155817_create_order_items_table', 4),
(22, '2026_04_22_155912_add_table_id_to_reservations', 4),
(23, '2026_04_22_201625_add_price_to_order_items_table', 5),
(24, '2026_04_22_204644_make_payment_method_nullable_in_orders_table', 6),
(25, '2026_04_22_212617_fix_food_fk_in_order_items_table', 7),
(26, '2026_04_23_165014_add_end_time_to_reservations_table', 8),
(27, '2026_04_24_162455_modify_reservations_times', 9);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `table_id` bigint(20) UNSIGNED NOT NULL,
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `payment_method` varchar(255) DEFAULT NULL,
  `is_paid` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `table_id`, `total_amount`, `payment_method`, `is_paid`, `created_at`, `updated_at`) VALUES
(1, 3, 0.00, 'cash', 1, '2026-04-22 18:48:44', '2026-04-22 18:52:42'),
(2, 3, 0.00, 'cash', 1, '2026-04-22 19:02:09', '2026-04-22 19:02:50'),
(3, 3, 0.00, 'cash', 1, '2026-04-22 19:11:37', '2026-04-22 19:11:59'),
(4, 3, 10810.00, 'card', 1, '2026-04-22 19:14:48', '2026-04-22 19:29:37'),
(5, 1, 27175.00, 'cash', 1, '2026-04-22 19:39:21', '2026-04-22 20:10:21'),
(6, 1, 3005.00, 'card', 1, '2026-04-22 20:18:43', '2026-04-22 20:19:08'),
(7, 10, 1000.00, 'cash', 1, '2026-04-22 20:20:35', '2026-04-22 20:21:19'),
(8, 4, 5255.00, 'card', 1, '2026-04-22 20:20:48', '2026-04-22 20:22:02'),
(9, 1, 1050.00, 'card', 1, '2026-04-23 14:28:10', '2026-04-23 14:28:26'),
(10, 1, 0.00, 'card', 1, '2026-04-23 14:28:41', '2026-04-23 14:28:51'),
(11, 10, 36480.00, 'card', 1, '2026-04-23 15:41:07', '2026-04-23 15:42:18'),
(12, 1, 3860.00, 'cash', 1, '2026-04-24 13:28:27', '2026-04-24 13:33:48'),
(13, 1, 3150.00, 'card', 1, '2026-04-24 15:01:26', '2026-04-24 15:01:48'),
(14, 1, 1050.00, 'cash', 1, '2026-04-24 15:02:00', '2026-04-24 15:02:56'),
(15, 9, 1000.00, 'card', 1, '2026-04-24 15:02:08', '2026-04-24 15:03:09'),
(16, 1, 5700.00, 'card', 1, '2026-04-24 15:19:58', '2026-04-24 15:25:26'),
(17, 7, 12300.00, 'cash', 1, '2026-04-24 15:23:54', '2026-04-24 15:25:14'),
(18, 1, 4410.00, 'card', 1, '2026-04-25 09:09:39', '2026-04-25 09:11:39'),
(19, 5, 920.00, 'cash', 1, '2026-04-28 12:23:57', '2026-04-28 12:24:11'),
(20, 2, 1130.00, 'card', 1, '2026-04-28 13:21:49', '2026-04-28 13:22:04'),
(21, 8, 5100.00, 'cash', 1, '2026-04-28 18:08:09', '2026-04-28 18:08:41');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `food_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `food_id`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(1, 4, 20, 1, 1060.00, '2026-04-22 19:28:21', '2026-04-22 19:28:21'),
(2, 4, 26, 3, 500.00, '2026-04-22 19:28:45', '2026-04-22 19:28:45'),
(3, 4, 31, 3, 800.00, '2026-04-22 19:28:59', '2026-04-22 19:28:59'),
(4, 4, 31, 3, 800.00, '2026-04-22 19:29:04', '2026-04-22 19:29:04'),
(5, 4, 31, 3, 800.00, '2026-04-22 19:29:05', '2026-04-22 19:29:05'),
(6, 4, 14, 1, 1050.00, '2026-04-22 19:29:18', '2026-04-22 19:29:18'),
(7, 5, 32, 4, 1000.00, '2026-04-22 20:08:55', '2026-04-22 20:08:55'),
(8, 5, 9, 1, 2575.00, '2026-04-22 20:09:07', '2026-04-22 20:09:07'),
(9, 5, 9, 1, 2575.00, '2026-04-22 20:09:07', '2026-04-22 20:09:07'),
(10, 5, 9, 1, 2575.00, '2026-04-22 20:09:08', '2026-04-22 20:09:08'),
(11, 5, 9, 1, 2575.00, '2026-04-22 20:09:08', '2026-04-22 20:09:08'),
(12, 5, 9, 1, 2575.00, '2026-04-22 20:09:08', '2026-04-22 20:09:08'),
(13, 5, 9, 1, 2575.00, '2026-04-22 20:09:09', '2026-04-22 20:09:09'),
(14, 5, 9, 1, 2575.00, '2026-04-22 20:09:09', '2026-04-22 20:09:09'),
(15, 5, 9, 1, 2575.00, '2026-04-22 20:09:09', '2026-04-22 20:09:09'),
(16, 5, 9, 1, 2575.00, '2026-04-22 20:09:09', '2026-04-22 20:09:09'),
(17, 6, 8, 1, 1955.00, '2026-04-22 20:18:51', '2026-04-22 20:18:51'),
(18, 6, 15, 1, 1050.00, '2026-04-22 20:19:00', '2026-04-22 20:19:00'),
(19, 7, 27, 1, 1000.00, '2026-04-22 20:21:12', '2026-04-22 20:21:12'),
(20, 8, 17, 1, 1130.00, '2026-04-22 20:21:30', '2026-04-22 20:21:30'),
(21, 8, 9, 1, 2575.00, '2026-04-22 20:21:39', '2026-04-22 20:21:39'),
(22, 8, 29, 1, 500.00, '2026-04-22 20:21:46', '2026-04-22 20:21:46'),
(23, 8, 14, 1, 1050.00, '2026-04-22 20:21:54', '2026-04-22 20:21:54'),
(24, 9, 15, 1, 1050.00, '2026-04-23 14:28:19', '2026-04-23 14:28:19'),
(25, 11, 26, 8, 500.00, '2026-04-23 15:41:34', '2026-04-23 15:41:34'),
(26, 11, 19, 8, 1120.00, '2026-04-23 15:41:46', '2026-04-23 15:41:46'),
(27, 11, 4, 8, 1890.00, '2026-04-23 15:41:57', '2026-04-23 15:41:57'),
(28, 11, 12, 8, 1050.00, '2026-04-23 15:42:09', '2026-04-23 15:42:09'),
(29, 12, 6, 1, 1760.00, '2026-04-24 13:33:29', '2026-04-24 13:33:29'),
(30, 12, 14, 2, 1050.00, '2026-04-24 13:33:38', '2026-04-24 13:33:38'),
(31, 13, 13, 3, 1050.00, '2026-04-24 15:01:42', '2026-04-24 15:01:42'),
(32, 14, 15, 1, 1050.00, '2026-04-24 15:02:21', '2026-04-24 15:02:21'),
(33, 15, 32, 1, 1000.00, '2026-04-24 15:02:38', '2026-04-24 15:02:38'),
(34, 16, 27, 2, 1000.00, '2026-04-24 15:23:42', '2026-04-24 15:23:42'),
(35, 17, 26, 4, 500.00, '2026-04-24 15:24:06', '2026-04-24 15:24:06'),
(36, 16, 10, 2, 1850.00, '2026-04-24 15:24:43', '2026-04-24 15:24:43'),
(37, 17, 9, 4, 2575.00, '2026-04-24 15:25:06', '2026-04-24 15:25:06'),
(38, 18, 7, 2, 1680.00, '2026-04-25 09:09:52', '2026-04-25 09:09:52'),
(39, 18, 15, 1, 1050.00, '2026-04-25 09:10:15', '2026-04-25 09:10:15'),
(40, 19, 16, 1, 920.00, '2026-04-28 12:24:04', '2026-04-28 12:24:04'),
(41, 20, 17, 1, 1130.00, '2026-04-28 13:21:57', '2026-04-28 13:21:57'),
(42, 21, 13, 2, 1050.00, '2026-04-28 18:08:17', '2026-04-28 18:08:17'),
(43, 21, 33, 2, 1500.00, '2026-04-28 18:08:35', '2026-04-28 18:08:35');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('mv.tamas.attila@gmail.com', '$2y$12$EjNjoQCXxeAebIoGTl1xUui.A63S23q83hgInaZ8Nxt.JMMpCdm4G', '2026-04-15 13:55:06');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 12, 'auth_token', 'abfda5a2867cafd7080b42aed86b7800c0c759b87566983fad0f1954b6d0ad9f', '[\"*\"]', NULL, NULL, '2026-03-24 12:10:03', '2026-03-24 12:10:03'),
(2, 'App\\Models\\User', 1, 'auth_token', 'd9272a2f19e6bbd362c19959e46684058400caaa825e8c62e19104156592bca4', '[\"*\"]', NULL, NULL, '2026-03-24 12:11:27', '2026-03-24 12:11:27'),
(3, 'App\\Models\\User', 12, 'auth_token', 'b6b971ebb0cb1c5058a77b1c3dd54859253c6c4477f40f60eb7d8bb8400d76a3', '[\"*\"]', NULL, NULL, '2026-03-24 12:15:13', '2026-03-24 12:15:13'),
(4, 'App\\Models\\User', 12, 'auth_token', '51ace4f927d62ceb5564020f994c32082431d1cd599f53795cfcee5ce8366a71', '[\"*\"]', NULL, NULL, '2026-03-24 12:15:19', '2026-03-24 12:15:19'),
(5, 'App\\Models\\User', 12, 'auth_token', '71d28dab856edd389f29dfd9ea2aefb15975f6263894d5c28ccaa9869e94e3ce', '[\"*\"]', NULL, NULL, '2026-03-24 12:18:06', '2026-03-24 12:18:06'),
(6, 'App\\Models\\User', 12, 'auth_token', '075a10c3d382e956a06491b34fa27e8c5948d11b68cc474ff02d56e86439ba8d', '[\"*\"]', NULL, NULL, '2026-03-24 12:18:20', '2026-03-24 12:18:20'),
(7, 'App\\Models\\User', 1, 'auth_token', '0b53c4c4a07ba01298fce092c5b0f27963857a429864412489c8447c6182b622', '[\"*\"]', NULL, NULL, '2026-03-24 12:18:32', '2026-03-24 12:18:32'),
(8, 'App\\Models\\User', 12, 'auth_token', '859b36b285da199bb5735128616c9d154473ac264b573a854c978f9e8d9eb4e5', '[\"*\"]', NULL, NULL, '2026-03-24 12:22:09', '2026-03-24 12:22:09'),
(9, 'App\\Models\\User', 1, 'auth_token', 'b3170f82c45da2e6f9f17f8144a724224f64e2d2d0b1ed16cbd5318f8f6e81cc', '[\"*\"]', NULL, NULL, '2026-03-24 12:22:29', '2026-03-24 12:22:29'),
(10, 'App\\Models\\User', 12, 'auth_token', 'b20866af763c281ca33f14e26c69730cc04ab134bcb286c6b908ce668737b0b6', '[\"*\"]', '2026-03-24 12:30:19', NULL, '2026-03-24 12:30:17', '2026-03-24 12:30:19'),
(11, 'App\\Models\\User', 1, 'auth_token', '029815b8cd7e8a61be1ee83c746fb528e5aed3f65b8a717602b529406d30f264', '[\"*\"]', '2026-03-24 12:30:32', NULL, '2026-03-24 12:30:30', '2026-03-24 12:30:32'),
(12, 'App\\Models\\User', 12, 'auth_token', '048148dd680829376a2c47ecfb71834365ad60747dae420be27cd0d4c8c23608', '[\"*\"]', '2026-03-24 12:35:27', NULL, '2026-03-24 12:35:24', '2026-03-24 12:35:27'),
(13, 'App\\Models\\User', 1, 'auth_token', '92262fb0dc918d2400ab750e5d267a30dd2499e2599b45267eb5008ad3064326', '[\"*\"]', '2026-03-24 12:35:38', NULL, '2026-03-24 12:35:35', '2026-03-24 12:35:38'),
(14, 'App\\Models\\User', 12, 'auth_token', 'aad78f24c3bb2a81a16619be11f3cca2c754a95df6efb551051b8a438ccb2127', '[\"*\"]', '2026-04-06 09:04:57', NULL, '2026-04-06 09:04:54', '2026-04-06 09:04:57'),
(15, 'App\\Models\\User', 1, 'auth_token', '443673d0c829acb33a4a056f4be135f49186524119e132f5d8ff633dd3bbc34a', '[\"*\"]', '2026-04-06 09:05:23', NULL, '2026-04-06 09:05:21', '2026-04-06 09:05:23'),
(16, 'App\\Models\\User', 1, 'auth_token', 'c926c92e36ad54857b31a438c4e89a7e8fb0e785690c2055fb7592f84a44e6b7', '[\"*\"]', '2026-04-06 09:19:22', NULL, '2026-04-06 09:19:07', '2026-04-06 09:19:22'),
(17, 'App\\Models\\User', 1, 'auth_token', '089942fd0f4980ddf0d774440cd2d3a6e7fb813c100deb97d2036107f50bff9b', '[\"*\"]', '2026-04-06 09:26:54', NULL, '2026-04-06 09:26:49', '2026-04-06 09:26:54'),
(18, 'App\\Models\\User', 1, 'auth_token', 'b0c7e418c400535c595b335deb6e8f0ca7d3389166614dc65090f1bd5f3725fa', '[\"*\"]', '2026-04-06 09:36:11', NULL, '2026-04-06 09:35:59', '2026-04-06 09:36:11'),
(19, 'App\\Models\\User', 1, 'auth_token', '0f51b6e8c84311c62a89a0bdee9f05cbfcf02b7c06377c1990d1195b9fc7eead', '[\"*\"]', '2026-04-06 09:44:01', NULL, '2026-04-06 09:43:54', '2026-04-06 09:44:01'),
(20, 'App\\Models\\User', 1, 'auth_token', '38fe70f9acc7d92b98d5be4a96c79e4cdf557b7acd54051dda10188dd5f25ef8', '[\"*\"]', '2026-04-06 09:47:53', NULL, '2026-04-06 09:47:41', '2026-04-06 09:47:53'),
(21, 'App\\Models\\User', 1, 'auth_token', '03df357bc5295103b47bba4d581e8801658d1e8e018efda479f9ff457e50a862', '[\"*\"]', '2026-04-06 09:59:38', NULL, '2026-04-06 09:59:23', '2026-04-06 09:59:38'),
(22, 'App\\Models\\User', 1, 'auth_token', '6e30333d4b2e7fef74ab28c9cf6847edb6d56df9bb80e8b8dd9a7308a35bffad', '[\"*\"]', '2026-04-06 10:15:52', NULL, '2026-04-06 10:13:10', '2026-04-06 10:15:52'),
(23, 'App\\Models\\User', 1, 'auth_token', '5f6d9c9d9ef80c9885b1f9ccc410e7320a75477615c38f6fd6b29833116d98d3', '[\"*\"]', '2026-04-06 10:25:01', NULL, '2026-04-06 10:21:52', '2026-04-06 10:25:01'),
(24, 'App\\Models\\User', 1, 'auth_token', '2b91be2ff674fef9e811bd19fcb226f0b84758ad8d98b16dd1535f679dcbd391', '[\"*\"]', '2026-04-06 10:33:23', NULL, '2026-04-06 10:31:07', '2026-04-06 10:33:23'),
(25, 'App\\Models\\User', 1, 'auth_token', 'd84c37be7c1b92e678005763195639e617a014f9c88c953bbaa5edfdafc88a70', '[\"*\"]', '2026-04-08 10:10:21', NULL, '2026-04-08 10:09:01', '2026-04-08 10:10:21'),
(26, 'App\\Models\\User', 12, 'auth_token', '1a5fb91e36212f699c33dae6a9f10968bb22ebf1f7fec9013bfb91a9440f6f9c', '[\"*\"]', '2026-04-08 10:33:28', NULL, '2026-04-08 10:33:26', '2026-04-08 10:33:28'),
(27, 'App\\Models\\User', 1, 'auth_token', 'e47339e83cfc50be05fec969547e145ef74254b08318ae605861629f4974169e', '[\"*\"]', '2026-04-08 10:33:52', NULL, '2026-04-08 10:33:46', '2026-04-08 10:33:52'),
(28, 'App\\Models\\User', 1, 'auth_token', 'ef65dd03b254f5c5c90b70982e93c168f038bd2833fcbd12969502c189d68e64', '[\"*\"]', '2026-04-08 10:36:24', NULL, '2026-04-08 10:36:02', '2026-04-08 10:36:24'),
(29, 'App\\Models\\User', 1, 'auth_token', '981c8e0fb80338f817b81021100b625668029c28e3cd8154bfa2ef61988df503', '[\"*\"]', '2026-04-08 10:42:12', NULL, '2026-04-08 10:42:07', '2026-04-08 10:42:12'),
(30, 'App\\Models\\User', 1, 'auth_token', '43109a25c94fab0df4858d3189bd581eb7dfb80adea9c869c5ecd8249d5d96de', '[\"*\"]', '2026-04-08 10:43:11', NULL, '2026-04-08 10:43:06', '2026-04-08 10:43:11'),
(31, 'App\\Models\\User', 1, 'auth_token', '2df04bf01cda5a378136028b789dcb9912103c64f2db9f4eb6185da8ad7fda9c', '[\"*\"]', '2026-04-08 10:48:29', NULL, '2026-04-08 10:46:40', '2026-04-08 10:48:29'),
(32, 'App\\Models\\User', 1, 'auth_token', 'bcc2287f10b4c9df1764398a91a6272a3f4634ba73fa8d551e0056669c19f0fe', '[\"*\"]', '2026-04-08 10:54:01', NULL, '2026-04-08 10:52:36', '2026-04-08 10:54:01'),
(33, 'App\\Models\\User', 1, 'auth_token', 'e02dde02d781214a18eb103b160eb409f3b743c7c040870824ebada464712be7', '[\"*\"]', '2026-04-08 11:21:37', NULL, '2026-04-08 11:14:14', '2026-04-08 11:21:37'),
(34, 'App\\Models\\User', 1, 'auth_token', '7e255f189327da31ec578df860ece838b1c3ab049f094f7a9c300a9e677c9fb4', '[\"*\"]', '2026-04-08 11:38:33', NULL, '2026-04-08 11:34:54', '2026-04-08 11:38:33'),
(35, 'App\\Models\\User', 12, 'auth_token', '28ceaff8a0f52d6bdd2910caba8eda637086a90ca34e3c2202f5c80b24c54567', '[\"*\"]', '2026-04-08 12:32:56', NULL, '2026-04-08 12:32:53', '2026-04-08 12:32:56'),
(36, 'App\\Models\\User', 1, 'auth_token', 'ab721cc71a26e3a47c63274bc4fbb1c4d96d096f036de6bf45c8cacac85579a5', '[\"*\"]', '2026-04-08 12:35:16', NULL, '2026-04-08 12:33:07', '2026-04-08 12:35:16'),
(37, 'App\\Models\\User', 1, 'auth_token', '53e5c9a9638dd80ed8614b16461c2eadbf3bbf11be310dde043c4f18055287cd', '[\"*\"]', '2026-04-08 12:45:00', NULL, '2026-04-08 12:43:05', '2026-04-08 12:45:00'),
(38, 'App\\Models\\User', 1, 'auth_token', 'c9b2aabb8c5a7d227c7b44f8dd136eee8836819047df78fdf64a460811cb14df', '[\"*\"]', '2026-04-08 12:47:03', NULL, '2026-04-08 12:47:01', '2026-04-08 12:47:03'),
(39, 'App\\Models\\User', 1, 'auth_token', 'e2d7f2d03d6f963d636525c728977413201a8987aa23ff4bd65f86ce75241a04', '[\"*\"]', '2026-04-08 13:00:41', NULL, '2026-04-08 12:55:56', '2026-04-08 13:00:41'),
(40, 'App\\Models\\User', 1, 'auth_token', 'bd1a2114ce6d6b2823cc230d9a11aac5e28a51c5a7a8e7d777965873150d6125', '[\"*\"]', '2026-04-08 13:05:40', NULL, '2026-04-08 13:04:36', '2026-04-08 13:05:40'),
(41, 'App\\Models\\User', 1, 'auth_token', '4cad55c215e3e2d3bb1ea303c2ac595ee487eb87e2c5d39bff93d685fb2d022a', '[\"*\"]', '2026-04-08 13:08:21', NULL, '2026-04-08 13:07:46', '2026-04-08 13:08:21'),
(42, 'App\\Models\\User', 1, 'auth_token', 'dc6ea4ccba8a06bc86b0668d60c5f4b285258f17fd36f0271c545324885e1b4d', '[\"*\"]', '2026-04-08 13:22:40', NULL, '2026-04-08 13:11:03', '2026-04-08 13:22:40'),
(43, 'App\\Models\\User', 1, 'auth_token', 'bd225790e35e82b5dc88a3dd7a47de5a7916ed2f0b8ace8628da08a82ec43dfc', '[\"*\"]', '2026-04-08 13:25:30', NULL, '2026-04-08 13:25:00', '2026-04-08 13:25:30'),
(44, 'App\\Models\\User', 1, 'auth_token', '6163d4a2c6f0068b56d911f5d8c0c0b5e1198ac57ef9f907d763e1889269ca31', '[\"*\"]', '2026-04-08 13:29:54', NULL, '2026-04-08 13:29:37', '2026-04-08 13:29:54'),
(45, 'App\\Models\\User', 1, 'auth_token', '64c71a0cf9d9ee9d937f8e8b77a5195834a7a07d92b28a48aa956b4abcbbda41', '[\"*\"]', '2026-04-08 13:38:59', NULL, '2026-04-08 13:38:57', '2026-04-08 13:38:59'),
(46, 'App\\Models\\User', 1, 'auth_token', 'ac0c433bba23f9c04373605fb280e0c0679672c413906cb0d3b17778f79255a7', '[\"*\"]', '2026-04-08 13:42:59', NULL, '2026-04-08 13:42:56', '2026-04-08 13:42:59'),
(47, 'App\\Models\\User', 1, 'auth_token', 'dfdd8668a6ab0616d9b585c994ad6b11ec93eea629c26b05364882cf532d87c0', '[\"*\"]', '2026-04-08 13:49:48', NULL, '2026-04-08 13:46:55', '2026-04-08 13:49:48'),
(48, 'App\\Models\\User', 1, 'auth_token', '488f740be82528afc7a724818dff2a30e6c13164b0a2587db9c2d0fa1187d891', '[\"*\"]', '2026-04-08 13:53:55', NULL, '2026-04-08 13:51:53', '2026-04-08 13:53:55'),
(49, 'App\\Models\\User', 1, 'auth_token', '64d9619aa0a3f5d53421dc423bd9a734a04085e37ca676d7d7d05fed5f030f67', '[\"*\"]', '2026-04-08 13:57:04', NULL, '2026-04-08 13:56:03', '2026-04-08 13:57:04'),
(50, 'App\\Models\\User', 1, 'auth_token', '94d1e5a767930f9a9e44c1b847aa4670b61491c9892f6059a75c95c54a435ac1', '[\"*\"]', '2026-04-08 14:06:10', NULL, '2026-04-08 14:00:22', '2026-04-08 14:06:10'),
(51, 'App\\Models\\User', 1, 'auth_token', '50fd54e481f203a879ffe8f17b6af8d7df50ba559e0357ad50220acdb2e33b1c', '[\"*\"]', '2026-04-08 14:28:50', NULL, '2026-04-08 14:07:21', '2026-04-08 14:28:50'),
(52, 'App\\Models\\User', 1, 'auth_token', '3cb4d7d6dbf33c63058b21b1cf19343c5e96c38291b067992ac442de396a5374', '[\"*\"]', '2026-04-08 14:59:44', NULL, '2026-04-08 14:36:44', '2026-04-08 14:59:44'),
(53, 'App\\Models\\User', 1, 'auth_token', '70cac05a0f5eb9c23b30edd5847c8732d32b75d545f899f6cf3530582f83d790', '[\"*\"]', '2026-04-08 15:33:24', NULL, '2026-04-08 15:17:58', '2026-04-08 15:33:24'),
(54, 'App\\Models\\User', 1, 'auth_token', '816500215b473c01a6da65814f578bc84aed12751ef0f89afc791c6c0a750bfb', '[\"*\"]', '2026-04-08 15:39:55', NULL, '2026-04-08 15:38:44', '2026-04-08 15:39:55'),
(55, 'App\\Models\\User', 1, 'auth_token', '25fddda208455d5929aa790bfeba7e00d2daa53d1583f848f53ebbfe2c8fa25d', '[\"*\"]', '2026-04-08 15:46:32', NULL, '2026-04-08 15:45:43', '2026-04-08 15:46:32'),
(56, 'App\\Models\\User', 1, 'auth_token', 'd93a2ad9e167d1cc5a25fa32bf53797e4cdc89e37d5f71fa970d5b33c4bfc281', '[\"*\"]', '2026-04-14 13:23:10', NULL, '2026-04-14 13:23:01', '2026-04-14 13:23:10'),
(57, 'App\\Models\\User', 1, 'auth_token', '4ed2a1a17622b29df11d4b581ea38b10355a76e5babc5b7f44132199b22f3cae', '[\"*\"]', '2026-04-14 14:02:56', NULL, '2026-04-14 14:02:33', '2026-04-14 14:02:56'),
(58, 'App\\Models\\User', 1, 'auth_token', 'e58529d22ca38b1f2ffb392d2fea4d85ddf934134b4797cd1d54203b05810e79', '[\"*\"]', '2026-04-14 14:09:47', NULL, '2026-04-14 14:06:14', '2026-04-14 14:09:47'),
(59, 'App\\Models\\User', 1, 'auth_token', 'b80634c86bc79d24efd1b1a090fddef66524c9d13ca32ea64b52d0e9dc9a34a3', '[\"*\"]', '2026-04-14 14:11:04', NULL, '2026-04-14 14:10:55', '2026-04-14 14:11:04'),
(60, 'App\\Models\\User', 1, 'auth_token', '10b6af91a474994427fadfe787ffd741ca5fefbbc3788eddbf0b15a50d283604', '[\"*\"]', '2026-04-14 14:15:58', NULL, '2026-04-14 14:15:13', '2026-04-14 14:15:58'),
(61, 'App\\Models\\User', 1, 'auth_token', '6107890412704cea3d6be823890b82128d0162cff17a3510e9cd3716bca4a224', '[\"*\"]', '2026-04-14 14:24:50', NULL, '2026-04-14 14:23:08', '2026-04-14 14:24:50'),
(62, 'App\\Models\\User', 1, 'auth_token', '8545bf4dae43c6f182cf0065d4e3f1326382f3898e482798140ad6fbe4f515a1', '[\"*\"]', '2026-04-14 14:33:08', NULL, '2026-04-14 14:29:02', '2026-04-14 14:33:08'),
(63, 'App\\Models\\User', 1, 'auth_token', 'd43d8a33fe20cdf352bf0ad170d1d255412135bc9fb40fea380bfeec08f01aa0', '[\"*\"]', '2026-04-15 13:22:40', NULL, '2026-04-15 13:22:25', '2026-04-15 13:22:40'),
(64, 'App\\Models\\User', 1, 'auth_token', '76ee319849e985f8cd068a1b01f53ec02931f2e71bd9a989ac274092f5a7aff7', '[\"*\"]', '2026-04-15 14:31:03', NULL, '2026-04-15 13:32:55', '2026-04-15 14:31:03'),
(65, 'App\\Models\\User', 1, 'auth_token', '6910d3f8bcb0b87761c00f2f5d8af3afeebfc39149b4f898be1364c866f8cfef', '[\"*\"]', '2026-04-16 13:42:26', NULL, '2026-04-16 13:42:24', '2026-04-16 13:42:26'),
(66, 'App\\Models\\User', 1, 'auth_token', 'cde664b1c90ca35e72425df251ad8625ebb2e74a7637b7ea3f3c8b9222186dfd', '[\"*\"]', '2026-04-16 13:51:40', NULL, '2026-04-16 13:44:43', '2026-04-16 13:51:40'),
(67, 'App\\Models\\User', 1, 'auth_token', '78f42e7ee6bd0b05b4664a399a938d9b9eb3d32bb463c32e29c1fdd9c9444ed7', '[\"*\"]', '2026-04-16 14:57:34', NULL, '2026-04-16 14:57:32', '2026-04-16 14:57:34'),
(68, 'App\\Models\\User', 12, 'auth_token', '919c4ecc9459b11d1c6195b1f3104e8f4eb40c6c326222216c2f344023a01bb2', '[\"*\"]', '2026-04-21 11:14:37', NULL, '2026-04-21 11:14:34', '2026-04-21 11:14:37'),
(69, 'App\\Models\\User', 1, 'auth_token', '6ec97a813dbfe137e21c8cb436152bcc4eaa447f21209830916b1fa5d05057b0', '[\"*\"]', '2026-04-21 11:23:33', NULL, '2026-04-21 11:14:59', '2026-04-21 11:23:33'),
(70, 'App\\Models\\User', 1, 'auth_token', '07eb95b63abdf5851f0245c1b046ecfde666756a5c65f4ea99c9a2e5a24ad77f', '[\"*\"]', '2026-04-22 14:45:53', NULL, '2026-04-22 14:45:51', '2026-04-22 14:45:53'),
(71, 'App\\Models\\User', 1, 'auth_token', '078900cfb76ec0926a6ec9c73ac91dda2de28494abbe4e4ef3e44e982d26f5b2', '[\"*\"]', '2026-04-22 14:52:08', NULL, '2026-04-22 14:52:06', '2026-04-22 14:52:08'),
(72, 'App\\Models\\User', 1, 'auth_token', '18b6236fcff10ab244eeee4056cc5d7dd40ddbc63766b358d4e7a8c731d29b14', '[\"*\"]', '2026-04-22 15:04:53', NULL, '2026-04-22 15:04:51', '2026-04-22 15:04:53'),
(73, 'App\\Models\\User', 1, 'auth_token', 'b56a58f32c909c19efac461565e34e55c1cb2f5998715aa7bce513546acd31d6', '[\"*\"]', '2026-04-22 15:09:43', NULL, '2026-04-22 15:08:21', '2026-04-22 15:09:43'),
(74, 'App\\Models\\User', 1, 'auth_token', 'f0e8ceeabca5c45e0987da14820333c596ef0a36fa82fa1ffc36a69b2abff4c3', '[\"*\"]', '2026-04-22 15:31:13', NULL, '2026-04-22 15:31:07', '2026-04-22 15:31:13'),
(75, 'App\\Models\\User', 1, 'auth_token', '942e6836514205a39f723f7a4ceadcf6bd168b27eb3800d70862880af98784e4', '[\"*\"]', '2026-04-22 15:38:51', NULL, '2026-04-22 15:38:45', '2026-04-22 15:38:51'),
(76, 'App\\Models\\User', 1, 'auth_token', 'd39f1aed25ca2af0b65d9ccb233f8a8f00d818b79a4fe49ed03f824ae0cff39c', '[\"*\"]', '2026-04-22 15:44:24', NULL, '2026-04-22 15:43:51', '2026-04-22 15:44:24'),
(77, 'App\\Models\\User', 1, 'auth_token', 'ff3d2044a32ede7fa7ee2bae3891f43b78ce73f3fc27c92c4da464ddf707b031', '[\"*\"]', '2026-04-22 15:52:51', NULL, '2026-04-22 15:52:45', '2026-04-22 15:52:51'),
(78, 'App\\Models\\User', 1, 'auth_token', '5209caf2cf863570f869bfe54d8e9f4913e653d0e80804315c42643e0c8aff7f', '[\"*\"]', '2026-04-22 15:55:31', NULL, '2026-04-22 15:55:25', '2026-04-22 15:55:31'),
(79, 'App\\Models\\User', 1, 'auth_token', '4ec98eac18d7300a1140de378ee4f94cd1a7c22c9d6f5f2ccc917f71dad9ed9f', '[\"*\"]', '2026-04-22 15:56:47', NULL, '2026-04-22 15:56:42', '2026-04-22 15:56:47'),
(80, 'App\\Models\\User', 1, 'auth_token', 'abfd3491d7192d0fc1408494518d0271963f0e7280f0b81902262dde5809ed24', '[\"*\"]', '2026-04-22 16:00:46', NULL, '2026-04-22 16:00:40', '2026-04-22 16:00:46'),
(81, 'App\\Models\\User', 1, 'auth_token', '57f27856640895eb7429910a54b3e9eb029862f0ac9c046f5b7f5c6d49b1f2fb', '[\"*\"]', '2026-04-22 16:03:40', NULL, '2026-04-22 16:03:06', '2026-04-22 16:03:40'),
(82, 'App\\Models\\User', 1, 'auth_token', '9af8d9144a2b3f53e62d8ff6646b5dc132029c0e33c402befc84cea75dd2f67d', '[\"*\"]', '2026-04-22 16:21:54', NULL, '2026-04-22 16:21:12', '2026-04-22 16:21:54'),
(83, 'App\\Models\\User', 1, 'auth_token', 'e1c5c97eba78c432a75915129a8e8a249e0f5d5530ab32afa4c567c91340fde2', '[\"*\"]', '2026-04-22 16:30:16', NULL, '2026-04-22 16:30:03', '2026-04-22 16:30:16'),
(84, 'App\\Models\\User', 1, 'auth_token', '2bb4ee9d66d23515c8f5f9c38dd5043bc313e702e72b754ef1202e33859fd9ac', '[\"*\"]', '2026-04-22 16:33:26', NULL, '2026-04-22 16:32:36', '2026-04-22 16:33:26'),
(85, 'App\\Models\\User', 1, 'auth_token', 'cbf4b011f883b93be6f2623316b099eed5b45641bccce7749c005ab115e71e0b', '[\"*\"]', '2026-04-22 16:48:02', NULL, '2026-04-22 16:35:22', '2026-04-22 16:48:02'),
(86, 'App\\Models\\User', 1, 'auth_token', 'aae70ee301919303d235ba5e2cc7c0143c75170cf3381095bfaa6901e4f5a88d', '[\"*\"]', '2026-04-22 16:52:31', NULL, '2026-04-22 16:52:13', '2026-04-22 16:52:31'),
(87, 'App\\Models\\User', 1, 'auth_token', 'c76ba50964f511d59a87851472fdb66bcea3683fdaf3003b772af5956ff74374', '[\"*\"]', '2026-04-22 17:21:11', NULL, '2026-04-22 17:19:49', '2026-04-22 17:21:11'),
(88, 'App\\Models\\User', 1, 'auth_token', '2344ec6e5bad5dcc493fdd33c0605946a97b13d664a5dd4628d33c538cb31ace', '[\"*\"]', '2026-04-22 17:24:08', NULL, '2026-04-22 17:23:51', '2026-04-22 17:24:08'),
(89, 'App\\Models\\User', 1, 'auth_token', '95dd539be7fe7d1a06181ca1a361ee2a721eb699ffd393c8bb775523b228156f', '[\"*\"]', '2026-04-22 17:28:44', NULL, '2026-04-22 17:27:51', '2026-04-22 17:28:44'),
(90, 'App\\Models\\User', 1, 'auth_token', '457a12f0051f4186e58e46ea626693ee74adc9397188a5c4c22dd0ecf737d1ab', '[\"*\"]', '2026-04-22 17:53:11', NULL, '2026-04-22 17:53:06', '2026-04-22 17:53:11'),
(91, 'App\\Models\\User', 1, 'auth_token', '40afcebf44c01197aa48c92b29e8bfb4a85781922171815b81c02311d3c747be', '[\"*\"]', '2026-04-22 17:54:12', NULL, '2026-04-22 17:54:06', '2026-04-22 17:54:12'),
(92, 'App\\Models\\User', 1, 'auth_token', 'b7118106f04157e6746e1581312667a2eb05beebd26de56d15db47a5e93a8860', '[\"*\"]', '2026-04-22 18:01:31', NULL, '2026-04-22 18:01:25', '2026-04-22 18:01:31'),
(93, 'App\\Models\\User', 1, 'auth_token', '7a7b5e2b8a1e557c6e79e6e38c1f7f2da125ac7acbb74468e54f962b37cc75dd', '[\"*\"]', '2026-04-22 18:04:53', NULL, '2026-04-22 18:04:47', '2026-04-22 18:04:53'),
(94, 'App\\Models\\User', 1, 'auth_token', '63ea305bf5f6d12bc9497f89fe214263770c1ab5c41b540b77bda0f1ded88c03', '[\"*\"]', '2026-04-22 18:17:54', NULL, '2026-04-22 18:17:48', '2026-04-22 18:17:54'),
(95, 'App\\Models\\User', 1, 'auth_token', '604ea06b16028d1151cb8cb925b1ab7fdba56389c4b9c8413f09d3a79bebf402', '[\"*\"]', '2026-04-22 18:24:39', NULL, '2026-04-22 18:23:31', '2026-04-22 18:24:39'),
(96, 'App\\Models\\User', 1, 'auth_token', '9e8f167864e20edf50143f1bd0de4a5275d90e58ee808c904d3e275a156e4d7d', '[\"*\"]', '2026-04-22 18:32:08', NULL, '2026-04-22 18:31:10', '2026-04-22 18:32:08'),
(97, 'App\\Models\\User', 1, 'auth_token', '606185f3d198aaf4b2fbef99b4372f8cf41710de1ecc4f3605c6cb0aa2189724', '[\"*\"]', '2026-04-22 18:33:15', NULL, '2026-04-22 18:32:48', '2026-04-22 18:33:15'),
(98, 'App\\Models\\User', 1, 'auth_token', '5740aa917a62792577c1f9081a83a2331131e107dd43801651c774675c349bc7', '[\"*\"]', '2026-04-22 18:39:25', NULL, '2026-04-22 18:37:54', '2026-04-22 18:39:25'),
(99, 'App\\Models\\User', 1, 'auth_token', '863d58453a382c5f21948fb5515b4212d63a1302cd9f6c58a993dabe6a8a49a3', '[\"*\"]', '2026-04-22 18:48:52', NULL, '2026-04-22 18:48:09', '2026-04-22 18:48:52'),
(100, 'App\\Models\\User', 1, 'auth_token', 'b90e2bc44a35d2fa6c7c3812555c39098e37481083175df1bf8e15b8bb1d97ff', '[\"*\"]', '2026-04-22 18:54:29', NULL, '2026-04-22 18:52:17', '2026-04-22 18:54:29'),
(101, 'App\\Models\\User', 1, 'auth_token', '891c2d0eecab81d5ddc0fb7f95801fcf394bfda0c575692571b8c6d3a16bb33e', '[\"*\"]', '2026-04-22 19:02:54', NULL, '2026-04-22 19:01:58', '2026-04-22 19:02:54'),
(102, 'App\\Models\\User', 1, 'auth_token', '7015beb8d63717d8b259841a2803d230e2eee108ab2f81d43d28e6c212a849a9', '[\"*\"]', '2026-04-22 19:12:02', NULL, '2026-04-22 19:11:27', '2026-04-22 19:12:02'),
(103, 'App\\Models\\User', 1, 'auth_token', 'dccd4e9d54136ae160d500e879ca45dd88c7dadf5edcca0b357a06b48bde2987', '[\"*\"]', '2026-04-22 19:15:15', NULL, '2026-04-22 19:14:38', '2026-04-22 19:15:15'),
(104, 'App\\Models\\User', 1, 'auth_token', '3fdea82489e159fe834e248660d232283cb3ee0d44dee6e15df93c50ae48b6e0', '[\"*\"]', '2026-04-22 19:22:47', NULL, '2026-04-22 19:22:08', '2026-04-22 19:22:47'),
(105, 'App\\Models\\User', 1, 'auth_token', 'fc7929379236102eeb9adf800fbc4a314c817aa3961dc11eaa28f8af2c5bdf66', '[\"*\"]', '2026-04-22 19:31:33', NULL, '2026-04-22 19:28:04', '2026-04-22 19:31:33'),
(106, 'App\\Models\\User', 1, 'auth_token', '4e71b4d0c84739a8526445510946b4204ef152fa2a407dc74f80991eb5173f0d', '[\"*\"]', '2026-04-22 19:39:23', NULL, '2026-04-22 19:39:10', '2026-04-22 19:39:23'),
(107, 'App\\Models\\User', 1, 'auth_token', 'b3f07b61face903ac8eb9c3e8d5d7f8c41cd77724aadbb7b09ce8211a6e70c61', '[\"*\"]', '2026-04-22 19:42:50', NULL, '2026-04-22 19:42:41', '2026-04-22 19:42:50'),
(108, 'App\\Models\\User', 1, 'auth_token', 'a32f16c48c16421b78140914032fbed3b3ad7e4fa1717e041e03b1bf7aa5039b', '[\"*\"]', '2026-04-22 19:51:01', NULL, '2026-04-22 19:44:55', '2026-04-22 19:51:01'),
(109, 'App\\Models\\User', 1, 'auth_token', 'ecd0cbf24f2185bfa1725a6fdfd39aab523cb9bf1a5dc9fb3d35b6c479edc948', '[\"*\"]', '2026-04-22 20:00:56', NULL, '2026-04-22 19:52:29', '2026-04-22 20:00:56'),
(110, 'App\\Models\\User', 1, 'auth_token', 'dc2003b769e874dc5ea731ad6f6919729d913b94a4c27f6be6a99bf7841b60b0', '[\"*\"]', '2026-04-22 20:06:30', NULL, '2026-04-22 20:01:42', '2026-04-22 20:06:30'),
(111, 'App\\Models\\User', 1, 'auth_token', 'cfd9a0a9a8992727f0727bca49d0a8a8197c9926f236433134b3bfe42b01047b', '[\"*\"]', '2026-04-22 20:16:45', NULL, '2026-04-22 20:08:25', '2026-04-22 20:16:45'),
(112, 'App\\Models\\User', 1, 'auth_token', 'd89e3c9338c6d6f7adbab83efe214d25fb0727d5d187bf9b10d2440cbd491899', '[\"*\"]', '2026-04-22 20:24:43', NULL, '2026-04-22 20:18:25', '2026-04-22 20:24:43'),
(113, 'App\\Models\\User', 1, 'auth_token', 'f27e51bdb4b891471482ee889b0a42f4369bae26dfc3d837b47dc5d28d48ee6f', '[\"*\"]', '2026-04-23 13:31:28', NULL, '2026-04-23 13:31:18', '2026-04-23 13:31:28'),
(114, 'App\\Models\\User', 1, 'auth_token', 'f595c2fe9bcb414e73ff80cab43d8a4ece35e2b844d2ee931e39e0b9cf14351c', '[\"*\"]', '2026-04-23 13:39:11', NULL, '2026-04-23 13:39:02', '2026-04-23 13:39:11'),
(115, 'App\\Models\\User', 1, 'auth_token', '6b49a19c7a2dc6c78e2217091c09113a3ed0283d9df571c76df5f05b69d35090', '[\"*\"]', '2026-04-23 13:43:58', NULL, '2026-04-23 13:43:50', '2026-04-23 13:43:58'),
(116, 'App\\Models\\User', 1, 'auth_token', '88948cac4838e476f0c89c2179acc60481becd799245f655e2264f4fec648355', '[\"*\"]', '2026-04-23 13:48:22', NULL, '2026-04-23 13:46:35', '2026-04-23 13:48:22'),
(117, 'App\\Models\\User', 1, 'auth_token', 'a14c3ba1975f5acf2e54fb3f8c63557938960ad28f43c78e0a8c837e15633c81', '[\"*\"]', '2026-04-23 13:48:57', NULL, '2026-04-23 13:48:49', '2026-04-23 13:48:57'),
(118, 'App\\Models\\User', 1, 'auth_token', '2fe9fe4dc315b6e7237d7f0136b08b136daad672e7df988c59d3847544ba7f63', '[\"*\"]', '2026-04-23 13:56:11', NULL, '2026-04-23 13:52:15', '2026-04-23 13:56:11'),
(119, 'App\\Models\\User', 1, 'auth_token', '46df44dbc0704ebad7102453b649b79f93ba81077fe94d5b83b04ce394932bea', '[\"*\"]', '2026-04-23 14:05:31', NULL, '2026-04-23 13:56:30', '2026-04-23 14:05:31'),
(120, 'App\\Models\\User', 1, 'auth_token', '8450b97ca51c63eab443d3bcd5ce9d07a6427679643f84b7b4920f91c47e8c9d', '[\"*\"]', '2026-04-23 14:16:04', NULL, '2026-04-23 14:13:32', '2026-04-23 14:16:04'),
(121, 'App\\Models\\User', 1, 'auth_token', 'fda9a7c04cf7986ce2ccb0ee67929cfe9f6583e625ca8ab3eef613c1a0fb80be', '[\"*\"]', '2026-04-23 14:36:30', NULL, '2026-04-23 14:27:47', '2026-04-23 14:36:30'),
(122, 'App\\Models\\User', 1, 'auth_token', 'e2e3db7cd5d675baa4b593d26ded72ed3ab8222bfe0d85b0649fc012300e02c1', '[\"*\"]', '2026-04-23 14:56:30', NULL, '2026-04-23 14:55:44', '2026-04-23 14:56:30'),
(123, 'App\\Models\\User', 1, 'auth_token', 'e192d230af4ee587328fc0904fde1ea43127d36c5136234e5c620946e1c4cd33', '[\"*\"]', '2026-04-23 15:02:48', NULL, '2026-04-23 15:02:16', '2026-04-23 15:02:48'),
(124, 'App\\Models\\User', 1, 'auth_token', '06bceec330122914c376c914eafc32ba490bc15b6ab0442c5fa5f9bc5d855ff0', '[\"*\"]', '2026-04-23 15:07:39', NULL, '2026-04-23 15:07:25', '2026-04-23 15:07:39'),
(125, 'App\\Models\\User', 1, 'auth_token', '696b40c1408efd107cfc98f4eeb830305c0aad51042c4c286ea511922c7c4d77', '[\"*\"]', '2026-04-23 15:13:51', NULL, '2026-04-23 15:11:35', '2026-04-23 15:13:51'),
(126, 'App\\Models\\User', 1, 'auth_token', 'c55921026a07a6683f1b3da8609385232ef3df09b08c63cd18e1238ceb29ac23', '[\"*\"]', '2026-04-23 15:15:18', NULL, '2026-04-23 15:15:04', '2026-04-23 15:15:18'),
(127, 'App\\Models\\User', 1, 'auth_token', '9dac7be42d23a3a519fdb3f9ab46a0ec22d55f6ff4e2dc262e63b8163f51ea83', '[\"*\"]', '2026-04-23 15:23:24', NULL, '2026-04-23 15:23:08', '2026-04-23 15:23:24'),
(128, 'App\\Models\\User', 1, 'auth_token', '8213dd070b3df778a99d38480e1819f57a726bb117b0449309d571776e94c2ba', '[\"*\"]', '2026-04-23 15:31:12', NULL, '2026-04-23 15:31:03', '2026-04-23 15:31:12'),
(129, 'App\\Models\\User', 1, 'auth_token', '8420c7952a9ec6df60f2cbbc5782309f35377f34a47ed1e0b8881fb75cfe021e', '[\"*\"]', '2026-04-23 15:35:40', NULL, '2026-04-23 15:34:48', '2026-04-23 15:35:40'),
(130, 'App\\Models\\User', 1, 'auth_token', '6db290caa47ce6eee09ebed33c02f56122ad48939a7acd0dff696017dc08b8e9', '[\"*\"]', '2026-04-23 15:42:23', NULL, '2026-04-23 15:40:18', '2026-04-23 15:42:23'),
(131, 'App\\Models\\User', 1, 'auth_token', '1258f7ca43af4b3cd22252653653e20fb84d800a113b700ca2f5e42a5a02ff5a', '[\"*\"]', '2026-04-23 18:18:50', NULL, '2026-04-23 18:18:42', '2026-04-23 18:18:50'),
(132, 'App\\Models\\User', 1, 'auth_token', '037d449bca7bf6c546c0b1eccd9c0d2105a1d8655a0b1746fd1b119bf9bfd4ab', '[\"*\"]', '2026-04-23 18:27:35', NULL, '2026-04-23 18:27:33', '2026-04-23 18:27:35'),
(133, 'App\\Models\\User', 1, 'auth_token', '5ee25b5feecd82b26c5c2f5a0ce82c1cb148e887a26bcc213ed37396ea545a92', '[\"*\"]', '2026-04-23 18:36:41', NULL, '2026-04-23 18:36:39', '2026-04-23 18:36:41'),
(134, 'App\\Models\\User', 1, 'auth_token', '3a16ea50bbbb12298759dd7ce1124e088361a2c53892bbbc70c6a8bc7b52f0f4', '[\"*\"]', '2026-04-23 18:39:17', NULL, '2026-04-23 18:39:15', '2026-04-23 18:39:17'),
(135, 'App\\Models\\User', 1, 'auth_token', '21eddbb3d97a91c5f75ec7de162b81d4989e88005417bb0f8fa05512cd93be7e', '[\"*\"]', '2026-04-23 18:42:04', NULL, '2026-04-23 18:42:02', '2026-04-23 18:42:04'),
(136, 'App\\Models\\User', 12, 'auth_token', '81c6b228a35a732e7648b5c8c1c5e911f563a6a55df2ec3915d4befe87fa9ce9', '[\"*\"]', '2026-04-23 18:48:34', NULL, '2026-04-23 18:48:31', '2026-04-23 18:48:34'),
(137, 'App\\Models\\User', 1, 'auth_token', 'b69e7ee6f786fd511d66345135fb219cd766274f3575c91928a08df68b36d440', '[\"*\"]', '2026-04-23 18:48:45', NULL, '2026-04-23 18:48:43', '2026-04-23 18:48:45'),
(138, 'App\\Models\\User', 1, 'auth_token', '1cefe7dbfc37f50dda299f24e5f23b8a8c67290d7aa5c99393c9ac40fb9d2826', '[\"*\"]', '2026-04-23 19:04:35', NULL, '2026-04-23 18:49:41', '2026-04-23 19:04:35'),
(139, 'App\\Models\\User', 1, 'auth_token', '332e6a8d6dd2826308757cf8794f8ced77039728abd47b51281f2a55b53e23a2', '[\"*\"]', '2026-04-23 19:07:31', NULL, '2026-04-23 19:07:29', '2026-04-23 19:07:31'),
(140, 'App\\Models\\User', 1, 'auth_token', '9c5a503ea38da60923990005e51c84ab9d379c5f8ac9bcb38c59b95076febe5e', '[\"*\"]', '2026-04-23 19:11:42', NULL, '2026-04-23 19:11:40', '2026-04-23 19:11:42'),
(141, 'App\\Models\\User', 1, 'auth_token', 'dea6aa2e65881b22eab3efbbad3a55e3d02ff4e9941519d53a42cbe9b3ade207', '[\"*\"]', '2026-04-23 19:18:19', NULL, '2026-04-23 19:17:43', '2026-04-23 19:18:19'),
(142, 'App\\Models\\User', 1, 'auth_token', 'bbd182304c8435d2361c7e80f31055c22500136ef09ff0b4245338814fb8e052', '[\"*\"]', '2026-04-23 19:23:15', NULL, '2026-04-23 19:20:24', '2026-04-23 19:23:15'),
(143, 'App\\Models\\User', 1, 'auth_token', '38a9e251fdc362c125e1b977223c1670f9507e23d5e1423fc672fa1b82b11072', '[\"*\"]', '2026-04-23 19:42:33', NULL, '2026-04-23 19:42:10', '2026-04-23 19:42:33'),
(144, 'App\\Models\\User', 1, 'auth_token', 'a682fc05d9b02e42d76116f635ccf84c49973a80c498f5b9bba567bbc31a528a', '[\"*\"]', '2026-04-23 19:43:58', NULL, '2026-04-23 19:43:55', '2026-04-23 19:43:58'),
(145, 'App\\Models\\User', 1, 'auth_token', '17745364771dde8213ed26aa586c25b56bddd7e923f36da6d5965a03c54f67dd', '[\"*\"]', '2026-04-23 19:45:32', NULL, '2026-04-23 19:45:02', '2026-04-23 19:45:32'),
(146, 'App\\Models\\User', 1, 'auth_token', 'fdc753017364f246931ccc8c40258f9b1a2a715cabcaf9b51a90bc7fd01104df', '[\"*\"]', '2026-04-23 19:48:15', NULL, '2026-04-23 19:47:23', '2026-04-23 19:48:15'),
(147, 'App\\Models\\User', 1, 'auth_token', 'd2220ae5daab5906435543e9d1e5221fc9c3c6a66d2c03bb5d25d33e233233a7', '[\"*\"]', '2026-04-24 13:04:32', NULL, '2026-04-24 13:01:37', '2026-04-24 13:04:32'),
(148, 'App\\Models\\User', 1, 'auth_token', '04378f170e1062971f324479f3a811f6ce9ba8ba56b06994fe7867fa04eb6088', '[\"*\"]', '2026-04-24 13:12:16', NULL, '2026-04-24 13:08:35', '2026-04-24 13:12:16'),
(149, 'App\\Models\\User', 1, 'auth_token', '71fd1ecd7b03b0911f6fcbc5047b78b8fcde5b0556f163701839e8a6fd275ecf', '[\"*\"]', '2026-04-24 13:16:56', NULL, '2026-04-24 13:13:44', '2026-04-24 13:16:56'),
(150, 'App\\Models\\User', 1, 'auth_token', '4683644c16f6ef68091f3fcbfc5445908915e288a537e5dc0c20ff4be2a35e0f', '[\"*\"]', '2026-04-24 13:20:37', NULL, '2026-04-24 13:20:26', '2026-04-24 13:20:37'),
(151, 'App\\Models\\User', 1, 'auth_token', 'af720b2349d824c38d64dd5e6bbc33a2f24a18ab04a113929c868e0a9e170fe0', '[\"*\"]', '2026-04-24 13:28:58', NULL, '2026-04-24 13:26:12', '2026-04-24 13:28:58'),
(152, 'App\\Models\\User', 1, 'auth_token', '0252b5c02bcdfd00e5b8aee4c89119e9a5db8739ecff0b9e537e14fa47a956ca', '[\"*\"]', '2026-04-24 13:44:05', NULL, '2026-04-24 13:32:58', '2026-04-24 13:44:05'),
(153, 'App\\Models\\User', 1, 'auth_token', 'cf459c6e69831f6cf855fd59437ec371ddbcf7968da06d40d232aa5599fba4f3', '[\"*\"]', '2026-04-24 14:34:35', NULL, '2026-04-24 14:34:17', '2026-04-24 14:34:35'),
(154, 'App\\Models\\User', 1, 'auth_token', '83fcfa321dade633de83bb58b565926a6ff0ec96a2e5db9a79e08a17adc42c30', '[\"*\"]', '2026-04-24 15:03:15', NULL, '2026-04-24 14:53:44', '2026-04-24 15:03:15'),
(155, 'App\\Models\\User', 1, 'auth_token', '9c29ba2ba6d5339fd29f8a3be86c0200d7a2aaf41a8988afa7015c40c7807ec9', '[\"*\"]', '2026-04-24 15:20:03', NULL, '2026-04-24 15:13:32', '2026-04-24 15:20:03'),
(156, 'App\\Models\\User', 1, 'auth_token', 'fbba6c47dbf56ac3bbc51c6295e100606b7f10a3ce8f3cc72e6e52d07e2ae5f0', '[\"*\"]', '2026-04-24 15:27:05', NULL, '2026-04-24 15:23:22', '2026-04-24 15:27:05'),
(157, 'App\\Models\\User', 1, 'auth_token', '8e1e145819cce26726c844ecd0461fc4ba1f2e271c864f915a40dcbe82ebb084', '[\"*\"]', '2026-04-24 15:33:25', NULL, '2026-04-24 15:32:05', '2026-04-24 15:33:25'),
(158, 'App\\Models\\User', 1, 'auth_token', 'b82d1ff84905a16cbf89435d35eed1acb1d588aebf27d88907097ad12736aff6', '[\"*\"]', '2026-04-24 15:37:20', NULL, '2026-04-24 15:36:38', '2026-04-24 15:37:20'),
(159, 'App\\Models\\User', 1, 'auth_token', 'b8858f1a39fa208b611ab04325469ca907a8ef39a114ed3914b16be828b9e1d2', '[\"*\"]', '2026-04-24 15:38:03', NULL, '2026-04-24 15:37:53', '2026-04-24 15:38:03'),
(160, 'App\\Models\\User', 1, 'auth_token', '972e3aa9e1db1c1367ae9d7b3950b383353d606045a499ecd8f4416d68a92a5c', '[\"*\"]', '2026-04-24 15:40:39', NULL, '2026-04-24 15:40:31', '2026-04-24 15:40:39'),
(161, 'App\\Models\\User', 1, 'auth_token', '9880def3409bfa5cc7a34a63b5a2990bbbc03f91c32367bb9e4bbe21b6ab0d56', '[\"*\"]', '2026-04-25 09:11:45', NULL, '2026-04-25 08:56:56', '2026-04-25 09:11:45'),
(162, 'App\\Models\\User', 1, 'auth_token', 'fbfc7f5967b6f51ebe5977601b6d9a9883d3c629b8d105dd15c72b8388bb2556', '[\"*\"]', '2026-04-27 13:49:06', NULL, '2026-04-27 13:39:59', '2026-04-27 13:49:06'),
(163, 'App\\Models\\User', 1, 'auth_token', '68913643f91a3a7422f1d0932354c819eb9a99c2466ffc5defdbea2a724593ec', '[\"*\"]', '2026-04-27 16:43:13', NULL, '2026-04-27 16:43:11', '2026-04-27 16:43:13'),
(164, 'App\\Models\\User', 1, 'auth_token', 'a992489cbb2be176b2672ff1a7318eb961bc9364a384aa1ac94eb9b803f2d1d8', '[\"*\"]', '2026-04-27 17:39:04', NULL, '2026-04-27 17:37:39', '2026-04-27 17:39:04'),
(165, 'App\\Models\\User', 1, 'auth_token', '7ae85f90b1266ff2e14c9532cdec2a3ebdae1705e17ac73f9966b20ce1a9c3aa', '[\"*\"]', '2026-04-28 12:24:18', NULL, '2026-04-28 12:22:08', '2026-04-28 12:24:18'),
(166, 'App\\Models\\User', 1, 'auth_token', 'c31a25bfd97d80d588c2aad70902dc2a46c4962aa62a59e4d9c2784f8582137a', '[\"*\"]', '2026-04-28 12:34:11', NULL, '2026-04-28 12:33:14', '2026-04-28 12:34:11'),
(167, 'App\\Models\\User', 1, 'auth_token', '7ed138004f08ece96b14484ff60aa9be183e24adef44bcba89560631ca4bcd0f', '[\"*\"]', '2026-04-28 12:39:47', NULL, '2026-04-28 12:39:37', '2026-04-28 12:39:47'),
(168, 'App\\Models\\User', 1, 'auth_token', '35dd54bf6e140299abaea6c4b8d7538d9c5fe91c74e3f855716f28796fd31048', '[\"*\"]', '2026-04-28 12:40:56', NULL, '2026-04-28 12:40:49', '2026-04-28 12:40:56'),
(169, 'App\\Models\\User', 1, 'auth_token', '563c2a2a08791e5292faa276e165e48c9fd5dc5781d5d79b407c4d42d8d384e1', '[\"*\"]', '2026-04-28 12:44:15', NULL, '2026-04-28 12:44:08', '2026-04-28 12:44:15'),
(170, 'App\\Models\\User', 1, 'auth_token', '7250480a87b617199b2cc8e9372ff74d783daece0540c22cb9e3690a1f318685', '[\"*\"]', '2026-04-28 12:49:33', NULL, '2026-04-28 12:49:23', '2026-04-28 12:49:33'),
(171, 'App\\Models\\User', 1, 'auth_token', '782d29cc7f0ca90a26f803d4983a25f5094769dc9767459c2b3fcd8d842a4669', '[\"*\"]', '2026-04-28 12:53:26', NULL, '2026-04-28 12:53:04', '2026-04-28 12:53:26'),
(172, 'App\\Models\\User', 1, 'auth_token', 'e69de4d01991c0aa21c56717edfae7164a22986538d87437ecce70b0e37496ee', '[\"*\"]', '2026-04-28 12:58:52', NULL, '2026-04-28 12:58:45', '2026-04-28 12:58:52'),
(173, 'App\\Models\\User', 1, 'auth_token', 'e975204d4b2bdf52482b5842671493d936ba36c15dba6a48e046710e59d1b026', '[\"*\"]', '2026-04-28 13:04:51', NULL, '2026-04-28 13:04:13', '2026-04-28 13:04:51'),
(174, 'App\\Models\\User', 1, 'auth_token', 'e7af78145dc174367c21370dee13afe10e9d288e8e9116ba5c7e03845fdd87b9', '[\"*\"]', '2026-04-28 13:08:43', NULL, '2026-04-28 13:08:37', '2026-04-28 13:08:43'),
(175, 'App\\Models\\User', 1, 'auth_token', '18022882f54e48b150efcac27e51a578d233348ecd83cce58ffef6f242af5a9f', '[\"*\"]', '2026-04-28 13:10:28', NULL, '2026-04-28 13:10:22', '2026-04-28 13:10:28'),
(176, 'App\\Models\\User', 1, 'auth_token', '1bc278c47b6d663bf963fe005d93ddf8460d12adab6fdc4f6aec2152de2188d2', '[\"*\"]', '2026-04-28 13:12:09', NULL, '2026-04-28 13:12:02', '2026-04-28 13:12:09'),
(177, 'App\\Models\\User', 1, 'auth_token', '1542851388499efb68ec247918a9f3ccd5c5a229ddf67158a028c12144147912', '[\"*\"]', '2026-04-28 13:13:44', NULL, '2026-04-28 13:13:37', '2026-04-28 13:13:44'),
(178, 'App\\Models\\User', 1, 'auth_token', 'c3b149433b5f79dc506532aa0bf60372efa19f86df9cb61f73339cc9682adb1e', '[\"*\"]', '2026-04-28 13:15:18', NULL, '2026-04-28 13:14:25', '2026-04-28 13:15:18'),
(179, 'App\\Models\\User', 1, 'auth_token', '5d446028aa5d3eb0e466fd94c9b74f27f90d9dba51ca2e4a412294f58019aa8a', '[\"*\"]', '2026-04-28 13:18:23', NULL, '2026-04-28 13:18:13', '2026-04-28 13:18:23'),
(180, 'App\\Models\\User', 1, 'auth_token', 'be6fb6929f07372ae34e619d2f05dd7f6e491014a42af01a7a7547b11c19d314', '[\"*\"]', '2026-04-28 13:22:15', NULL, '2026-04-28 13:21:32', '2026-04-28 13:22:15'),
(181, 'App\\Models\\User', 1, 'auth_token', '5a04f95f3eb60f2f9cf198b8427f5d530e2896446114e47580324ae06c7cc920', '[\"*\"]', '2026-04-28 17:42:02', NULL, '2026-04-28 17:41:36', '2026-04-28 17:42:02'),
(182, 'App\\Models\\User', 1, 'auth_token', '60e859206597dd6ca73458a2f4b04181c5a13eb0f4bf379d030682ba0ca9a982', '[\"*\"]', '2026-04-28 17:54:31', NULL, '2026-04-28 17:50:31', '2026-04-28 17:54:31'),
(183, 'App\\Models\\User', 1, 'auth_token', 'fcdcddda21406ad445e28de28f656d53d6d30e3e5c600b59c4d783268afd47cc', '[\"*\"]', '2026-04-28 18:08:47', NULL, '2026-04-28 18:06:56', '2026-04-28 18:08:47'),
(184, 'App\\Models\\User', 1, 'auth_token', 'f11c6c37373eb3ce0f785c0dd8e6bae102d5add96af7074b8f9d2c7454fe8988', '[\"*\"]', '2026-04-28 18:10:01', NULL, '2026-04-28 18:09:59', '2026-04-28 18:10:01'),
(185, 'App\\Models\\User', 1, 'auth_token', '608ecae9234f65cff58c66f8df2a6e798ca2c40dc2b83df7e2f3fa5e4c034500', '[\"*\"]', '2026-04-28 18:20:50', NULL, '2026-04-28 18:20:48', '2026-04-28 18:20:50'),
(186, 'App\\Models\\User', 1, 'auth_token', '030eee0574a8cb1b1a4f66a019e1981f82be8bcb03da94b4f416ce02b6b92dd6', '[\"*\"]', '2026-04-28 18:23:42', NULL, '2026-04-28 18:23:03', '2026-04-28 18:23:42');

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `period` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  `guests` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `table_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`id`, `customer_id`, `date`, `period`, `end_time`, `guests`, `created_at`, `updated_at`, `deleted_at`, `table_id`) VALUES
(1, 12, '2026-04-14', '2026-04-14 16:00:00', '2026-04-14 18:00:00', 4, '2026-04-14 13:27:58', '2026-04-14 14:23:41', '2026-04-14 14:23:41', NULL),
(2, 12, '2026-04-14', '2026-04-14 18:00:00', '2026-04-14 20:00:00', 3, '2026-04-14 14:24:24', '2026-04-14 14:24:24', NULL, NULL),
(3, 12, '2026-04-15', '2026-04-15 16:00:00', '2026-04-15 18:00:00', 2, '2026-04-15 13:23:37', '2026-04-15 13:23:37', NULL, NULL),
(4, 12, '2026-04-16', '2026-04-16 16:00:00', '2026-04-16 18:00:00', 5, '2026-04-16 13:17:32', '2026-04-16 13:17:32', NULL, NULL),
(5, 12, '2026-04-21', '2026-04-21 14:00:00', '2026-04-21 16:00:00', 3, '2026-04-21 11:11:20', '2026-04-21 11:11:20', NULL, NULL),
(6, 12, '2026-04-23', '2026-04-23 16:00:00', '2026-04-23 18:00:00', 3, '2026-04-23 13:30:56', '2026-04-23 13:46:49', '2026-04-23 13:46:49', NULL),
(7, 12, '2026-04-23', '2026-04-23 16:00:00', '2026-04-23 18:00:00', 3, '2026-04-23 13:48:08', '2026-04-23 13:55:11', '2026-04-23 13:55:11', NULL),
(8, 12, '2026-04-23', '2026-04-23 16:00:00', '2026-04-23 18:00:00', 3, '2026-04-23 13:55:29', '2026-04-23 14:00:02', '2026-04-23 14:00:02', NULL),
(9, 12, '2026-04-23', '2026-04-23 18:00:00', '2026-04-23 20:00:00', 3, '2026-04-23 14:00:27', '2026-04-23 14:03:31', '2026-04-23 14:03:31', NULL),
(10, 12, '2026-04-23', '2026-04-23 18:00:00', '2026-04-23 20:00:00', 3, '2026-04-23 14:03:52', '2026-04-23 14:14:17', '2026-04-23 14:14:17', NULL),
(11, 12, '2026-04-23', '2026-04-23 18:00:00', '2026-04-23 20:00:00', 3, '2026-04-23 14:14:28', '2026-04-23 14:16:04', '2026-04-23 14:16:04', NULL),
(12, 12, '2026-04-23', '2026-04-23 18:00:00', '2026-04-23 20:00:00', 4, '2026-04-23 14:16:36', '2026-04-23 14:27:58', '2026-04-23 14:27:58', NULL),
(13, 12, '2026-04-23', '2026-04-23 18:00:00', '2026-04-23 20:00:00', 4, '2026-04-23 14:29:15', '2026-04-23 14:32:07', '2026-04-23 14:32:07', 7),
(14, 12, '2026-04-23', '2026-04-23 18:00:00', '2026-04-23 20:00:00', 2, '2026-04-23 14:36:09', '2026-04-23 15:40:39', '2026-04-23 15:40:39', 2),
(15, 12, '2026-04-24', '2026-04-24 16:00:00', '2026-04-24 18:00:00', 4, '2026-04-24 13:34:33', '2026-04-24 13:44:00', '2026-04-24 13:44:00', 5),
(16, 12, '2026-04-24', '2026-04-24 18:00:00', '2026-04-24 20:00:00', 4, '2026-04-24 14:18:21', '2026-04-24 14:34:31', '2026-04-24 14:34:31', 5),
(17, 12, '2026-04-24', '2026-04-24 18:00:00', '2026-04-24 20:00:00', 2, '2026-04-24 14:52:40', '2026-04-24 14:58:57', '2026-04-24 14:58:57', 1),
(18, 12, '2026-04-25', '2026-04-25 14:00:00', '2026-04-25 16:00:00', 4, '2026-04-24 14:59:14', '2026-04-24 15:26:00', '2026-04-24 15:26:00', 6),
(19, 12, '2026-04-24', '2026-04-24 18:00:00', '2026-04-24 20:00:00', 2, '2026-04-24 15:26:17', '2026-04-24 15:32:17', '2026-04-24 15:32:17', 1),
(20, 13, '2026-04-24', '2026-04-24 18:00:00', '2026-04-24 20:00:00', 2, '2026-04-24 15:26:48', '2026-04-24 15:32:22', '2026-04-24 15:32:22', 1),
(21, 13, '2026-04-24', '2026-04-24 18:00:00', '2026-04-24 20:00:00', 2, '2026-04-24 15:32:34', '2026-04-24 15:32:34', NULL, 1),
(22, 12, '2026-04-24', '2026-04-24 18:00:00', '2026-04-24 20:00:00', 2, '2026-04-24 15:32:56', '2026-04-24 15:32:56', NULL, 2),
(23, 12, '2026-04-27', '2026-04-27 20:00:00', '2026-04-27 22:00:00', 2, '2026-04-27 17:37:10', '2026-04-27 17:37:10', NULL, 1),
(24, 13, '2026-04-28', '2026-04-28 12:00:00', '2026-04-28 14:00:00', 4, '2026-04-27 17:38:30', '2026-04-27 17:38:30', NULL, 5),
(25, 13, '2026-04-28', '2026-04-28 16:00:00', '2026-04-28 18:00:00', 2, '2026-04-28 13:14:04', '2026-04-28 13:14:04', NULL, 1),
(26, 12, '2026-04-28', '2026-04-28 20:00:00', '2026-04-28 22:00:00', 8, '2026-04-28 17:52:17', '2026-04-28 17:54:27', '2026-04-28 17:54:27', 10);

-- --------------------------------------------------------

--
-- Table structure for table `restaurant_tables`
--

CREATE TABLE `restaurant_tables` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `table_number` int(11) NOT NULL,
  `capacity` int(11) NOT NULL,
  `status` enum('free','occupied','reserved') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `restaurant_tables`
--

INSERT INTO `restaurant_tables` (`id`, `table_number`, `capacity`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 'free', '2026-04-22 14:18:36', '2026-04-25 09:11:39'),
(2, 2, 2, 'free', '2026-04-22 14:18:36', '2026-04-28 13:22:04'),
(3, 3, 3, 'free', '2026-04-22 14:18:36', '2026-04-22 19:29:37'),
(4, 4, 3, 'free', '2026-04-22 14:18:36', '2026-04-22 20:22:02'),
(5, 5, 4, 'free', '2026-04-22 14:18:36', '2026-04-28 12:24:11'),
(6, 6, 4, 'free', '2026-04-22 14:18:36', '2026-04-22 14:18:36'),
(7, 7, 4, 'free', '2026-04-22 14:18:36', '2026-04-24 15:25:14'),
(8, 8, 6, 'free', '2026-04-22 14:18:36', '2026-04-28 18:08:41'),
(9, 9, 6, 'free', '2026-04-22 14:18:36', '2026-04-24 15:03:09'),
(10, 10, 8, 'free', '2026-04-22 14:18:36', '2026-04-23 15:42:18');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('kckL5VtmjLj16Nj26KBSwwTRsfZGvOmw4R0FpeX2', 12, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiaDVCVE84TE1mSlJZaFRya0NJM0pIMThTU1puTnBRckVCN09WNHNLUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9yZXNlcnZhdGlvbnMiO3M6NToicm91dGUiO3M6MTI6InJlc2VydmF0aW9ucyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjEyO3M6NDoiYXV0aCI7YToxOntzOjIxOiJwYXNzd29yZF9jb25maXJtZWRfYXQiO2k6MTc3NzM5ODY5NDt9fQ==', 1777402796),
('QWtP7b9kyDWPJ015MVxMkph5oOfOj80BUhTW5I2o', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGdzRGk0YzBMNXkzUlVCWnRIMDVjd012alo0QzFFQTFoU2ZLbjhGQiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7czo3OiJ3ZWxjb21lIjt9fQ==', 1777311515),
('SK1FJXVqGwCKn8geUiNORUs6Cr672RWYmwrBp08t', 13, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiZGRvQnBkOTdITXd3bDVxUVMzVzNlU3Vzd3cwTktPTUlCOUFLb0xaeSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9yZXNlcnZhdGlvbnMiO3M6NToicm91dGUiO3M6MTI6InJlc2VydmF0aW9ucyI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjEzO3M6NDoiYXV0aCI7YToxOntzOjIxOiJwYXNzd29yZF9jb25maXJtZWRfYXQiO2k6MTc3NzM3ODk5MDt9fQ==', 1777382044);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT 0,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `is_admin`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', NULL, '$2y$12$MEMk.JD5G00Un8X6AkKHBuPDdcsaOzvtIDBbsCToL5ExX5d/WP8ZG', 1, NULL, '2026-03-24 11:17:37', '2026-03-24 11:17:37'),
(3, 'Myron McKenzi', 'myron.mckenzie@gmail.com', '2026-03-24 11:17:38', '$2y$12$oKKUWXoBpB/XcKV/X7m/WuIWDpfAw3MXNc.Rs14hhUNiA0Cntd1Ly', 0, 'i3OFU6r7of', '2026-03-24 11:17:38', '2026-04-28 12:53:22'),
(4, 'Mr. Lonny Block V', 'cronin.darrion@example.com', '2026-03-24 11:17:38', '$2y$12$oKKUWXoBpB/XcKV/X7m/WuIWDpfAw3MXNc.Rs14hhUNiA0Cntd1Ly', 0, '0HuMGeHDi7', '2026-03-24 11:17:38', '2026-03-24 11:17:38'),
(5, 'Rahsaan Ryan', 'jwest@example.net', '2026-03-24 11:17:38', '$2y$12$oKKUWXoBpB/XcKV/X7m/WuIWDpfAw3MXNc.Rs14hhUNiA0Cntd1Ly', 0, 'h46xlLISSG', '2026-03-24 11:17:38', '2026-03-24 11:17:38'),
(6, 'Cordelia Padberg', 'fernando.bayer@example.net', '2026-03-24 11:17:38', '$2y$12$oKKUWXoBpB/XcKV/X7m/WuIWDpfAw3MXNc.Rs14hhUNiA0Cntd1Ly', 0, 'z0ZRX10VVf', '2026-03-24 11:17:38', '2026-03-24 11:17:38'),
(7, 'Prof. Santa Champlin', 'rlowe@example.com', '2026-03-24 11:17:38', '$2y$12$oKKUWXoBpB/XcKV/X7m/WuIWDpfAw3MXNc.Rs14hhUNiA0Cntd1Ly', 0, 'RfpyBFXlu5', '2026-03-24 11:17:38', '2026-03-24 11:17:38'),
(8, 'Yvonne Balistreri', 'eloisa.kshlerin@example.org', '2026-03-24 11:17:38', '$2y$12$oKKUWXoBpB/XcKV/X7m/WuIWDpfAw3MXNc.Rs14hhUNiA0Cntd1Ly', 0, 'euJ2yfyC5g', '2026-03-24 11:17:38', '2026-03-24 11:17:38'),
(9, 'Joy Nienow', 'qnitzsche@example.net', '2026-03-24 11:17:38', '$2y$12$oKKUWXoBpB/XcKV/X7m/WuIWDpfAw3MXNc.Rs14hhUNiA0Cntd1Ly', 0, 'mPbmAuhCXh', '2026-03-24 11:17:38', '2026-03-24 11:17:38'),
(12, 'Tamás Vittay', 'mv.tamas.attila@gmail.com', '2026-03-24 11:17:39', '$2y$12$oKKUWXoBpB/XcKV/X7m/WuIWDpfAw3MXNc.Rs14hhUNiA0Cntd1Ly', 0, 'cy5jcCZbiR9riAJrrXaZbzfE4V1Fsnz8sslqsjBufVO0FmGpPYqYq3XiWDgr', '2026-03-24 11:17:39', '2026-03-24 11:17:39'),
(13, 'asd', 'asd@gmail.com', NULL, '$2y$12$9i/qAP.f9e/09BP4IWwd3u0l9w5tvS6Pf2D/xx4qGXuUUWtu8wi1W', 0, NULL, '2026-04-15 14:30:49', '2026-04-15 14:30:49');

-- --------------------------------------------------------

--
-- Table structure for table `workers`
--

CREATE TABLE `workers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `worker_data_id` bigint(20) UNSIGNED DEFAULT NULL,
  `worker_contact_id` bigint(20) UNSIGNED DEFAULT NULL,
  `schedule_id` bigint(20) UNSIGNED DEFAULT NULL,
  `job_title_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `workers`
--

INSERT INTO `workers` (`id`, `worker_data_id`, `worker_contact_id`, `schedule_id`, `job_title_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 1, 1, '2026-03-24 11:17:39', '2026-04-08 12:34:06', '2026-04-08 12:34:06'),
(2, 2, 2, 2, 2, '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(3, 3, 3, 3, 3, '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(4, 4, 4, 4, 4, '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(5, 5, 5, 5, 5, '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(6, 6, 6, 6, 6, '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(7, 7, 7, 7, 7, '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(8, 8, 8, 8, 8, '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(9, 9, 9, 9, 9, '2026-03-24 11:17:39', '2026-04-06 09:59:38', '2026-04-06 09:59:38'),
(10, 10, 10, 10, 10, '2026-03-24 11:17:39', '2026-04-06 09:47:53', '2026-04-06 09:47:53'),
(11, 11, 11, 11, 11, '2026-04-06 10:24:57', '2026-04-06 10:31:27', '2026-04-06 10:31:27'),
(12, 12, 12, 12, 12, '2026-04-06 10:33:20', '2026-04-06 10:33:20', NULL),
(13, 13, 13, 13, 13, '2026-04-08 12:35:12', '2026-04-24 15:15:51', '2026-04-24 15:15:51'),
(14, 14, 14, 14, 14, '2026-04-24 15:16:52', '2026-04-24 15:16:52', NULL),
(15, 15, 15, 15, 15, '2026-04-27 13:49:03', '2026-04-27 13:49:03', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `worker_contacts`
--

CREATE TABLE `worker_contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `worker_email` varchar(255) NOT NULL,
  `worker_phone_num` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `worker_contacts`
--

INSERT INTO `worker_contacts` (`id`, `worker_email`, `worker_phone_num`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'körte@nader.net_deleted_1775658846', '+1.254.923.1122', '2026-03-24 11:17:39', '2026-04-08 12:34:06', '2026-04-08 12:34:06'),
(2, 'peto.andras@grant.com', '+1-267-310-4299', '2026-03-24 11:17:39', '2026-04-27 13:43:52', NULL),
(3, 'szabo.lili@powlowski.com', '+1 (513) 810-8682', '2026-03-24 11:17:39', '2026-04-27 13:45:02', NULL),
(4, 'bagoly.ferenc@lebsack.info', '325.421.6262', '2026-03-24 11:17:39', '2026-04-27 13:46:18', NULL),
(5, 'tatar.fanni@gmail.com', '+1-848-761-1244', '2026-03-24 11:17:39', '2026-04-27 13:47:25', NULL),
(6, 'kovacs.emese@hotmail.com', '+1.484.805.0498', '2026-03-24 11:17:39', '2026-04-27 13:42:47', NULL),
(7, 'nagy.peter@hotmail.com', '1-704-203-6666', '2026-03-24 11:17:39', '2026-04-27 13:41:51', NULL),
(8, 'kis.orsolya@gmail.com', '+1-220-567-2222', '2026-03-24 11:17:39', '2026-04-27 13:41:16', NULL),
(9, 'ggleason@huels.com_deleted_1775476778', '+1.760.536.9623', '2026-03-24 11:17:39', '2026-04-06 09:59:38', '2026-04-06 09:59:38'),
(10, 'hickle.angelica@hotmail.com_deleted_1775476073', '(838) 500-9316', '2026-03-24 11:17:39', '2026-04-06 09:47:53', '2026-04-06 09:47:53'),
(11, 'proba.dolgozo@gmail.com_deleted_1775478687', '+360063792', '2026-04-06 10:24:57', '2026-04-06 10:31:27', '2026-04-06 10:31:27'),
(12, 'balogh.geza@gmail.com', '+366033792', '2026-04-06 10:33:20', '2026-04-06 10:33:20', NULL),
(13, 'banan@gmail.com_deleted_1777043751', '+36600000000', '2026-04-08 12:35:12', '2026-04-24 15:15:51', '2026-04-24 15:15:51'),
(14, 'nagy.janos@gmail.com', '+36308888888', '2026-04-24 15:16:52', '2026-04-24 15:16:52', NULL),
(15, 'vasadi.milan@gmail.com', '+36300000001', '2026-04-27 13:49:03', '2026-04-27 13:49:03', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `worker_data`
--

CREATE TABLE `worker_data` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `worker_gender` enum('male','female','other') NOT NULL,
  `worker_name` varchar(255) NOT NULL,
  `worker_age` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `worker_data`
--

INSERT INTO `worker_data` (`id`, `worker_gender`, `worker_name`, `worker_age`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'female', 'Körte', 5, '2026-03-24 11:17:39', '2026-04-08 12:34:06', '2026-04-08 12:34:06'),
(2, 'male', 'Pető András', 28, '2026-03-24 11:17:39', '2026-04-27 13:43:52', NULL),
(3, 'female', 'Szabó Lili', 25, '2026-03-24 11:17:39', '2026-04-27 13:45:02', NULL),
(4, 'male', 'Bagoly Ferenc', 41, '2026-03-24 11:17:39', '2026-04-27 13:46:18', NULL),
(5, 'female', 'Tatár Fanni', 21, '2026-03-24 11:17:39', '2026-04-27 13:47:25', NULL),
(6, 'female', 'Kovács Emese', 44, '2026-03-24 11:17:39', '2026-04-27 13:42:47', NULL),
(7, 'male', 'Nagy Péter', 22, '2026-03-24 11:17:39', '2026-04-27 13:41:51', NULL),
(8, 'female', 'Kis Orsolya', 37, '2026-03-24 11:17:39', '2026-04-27 13:41:16', NULL),
(9, 'other', 'Nico Hane', 61, '2026-03-24 11:17:39', '2026-04-06 09:59:38', '2026-04-06 09:59:38'),
(10, 'male', 'Ernesto Donnelly', 96, '2026-03-24 11:17:39', '2026-04-06 09:47:53', '2026-04-06 09:47:53'),
(11, 'other', 'Próba Dolgozó', 99, '2026-04-06 10:24:57', '2026-04-06 10:31:27', '2026-04-06 10:31:27'),
(12, 'male', 'Balogh Géza', 45, '2026-04-06 10:33:20', '2026-04-06 10:33:20', NULL),
(13, 'male', 'Banán', 11, '2026-04-08 12:35:12', '2026-04-24 15:15:51', '2026-04-24 15:15:51'),
(14, 'male', 'Nagy János', 45, '2026-04-24 15:16:52', '2026-04-24 15:16:52', NULL),
(15, 'other', 'Vasadi Milán', 31, '2026-04-27 13:49:03', '2026-04-27 13:49:03', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `worker_job_titles`
--

CREATE TABLE `worker_job_titles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` enum('cashier','cleaner','cook','waiter') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `worker_job_titles`
--

INSERT INTO `worker_job_titles` (`id`, `title`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'cook', '2026-03-24 11:17:39', '2026-04-08 12:34:06', '2026-04-08 12:34:06'),
(2, 'cleaner', '2026-03-24 11:17:39', '2026-04-27 13:43:52', NULL),
(3, 'cook', '2026-03-24 11:17:39', '2026-04-27 13:45:02', NULL),
(4, 'cook', '2026-03-24 11:17:39', '2026-04-27 13:46:18', NULL),
(5, 'waiter', '2026-03-24 11:17:39', '2026-04-27 13:47:25', NULL),
(6, 'cook', '2026-03-24 11:17:39', '2026-04-27 13:42:47', NULL),
(7, 'waiter', '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(8, 'waiter', '2026-03-24 11:17:39', '2026-04-06 10:22:13', NULL),
(9, 'cook', '2026-03-24 11:17:39', '2026-04-06 09:59:38', '2026-04-06 09:59:38'),
(10, 'cleaner', '2026-03-24 11:17:39', '2026-04-06 09:47:53', '2026-04-06 09:47:53'),
(11, 'waiter', '2026-04-06 10:24:57', '2026-04-06 10:31:27', '2026-04-06 10:31:27'),
(12, 'cook', '2026-04-06 10:33:20', '2026-04-06 10:33:20', NULL),
(13, 'cleaner', '2026-04-08 12:35:12', '2026-04-24 15:15:51', '2026-04-24 15:15:51'),
(14, 'cleaner', '2026-04-24 15:16:52', '2026-04-24 15:16:52', NULL),
(15, 'waiter', '2026-04-27 13:49:03', '2026-04-27 13:49:03', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `worker_schedules`
--

CREATE TABLE `worker_schedules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shift` enum('morning','evening') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `worker_schedules`
--

INSERT INTO `worker_schedules` (`id`, `shift`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'evening', '2026-03-24 11:17:39', '2026-04-08 12:34:06', '2026-04-08 12:34:06'),
(2, 'morning', '2026-03-24 11:17:39', '2026-04-24 15:15:32', NULL),
(3, 'morning', '2026-03-24 11:17:39', '2026-04-27 13:45:02', NULL),
(4, 'morning', '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(5, 'morning', '2026-03-24 11:17:39', '2026-04-27 13:47:25', NULL),
(6, 'evening', '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(7, 'evening', '2026-03-24 11:17:39', '2026-03-24 11:17:39', NULL),
(8, 'evening', '2026-03-24 11:17:39', '2026-04-08 10:10:17', NULL),
(9, 'morning', '2026-03-24 11:17:39', '2026-04-06 09:59:38', '2026-04-06 09:59:38'),
(10, 'evening', '2026-03-24 11:17:39', '2026-04-06 09:47:53', '2026-04-06 09:47:53'),
(11, 'evening', '2026-04-06 10:24:57', '2026-04-06 10:31:27', '2026-04-06 10:31:27'),
(12, 'evening', '2026-04-06 10:33:20', '2026-04-06 10:33:20', NULL),
(13, 'morning', '2026-04-08 12:35:12', '2026-04-24 15:15:51', '2026-04-24 15:15:51'),
(14, 'evening', '2026-04-24 15:16:52', '2026-04-24 15:16:52', NULL),
(15, 'morning', '2026-04-27 13:49:03', '2026-04-27 13:49:03', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customers_cust_data_id_foreign` (`cust_data_id`),
  ADD KEY `customers_membership_id_foreign` (`membership_id`),
  ADD KEY `customers_cust_contact_id_foreign` (`cust_contact_id`),
  ADD KEY `customers_user_id_foreign` (`user_id`);

--
-- Indexes for table `cust_contacts`
--
ALTER TABLE `cust_contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cust_data`
--
ALTER TABLE `cust_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cust_memberships`
--
ALTER TABLE `cust_memberships`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `food`
--
ALTER TABLE `food`
  ADD PRIMARY KEY (`id`),
  ADD KEY `food_category_id_foreign` (`category_id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_table_id_foreign` (`table_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_food_id_foreign` (`food_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reservations_customer_id_foreign` (`customer_id`),
  ADD KEY `reservations_table_id_foreign` (`table_id`);

--
-- Indexes for table `restaurant_tables`
--
ALTER TABLE `restaurant_tables`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `restaurant_tables_table_number_unique` (`table_number`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `workers`
--
ALTER TABLE `workers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `workers_worker_data_id_foreign` (`worker_data_id`),
  ADD KEY `workers_worker_contact_id_foreign` (`worker_contact_id`),
  ADD KEY `workers_schedule_id_foreign` (`schedule_id`),
  ADD KEY `workers_job_title_id_foreign` (`job_title_id`);

--
-- Indexes for table `worker_contacts`
--
ALTER TABLE `worker_contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `worker_data`
--
ALTER TABLE `worker_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `worker_job_titles`
--
ALTER TABLE `worker_job_titles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `worker_schedules`
--
ALTER TABLE `worker_schedules`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `cust_contacts`
--
ALTER TABLE `cust_contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `cust_data`
--
ALTER TABLE `cust_data`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `cust_memberships`
--
ALTER TABLE `cust_memberships`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `food`
--
ALTER TABLE `food`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=187;

--
-- AUTO_INCREMENT for table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `restaurant_tables`
--
ALTER TABLE `restaurant_tables`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `workers`
--
ALTER TABLE `workers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `worker_contacts`
--
ALTER TABLE `worker_contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `worker_data`
--
ALTER TABLE `worker_data`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `worker_job_titles`
--
ALTER TABLE `worker_job_titles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `worker_schedules`
--
ALTER TABLE `worker_schedules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_cust_contact_id_foreign` FOREIGN KEY (`cust_contact_id`) REFERENCES `cust_contacts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `customers_cust_data_id_foreign` FOREIGN KEY (`cust_data_id`) REFERENCES `cust_data` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `customers_membership_id_foreign` FOREIGN KEY (`membership_id`) REFERENCES `cust_memberships` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `customers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `food`
--
ALTER TABLE `food`
  ADD CONSTRAINT `food_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_table_id_foreign` FOREIGN KEY (`table_id`) REFERENCES `restaurant_tables` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_food_id_foreign` FOREIGN KEY (`food_id`) REFERENCES `food` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `reservations_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reservations_table_id_foreign` FOREIGN KEY (`table_id`) REFERENCES `restaurant_tables` (`id`);

--
-- Constraints for table `workers`
--
ALTER TABLE `workers`
  ADD CONSTRAINT `workers_job_title_id_foreign` FOREIGN KEY (`job_title_id`) REFERENCES `worker_job_titles` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `workers_schedule_id_foreign` FOREIGN KEY (`schedule_id`) REFERENCES `worker_schedules` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `workers_worker_contact_id_foreign` FOREIGN KEY (`worker_contact_id`) REFERENCES `worker_contacts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `workers_worker_data_id_foreign` FOREIGN KEY (`worker_data_id`) REFERENCES `worker_data` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
