-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jan 08, 2026 at 02:01 AM
-- Server version: 8.4.7
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dbackend`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_groups_users`
--

DROP TABLE IF EXISTS `auth_groups_users`;
CREATE TABLE IF NOT EXISTS `auth_groups_users` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `group` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `auth_groups_users_user_id_foreign` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_groups_users`
--

INSERT INTO `auth_groups_users` (`id`, `user_id`, `group`, `created_at`) VALUES
(1, 1, 'admin', '2025-12-26 18:11:47'),
(2, 2, 'admin', '2025-12-26 18:40:05'),
(3, 4, 'user', '2025-12-26 19:13:49'),
(31, 39, 'user', '2025-12-30 16:34:25'),
(33, 41, 'admin', '2025-12-30 16:36:54'),
(35, 43, 'user', '2025-12-31 10:42:26'),
(36, 44, 'user', '2025-12-31 10:51:14'),
(37, 46, 'user', '2026-01-01 18:18:42'),
(38, 47, 'user', '2026-01-01 19:22:37'),
(39, 48, 'user', '2026-01-01 19:23:47'),
(40, 49, 'user', '2026-01-01 19:53:50'),
(41, 50, 'user', '2026-01-01 22:03:57'),
(42, 51, 'user', '2026-01-01 22:10:04'),
(43, 52, 'user', '2026-01-01 23:00:41'),
(44, 53, 'user', '2026-01-01 23:06:25'),
(45, 54, 'user', '2026-01-02 09:23:50'),
(46, 55, 'admin', '2026-01-02 20:42:30');

-- --------------------------------------------------------

--
-- Table structure for table `auth_identities`
--

DROP TABLE IF EXISTS `auth_identities`;
CREATE TABLE IF NOT EXISTS `auth_identities` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `secret` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `secret2` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `expires` datetime DEFAULT NULL,
  `extra` text COLLATE utf8mb4_general_ci,
  `force_reset` tinyint(1) NOT NULL DEFAULT '0',
  `last_used_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `type_secret` (`type`,`secret`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_identities`
--

INSERT INTO `auth_identities` (`id`, `user_id`, `type`, `name`, `secret`, `secret2`, `expires`, `extra`, `force_reset`, `last_used_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'email_password', NULL, 'admin@gmail.com', '$2y$12$i53oHWFqFflh2vahh9aM/OECTWQDPOMRt8USoBjW8mV5qfE94Mp.S', NULL, NULL, 0, '2026-01-07 17:47:35', '2025-12-26 18:11:47', '2026-01-07 17:47:35'),
(2, 2, 'email_password', NULL, 'torresorlando947@gmail.com', '$2y$12$t3fkhoOXtv6LyEUu1psxlOL19LOWg.nkGQ2WOhuLruh1yLg0hkPra', NULL, NULL, 0, NULL, '2025-12-26 18:40:04', '2025-12-26 18:40:05'),
(4, 4, 'email_password', NULL, 'tt1@gmail.com', '$2y$12$Do6.Gl7iAN9DAs16Z4C//.q/wKsGEiVgF0A7SZStw3o2ctApHbrMS', NULL, NULL, 0, NULL, '2025-12-26 19:13:48', '2025-12-26 19:13:49'),
(35, 39, 'email_password', NULL, 'jr@gmail.com', '$2y$12$5YHFdcY4Pd6cHphdX1pXNuOAJyV2Z6Kr0EvvsyufenkZU4Bz4ZSJe', NULL, NULL, 0, '2026-01-07 18:41:52', '2025-12-30 16:34:24', '2026-01-07 18:41:52'),
(37, 41, 'email_password', NULL, 'ajs@gmail.com', '$2y$12$MrvTkzmrrQxXT7acHZFDAOBFx8pN.AkXil/1eDLabg8YKl4kSMNl.', NULL, NULL, 0, '2026-01-05 00:06:12', '2025-12-30 16:36:53', '2026-01-05 00:06:12'),
(39, 43, 'email_password', NULL, 'nq@gmail.com', '$2y$12$bYQ/FEKo/XAjNnvuysxdLOQZJqcpE6A9tgEk7Ner/Ab9f91TC8YiC', NULL, NULL, 0, NULL, '2025-12-31 10:42:25', '2025-12-31 10:42:26'),
(40, 44, 'email_password', NULL, 'kr@gmail.com', '$2y$12$y4sQiM1A8N5UMtXP8AsLA./S.8BW9fi6cH8Q5B1xKVyMQ0pIvGeAy', NULL, NULL, 0, NULL, '2025-12-31 10:51:12', '2025-12-31 10:51:14'),
(41, 46, 'email_password', NULL, 'Carloscolina@gmail.com', '$2y$12$MKDGVllGqaY0JYtBi5/wvuAr8/5n4icoxq0siL0.B2ax56tDKnxTe', NULL, NULL, 0, NULL, '2026-01-01 18:18:41', '2026-01-01 18:21:58'),
(42, 47, 'email_password', NULL, 'paulking@gmail.com', '$2y$12$vVioUbL51b8QVgOOHqmZKOyJG.CJaTp.QctOWtn8n863Bo9MMAfGu', NULL, NULL, 0, NULL, '2026-01-01 19:22:36', '2026-01-01 19:22:37'),
(43, 48, 'email_password', NULL, 'pz@gmail.com', '$2y$12$pY2INtNdFsdcIC8FVOyKY.TZfekKklQp7UTcTfb.jfwrGN8Wps.7i', NULL, NULL, 0, NULL, '2026-01-01 19:23:46', '2026-01-01 19:23:47'),
(44, 49, 'email_password', NULL, 'Mobile@gmail.com', '$2y$12$FceNVYuQaFW.O/qG3JkOpuFQAAdKwbB9iQZbKs9cS1EkTq9oS4nhy', NULL, NULL, 0, NULL, '2026-01-01 19:53:49', '2026-01-01 19:53:50'),
(45, 50, 'email_password', NULL, 'jp@gmail.com', '$2y$12$ouiGTkjCjjiwlgD.TEH8Ae0XBL1cWqirbtRVa5NWWSvxS24FnV1oO', NULL, NULL, 0, NULL, '2026-01-01 22:03:55', '2026-01-01 22:03:57'),
(46, 51, 'email_password', NULL, 'jpppp@gmail.com', '$2y$12$VOYScXA1f91BEh5WTrORIOnXWsGHKJ6BCaqZh21zGL4LfCUDqv5Rm', NULL, NULL, 0, NULL, '2026-01-01 22:10:03', '2026-01-01 22:10:04'),
(47, 52, 'email_password', NULL, 'jrppp@gmail.com', '$2y$12$OjIDVmnZXbVlsZ.qNQUur.s52kLbyEOyfTt4hdi5e.tZGRU6pE5pG', NULL, NULL, 0, NULL, '2026-01-01 23:00:39', '2026-01-01 23:00:41'),
(48, 53, 'email_password', NULL, 'rg@gmail.com', '$2y$12$xQumKs4/B0BrjEHfziOiN.nRTF5ibCoHuMywLnuw76PUxZLPaXaTS', NULL, NULL, 0, NULL, '2026-01-01 23:06:24', '2026-01-01 23:06:25'),
(49, 54, 'email_password', NULL, 'rrr@gmail.com', '$2y$12$jP3Ix1dRNorJntyHeeFeY.tmC4/MR3YdaMCGJhceU5zMlOICJ3lM2', NULL, NULL, 0, NULL, '2026-01-02 09:23:49', '2026-01-02 09:23:50'),
(50, 55, 'email_password', NULL, 'torresorlando2005@gmail.com', '$2y$12$8IFfgSJrl4GFVVZ0ZtZC4OSK2Y2ng8S305wTrBCckstiGmR74t5Pi', NULL, NULL, 0, '2026-01-04 23:58:43', '2026-01-02 20:42:28', '2026-01-04 23:58:43');

-- --------------------------------------------------------

--
-- Table structure for table `auth_logins`
--

