-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 26, 2025 at 01:40 PM
-- Server version: 8.0.30
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cbt-nat`
--

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `program_id` bigint UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `title`, `content`, `program_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Kelas Perdana Fisika Dasar', 'dkjfdslfnksdclmnfdsdfc\nfcsdcsdvfvtvg', 1, 1, '2025-12-14 02:24:42', '2025-12-14 02:24:42');

-- --------------------------------------------------------

--
-- Table structure for table `announcement_reads`
--

CREATE TABLE `announcement_reads` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `announcement_id` bigint UNSIGNED NOT NULL,
  `read_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `announcement_reads`
--

INSERT INTO `announcement_reads` (`id`, `student_id`, `announcement_id`, `read_at`) VALUES
(1, 1, 1, '2025-12-14 02:42:18');

-- --------------------------------------------------------

--
-- Table structure for table `answer_options`
--

CREATE TABLE `answer_options` (
  `id` bigint UNSIGNED NOT NULL,
  `question_id` bigint UNSIGNED NOT NULL,
  `option_label` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `option_text` text COLLATE utf8mb4_unicode_ci,
  `option_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT '0',
  `weight` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `answer_options`
--

INSERT INTO `answer_options` (`id`, `question_id`, `option_label`, `option_text`, `option_image`, `is_correct`, `weight`, `created_at`, `updated_at`) VALUES
(40, 9, NULL, '<p>Benar</p>', NULL, 1, 0, '2025-12-16 04:39:44', '2025-12-16 04:39:44'),
(41, 9, NULL, '<p>salah</p>', NULL, 0, 0, '2025-12-16 04:39:44', '2025-12-16 04:39:44'),
(42, 9, NULL, '<p>salah</p>', NULL, 0, 0, '2025-12-16 04:39:44', '2025-12-16 04:39:44'),
(43, 9, NULL, '<p>salah</p>', NULL, 0, 0, '2025-12-16 04:39:44', '2025-12-16 04:39:44'),
(44, 9, NULL, '<p>salah</p>', NULL, 0, 0, '2025-12-16 04:39:44', '2025-12-16 04:39:44'),
(45, 10, NULL, '<p>Benar</p>', NULL, 1, 0, '2025-12-16 04:42:11', '2025-12-16 04:42:11'),
(46, 10, NULL, '<p>Salah</p>', NULL, 0, 0, '2025-12-16 04:42:11', '2025-12-16 04:42:11'),
(47, 10, NULL, '<p>Salah</p>', NULL, 0, 0, '2025-12-16 04:42:11', '2025-12-16 04:42:11'),
(48, 10, NULL, '<p>Salah</p>', NULL, 0, 0, '2025-12-16 04:42:11', '2025-12-16 04:42:11'),
(49, 10, NULL, '<p>Salah</p>', NULL, 0, 0, '2025-12-16 04:42:11', '2025-12-16 04:42:11');

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `schedule_id` bigint UNSIGNED DEFAULT NULL,
  `attendance_date` date NOT NULL,
  `status` enum('hadir','izin','sakit','alpha') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'hadir',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cbt_sessions`
--

CREATE TABLE `cbt_sessions` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `question_package_id` bigint UNSIGNED NOT NULL,
  `session_token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `status` enum('ongoing','completed','auto_submit') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ongoing',
  `is_fullscreen` tinyint(1) NOT NULL DEFAULT '1',
  `warning_count` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cbt_sessions`
--

INSERT INTO `cbt_sessions` (`id`, `student_id`, `question_package_id`, `session_token`, `start_time`, `end_time`, `status`, `is_fullscreen`, `warning_count`, `created_at`, `updated_at`) VALUES
(2, 1, 2, 'N4zHKK4TIzpwKiJRVKGTiTh4GMAxJgx3KuOwxeL9xRfkeZbWF9WxuAS5wSUQrqOd', '2025-12-14 14:13:19', '2025-12-14 14:13:25', 'completed', 1, 0, '2025-12-14 07:13:16', '2025-12-14 07:13:25'),
(3, 4, 2, '4nO8WC48CQLSI6my7LRUh8phW1sPQlLoOMk5LVuSdNm2nm9EzbfHFjLBxXkVh0lF', '2025-12-16 08:35:28', '2025-12-16 08:36:17', 'completed', 1, 0, '2025-12-16 01:35:23', '2025-12-16 01:36:17'),
(4, 1, 2, 'bSlub0mnaRy7YxQ1eKuqQcYcuZzUIRYhEf0hF0gY9JiV2ArtMhWsYJu7IgrH8SEa', '2025-12-16 11:42:59', '2025-12-16 11:43:10', 'completed', 1, 0, '2025-12-16 04:42:57', '2025-12-16 04:43:10');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feedbacks`
--