DROP TABLE IF EXISTS `auth_logins`;
CREATE TABLE IF NOT EXISTS `auth_logins` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_type` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `identifier` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id_type_identifier` (`id_type`,`identifier`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_logins`
--

INSERT INTO `auth_logins` (`id`, `ip_address`, `user_agent`, `id_type`, `identifier`, `user_id`, `date`, `success`) VALUES
(1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-26 18:35:44', 1),
(2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-26 21:35:40', 1),
(3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-27 19:51:18', 1),
(4, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-28 09:44:16', 1),
(5, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-28 12:23:29', 1),
(6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-28 18:34:00', 1),
(7, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-29 07:05:05', 1),
(8, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-29 22:22:06', 1),
(9, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-30 08:33:13', 1),
(10, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-31 10:11:33', 1),
(11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-31 16:15:04', 1),
(12, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'rjc@gmail.com', 38, '2025-12-31 18:51:26', 1),
(13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', NULL, '2025-12-31 19:02:59', 0),
(14, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2025-12-31 19:03:13', 1),
(15, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', NULL, '2025-12-31 20:50:23', 0),
(16, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', 39, '2025-12-31 20:53:26', 1),
(17, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-01 08:33:36', 1),
(18, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-01 16:47:37', 1),
(19, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-01 18:25:01', 1),
(20, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 09:17:04', 1),
(21, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', 39, '2026-01-02 10:35:12', 1),
(22, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 11:39:12', 1),
(23, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 11:42:09', 1),
(24, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 14:10:55', 1),
(25, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', NULL, '2026-01-02 14:12:14', 0),
(26, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', NULL, '2026-01-02 14:12:33', 0),
(27, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 14:14:00', 1),
(28, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', NULL, '2026-01-02 14:15:24', 0),
(29, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', NULL, '2026-01-02 14:15:50', 0),
(30, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', NULL, '2026-01-02 14:34:23', 0),
(31, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 14:34:47', 1),
(32, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', 39, '2026-01-02 14:36:50', 1),
(33, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 14:38:25', 1),
(34, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 15:02:43', 1),
(35, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 15:12:34', 1),
(36, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', 39, '2026-01-02 15:27:33', 1),
(37, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 15:54:03', 1),
(38, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 19:24:15', 1),
(39, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 20:11:45', 1),
(40, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando947@gmail.com', NULL, '2026-01-02 20:46:40', 0),
(41, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-02 20:47:18', 1),
(42, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-02 20:48:05', 1),
(43, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', NULL, '2026-01-04 12:06:55', 0),
(44, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', NULL, '2026-01-04 12:07:11', 0),
(45, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', 39, '2026-01-04 12:08:50', 1),
(46, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-04 18:55:41', 1),
(47, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', NULL, '2026-01-04 19:05:45', 0),
(48, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-04 19:06:07', 1),
(49, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', 39, '2026-01-04 19:19:36', 1),
(50, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-04 19:20:24', 1),
(51, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-04 19:21:03', 1),
(52, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-04 19:22:43', 1),
(53, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 19:24:17', 1),
(54, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 19:25:54', 1),
(55, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', NULL, '2026-01-04 19:27:03', 0),
(56, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', NULL, '2026-01-04 19:27:24', 0),
(57, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', NULL, '2026-01-04 19:27:43', 0),
(58, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', NULL, '2026-01-04 19:31:48', 0),
(59, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', NULL, '2026-01-04 19:32:20', 0),
(60, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-04 19:33:02', 1),
(61, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 19:34:19', 1),
(62, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 19:43:37', 1),
(63, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', NULL, '2026-01-04 19:49:11', 0),
(64, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', NULL, '2026-01-04 19:49:36', 0),
(65, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', NULL, '2026-01-04 19:50:05', 0),
(66, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-04 19:50:49', 1),
(67, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', NULL, '2026-01-04 19:51:50', 0),
(68, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-04 19:52:39', 1),
(69, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-04 19:56:25', 1),
(70, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 20:03:01', 1),
(71, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 20:14:13', 1),
(72, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 20:14:49', 1),
(73, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 20:17:46', 1),
(74, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 20:18:14', 1),
(75, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 20:28:10', 1),
(76, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 20:28:41', 1),
(77, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 20:34:49', 1),
(78, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 21:03:56', 1),
(79, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 22:38:29', 1),
(80, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 23:27:54', 1),
(81, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 23:29:08', 1),
(82, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 23:29:47', 1),
(83, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 23:33:39', 1),
(84, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 23:34:42', 1),
(85, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'torresorlando2005@gmail.com', 55, '2026-01-04 23:58:44', 1),
(86, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'ajs@gmail.com', 41, '2026-01-05 00:03:59', 1),
(87, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'ajs@gmail.com', 41, '2026-01-05 00:05:37', 1),
(88, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'ajs@gmail.com', 41, '2026-01-05 00:06:12', 1),
(89, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', 39, '2026-01-05 00:07:41', 1),
(90, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', NULL, '2026-01-05 00:08:32', 0),
(91, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', NULL, '2026-01-05 00:08:47', 0),
(92, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', 39, '2026-01-05 00:09:05', 1),
(93, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', 39, '2026-01-05 00:09:57', 1),
(94, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', 39, '2026-01-05 00:10:22', 1),
(95, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-05 00:16:43', 1),
(96, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-05 08:40:36', 1),
(97, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-05 09:17:21', 1),
(98, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-05 09:18:13', 1),
(99, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-05 16:44:49', 1),
(100, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-05 17:52:28', 1),
(101, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-06 08:56:45', 1),
(102, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-06 14:41:12', 1),
(103, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-06 23:31:34', 1),
(104, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-07 08:32:48', 1),
(105, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-07 17:41:40', 1),
(106, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'admin@gmail.com', 1, '2026-01-07 17:47:35', 1),
(107, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'email_password', 'jr@gmail.com', 39, '2026-01-07 18:41:52', 1);

-- --------------------------------------------------------

--
-- Table structure for table `auth_permissions_users`
--

DROP TABLE IF EXISTS `auth_permissions_users`;
CREATE TABLE IF NOT EXISTS `auth_permissions_users` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL,
  `permission` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `auth_permissions_users_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_remember_tokens`
--

DROP TABLE IF EXISTS `auth_remember_tokens`;
CREATE TABLE IF NOT EXISTS `auth_remember_tokens` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `selector` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `hashedValidator` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `expires` datetime NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `selector` (`selector`),
  KEY `auth_remember_tokens_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_token_logins`
--

DROP TABLE IF EXISTS `auth_token_logins`;
CREATE TABLE IF NOT EXISTS `auth_token_logins` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_type` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `identifier` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id_type_identifier` (`id_type`,`identifier`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_users`
--

DROP TABLE IF EXISTS `auth_users`;
CREATE TABLE IF NOT EXISTS `auth_users` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status_message` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `last_active` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_users`
--

INSERT INTO `auth_users` (`id`, `username`, `status`, `status_message`, `active`, `last_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'admin', NULL, NULL, 0, '2026-01-07 18:40:01', '2025-12-26 18:11:46', '2025-12-26 18:11:46', NULL),
(2, 'OT7842', NULL, NULL, 0, NULL, '2025-12-26 18:40:03', '2025-12-26 18:40:03', NULL),
(3, 'O*0000', NULL, NULL, 0, NULL, '2025-12-26 18:54:12', '2025-12-26 18:54:12', NULL),
(4, 'TT1234', NULL, NULL, 0, NULL, '2025-12-26 19:13:47', '2025-12-26 19:13:47', NULL),
(39, 'JR1234', NULL, NULL, 0, '2026-01-07 18:41:53', '2025-12-30 16:34:22', '2025-12-30 16:34:22', NULL),
(41, 'AS1234', NULL, NULL, 0, '2026-01-05 00:06:14', '2025-12-30 16:36:52', '2025-12-30 16:36:52', NULL),
(43, 'NQ1234', NULL, NULL, 0, NULL, '2025-12-31 10:42:24', '2025-12-31 10:42:24', NULL),
(44, 'KR4567', NULL, NULL, 0, NULL, '2025-12-31 10:51:11', '2025-12-31 10:51:11', NULL),
(46, 'CC4626', NULL, NULL, 0, NULL, '2026-01-01 18:18:40', '2026-01-01 18:18:40', NULL),
(47, 'PK1234', NULL, NULL, 0, NULL, '2026-01-01 19:22:35', '2026-01-01 19:22:35', NULL),
(48, 'PZ7842', NULL, NULL, 0, NULL, '2026-01-01 19:23:45', '2026-01-01 19:23:45', NULL),
(49, 'MT0000', NULL, NULL, 0, NULL, '2026-01-01 19:53:48', '2026-01-01 19:53:48', NULL),
(50, 'PT7842', NULL, NULL, 0, NULL, '2026-01-01 22:03:54', '2026-01-01 22:03:54', NULL),
(51, 'PC7842', NULL, NULL, 0, NULL, '2026-01-01 22:10:01', '2026-01-01 22:10:01', NULL),
(52, 'RP1234', NULL, NULL, 0, NULL, '2026-01-01 23:00:37', '2026-01-01 23:00:37', NULL),
(53, 'RG1234', NULL, NULL, 0, NULL, '2026-01-01 23:06:23', '2026-01-01 23:06:23', NULL),
(54, 'RR1234', NULL, NULL, 0, NULL, '2026-01-02 09:23:47', '2026-01-02 09:23:47', NULL),
(55, 'OT2638', NULL, NULL, 0, '2026-01-04 23:58:45', '2026-01-02 20:42:27', '2026-01-02 20:42:27', NULL);

--
-- Triggers `auth_users`
--
DROP TRIGGER IF EXISTS `after_user_insert`;
DELIMITER $$
CREATE TRIGGER `after_user_insert` AFTER INSERT ON `auth_users` FOR EACH ROW BEGIN
		INSERT INTO `users` (`id`, `user_code`) -- Corrected this line
		VALUES (NEW.id, NEW.username);
	END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `version` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `class` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `group` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `namespace` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `time` int NOT NULL,
  `batch` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(13, '2020-12-28-223112', 'CodeIgniter\\Shield\\Database\\Migrations\\CreateAuthTables', 'default', 'CodeIgniter\\Shield', 1766794109, 1),
(14, '2021-07-04-041948', 'CodeIgniter\\Settings\\Database\\Migrations\\CreateSettingsTable', 'default', 'CodeIgniter\\Settings', 1766794109, 1),
(15, '2021-11-14-143905', 'CodeIgniter\\Settings\\Database\\Migrations\\AddContextColumn', 'default', 'CodeIgniter\\Settings', 1766794110, 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders_detail`
--

DROP TABLE IF EXISTS `orders_detail`;
CREATE TABLE IF NOT EXISTS `orders_detail` (
  `id` int NOT NULL AUTO_INCREMENT,
  `customer_code` varchar(50) NOT NULL,
  `order_number` varchar(50) NOT NULL,
  `order_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `returned` varchar(1) NOT NULL DEFAULT '' COMMENT 'R:Returned product',
  `missed` varchar(1) NOT NULL DEFAULT '' COMMENT 'M:Missed product',
  `product_code` varchar(50) NOT NULL,
  `product_name` varchar(50) NOT NULL,
  `qty` float NOT NULL DEFAULT '0',
  `uom` varchar(20) NOT NULL,
  `packages` float NOT NULL DEFAULT '0',
  `current_product_price` float NOT NULL DEFAULT '0',
  `units_per_package` float NOT NULL DEFAULT '0',
  `last_update_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb3 COMMENT='Product Orders Detail table';

--
-- Dumping data for table `orders_detail`
--

INSERT INTO `orders_detail` (`id`, `customer_code`, `order_number`, `order_date`, `returned`, `missed`, `product_code`, `product_name`, `qty`, `uom`, `packages`, `current_product_price`, `units_per_package`, `last_update_date`) VALUES
(1, 'ch1', 'SDP20001', '2021-02-24 07:55:19', 'R', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 200, 'pqt', 0, 899.998, 0, '2021-02-24 07:55:19'),
(2, 'ch1', 'SDP20001', '2021-02-24 07:55:19', 'R', '', '1A14', 'ADEREZO CREMOSO CILANTRO 384 ML', 300, 'kg', 0, 130.902, 0, '2021-02-24 07:55:19'),
(3, 'ch1', 'SDP20001', '2021-02-24 07:55:19', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 100, 'cajas', 0, 47.454, 0, '2021-02-24 07:55:19'),
(4, 'ch2', 'SDP20002', '2021-02-24 08:13:21', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 200, 'cajas', 0, 899.998, 0, '2021-02-24 08:13:21'),
(5, 'ch2', 'SDP20002', '2021-02-24 08:13:21', '', '', '1A14', 'ADEREZO CREMOSO CILANTRO 384 ML', 300, 'pqt', 0, 130.902, 0, '2021-02-24 08:13:21'),
(6, 'ch2', 'SDP20002', '2021-02-24 08:13:21', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 100, 'kg', 0, 47.454, 0, '2021-02-24 08:13:21'),
(7, 'fr4', 'SDP20003', '2021-02-24 08:41:58', 'R', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 13, 'cajas', 0, 10, 0, '2021-02-24 08:41:58'),
(8, 'fr4', 'SDP20003', '2021-02-24 08:41:58', '', '', '1P204', 'APIO EN PALITOS 12 x 8 x 100\r\n', 43, 'pqt', 0, 10, 0, '2021-02-24 08:41:58'),
(9, 'fr3', 'SDP20004', '2021-02-24 08:41:58', '', '', '1A15', 'ADEREZO OPA AGUACATE CILANTRO 322 ML', 1, 'cajas', 0, 10, 0, '2021-02-24 08:41:58'),
(10, 'fr3', 'SDP20004', '2021-02-24 08:41:58', '', '', '1A220', 'AJO SHALLOT 24 X 200 GR\r\n', 2, 'cajas', 0, 10, 0, '2021-02-24 08:41:58'),
(11, 'fr3', 'SDP20004', '2021-02-24 08:41:58', '', '', '2X205', 'CHICHARO CHINO\r\n', 0, '', 0, 10, 0, '2021-02-24 08:41:58'),
(12, 'ch2', 'SDP20005', '2021-06-09 20:53:41', '', '', '1A16', 'ADEREZO OPA CESAR 6X330 ML LH CESAR', 1, 'cajas', 0, 270.469, 0, '2021-06-09 20:53:41'),
(13, 'ch2', 'SDP20005', '2021-06-09 20:53:42', '', '', '1A201', 'AJO ENMALLADO 4 CABEZAS 150 gr.\r\n', 2, 'pqt', 0, 368.256, 0, '2021-06-09 20:53:42'),
(14, 'ch2', 'SDP20005', '2021-06-09 20:53:42', '', '', '1E207', 'ESPARRAGO VERDE\r\n', 7, 'pqt', 0, 496.293, 0, '2021-06-09 20:53:42'),
(15, 'ch2', 'SDP20005', '2021-06-09 20:53:42', 'R', 'M', '1E62', 'ENS ITALIANA MKTS 300GR', 4, 'pqt', 0, 92.397, 0, '2021-06-09 20:53:42'),
(16, 'ch2', 'SDP20005', '2021-06-09 20:53:42', '', '', '1E69', 'ENSALADA KALE Y ESPINACA FLOW PACK', 6, 'cajas', 0, 9121, 0, '2021-06-09 20:53:42'),
(17, 'ch2', 'SDP20005', '2021-06-09 20:53:42', '', '', '1E71', 'ENSALADA AMERICANA MR.LUCKY 12 x 230 g\r\n', 5, 'und', 0, 321.866, 0, '2021-06-09 20:53:42'),
(18, 'ch2', 'SDP20005', '2021-06-09 20:53:42', '', '', '1F195', 'FLORETES DE COLIFLOR\r\n', 8, 'kg', 0, 102.703, 0, '2021-06-09 20:53:42'),
(19, 'ch2', 'SDP20005', '2021-06-09 20:53:42', '', '', '1M239', 'MEZCLA VEGETALES MR.LUCKY 14/1 LB\r\n', 10, 'mL', 0, 70.934, 0, '2021-06-09 20:53:42'),
(20, 'ch2', 'SDP20005', '2021-06-09 20:53:42', '', '', '1O210', 'ORG APIO CORAZON\r\n', 3, 'cajas', 0, 64.55, 0, '2021-06-09 20:53:42'),
(21, 'ch2', 'SDP20005', '2021-06-09 20:53:42', 'R', '', '1Z235', 'ZANAHORIA BABY 20/1 MR LUCKY\r\n', 14, 'cajas', 0, 504.317, 0, '2021-06-09 20:53:42'),
(22, 'ch2', 'SDP20005', '2021-06-09 20:53:42', '', '', '2L137', 'LECHUGA SANGRIA MR.LUCKY 24S\r\n', 9, 'cajas', 0, 503.242, 0, '2021-06-09 20:53:42'),
(23, 'ch2', 'SDP20005', '2021-06-09 20:53:43', '', '', '2S233', 'SWISS CHARD ORGANICA MR.LUCKY 12S CARTON\r\n', 12, 'cajas', 0, 852.552, 0, '2021-06-09 20:53:43'),
(24, 'ch2', 'SDP20005', '2021-06-09 20:53:43', '', '', '2V167', 'VINAGRETA JENGIBRE AJONJOLI 355ML LH-SESAME GI\r\n', 13, 'cajas', 0, 393.326, 0, '2021-06-09 20:53:43'),
(25, 'ch2', 'SDP20005', '2021-06-09 20:53:43', '', '', '2X205', 'CHICHARO CHINO\r\n', 3, 'mL', 0, 198.646, 0, '2021-06-09 20:53:43'),
(26, 'fr4', 'SDP20006', '2021-02-24 08:41:58', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 100, 'cajas', 0, 10, 0, '2021-02-24 08:41:58'),
(27, 'ch1', 'SDP20007', '2021-06-05 17:32:03', 'R', 'M', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 123, 'cajas', 0, 47.454, 0, '2021-06-05 17:32:03'),
(28, 'ch1', 'SDP20008', '2021-02-24 08:41:58', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 222, 'pqt', 0, 10, 0, '2021-02-24 08:41:58'),
(29, 'ch1', 'SDP20008', '2021-02-24 08:41:58', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 123, 'cajas', 0, 10, 0, '2021-02-24 08:41:58'),
(30, 'ch1', 'SDP20009', '2021-02-24 08:41:58', 'R', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 22222, 'cajas', 0, 10, 0, '2021-02-24 08:41:58'),
(31, 'lc1', 'SDP20010', '2021-02-24 08:41:58', '', 'M', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 10, 'kg', 0, 10, 0, '2021-02-24 08:41:58'),
(32, 'lc1', 'SDP20010', '2021-02-24 08:41:58', '', '', '1A14', 'ADEREZO CREMOSO CILANTRO 384 ML', 15, 'kg', 0, 10, 0, '2021-02-24 08:41:58'),
(33, 'lc1', 'SDP20010', '2021-02-24 08:41:58', 'R', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 5, 'kg', 0, 10, 0, '2021-02-24 08:41:58'),
(34, 'ch2', 'SDP20011', '2021-02-24 08:41:58', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 200, 'pqt', 0, 10, 0, '2021-02-24 08:41:58'),
(35, 'ch2', 'SDP20011', '2021-02-24 08:41:58', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 100, 'cajas', 0, 10, 0, '2021-02-24 08:41:58'),
(36, 'ch1', 'SDP21012', '2021-02-24 08:41:58', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 100, 'cajas', 0, 10, 0, '2021-02-24 08:41:58'),
(37, 'ch1', 'SDP21012', '2021-02-24 08:41:58', '', '', '1A14', 'ADEREZO CREMOSO CILANTRO 384 ML', 150, 'pqt', 0, 10, 0, '2021-02-24 08:41:58'),
(38, 'ch1', 'SDP21012', '2021-02-24 08:41:58', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 50, 'kg', 0, 10, 0, '2021-02-24 08:41:58'),
(39, 'ch3', 'SDP21013', '0000-00-00 00:00:00', '', '', '1A14', 'ADEREZO CREMOSO CILANTRO 384 ML', 10, '', 0, 0, 0, '2021-02-28 19:19:06'),
(40, 'ch3', 'SDP21013', '0000-00-00 00:00:00', '', '', '1A15', 'ADEREZO OPA AGUACATE CILANTRO 322 ML', 20, 'kg', 0, 0, 0, '2021-02-28 19:19:06'),
(41, 'ch3', 'SDP21014', '0000-00-00 00:00:00', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 20, 'kg', 0, 0, 0, '2021-02-28 19:28:52'),
(42, 'ch3', 'SDP21014', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 10, '', 0, 0, 0, '2021-02-28 19:28:52'),
(43, 'ch3', 'SDP21015', '0000-00-00 00:00:00', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 200, 'mg', 0, 0, 0, '2021-03-06 19:36:50'),
(44, 'ch3', 'SDP21015', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 100, 'kg', 0, 0, 0, '2021-03-06 19:36:50'),
(45, 'ch3', 'SDP21016', '2021-03-06 21:55:22', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 456, 'pqt', 0, 100.5, 0, '2021-03-06 21:55:22'),
(46, 'ch3', 'SDP21016', '2021-03-06 21:55:30', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 123, 'gm', 0, 500.75, 0, '2021-03-06 21:55:30'),
(47, 'ch1', 'SDP21017', '2021-03-27 06:55:30', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 200, 'cajas', 0, 899.998, 0, '2021-03-27 06:55:30'),
(48, 'ch1', 'SDP21017', '2021-03-27 06:55:30', '', '', '1A14', 'ADEREZO CREMOSO CILANTRO 384 ML', 300, 'pqt', 0, 130.902, 0, '2021-03-27 06:55:30'),
(49, 'ch1', 'SDP21017', '2021-03-27 06:55:30', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 100, 'kg', 0, 47.454, 0, '2021-03-27 06:55:30'),
(50, 'ch1', 'SDP21018', '0000-00-00 00:00:00', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 200, 'cajas', 0, 0, 0, '2021-03-26 11:19:28'),
(51, 'ch1', 'SDP21018', '0000-00-00 00:00:00', '', '', '1A14', 'ADEREZO CREMOSO CILANTRO 384 ML', 300, 'pqt', 0, 0, 0, '2021-03-26 11:19:28'),
(52, 'ch1', 'SDP21018', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 100, 'kg', 0, 0, 0, '2021-03-26 11:19:28'),
(53, 'ch1', 'SDP21019', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 100, 'kg', 0, 0, 0, '2021-03-26 11:31:54'),
(54, 'ch1', 'SDP21020', '0000-00-00 00:00:00', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 2222, 'cajas', 0, 0, 0, '2021-03-26 11:40:43'),
(55, 'ch1', 'SDP21020', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 1111, 'kg', 0, 0, 0, '2021-03-26 11:40:43'),
(56, 'ch1', 'SDP21021', '0000-00-00 00:00:00', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 2222, 'cajas', 0, 0, 0, '2021-03-26 12:04:38'),
(57, 'ch1', 'SDP21021', '0000-00-00 00:00:00', '', '', '1A14', 'ADEREZO CREMOSO CILANTRO 384 ML', 333, 'pqt', 0, 0, 0, '2021-03-26 12:04:38'),
(58, 'ch1', 'SDP21021', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 1111, 'kg', 0, 0, 0, '2021-03-26 12:04:38'),
(59, 'ch1', 'SDP21021', '0000-00-00 00:00:00', '', '', '1A15', 'ADEREZO OPA AGUACATE CILANTRO 322 ML', 4444, 'cajas', 0, 0, 0, '2021-03-26 12:04:39'),
(60, 'ch1', 'SDP21022', '0000-00-00 00:00:00', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 1234, 'cajas', 0, 0, 0, '2021-03-26 12:10:36'),
(61, 'ch1', 'SDP21022', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 111, 'kg', 0, 0, 0, '2021-03-26 12:10:36'),
(62, 'ch1', 'SDP21023', '0000-00-00 00:00:00', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 22, 'cajas', 0, 899.998, 0, '2021-03-26 12:45:49'),
(63, 'ch1', 'SDP21023', '0000-00-00 00:00:00', '', '', '1A14', 'ADEREZO CREMOSO CILANTRO 384 ML', 33, 'pqt', 0, 130.902, 0, '2021-03-26 12:45:49'),
(64, 'ch1', 'SDP21023', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 11, 'kg', 0, 47.454, 0, '2021-03-26 12:45:50'),
(65, 'ch1', 'SDP21024', '0000-00-00 00:00:00', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 222, 'cajas', 0, 899.998, 0, '2021-03-26 14:13:25'),
(66, 'ch1', 'SDP21024', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 111, 'kg', 0, 47.454, 0, '2021-03-26 14:13:25'),
(67, 'ch1', 'SDP21025', '0000-00-00 00:00:00', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 456, 'cajas', 0, 899.998, 0, '2021-03-26 14:31:14'),
(68, 'ch1', 'SDP21025', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 123, 'kg', 0, 47.454, 0, '2021-03-26 14:31:14'),
(69, 'ch1', 'SDP21026', '0000-00-00 00:00:00', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 2000, 'cajas', 0, 899.998, 0, '2021-03-26 14:43:50'),
(70, 'ch1', 'SDP21026', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 1000, 'kg', 0, 47.454, 0, '2021-03-26 14:43:51'),
(71, 'ch1', 'SDP21027', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 11111, 'mg', 0, 47.454, 0, '2021-03-26 14:48:01'),
(72, 'ch1', 'SDP21028', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 123, 'cajas', 0, 47.454, 0, '2021-03-26 14:50:36'),
(73, 'ch1', 'SDP21029', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 111, 'kg', 0, 47.454, 0, '2021-03-26 15:02:58'),
(74, 'ch1', 'SDP21030', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 111, 'kg', 0, 47.454, 0, '2021-03-26 15:13:20'),
(75, 'ch1', 'SDP21031', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 555, 'cajas', 0, 47.454, 0, '2021-03-26 15:25:48'),
(76, 'ch1', 'SDP21032', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 2233, 'lts', 0, 47.454, 0, '2021-03-26 15:42:50'),
(77, 'ch1', 'SDP21033', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 11111, 'kg', 0, 47.454, 0, '2021-03-26 15:49:54'),
(78, 'ch1', 'SDP21034', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 112233, 'kg', 0, 47.454, 0, '2021-03-26 16:00:40'),
(79, 'ch1', 'SDP21035', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 111222, 'kg', 0, 47.454, 0, '2021-03-26 16:05:22'),
(80, 'ch1', 'SDP21036', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 321, 'cajas', 0, 47.454, 0, '2021-03-26 17:53:34'),
(81, 'ch1', 'SDP21037', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 1, 'kg', 0, 47.454, 0, '2021-03-26 17:57:05'),
(82, 'ch1', 'SDP21038', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 545, 'mg', 0, 47.454, 0, '2021-03-26 17:59:19'),
(83, 'ch1', 'SDP21039', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 2223, 'gm', 0, 47.454, 0, '2021-03-26 18:03:02'),
(84, 'ch1', 'SDP21040', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 1212, 'pqt', 0, 47.454, 0, '2021-03-26 18:05:29'),
(85, 'ch1', 'SDP21041', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 2233, 'pqt', 0, 47.454, 0, '2021-03-26 18:09:17'),
(86, 'ch1', 'SDP21042', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 5454, 'lts', 0, 47.454, 0, '2021-03-26 18:14:06'),
(87, 'ch1', 'SDP21043', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 2333, 'kg', 0, 47.454, 0, '2021-03-26 18:51:10'),
(88, 'ch1', 'SDP21044', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 2222, 'pqt', 0, 47.454, 0, '2021-03-26 18:55:10'),
(89, 'ch1', 'SDP21045', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 212, 'mg', 0, 47.454, 0, '2021-03-26 18:59:18'),
(90, 'ch1', 'SDP21046', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 344, 'lts', 0, 47.454, 0, '2021-03-26 19:05:02'),
(91, 'ch1', 'SDP21047', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 1111, 'kg', 0, 47.454, 0, '2021-03-26 19:10:33'),
(92, 'ch1', 'SDP21048', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 554, 'mg', 0, 47.454, 0, '2021-03-26 19:14:48'),
(93, 'ch1', 'SDP21049', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 4, 'lts', 0, 47.454, 0, '2021-03-26 19:16:20'),
(94, 'ch1', 'SDP21050', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 6, 'mg', 0, 47.454, 0, '2021-03-26 19:20:09'),
(95, 'ch1', 'SDP21051', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 5, 'cajas', 0, 47.454, 0, '2021-03-26 19:21:55'),
(96, 'mg1', 'SDP21052', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 123, 'kg', 0, 47.454, 0, '2021-03-27 13:47:44'),
(97, 'ch3', 'SDP21053', '0000-00-00 00:00:00', '', '', '1A13', 'ADEREZO CESAR ORGANICO LH 6/355 ML', 200, 'cajas', 0, 899.998, 0, '2021-06-08 06:49:57'),
(98, 'ch3', 'SDP21053', '0000-00-00 00:00:00', '', '', '1A14', 'ADEREZO CREMOSO CILANTRO 384 ML', 300.25, 'lts', 0, 130.902, 0, '2021-06-08 06:49:57'),
(99, 'ch3', 'SDP21053', '0000-00-00 00:00:00', '', '', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 100, 'kg', 0, 47.454, 0, '2021-06-08 06:49:57');

-- --------------------------------------------------------

--
-- Table structure for table `orders_master`
--

DROP TABLE IF EXISTS `orders_master`;
CREATE TABLE IF NOT EXISTS `orders_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `status` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'O',
  `order_number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_amount` float NOT NULL DEFAULT '0',
  `customer_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delivery_date` datetime DEFAULT NULL,
  `vendor_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `returned_products` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `missed_products` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb3 COMMENT='Products Orders';

--
-- Dumping data for table `orders_master`
--

INSERT INTO `orders_master` (`id`, `status`, `order_number`, `total_amount`, `customer_code`, `order_date`, `delivery_date`, `vendor_code`, `returned_products`, `missed_products`) VALUES
(1, 'S', 'SDP20001', 600, 'ch1', '2021-06-10 08:54:07', '2020-07-11 11:35:00', '12ptml', 'R', ''),
(2, 'S', 'SDP20002', 600, 'ch2', '2021-06-10 08:56:48', '2020-07-11 11:37:00', '22ptml', '', ''),
(3, 'S', 'SDP20003', 56, 'fr4', '2021-06-10 08:54:07', '2020-07-17 01:10:00', '12ptml', 'R', ''),
(4, 'O', 'SDP20004', 3, 'fr3', '2021-06-10 08:54:07', '2020-07-20 10:00:00', '12ptml', '', ''),
(5, 'S', 'SDP20005', 97, 'ch2', '2021-06-10 08:54:07', '2020-07-22 09:30:00', '12ptml', 'R', 'M'),
(6, 'S', 'SDP20006', 100, 'fr4', '2021-06-10 08:54:07', '2020-07-21 14:28:00', '12ptml', '', ''),
(7, 'S', 'SDP20007', 123, 'ch1', '2021-06-10 08:54:07', '2020-08-04 12:00:00', '12ptml', 'R', 'M'),
(8, 'S', 'SDP20008', 345, 'ch1', '2021-06-10 08:54:07', '2020-08-04 12:04:00', '12ptml', '', ''),
(9, 'S', 'SDP20009', 22222, 'ch1', '2021-06-10 08:54:07', '2020-08-04 12:06:00', '12ptml', 'R', ''),
(10, 'S', 'SDP20010', 30, 'lc1', '2021-06-10 08:54:07', '2020-08-12 23:09:00', '12ptml', 'R', 'M'),
(11, 'S', 'SDP20011', 300, 'ch2', '2021-06-10 08:54:07', '2020-08-12 18:02:00', '12ptml', '', ''),
(12, 'G', 'SDP21012', 300, 'ch1', '2021-06-10 08:54:07', '2021-02-26 21:39:00', '12ptml', '', ''),
(13, 'O', 'SDP21013', 30, 'ch3', '2021-06-10 08:56:15', '0000-00-00 00:00:00', '21ptml', '', ''),
(14, 'O', 'SDP21014', 30, 'ch3', '2021-06-10 08:56:15', '0000-00-00 00:00:00', '21ptml', '', ''),
(15, 'O', 'SDP21015', 300, 'ch3', '2021-06-10 08:54:07', '0000-00-00 00:00:00', '12ptml', '', ''),
(16, 'O', 'SDP21016', 579, 'ch3', '2021-06-10 08:54:07', '0000-00-00 00:00:00', '12ptml', '', ''),
(17, 'O', 'SDP21017', 600, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(18, 'O', 'SDP21018', 600, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(19, 'O', 'SDP21019', 100, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(20, 'O', 'SDP21020', 3333, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(21, 'O', 'SDP21021', 8110, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(22, 'O', 'SDP21022', 1345, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(23, 'O', 'SDP21023', 66, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(24, 'G', 'SDP21024', 333, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(25, 'G', 'SDP21025', 579, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(26, 'G', 'SDP21026', 3000, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(27, 'O', 'SDP21027', 11111, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(28, 'O', 'SDP21028', 123, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(29, 'O', 'SDP21029', 111, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(30, 'G', 'SDP21030', 111, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(31, 'O', 'SDP21031', 555, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(32, 'O', 'SDP21032', 2233, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(33, 'O', 'SDP21033', 11111, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(34, 'O', 'SDP21034', 112233, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(35, 'O', 'SDP21035', 111222, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(36, 'O', 'SDP21036', 321, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(37, 'O', 'SDP21037', 1, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(38, 'O', 'SDP21038', 545, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(39, 'O', 'SDP21039', 2223, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(40, 'O', 'SDP21040', 1212, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(41, 'O', 'SDP21041', 2233, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(42, 'O', 'SDP21042', 5454, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(43, 'O', 'SDP21043', 2333, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(44, 'O', 'SDP21044', 2222, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(45, 'O', 'SDP21045', 212, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(46, 'G', 'SDP21046', 344, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(47, 'G', 'SDP21047', 1111, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(48, 'G', 'SDP21048', 554, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(49, 'G', 'SDP21049', 4, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(50, 'G', 'SDP21050', 6, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(51, 'G', 'SDP21051', 5, 'ch1', '2021-06-10 08:52:17', '0000-00-00 00:00:00', '11ptml', '', ''),
(52, 'G', 'SDP21052', 123, 'mg1', '2021-06-10 08:56:15', '0000-00-00 00:00:00', '21ptml', '', ''),
(53, 'G', 'SDP21053', 600.25, 'ch3', '2021-06-09 06:49:59', '0000-00-00 00:00:00', '11ptml', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N' COMMENT 'Product Group',
  `line` varchar(2) NOT NULL,
  `line_code` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Product Line Code',
  `sku` varchar(50) NOT NULL,
  `product_code` varchar(20) DEFAULT NULL,
  `name` varchar(140) NOT NULL,
  `stock` float NOT NULL,
  `uom` varchar(50) NOT NULL DEFAULT 'kgs',
  `price` float NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_by` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `updated_by` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=245 DEFAULT CHARSET=utf8mb3 COMMENT='products';

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `group`, `line`, `line_code`, `sku`, `product_code`, `name`, `stock`, `uom`, `price`, `created_at`, `updated_at`, `created_by`, `updated_by`) VALUES
(20, 'N', 'A', '', '1A20', '1A20', 'ADEREZO OPA RANCH 6 X 330 ML LH', 7118, 'kgs', 312.779, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(21, 'N', 'A', '', '1A21', '1A21', 'ADEREZO QUESO AZUL 384ML LH-CHUNKY BLEU CHEESE', 3079, 'kgs', 568.906, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(22, 'N', 'A', '', '1A22', '1A22', 'ADEREZO RANCH CASERO 384ML LH-HOME STYLE RANCH', 4041, 'kgs', 916.295, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(27, 'N', 'A', '', '1A27', '1A27', 'ADEREZO OPA FETA DILL 330 ML LH FETA ENELDO', 970, 'kgs', 894.858, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(33, 'N', 'B', '', '1F33', '1F33', 'BROCOLI FLORETE MR. LUCKY 10 X 3 LBS.', 2725, 'kgs', 735.505, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(34, 'N', 'B', '', '2B34', '2B34', 'BROCOLI MR.LUCKY CORONAS 20-25 S', 717, 'kgs', 3052, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(37, 'N', 'C', '', '1F37', '1F37', 'COLIFLOR FLORETE 18 X 1 LB MR LUCKY', 5410, 'kgs', 778.841, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(38, 'N', 'C', '', '2C38', '2C38', 'COLIFLOR MR.LUCKY 12S', 4899, 'kgs', 915.15, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(39, 'N', 'C', '', '2C39', '2C39', 'COLIFLOR MR.LUCKY 12S NARANJA', 8266, 'kgs', 259.328, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(41, 'N', 'C', '', '2C41', '2C41', 'CORAZON APIO ORGANICO MR.LUCKY 24S', 6632, 'kgs', 531.29, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(42, 'N', 'C', '', '2C42', '2C42', 'CORAZONES LECHUGA ROMAINE ORGANICA MR.LUCKY 12/3', 8362, 'kgs', 888.565, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(43, 'N', 'C', '', '2C43', '2C43', 'CORAZONES MEDITERRANEOS', 1918, 'kgs', 869.058, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(44, 'N', 'C', '', '2C44', '2C44', 'CORAZONES MR.LUCKY 12/3 PZAS', 4501, 'kgs', 689.693, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(56, 'N', 'E', '', '1E56', '1E56', 'ENS MR LUCKY CESAR', 6752, 'kgs', 841.392, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(57, 'N', 'E', '', '1E57', '1E57', 'ENS MR LUCKY CORAZON', 256, 'kgs', 157.982, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(58, 'N', 'E', '', '1E58', '1E58', 'ENS MR LUCKY ITALIAN', 1026, 'kgs', 245.831, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(59, 'N', 'E', '', '1E59', '1E59', 'ENS MR LUCKY MIXTA', 4362, 'kgs', 755.31, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(60, 'N', 'E', '', '1E60', '1E60', 'ENS MRL ESPINA POPEY', 8732, 'kgs', 69.157, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(61, 'N', 'E', '', '1E61', '1E61', 'ENS CESAR MKTS 300GR', 574, 'kgs', 59.954, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(62, 'N', 'E', '', '1E62', '1E62', 'ENS ITALIANA MKTS 300GR', 6674, 'kgs', 92.397, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(63, 'N', 'E', '', '1E63', '1E63', 'ENSALADA AMERICANA FLOW PACK', 1649, 'kgs', 282.225, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(64, 'N', 'E', '', '1E64', '1E64', 'ENSALADA DE LECHUGAS ORGANICAS FLOW PACK', 8226, 'kgs', 144.034, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(65, 'N', 'E', '', '1E65', '1E65', 'ENSALADA EUROPEA BOLSA 312 GRS PIEZA', 6181, 'kgs', 863.591, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(66, 'N', 'E', '', '1E66', '1E66', 'ENSALADA FRANCESA ORGANICA 200 GRS', 6228, 'kgs', 915.959, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(69, 'N', 'E', '', '1E69', '1E69', 'ENSALADA KALE Y ESPINACA FLOW PACK', 2598, 'kgs', 9121, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(70, 'N', 'E', '', '1E70', '1E70', 'ENSALADA SPRING MIX 142 GRS', 4305, 'kgs', 267.826, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(71, 'N', 'E', '', '1E71', '1E71', 'ENSALADA AMERICANA MR.LUCKY 12 x 230 g\r\n', 3732, 'kgs', 321.866, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(72, 'N', 'E', '', '1E72', '1E72', 'ENSALADA CESAR 12/10 OZ MR.LUCKY\r\n', 5747, 'kgs', 805.951, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(73, 'N', 'E', '', '1E73', '1E73', 'ENSALADA DE KALE ORGANICO MR.LUCKY 12X200 GR\r\n', 7539, 'kgs', 94.262, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(74, 'N', 'E', '', '1E74', '1E74', 'ENSALADAS DE LECHUGAS ORGANICAS MR. LUCKY 12 x 230 g.\r\n', 454, 'kgs', 33.552, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(75, 'N', 'E', '', '1E75', '1E75', 'ENSALADA FESTIVAL CLASICA MR.LUCKY 12X312 GR\r\n', 9655, 'kgs', 875.075, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(76, 'N', 'E', '', '1E76', '1E76', 'ENSALADA FESTIVAL EUROPEA MR.LUCKY 12X312 G\r\n', 6912, 'kgs', 314.821, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(77, 'N', 'E', '', '1E77', '1E77', 'ENSALADA FESTIVAL GOURMET MR.LUCKY 12/260 G\r\n', 5598, 'kgs', 928.977, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(78, 'N', 'E', '', '1E78', '1E78', 'ENSALADA FRANCESA ORGANICA MR.LUCKY 12X200 G\r\n', 7252, 'kgs', 730.523, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(79, 'N', 'E', '', '1E79', '1E79', 'ENSALADA ITALIANA ORGANICA MR.LUCKY 12 X 284 G\r\n', 9469, 'kgs', 865.786, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(80, 'N', 'E', '', '1E80', '1E80', 'ENSALADA MIXTA 12/1 LB MR.LUCKY\r\n', 5588, 'kgs', 157.461, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(92, 'N', 'E', '', '1E92', '1E92', 'ENSALADA MR.LUCKY ITALIANA 12/10 OZ.\r\n', 9533, 'kgs', 170.043, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(93, 'N', 'E', '', '1E93', '1E93', 'ENSALADA SPRING MIX 12/5 OZ MR.LUCKY\r\n', 902, 'kgs', 377.934, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(94, 'N', 'E', '', '1E94', '1E94', 'ENSALADA TIPO FRANCES 12/7 OZ\r\n', 5911, 'kgs', 389.642, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(108, 'N', 'E', '', '1E108', '1E108', 'ENSALADA ITALIANA 12/10 OZ\r\n', 6848, 'kgs', 814.507, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(111, 'N', 'E', '', '1E111', '1E111', 'ENSALADA SNACK VEGETALES VARIOS MR LUCKY\r\n', 6510, 'kgs', 923.712, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(129, 'N', 'E', '', '1E129', '1E129', 'ENSALADA PRIMAVERA\r\n', 2004, 'kgs', 195.138, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(130, 'N', 'L', '', '2L130', '2L130', 'LECHUGA ITALIANA MR.LUCKY 24S\r\n', 491, 'kgs', 184.651, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(131, 'N', 'L', '', '2L131', '2L131', 'LECHUGA MR.LUCKY 24 C/B (Romana)\r\n', 6444, 'kgs', 337.941, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(132, 'N', 'L', '', '2L132', '2L132', 'LECHUGA OREJONA MR.LUCKY 24S\r\n', 749, 'kgs', 145.855, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(133, 'N', 'L', '', '2L133', '2L133', 'LECHUGA ORGANICA MR.LUCKY BOLA (romana) 12\'S\r\n', 4413, 'kgs', 705.549, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(134, 'N', 'L', '', '2L134', '2L134', 'LECHUGA ORGANICA MR.LUCKY ITALIANA 18S\r\n', 9818, 'kgs', 120.281, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(135, 'N', 'L', '', '2L135', '2L135', 'LECHUGA ORGANICA MR.LUCKY OREJONA 18S\r\n', 5854, 'kgs', 464.857, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(136, 'N', 'L', '', '2L136', '2L136', 'LECHUGA ORGANICA MR.LUCKY SANGRIA 18S\r\n', 9813, 'kgs', 973.542, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(137, 'N', 'L', '', '2L137', '2L137', 'LECHUGA SANGRIA MR.LUCKY 24S\r\n', 1504, 'kgs', 503.242, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(138, 'N', 'L', '', '2L138', '2L138', 'LECHUGAS BABY MR LUCKY\r\n', 8083, 'kgs', 585.68, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(148, 'N', 'L', '', '2L148', '2L148', 'LECHUGA ROJA\r\n', 5904, 'kgs', 428.778, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(149, 'N', 'L', '', '2L149', '2L149', 'LECHUGA ROMANA MR LUCKY 24s\r\n', 5273, 'kgs', 386.948, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(152, 'N', 'M', '', '1M152', '1M152', 'MEZCLA DE TOMATES ORG (CHERRY)\r\n', 8651, 'kgs', 648.505, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(153, 'N', 'M', '', '1M153', '1M153', 'MEZCLA BROCOLI COLIFLOR MR.LUCKY 14/1 LB\r\n', 7437, 'kgs', 101.783, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(154, 'N', 'M', '', '1M154', '1M154', 'MEZCLA BROCOLI ZANAHORIA MR.LUCKY 14/1 LB\r\n', 1234, 'kgs', 543.498, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(155, 'N', 'M', '', '1M155', '1M155', 'MEZCLA ORIENTAL MR.LUCKY 12/550 G\r\n', 3858, 'kgs', 432.241, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(156, 'N', 'M', '', '1M156', '1M156', 'MEZCLA VEGETALES MR.LUCKY 14/1 LB\r\n', 5588, 'kgs', 530.813, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(162, 'N', 'V', '', '2V162', '2V162', 'VINAGRETA BALSAMICA 355 ML-BALSAMIC VINAIGRETT\r\n', 6365, 'kgs', 367.442, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(163, 'N', 'V', '', '2V163', '2V163', 'VINAGRETA BALSAMICO ORGANICO LH 6/355 ML\r\n', 5063, 'kgs', 244.871, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(164, 'N', 'V', '', '2V164', '2V164', 'VINAGRETA FRAMBUESA C/LIMON ORGANICO\r\n', 6221, 'kgs', 122.126, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(165, 'N', 'V', '', '2V165', '2V165', 'VINAGRETA FRAMBUESA NUEZ 355 ML\r\n', 5916, 'kgs', 866.119, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(166, 'N', 'V', '', '2V166', '2V166', 'VINAGRETA ITALIANA 355 ML-ZESTY ITALIAN VINAIG 7\r\n', 917, 'kgs', 4317, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(167, 'N', 'V', '', '2V167', '2V167', 'VINAGRETA JENGIBRE AJONJOLI 355ML LH-SESAME GI\r\n', 6840, 'kgs', 393.326, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(168, 'N', 'V', '', '2V168', '2V168', 'VINAGRETA MANGO HABANERO 355 ML\r\n', 1447, 'kgs', 963.781, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(169, 'N', 'V', '', '2V169', '2V169', 'VINAGRETA MIEL MOSTAZA 355 ML-HONEY DIJON VINA\r\n', 6715, 'kgs', 669.031, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(170, 'N', 'V', '', '2V170', '2V170', 'VINAGRETA PERA GORGONZOLA 355ML LH-PEAR GORGON\r\n', 9234, 'kgs', 453.908, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(171, 'N', 'V', '', '2V171', '2V171', 'VINAGRETA BALSAMICA 355 ML-BALSAMIC VINAIGRETT\r\n', 6025, 'kgs', 262.546, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(180, 'N', 'E', '', '1E180', '1E180', 'ESPINACA 12/10 POPEYE MR.LUCKY\r\n', 2424, 'kgs', 941.108, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(181, 'N', 'E', '', '1X181', '1X181', 'ESPINACA BABY 12/8 OZ.\r\n', 4048, 'kgs', 948.002, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(182, 'N', 'E', '', '1X182', '1X182', 'ESPINACA BABY POPEYE 12X180 G FLOW PACK\r\n', 2965, 'kgs', 926.785, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(186, 'N', 'T', '', '2T186', '2T186', 'TOMATE ORGANICO HEIRLOOM MR.LUCKY 6/900 G\r\n', 2682, 'kgs', 800.023, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(187, 'N', 'T', '', '2T187', '2T187', 'TOMATE ORGANICO MR.LUCKY CHERRY 12/10 OZ\r\n', 4518, 'kgs', 229.859, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(188, 'N', 'T', '', '2T188', '2T188', 'TOMATE ORGANICO MR.LUCKY GRAPE 12/10 OZ\r\n', 4544, 'kgs', 729.322, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(189, 'N', 'T', '', '2T189', '2T189', 'TOMATE ORGANICO MR.LUCKY RACIMO 12/300 GRS. BOLSA\r\n', 9165, 'kgs', 977.135, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(190, 'N', 'M', '', '1X190', '1X190', 'MINI FLAKES DE BROCOLI\r\n', 2195, 'kgs', 717.809, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(191, 'N', 'M', '', '1X191', '1X191', 'MINI FLAKES DE BROCOLI, COLIFLOR Y ZANAHORIA\r\n', 3481, 'kgs', 657.741, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(192, 'N', 'M', '', '1X192', '1X192', 'MINI FLAKES DE BROCOLI Y COLIFLOR\r\n', 819, 'kgs', 145.377, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(193, 'N', 'M', '', '1X193', '1X193', 'MINI FLAKES DE COLIFLOR\r\n', 3652, 'kgs', 733.761, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(194, 'N', 'F', '', '1F194', '1F194', 'FLORETES DE BROCOLI\r\n', 5805, 'kgs', 262.778, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(195, 'N', 'F', '', '1F195', '1F195', 'FLORETES DE COLIFLOR\r\n', 8067, 'kgs', 102.703, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(196, 'N', 'F', '', '1F196', '1F196', 'FLORETE COLIF MKTS\r\n', 2921, 'kgs', 715.279, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(197, 'N', 'F', '', '1F197', '1F197', 'FLORETE BROCOLI MKTS\r\n', 407, 'kgs', 298.387, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(198, 'N', 'J', '', '2J198', '2J198', 'JITOMATE RACIMO TOV\r\n', 3271, 'kgs', 336.2, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(199, 'N', 'J', '', '2J199', '2J199', 'JITOMATE CHERRY 284 GRM\r\n', 5135, 'kgs', 785.939, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(200, 'N', 'J', '', '2J200', '2J200', 'JITOMATE GRAPE\r\n', 5864, 'kgs', 941.194, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(201, 'N', 'A', '', '1A201', '1A201', 'AJO ENMALLADO 4 CABEZAS 150 gr.\r\n', 3915, 'kgs', 368.256, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(202, 'N', 'A', '', '1A202', '1A202', 'AJO ENMALLADO 3 CABEZAS 115 gr\r\n', 1984, 'kgs', 7798, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(203, 'N', 'A', '', '1P203', '1P203', 'APIO\r\n', 8175, 'kgs', 914.318, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(204, 'N', 'A', '', '1P204', '1P204', 'APIO EN PALITOS 12 x 8 x 100\r\n', 4922, 'kgs', 588.3, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(205, 'N', 'C', '', '2X205', '2X205', 'CHICHARO CHINO\r\n', 86, 'kgs', 198.646, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(206, 'N', 'E', '', '1X206', '1X206', 'ELOTE DULCE\r\n', 5664, 'kgs', 218.426, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(207, 'N', 'E', '', '1E207', '1E207', 'ESPARRAGO VERDE\r\n', 8065, 'kgs', 496.293, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(208, 'N', 'V', '', '2V208', '2V208', 'VIN FRAMB NZ 355ML\r\n', 3332, 'kgs', 836.288, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(209, 'N', 'M', '', '1M209', '1M209', 'MIX VEGETALES MKTS\r\n', 2465, 'kgs', 712.663, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(210, 'N', 'O', '', '1O210', '1O210', 'ORG APIO CORAZON\r\n', 2331, 'kgs', 64.55, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(211, 'N', 'O', '', '1O211', '1O211', 'ORG APIO PALITOS\r\n', 4258, 'kgs', 164.858, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(212, 'N', 'O', '', '1O212', '1O212', 'ORG ENS ITALIANA\r\n', 4299, 'kgs', 630.741, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(213, 'N', 'O', '', '1O213', '1O213', 'ORG ENS KALE\r\n', 8722, 'kgs', 679.233, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(214, 'N', 'O', '', '1O214', '1O214', 'ORG APIO PALIT MKTS 400GR\r\n', 713, 'kgs', 514.043, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(215, 'N', 'O', '', '1O215', '1O215', 'ORG COR  APIO MKTS 2 COR\r\n', 7401, 'kgs', 532.613, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(216, 'N', 'O', '', '1O216', '1O216', 'ORG COR LECHUGA MKTS (2 Piezas)\r\n', 4865, 'kgs', 131.039, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(217, 'N', 'A', '', '1A217', '1A217', 'ACTIVE BLEND MR.LUCKY 10/170 G\r\n', 2123, 'kgs', 47.454, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(218, 'N', 'A', '', '1A218', '1A218', 'AJO PELADO 22 X 280 GR MR.LUCKY\r\n', 6020, 'kgs', 834.25, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(219, 'N', 'A', '', '1A219', '1A219', 'AJO SHALLOT 24 X 200 GR\r\n', 3731, 'kgs', 68.992, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(220, 'N', 'A', '', '1A220', '1A220', 'AJO SHALLOT 24 X 200 GR\r\n', 594, 'kgs', 812.308, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(221, 'N', 'A', '', '1P221', '1P221', 'APIO MR.LUCKY 24S\r\n', 1781, 'kgs', 884.664, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(222, 'N', 'A', '', '1X222', '1X222', 'ARUGULA MR.LUCKY 12X 200 G FLOW PACK\r\n', 7120, 'kgs', 6499, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(223, 'N', 'B', '', '1F223', '1F223', 'BABY BROCOLI MR.LUCKY 12/170 G\r\n', 260, 'kgs', 348.601, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(224, 'N', 'C', '', '2C224', '2C224', 'COLLARD GREENS ORGANICO MR.LUCKY 12S CARTON (BERZA)\r\n', 9940, 'kgs', 733.608, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(225, 'N', 'E', '', '1X225', '1X225', 'ELOTE DULCE EL CHAROLA CAJA CON 15 CHAROLAS DE 3 PZAS.\r\n', 8920, 'kgs', 642.34, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(226, 'N', 'G', '', '2G226', '2G226', 'GREEN SLIM BLEND MR.LUCKY 10/200 G\r\n', 4781, 'kgs', 20.975, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(227, 'N', 'H', '', '2H227', '2H227', 'HOJAS LECHUGA OREJONA ORGANICA ML 12X250 G FLOW P\r\n', 7145, 'kgs', 157.952, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(228, 'N', 'P', '', '2P228', '2P228', 'PALITOS DE APIO MR. LUCKY VASO 18 pzs\r\n', 1384, 'kgs', 726.935, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(229, 'N', 'P', '', '2P229', '2P229', 'PALITOS DE APIO MR.LUCKY 8/100 G\r\n', 5486, 'kgs', 190.921, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(230, 'N', 'P', '', '2P230', '2P230', 'PURE BLEND MR.LUCKY 10/200 G\r\n', 3279, 'kgs', 753.898, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(231, 'N', 'R', '', '2R231', '2R231', 'RAINBOW CHARD ORGANICA MR.LUCKY 12S CARTON\r\n', 9935, 'kgs', 226.83, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(233, 'N', 'S', '', '2S233', '2S233', 'SWISS CHARD ORGANICA MR.LUCKY 12S CARTON\r\n', 9839, 'kgs', 852.552, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(234, 'N', 'V', '', '2V234', '2V234', 'VEGGIE SNACK\r\n', 9392, 'kgs', 612.375, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(235, 'N', 'Z', '', '1Z235', '1Z235', 'ZANAHORIA BABY 20/1 MR LUCKY\r\n', 7442, 'kgs', 504.317, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(236, 'N', 'Z', '', '1Z236', '1Z236', 'ZANAHORIA BABY VASO MR LUCKY 18/ 150 GRS\r\n', 9033, 'kgs', 684.558, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(237, 'N', 'M', '', '1M237', '1M237', 'MEZCLA DE TOMATES ORG (CHERRY)\r\n', 2840, 'kgs', 919.941, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(238, 'N', 'M', '', '1M238', '1M238', 'MEZCLA BROCOLI COLIFLOR MR.LUCKY 14/1 LB\r\n', 7104, 'kgs', 566.131, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(239, 'N', 'M', '', '1M239', '1M239', 'MEZCLA VEGETALES MR.LUCKY 14/1 LB\r\n', 6998, 'kgs', 70.934, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(240, 'N', 'M', '', '1M240', '1M240', 'MEZCLA BROCOLI ZANAHORIA MR.LUCKY 14/1 LB\r\n', 3680, 'kgs', 636.373, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(241, 'N', 'M', '', '1M241', '1M241', 'MEZCLA ORIENTAL MR.LUCKY 12/550 G\r\n', 7407, 'kgs', 989.164, '2026-01-05 08:30:18', '2026-01-05 08:30:18', '', ''),
(242, 'N', 'O', '', 'cp01', NULL, 'codigo uno', 0, 'cajas', 123.5, '2026-01-07 09:04:12', '2026-01-07 09:04:12', '', ''),
(243, 'N', 'O', '', 'cp02', NULL, 'codigo dos', 0, 'pqt', 222.22, '2026-01-07 09:10:01', '2026-01-07 09:10:01', '', ''),
(244, 'N', '1O', '', 'cp03', NULL, 'codigo tres', 0, 'gm', 554, '2026-01-07 10:38:06', '2026-01-07 10:38:06', '', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `product_lines`
--

DROP TABLE IF EXISTS `product_lines`;
CREATE TABLE IF NOT EXISTS `product_lines` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group` varchar(1) NOT NULL,
  `line` varchar(10) NOT NULL,
  `code` varchar(2) NOT NULL,
  `name` varchar(140) NOT NULL,
  `description` varchar(140) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` varchar(20) NOT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb3 COMMENT='products';

--
-- Dumping data for table `product_lines`
--

INSERT INTO `product_lines` (`id`, `group`, `line`, `code`, `name`, `description`, `created_at`, `updated_by`, `updated_at`) VALUES
(1, 'P', 'O', '1O', 'ORGANICOS', '0', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(2, 'P', 'M', '1M', 'MEZCLA', '0', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(3, 'P', 'A', '1A', 'ADEREZOS', 'ADEREZOS', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(4, 'P', 'Z', '1Z', 'CORAZONES', 'CORAZONES', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(5, 'P', 'E', '1E', 'ENSALADAS', 'ENSALADAS', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(6, 'P', 'F', '1F', 'FLORETES', 'FLORETES', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(7, 'P', 'X', '1X', 'OTROS', 'OTROS', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(8, 'N', 'B', '2B', 'BROCOLI', 'BROCOLI', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(9, 'N', 'C', '2C', 'COLIFLOR', 'COLIFLOR', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(10, 'N', 'T', '2T', 'TOMATE', 'TOMATE', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(11, 'N', 'J', '2J', 'JITOMATE', 'JITOMATE', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(12, 'N', 'L', '2L', 'LECHUGA', 'LECHUGA', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(13, 'P', 'V', '1V', 'VINAGRETA', 'VINAGRETA', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(14, 'N', 'A', '2A', 'APIO', 'APIO', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(15, 'N', 'B', 'NB', 'pruebita', 'Tubo Estructural Cuadrado, 1\'+1/2  X  1\'+1/2  X  0.9 mm, 12 mts ', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(18, 'P', 'A', 'PA', 'El mejor aderezo', 'Este es un excelente aderezo preparado con carburo y acido nitrico', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30'),
(19, 'N', 'T', 'NT', 'Tomates Podridos', 'Lo mejor en tomates podridos', '2026-01-06 17:07:30', '', '2026-01-06 17:07:30');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
CREATE TABLE IF NOT EXISTS `settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `class` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `type` varchar(31) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'string',
  `context` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `uom`
--

DROP TABLE IF EXISTS `uom`;
CREATE TABLE IF NOT EXISTS `uom` (
  `id` int NOT NULL AUTO_INCREMENT,
  `status` varchar(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT 'A',
  `code` varchar(6) NOT NULL DEFAULT 'Und',
  `name` varchar(20) NOT NULL DEFAULT 'Unidades',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `uom`
--

INSERT INTO `uom` (`id`, `status`, `code`, `name`) VALUES
(1, 'A', 'gm', 'gm'),
(3, 'A', 'lts', 'lts'),
(5, 'A', 'kg', 'kg'),
(6, 'A', 'mg', 'mg'),
(7, 'A', 'mL', 'ml'),
(20, 'A', 'cajas', 'cajas'),
(21, 'A', 'pqt', 'pqt'),
(23, 'A', 'und', 'und'),
(24, 'A', 'kgs', 'kiogramos');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `profile_id` int NOT NULL AUTO_INCREMENT COMMENT 'PK',
  `id` int UNSIGNED NOT NULL,
  `status` varchar(1) NOT NULL DEFAULT 'A' COMMENT 'A:Activo, I:Inactivo, S:Suspendido, P:Prueba',
  `user_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'User Type',
  `first_name` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'User Name',
  `last_name` varchar(50) NOT NULL,
  `user_code` varchar(30) NOT NULL COMMENT 'username in shield',
  `dept` varchar(40) NOT NULL,
  `section` varchar(40) NOT NULL,
  `position` varchar(40) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `address` varchar(150) NOT NULL,
  `creator_user` varchar(8) NOT NULL,
  `updated_by` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`profile_id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb3 COMMENT='System Users';

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`profile_id`, `id`, `status`, `user_type`, `first_name`, `last_name`, `user_code`, `dept`, `section`, `position`, `phone`, `mobile`, `email`, `address`, `creator_user`, `updated_by`, `updated_at`) VALUES
(31, 39, 'A', 'user', 'Josefa', 'Romero', 'JR1234', 'Almacen', 'Insumos', 'Jefe de Servicios', '', '414-417-1234', 'jr@gmail.com', 'Urb. Valle de Camoruco, Av. Orinoco, Res. Orinoco Palace, Apto. 14-A', 'admin', '', '2026-01-01 09:00:43'),
(33, 41, 'A', 'admin', 'Antonio Josè', 'Sucre', 'AS1234', 'control', 'supplies', 'Jefe de Servicios', '', '414-417-1234', 'ajs@gmail.com', 'Calle Las mazanas #65', 'admin', '', '2025-12-30 16:36:54'),
(35, 43, 'S', 'supervisor', 'Nairo', 'Quintana', 'NQ1234', 'compras', 'insumos', 'jefe de compras', '', '414-417-7842', '', 'Urb. Valle de Camoruco, Av. Orinoco, Res. Orinoco Palace, Apto. 14-A', 'admin', 'admin', '2025-12-31 11:54:55'),
(36, 44, 'A', 'superadmin', 'Kenny', 'Rogers', 'KR4567', 'Almacen', 'supplies', 'supervisor', '', '123-123-4567', 'kr@gmail.com', 'Calle Las mazanas #65', 'admin', 'admin', '2025-12-31 12:11:36'),
(37, 46, 'A', 'user', 'Carlos', 'Colina Torres', 'CC4626', 'ventas', 'garantìa', 'jefe de compras', '', '554-444-4626', 'Carloscolina@gmail.com', 'Avenida la Cascada ·266', 'admin', 'admin', '2026-01-01 18:20:46'),
(38, 47, 'A', 'user', 'Paul', 'King', 'PK1234', '', '', '', '', '414-417-1234', 'paulking@gmail.com', 'Calle Las mazanas #65', 'admin', '', '2026-01-01 19:22:37'),
(39, 48, 'A', 'user', 'Paul', 'Zarate', 'PZ7842', '', '', '', '', '4144177842', 'pz@gmail.com', 'La casa de mi abuela 69', 'admin', '', '2026-01-01 19:23:47'),
(40, 49, 'A', 'user', 'Mobile', 'Test', 'MT0000', 'ventas', '', '', '', '4144177842', 'Mobile@gmail.com', 'Urb. Valle de Camoruco, Av. Orinoco, Res. Orinoco Palace, Apto. 14-A', 'admin', '', '2026-01-01 19:53:50'),
(41, 50, 'A', 'user', 'Pedro', 'Torres', 'PT7842', '', '', '', '', '4144177842', 'jp@gmail.com', 'Avenida Acueducto 609', 'admin', '', '2026-01-01 22:03:57'),
(42, 51, 'A', 'user', 'Pedro', 'Cabrera', 'PC7842', '', '', '', '', '4144177842', 'jpppp@gmail.com', '', 'admin', '', '2026-01-01 22:10:05'),
(43, 52, 'A', 'user', 'Raul', 'Pedroza', 'RP1234', '', '', '', '', '4144171234', 'jrppp@gmail.com', 'Avenida Acueducto 609', 'admin', '', '2026-01-01 23:00:41'),
(44, 53, 'A', 'user', 'Rogelio', 'Garcia', 'RG1234', '', '', '', '', '4144171234', 'rg@gmail.com', 'Calle Las mazanas #65', 'admin', '', '2026-01-01 23:06:25'),
(45, 54, 'A', 'user', 'Ramon', 'Rios', 'RR1234', '', '', '', '', '4144171234', 'rrr@gmail.com', 'Calle Las mazanas #65', 'admin', '', '2026-01-02 09:23:50'),
(46, 55, 'A', 'admin', 'Orlando', 'Torres Jr', 'OT2638', 'ventas', 'ventas', 'Jefe de Servicios', '', '5547032638', 'torresorlando2005@gmail.com', 'Avenida Acueducto 609, San pedro Zacantenco', 'admin', '', '2026-01-02 20:42:30');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  ADD CONSTRAINT `auth_groups_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `auth_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_identities`
--
ALTER TABLE `auth_identities`
  ADD CONSTRAINT `auth_identities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `auth_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_permissions_users`
--
ALTER TABLE `auth_permissions_users`
  ADD CONSTRAINT `auth_permissions_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `auth_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_remember_tokens`
--
ALTER TABLE `auth_remember_tokens`
  ADD CONSTRAINT `auth_remember_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `auth_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`id`) REFERENCES `auth_users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