CREATE TABLE `feedbacks` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `admin_id` bigint UNSIGNED NOT NULL,
  `month` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `feedbacks`
--

INSERT INTO `feedbacks` (`id`, `student_id`, `admin_id`, `month`, `content`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2025-12', 'Kamu adalah masyarakat maju', '2025-12-16 04:36:41', '2025-12-16 04:36:41');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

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
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `landing_contents`
--

CREATE TABLE `landing_contents` (
  `id` bigint UNSIGNED NOT NULL,
  `section` enum('program','testimony','feature','faq','blog','gallery') COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `landing_contents`
--

INSERT INTO `landing_contents` (`id`, `section`, `title`, `content`, `image`, `order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'blog', 'nfklvsvsc', '<p>vdvvxvzcvv</p>', 'landing/blog/RZQf3qiadmuO9Zhpclbt.jpeg', 0, 1, '2025-12-16 13:10:25', '2025-12-16 13:11:57');

-- --------------------------------------------------------

--
-- Table structure for table `materials`
--

CREATE TABLE `materials` (
  `id` bigint UNSIGNED NOT NULL,
  `subject_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `type` enum('video','pdf') COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `can_download` tinyint(1) NOT NULL DEFAULT '0',
  `order_number` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `materials`
--

INSERT INTO `materials` (`id`, `subject_id`, `title`, `description`, `type`, `content`, `can_download`, `order_number`, `is_active`, `created_at`, `updated_at`) VALUES
(3, 1, 'Mekanika Klasik', 'kdjfdsklc', 'video', 'https://youtu.be/xHaqz_IMk9Q?si=5Gi35VTVrRiRedFs', 0, 1, 1, '2025-12-14 02:16:27', '2025-12-14 02:57:42'),
(4, 1, 'Mekanika klasik', 'Masyarakat maju', 'pdf', 'materials/qSkWgq7Ux0U1ss8izlSgPOvI19dE1ZYfwzVaf6CQ.pdf', 1, 2, 1, '2025-12-16 05:11:47', '2025-12-16 05:25:13');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2024_01_01_000001_create_roles_table', 1),
(5, '2024_01_01_000002_create_users_table', 1),
(6, '2024_01_01_000003_create_students_table', 1),
(7, '2024_01_01_000004_create_teachers_table', 1),
(8, '2024_01_01_000005_create_programs_table', 1),
(9, '2024_01_01_000006_create_student_programs_table', 1),
(10, '2024_01_01_000007_create_packages_table', 1),
(11, '2024_01_01_000008_create_student_packages_table', 1),
(12, '2024_01_01_000009_create_subjects_table', 1),
(13, '2024_01_01_000010_create_materials_table', 1),
(14, '2024_01_01_000011_create_student_materials_table', 1),
(15, '2024_01_01_000012_create_schedules_table', 1),
(16, '2024_01_01_000013_create_schedule_participants_table', 1),
(17, '2024_01_01_000014_create_attendances_table', 1),
(18, '2024_01_01_000015_create_feedbacks_table', 1),
(19, '2024_01_01_000016_create_question_packages_table', 1),
(20, '2024_01_01_000017_create_questions_table', 1),
(21, '2024_01_01_000018_create_answer_options_table', 1),
(22, '2024_01_01_000019_create_cbt_sessions_table', 1),
(23, '2024_01_01_000020_create_student_answers_table', 1),
(24, '2024_01_01_000021_create_student_tryout_results_table', 1),
(25, '2024_01_01_000022_create_question_reports_table', 1),
(26, '2024_01_01_000023_create_landing_contents_table', 1),
(27, '2024_01_01_000024_create_personal_access_tokens_table', 1),
(28, '2025_11_27_094835_create_announcements_table', 1),
(29, '2025_11_27_110648_create_announcement_reads_table', 1),
(30, '2025_12_12_214115_create_question_categories_system', 1),
(31, '2025_12_13_172445_add_can_download_to_materials_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `program_id` bigint UNSIGNED DEFAULT NULL,
  `duration_days` int DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT '0.00',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(35, 'App\\Models\\User', 1, 'auth_token', '48c82339ce606e450c115cd7c32dd7581a51cd12e0c4c5151fcde6c75e92333e', '[\"*\"]', '2025-12-17 00:23:42', NULL, '2025-12-16 13:09:43', '2025-12-17 00:23:42');

-- --------------------------------------------------------

--
-- Table structure for table `programs`
--

CREATE TABLE `programs` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `programs`
--

INSERT INTO `programs` (`id`, `name`, `code`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'UTBK', 'UTBK', 'Program persiapan Ujian Tulis Berbasis Komputer', 1, '2025-12-14 02:11:43', '2025-12-14 02:11:43'),
(2, 'SKD', 'SKD', 'Program persiapan Seleksi Kompetensi Dasar CPNS', 1, '2025-12-14 02:11:43', '2025-12-14 02:11:43'),
(3, 'CPNS', 'CPNS', 'Program persiapan CPNS lengkap', 1, '2025-12-14 02:11:43', '2025-12-14 02:11:43');

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` bigint UNSIGNED NOT NULL,
  `question_package_id` bigint UNSIGNED NOT NULL,
  `question_category_id` bigint UNSIGNED DEFAULT NULL,
  `type` enum('single','multiple','weighted','short') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'single',
  `question_text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `question_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `point` int NOT NULL DEFAULT '5',
  `explanation` text COLLATE utf8mb4_unicode_ci,
  `order_number` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `question_package_id`, `question_category_id`, `type`, `question_text`, `question_image`, `point`, `explanation`, `order_number`, `created_at`, `updated_at`) VALUES
(9, 2, 4, 'single', '<p>Pertanyaan</p>', NULL, 25, '<p>Benar</p><p><br></p>', 1, '2025-12-14 07:12:07', '2025-12-16 04:39:44'),
(10, 2, 4, 'single', '<p>Pertanyaan <span class=\"ql-formula\" data-value=\"x = 25y\">﻿<span contenteditable=\"false\"><span class=\"katex\"><span class=\"katex-mathml\"><math xmlns=\"http://www.w3.org/1998/Math/MathML\"><semantics><mrow><mi>x</mi><mo>=</mo><mn>25</mn><mi>y</mi></mrow><annotation encoding=\"application/x-tex\">x = 25y</annotation></semantics></math></span><span class=\"katex-html\" aria-hidden=\"true\"><span class=\"base\"><span class=\"strut\" style=\"height: 0.4306em;\"></span><span class=\"mord mathnormal\">x</span><span class=\"mspace\" style=\"margin-right: 0.2778em;\"></span><span class=\"mrel\">=</span><span class=\"mspace\" style=\"margin-right: 0.2778em;\"></span></span><span class=\"base\"><span class=\"strut\" style=\"height: 0.8389em; vertical-align: -0.1944em;\"></span><span class=\"mord\">25</span><span class=\"mord mathnormal\" style=\"margin-right: 0.0359em;\">y</span></span></span></span></span>﻿</span> dan <span class=\"ql-formula\" data-value=\"y=8\">﻿<span contenteditable=\"false\"><span class=\"katex\"><span class=\"katex-mathml\"><math xmlns=\"http://www.w3.org/1998/Math/MathML\"><semantics><mrow><mi>y</mi><mo>=</mo><mn>8</mn></mrow><annotation encoding=\"application/x-tex\">y=8</annotation></semantics></math></span><span class=\"katex-html\" aria-hidden=\"true\"><span class=\"base\"><span class=\"strut\" style=\"height: 0.625em; vertical-align: -0.1944em;\"></span><span class=\"mord mathnormal\" style=\"margin-right: 0.0359em;\">y</span><span class=\"mspace\" style=\"margin-right: 0.2778em;\"></span><span class=\"mrel\">=</span><span class=\"mspace\" style=\"margin-right: 0.2778em;\"></span></span><span class=\"base\"><span class=\"strut\" style=\"height: 0.6444em;\"></span><span class=\"mord\">8</span></span></span></span></span>﻿</span> maka x =</p><p><br></p>', NULL, 25, '<p>Benar</p>', 2, '2025-12-16 04:42:11', '2025-12-16 04:42:11');

-- --------------------------------------------------------

--
-- Table structure for table `question_categories`
--

CREATE TABLE `question_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `question_package_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `passing_grade` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `question_categories`
--

INSERT INTO `question_categories` (`id`, `question_package_id`, `name`, `passing_grade`, `created_at`, `updated_at`) VALUES
(4, 2, 'Matematika', 25, '2025-12-14 07:11:02', '2025-12-14 07:11:02');

-- --------------------------------------------------------

--
-- Table structure for table `question_packages`
--

CREATE TABLE `question_packages` (
  `id` bigint UNSIGNED NOT NULL,
  `program_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `duration_minutes` int NOT NULL DEFAULT '120',
  `passing_score` int NOT NULL DEFAULT '0',
  `max_attempts` int DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `execution_mode` enum('flexible','live') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'flexible',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `question_packages`
--

INSERT INTO `question_packages` (`id`, `program_id`, `name`, `description`, `duration_minutes`, `passing_score`, `max_attempts`, `start_date`, `end_date`, `execution_mode`, `is_active`, `created_at`, `updated_at`) VALUES
(2, 1, 'Tryout Akbar', NULL, 1, 50, 3, '2025-12-15 14:09:00', '2025-12-17 14:17:00', 'flexible', 1, '2025-12-14 07:09:29', '2025-12-16 01:32:09');

-- --------------------------------------------------------

--
-- Table structure for table `question_reports`
--

CREATE TABLE `question_reports` (
  `id` bigint UNSIGNED NOT NULL,
  `question_id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `report_content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','reviewed','resolved') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `admin_response` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `question_reports`
--

INSERT INTO `question_reports` (`id`, `question_id`, `student_id`, `report_content`, `status`, `admin_response`, `created_at`, `updated_at`) VALUES
(1, 9, 1, 'Soalnya pertanyaan gak jelas', 'resolved', 'Masalah telah diperbaiki.', '2025-12-16 04:44:00', '2025-12-16 05:09:13');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `display_name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'admin_manajemen', 'Admin Manajemen', 'Administrator yang mengelola sistem bimbel', '2025-12-14 02:11:43', '2025-12-14 02:11:43'),
(2, 'pembuat_soal', 'Admin Pembuat Soal', 'Administrator yang membuat dan mengelola soal CBT', '2025-12-14 02:11:43', '2025-12-14 02:11:43'),
(3, 'siswa', 'Siswa', 'Siswa yang mengikuti bimbingan belajar', '2025-12-14 02:11:43', '2025-12-14 02:11:43');

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `type` enum('tryout','class') COLLATE utf8mb4_unicode_ci NOT NULL,
  `class_type` enum('zoom','offline') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `program_id` bigint UNSIGNED DEFAULT NULL,
  `subject_id` bigint UNSIGNED DEFAULT NULL,
  `teacher_id` bigint UNSIGNED DEFAULT NULL,
  `package_id` bigint UNSIGNED DEFAULT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  `zoom_link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` text COLLATE utf8mb4_unicode_ci,
  `max_participants` int DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schedules`
--

INSERT INTO `schedules` (`id`, `title`, `description`, `type`, `class_type`, `program_id`, `subject_id`, `teacher_id`, `package_id`, `start_time`, `end_time`, `zoom_link`, `location`, `max_participants`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Pertemuan 1 Fisika Dasar', NULL, 'class', 'offline', 1, 1, 1, NULL, '2025-12-15 09:00:00', '2025-12-15 11:30:00', NULL, 'Lantai 2 Ruang 6', NULL, 1, '2025-12-14 02:18:24', '2025-12-14 02:18:24'),
(2, 'Pembahasan Soal Fisika', NULL, 'class', 'zoom', 1, 1, 1, NULL, '2025-12-17 10:30:00', '2025-12-17 12:30:00', 'https://ugm-id.zoom.us/j/2990274958?pwd=WlNrWkNWaHhMVjVBdytSNFFOTlhLUT09#success', 'Online (Zoom)', NULL, 1, '2025-12-14 02:23:58', '2025-12-16 08:18:23');

-- --------------------------------------------------------

--
-- Table structure for table `schedule_participants`
--

CREATE TABLE `schedule_participants` (
  `id` bigint UNSIGNED NOT NULL,
  `schedule_id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `is_attended` tinyint(1) NOT NULL DEFAULT '0',
  `attended_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('0iPzj0BRV2K3wXaCPnNCqDrsOBhlklBWN4tgymB6', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHUza0Z6NFNUOWU0UHRTR1ZwQWpRMGJ3cmVOeHYwNE9zRU92aHVaaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1765862050),
('4J7ofn462er0z1clBCzao92Ie7OcHaD9z2n2UWqG', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2dUaXlWUG1idTI5VkY3U1FDS3paZFFTV0lheHdaWGh3QTREa0lmUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1765856870),
('5i7OCveo9bLb8QaZceC9iRQtbEqJJVNXQiGAowJT', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFZ0dnRTd3o4OWRTeEVEdzZvRXJJSTdjVFdseUM1WWs5UXhMSHhuaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1765862756),
('6Lh9xVZGevY8bbh54ih7BWnagy4PtO93qtEopxFh', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0RJcWRVcXM0T3Jod1o4TUsydnVwVGs0NlpOUUdPMVdUbG9jZVZrTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1765896454),
('geqKPXvuMFWG9j8OjZ3eLkZvzGoeWSogozd36ZLq', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUN0d1V4V09YRGNySXMxZ0ZzRkZzQ0xlMlpRWG9idFp1VDBmQmJUUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1765862153),
('hl2kySC7pEwxHFuveXTkhcB9savUxiuVH9OTLJXo', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3lDZFZ0Z3BPbG9ucFpPVlNzY0JDUzRBZmE5MFlKVFU3MmNoMDhkSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1765873117),
('u92KUQmNOgDbSdTrpTBFI7MVjQmQsaWt3LAVLFyi', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVm9wQ1NuM2dwRk93ZlpYMnAzSmZjYk0xNVRUTXpVYWxUY3F3bEhOSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1765862052),
('VntUJjNtAhbVCQcSypLdOC5OLEtK41EAyRDr6xt7', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicldEYmNoY3JZcU5ORHdmeTFlM1ZKb1N6R2hvY2F1bTBweTVUNUMxOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9zYW5jdHVtL2NzcmYtY29va2llIjtzOjU6InJvdXRlIjtzOjE5OiJzYW5jdHVtLmNzcmYtY29va2llIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1765931014);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `student_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `birth_date` date DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `school` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_attendance` int NOT NULL DEFAULT '0',
  `last_tryout_score` decimal(8,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `user_id`, `student_number`, `birth_date`, `address`, `school`, `parent_name`, `parent_phone`, `total_attendance`, `last_tryout_score`, `created_at`, `updated_at`) VALUES
(1, 3, 'STD-2025-0001', '2005-01-01', 'Jakarta Selatan', 'SMA Negeri 1 Jakarta', 'Ayah UTBK', '081200000001', 0, '50.00', '2025-12-14 02:11:44', '2025-12-16 04:43:10'),
(2, 4, 'STD-2025-0002', '2004-05-20', 'Jakarta Timur', 'SMA Negeri 2 Jakarta', 'Ayah SKD', '081200000002', 0, NULL, '2025-12-14 02:11:45', '2025-12-14 02:11:45'),
(3, 5, 'STD-2025-0003', '2000-12-12', 'Jakarta Pusat', 'Universitas Indonesia', 'Ibu CPNS', '081200000003', 0, NULL, '2025-12-14 02:11:45', '2025-12-14 02:11:45'),
(4, 10, 'STD-2025-0004', '2004-05-02', 'Alamat', 'SMA N 1 Mawas', 'Orang tua', '081234567890', 0, '5.00', '2025-12-16 01:34:29', '2025-12-16 01:36:17');

-- --------------------------------------------------------

--
-- Table structure for table `student_answers`
--

CREATE TABLE `student_answers` (
  `id` bigint UNSIGNED NOT NULL,
  `cbt_session_id` bigint UNSIGNED NOT NULL,
  `question_id` bigint UNSIGNED NOT NULL,
  `answer_option_id` bigint UNSIGNED DEFAULT NULL,
  `answer_text` text COLLATE utf8mb4_unicode_ci,
  `selected_options` json DEFAULT NULL,
  `is_correct` tinyint(1) DEFAULT NULL,
  `point_earned` decimal(10,2) NOT NULL DEFAULT '0.00',
  `answered_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_answers`
--

INSERT INTO `student_answers` (`id`, `cbt_session_id`, `question_id`, `answer_option_id`, `answer_text`, `selected_options`, `is_correct`, `point_earned`, `answered_at`, `created_at`, `updated_at`) VALUES
(8, 2, 9, NULL, NULL, NULL, 1, '5.00', '2025-12-14 07:13:21', '2025-12-14 07:13:16', '2025-12-14 07:13:25'),
(9, 3, 9, NULL, NULL, NULL, 1, '5.00', '2025-12-16 01:36:13', '2025-12-16 01:35:23', '2025-12-16 01:36:17'),
(10, 4, 9, 40, NULL, NULL, 1, '25.00', '2025-12-16 04:43:01', '2025-12-16 04:42:57', '2025-12-16 04:43:10'),
(11, 4, 10, 45, NULL, NULL, 1, '25.00', '2025-12-16 04:43:05', '2025-12-16 04:42:57', '2025-12-16 04:43:10');

-- --------------------------------------------------------

--
-- Table structure for table `student_materials`
--

CREATE TABLE `student_materials` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `material_id` bigint UNSIGNED NOT NULL,
  `is_completed` tinyint(1) NOT NULL DEFAULT '0',
  `completed_at` timestamp NULL DEFAULT NULL,
  `progress_percentage` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_materials`
--

INSERT INTO `student_materials` (`id`, `student_id`, `material_id`, `is_completed`, `completed_at`, `progress_percentage`, `created_at`, `updated_at`) VALUES
(3, 1, 3, 1, '2025-12-14 02:47:50', 100, '2025-12-14 02:47:50', '2025-12-14 02:47:50'),
(4, 1, 4, 1, '2025-12-16 05:26:02', 100, '2025-12-16 05:14:42', '2025-12-16 05:26:02');

-- --------------------------------------------------------

--
-- Table structure for table `student_packages`
--

CREATE TABLE `student_packages` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `package_id` bigint UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_programs`
--

CREATE TABLE `student_programs` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `program_id` bigint UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_programs`
--

INSERT INTO `student_programs` (`id`, `student_id`, `program_id`, `start_date`, `end_date`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2025-12-14', NULL, 1, '2025-12-14 02:11:44', '2025-12-14 02:11:44'),
(2, 2, 2, '2025-12-14', NULL, 1, '2025-12-14 02:11:45', '2025-12-14 02:11:45'),
(3, 3, 3, '2025-12-14', NULL, 1, '2025-12-14 02:11:45', '2025-12-14 02:11:45'),
(4, 4, 1, '2025-12-16', NULL, 1, '2025-12-16 01:34:29', '2025-12-16 01:34:29');

-- --------------------------------------------------------

--
-- Table structure for table `student_tryout_results`
--

CREATE TABLE `student_tryout_results` (
  `id` bigint UNSIGNED NOT NULL,
  `cbt_session_id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `question_package_id` bigint UNSIGNED NOT NULL,
  `total_questions` int NOT NULL,
  `answered_questions` int NOT NULL,
  `correct_answers` int NOT NULL,
  `wrong_answers` int NOT NULL,
  `total_score` decimal(10,2) NOT NULL DEFAULT '0.00',
  `category_scores` json DEFAULT NULL,
  `percentage` decimal(5,2) NOT NULL,
  `is_passed` tinyint(1) NOT NULL DEFAULT '0',
  `duration_seconds` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_tryout_results`
--

INSERT INTO `student_tryout_results` (`id`, `cbt_session_id`, `student_id`, `question_package_id`, `total_questions`, `answered_questions`, `correct_answers`, `wrong_answers`, `total_score`, `category_scores`, `percentage`, `is_passed`, `duration_seconds`, `created_at`, `updated_at`) VALUES
(2, 2, 1, 2, 1, 1, 1, 0, '5.00', '[{\"id\": 4, \"name\": \"Matematika\", \"passed\": false, \"passing_grade\": 25, \"score_obtained\": 5}]', '0.00', 0, -6, '2025-12-14 07:13:25', '2025-12-14 07:13:25'),
(3, 3, 4, 2, 1, 1, 1, 0, '5.00', '[{\"id\": 4, \"name\": \"Matematika\", \"passed\": false, \"passing_grade\": 25, \"score_obtained\": 5}]', '0.00', 0, -50, '2025-12-16 01:36:17', '2025-12-16 01:36:17'),
(4, 4, 1, 2, 2, 2, 2, 0, '50.00', '[{\"id\": 4, \"name\": \"Matematika\", \"passed\": true, \"passing_grade\": 25, \"score_obtained\": 50}]', '0.00', 1, -11, '2025-12-16 04:43:10', '2025-12-16 04:43:10');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `program_id` bigint UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `name`, `code`, `description`, `program_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Fisika Dasar', 'FIS-01', 'dfnskfjvnsvacv', 1, 1, '2025-12-14 02:13:35', '2025-12-14 02:13:35');

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `specialization` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `education` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bio` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`id`, `name`, `email`, `phone`, `specialization`, `education`, `bio`, `created_at`, `updated_at`) VALUES
(1, 'Bahlil Lahadalia', 'Bahlil@bimbel.com', '0987654321123', 'Fisika', 'S2 Fisika', 'dfvs,nvsjlcscsdvsfvfdv', '2025-12-14 02:17:11', '2025-12-14 02:17:11');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `name`, `email`, `phone`, `avatar`, `password`, `is_active`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 1, 'Admin Manajemen', 'admin@bimbel.com', NULL, NULL, '$2y$12$c69AHnY/qVjBU5FImliGXeAQai3K2Rn5c9VCMRcWFCQDw2zvLNLYq', 1, NULL, '2025-12-14 02:11:44', '2025-12-14 08:32:10'),
(2, 2, 'Admin Pembuat Soal', 'pembuat.soal@bimbel.com', NULL, NULL, '$2y$12$S87rPsVF2pxeiFmWAKIyOejBkWIUzJDG1pS5Q1v8eAOgEXRWNSsFy', 1, NULL, '2025-12-14 02:11:44', '2025-12-14 02:11:44'),
(3, 3, 'Siswa UTBK Demo', 'siswautbk@bimbel.com', NULL, NULL, '$2y$12$M8.lOOmD4pGlNn0NrnjfQuEsp1XoiqXMOg2uDzpuoyNS4ZTtP/j6S', 1, NULL, '2025-12-14 02:11:44', '2025-12-14 02:11:44'),
(4, 3, 'Siswa SKD Demo', 'siswaskd@bimbel.com', NULL, NULL, '$2y$12$sVe6mV7SVrQTupR8BTRkROKrQyKCmfiA6MB0qIWM6/Bja05KXhmo.', 1, NULL, '2025-12-14 02:11:45', '2025-12-14 02:11:45'),
(5, 3, 'Siswa CPNS Demo', 'siswacpns@bimbel.com', NULL, NULL, '$2y$12$fzo99fLMDBckHVTCQGkGh.iY6ZLH1kcVScTdJwYEH.SsSLoR0W2Cm', 1, NULL, '2025-12-14 02:11:45', '2025-12-14 02:11:45'),
(6, 1, 'ahmad', 'ahmad@bimbel.com', NULL, NULL, '$2y$12$3IOsnCEti7ufYx244mowcOVS.lXBH.5TFM5ylf60uIsM5CPZhAQWS', 1, NULL, '2025-12-14 11:22:26', '2025-12-14 11:22:26'),
(9, 2, 'aikun', 'aikun@bimbel.com', NULL, NULL, '$2y$12$zM9isOODsQAzDEtoI4OFAeDuG6qX//ZTQAJTCYlbOMWtV52oMBlAS', 1, NULL, '2025-12-14 11:49:16', '2025-12-14 11:49:16'),
(10, 3, 'Ahmad', 'Hammad@bimbel.com', '081234567890', NULL, '$2y$12$LJlqW3iZMrNNE66vWcxQzuIpc91IX6blDCVonSZMTqk6dwQGcXGEu', 1, NULL, '2025-12-16 01:34:29', '2025-12-16 01:34:29');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `announcements_program_id_foreign` (`program_id`);

--
-- Indexes for table `announcement_reads`
--
ALTER TABLE `announcement_reads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `announcement_reads_student_id_foreign` (`student_id`),
  ADD KEY `announcement_reads_announcement_id_foreign` (`announcement_id`);

--
-- Indexes for table `answer_options`
--
ALTER TABLE `answer_options`
  ADD PRIMARY KEY (`id`),
  ADD KEY `answer_options_question_id_foreign` (`question_id`);

--
-- Indexes for table `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attendances_student_id_foreign` (`student_id`),
  ADD KEY `attendances_schedule_id_foreign` (`schedule_id`);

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
-- Indexes for table `cbt_sessions`
--
ALTER TABLE `cbt_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cbt_sessions_session_token_unique` (`session_token`),
  ADD KEY `cbt_sessions_student_id_foreign` (`student_id`),
  ADD KEY `cbt_sessions_question_package_id_foreign` (`question_package_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `feedbacks`
--
ALTER TABLE `feedbacks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `feedbacks_student_id_foreign` (`student_id`),
  ADD KEY `feedbacks_admin_id_foreign` (`admin_id`);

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
-- Indexes for table `landing_contents`
--
ALTER TABLE `landing_contents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `materials`
--
ALTER TABLE `materials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `materials_subject_id_foreign` (`subject_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `packages_program_id_foreign` (`program_id`);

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
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `programs`
--
ALTER TABLE `programs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `programs_code_unique` (`code`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `questions_question_package_id_foreign` (`question_package_id`),
  ADD KEY `questions_question_category_id_foreign` (`question_category_id`);

--
-- Indexes for table `question_categories`
--
ALTER TABLE `question_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_categories_question_package_id_foreign` (`question_package_id`);

--
-- Indexes for table `question_packages`
--
ALTER TABLE `question_packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_packages_program_id_foreign` (`program_id`);

--
-- Indexes for table `question_reports`
--
ALTER TABLE `question_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_reports_question_id_foreign` (`question_id`),
  ADD KEY `question_reports_student_id_foreign` (`student_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `schedules_program_id_foreign` (`program_id`),
  ADD KEY `schedules_subject_id_foreign` (`subject_id`),
  ADD KEY `schedules_teacher_id_foreign` (`teacher_id`),
  ADD KEY `schedules_package_id_foreign` (`package_id`);

--
-- Indexes for table `schedule_participants`
--
ALTER TABLE `schedule_participants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `schedule_participants_schedule_id_foreign` (`schedule_id`),
  ADD KEY `schedule_participants_student_id_foreign` (`student_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `students_student_number_unique` (`student_number`),
  ADD KEY `students_user_id_foreign` (`user_id`);

--
-- Indexes for table `student_answers`
--
ALTER TABLE `student_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_answers_cbt_session_id_foreign` (`cbt_session_id`),
  ADD KEY `student_answers_question_id_foreign` (`question_id`),
  ADD KEY `student_answers_answer_option_id_foreign` (`answer_option_id`);

--
-- Indexes for table `student_materials`
--
ALTER TABLE `student_materials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_materials_student_id_foreign` (`student_id`),
  ADD KEY `student_materials_material_id_foreign` (`material_id`);

--
-- Indexes for table `student_packages`
--
ALTER TABLE `student_packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_packages_student_id_foreign` (`student_id`),
  ADD KEY `student_packages_package_id_foreign` (`package_id`);

--
-- Indexes for table `student_programs`
--
ALTER TABLE `student_programs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_programs_student_id_foreign` (`student_id`),
  ADD KEY `student_programs_program_id_foreign` (`program_id`);

--
-- Indexes for table `student_tryout_results`
--
ALTER TABLE `student_tryout_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_tryout_results_cbt_session_id_foreign` (`cbt_session_id`),
  ADD KEY `student_tryout_results_student_id_foreign` (`student_id`),
  ADD KEY `student_tryout_results_question_package_id_foreign` (`question_package_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subjects_code_unique` (`code`),
  ADD KEY `subjects_program_id_foreign` (`program_id`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `announcement_reads`
--
ALTER TABLE `announcement_reads`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `answer_options`
--
ALTER TABLE `answer_options`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cbt_sessions`
--
ALTER TABLE `cbt_sessions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feedbacks`
--
ALTER TABLE `feedbacks`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `landing_contents`
--
ALTER TABLE `landing_contents`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `materials`
--
ALTER TABLE `materials`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `programs`
--
ALTER TABLE `programs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `question_categories`
--
ALTER TABLE `question_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `question_packages`
--
ALTER TABLE `question_packages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `question_reports`
--
ALTER TABLE `question_reports`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `schedule_participants`
--
ALTER TABLE `schedule_participants`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `student_answers`
--
ALTER TABLE `student_answers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `student_materials`
--
ALTER TABLE `student_materials`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `student_packages`
--
ALTER TABLE `student_packages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_programs`
--
ALTER TABLE `student_programs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `student_tryout_results`
--
ALTER TABLE `student_tryout_results`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `announcement_reads`
--
ALTER TABLE `announcement_reads`
  ADD CONSTRAINT `announcement_reads_announcement_id_foreign` FOREIGN KEY (`announcement_id`) REFERENCES `announcements` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `announcement_reads_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `answer_options`
--
ALTER TABLE `answer_options`
  ADD CONSTRAINT `answer_options_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attendances`
--
ALTER TABLE `attendances`
  ADD CONSTRAINT `attendances_schedule_id_foreign` FOREIGN KEY (`schedule_id`) REFERENCES `schedules` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `attendances_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cbt_sessions`
--
ALTER TABLE `cbt_sessions`
  ADD CONSTRAINT `cbt_sessions_question_package_id_foreign` FOREIGN KEY (`question_package_id`) REFERENCES `question_packages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cbt_sessions_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `feedbacks`
--
ALTER TABLE `feedbacks`
  ADD CONSTRAINT `feedbacks_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `feedbacks_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `materials`
--
ALTER TABLE `materials`
  ADD CONSTRAINT `materials_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `packages`
--
ALTER TABLE `packages`
  ADD CONSTRAINT `packages_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_question_category_id_foreign` FOREIGN KEY (`question_category_id`) REFERENCES `question_categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `questions_question_package_id_foreign` FOREIGN KEY (`question_package_id`) REFERENCES `question_packages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `question_categories`
--
ALTER TABLE `question_categories`
  ADD CONSTRAINT `question_categories_question_package_id_foreign` FOREIGN KEY (`question_package_id`) REFERENCES `question_packages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `question_packages`
--
ALTER TABLE `question_packages`
  ADD CONSTRAINT `question_packages_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `question_reports`
--
ALTER TABLE `question_reports`
  ADD CONSTRAINT `question_reports_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `question_reports_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `schedules_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `schedules_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `schedules_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `schedule_participants`
--
ALTER TABLE `schedule_participants`
  ADD CONSTRAINT `schedule_participants_schedule_id_foreign` FOREIGN KEY (`schedule_id`) REFERENCES `schedules` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `schedule_participants_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_answers`
--
ALTER TABLE `student_answers`
  ADD CONSTRAINT `student_answers_answer_option_id_foreign` FOREIGN KEY (`answer_option_id`) REFERENCES `answer_options` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `student_answers_cbt_session_id_foreign` FOREIGN KEY (`cbt_session_id`) REFERENCES `cbt_sessions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_answers_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_materials`
--
ALTER TABLE `student_materials`
  ADD CONSTRAINT `student_materials_material_id_foreign` FOREIGN KEY (`material_id`) REFERENCES `materials` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_materials_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_packages`
--
ALTER TABLE `student_packages`
  ADD CONSTRAINT `student_packages_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_packages_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_programs`
--
ALTER TABLE `student_programs`
  ADD CONSTRAINT `student_programs_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_programs_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_tryout_results`
--
ALTER TABLE `student_tryout_results`
  ADD CONSTRAINT `student_tryout_results_cbt_session_id_foreign` FOREIGN KEY (`cbt_session_id`) REFERENCES `cbt_sessions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_tryout_results_question_package_id_foreign` FOREIGN KEY (`question_package_id`) REFERENCES `question_packages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_tryout_results_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subjects`
--
ALTER TABLE `subjects`
  ADD CONSTRAINT `subjects_program_id_foreign` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
