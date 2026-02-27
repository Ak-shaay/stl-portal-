-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 27, 2026 at 12:20 PM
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
-- Database: `stl_ioir`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `id` int(11) NOT NULL,
  `clientId` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `action` varchar(64) NOT NULL,
  `entityType` varchar(64) NOT NULL,
  `entityId` int(11) NOT NULL,
  `details` text DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`id`, `clientId`, `userId`, `action`, `entityType`, `entityId`, `details`, `createdAt`) VALUES
(1, 1, NULL, 'strategy_approved', 'strategy', 1, 'Launch Strategy approved and set as default', '2026-02-27 02:11:07'),
(2, 1, NULL, 'monthly_plan_created', 'monthly_plan', 1, 'March 2026 Launch plan created', '2026-02-27 02:11:07'),
(3, 1, NULL, 'content_approved', 'content', 1, 'LinkedIn Post - March Week 1 approved', '2026-02-27 05:11:07'),
(4, 1, NULL, 'content_approved', 'content', 2, 'Facebook Post - March Week 1 approved', '2026-02-27 05:11:07'),
(5, 1, NULL, 'strategy_created', 'strategy', 2, 'Post-Launch Strategy created as draft', '2026-02-26 07:11:07');

-- --------------------------------------------------------

--
-- Table structure for table `brand_assets`
--

CREATE TABLE `brand_assets` (
  `id` int(11) NOT NULL,
  `clientId` int(11) NOT NULL,
  `primaryLogoUrl` varchar(500) DEFAULT NULL,
  `secondaryLogoUrl` varchar(500) DEFAULT NULL,
  `iconUrl` varchar(500) DEFAULT NULL,
  `primaryColor` varchar(50) DEFAULT NULL,
  `secondaryColor` varchar(50) DEFAULT NULL,
  `accentColor` varchar(50) DEFAULT NULL,
  `backgroundColor` varchar(50) DEFAULT NULL,
  `textColor` varchar(50) DEFAULT NULL,
  `primaryFont` varchar(100) DEFAULT NULL,
  `secondaryFont` varchar(100) DEFAULT NULL,
  `headingFontSize` varchar(50) DEFAULT NULL,
  `bodyFontSize` varchar(50) DEFAULT NULL,
  `fontWeights` text DEFAULT NULL,
  `createdBy` int(11) NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brand_assets`
--

INSERT INTO `brand_assets` (`id`, `clientId`, `primaryLogoUrl`, `secondaryLogoUrl`, `iconUrl`, `primaryColor`, `secondaryColor`, `accentColor`, `backgroundColor`, `textColor`, `primaryFont`, `secondaryFont`, `headingFontSize`, `bodyFontSize`, `fontWeights`, `createdBy`, `createdAt`, `updatedAt`) VALUES
(1, 1, 'https://stlioirclinics.com/images/logo.png', '', '', '', '', '', '', '', '', '', '', '', '', 1, '2026-02-27 11:16:53', '2026-02-27 11:17:27');

-- --------------------------------------------------------

--
-- Table structure for table `brand_guidelines`
--

CREATE TABLE `brand_guidelines` (
  `id` int(11) NOT NULL,
  `clientId` int(11) NOT NULL,
  `tagline` varchar(255) DEFAULT NULL,
  `positioningStatement` text DEFAULT NULL,
  `brandVoice` text DEFAULT NULL,
  `toneGuidelines` text DEFAULT NULL,
  `keyMessages` text DEFAULT NULL,
  `messagingPillars` text DEFAULT NULL,
  `valueProposition` text DEFAULT NULL,
  `languageDos` text DEFAULT NULL,
  `languageDonts` text DEFAULT NULL,
  `createdBy` int(11) NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `brand_guidelines`
--

INSERT INTO `brand_guidelines` (`id`, `clientId`, `tagline`, `positioningStatement`, `brandVoice`, `toneGuidelines`, `keyMessages`, `messagingPillars`, `valueProposition`, `languageDos`, `languageDonts`, `createdBy`, `createdAt`, `updatedAt`) VALUES
(1, 1, 'tag line', 'DROP TABLE IF EXISTS brand_guidelines;', 'DROP TABLE IF EXISTS brand_guidelines;', 'DROP TABLE IF EXISTS brand_guidelines;', '', '', 'DROP TABLE IF EXISTS brand_guidelines;', '', '', 1, '2026-02-27 11:00:20', '2026-02-27 11:00:20');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `logo` text DEFAULT NULL,
  `primaryColor` varchar(16) DEFAULT NULL,
  `secondaryColor` varchar(16) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `name`, `slug`, `logo`, `primaryColor`, `secondaryColor`, `status`, `createdAt`, `updatedAt`) VALUES
(1, 'STL IOIR Clinics', 'stl-ioir', 'https://cdn.manus.space/hero-collaboration-team.jpg', '#0073E6', '#F77F00', 'active', '2026-02-27 07:11:07', '2026-02-27 07:11:07');

-- --------------------------------------------------------

--
-- Table structure for table `conditions`
--

CREATE TABLE `conditions` (
  `id` int(11) NOT NULL,
  `clientId` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `symptoms` text DEFAULT NULL,
  `treatments` text DEFAULT NULL,
  `relatedServices` text DEFAULT NULL,
  `createdBy` int(11) NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `conditions`
--

INSERT INTO `conditions` (`id`, `clientId`, `name`, `description`, `symptoms`, `treatments`, `relatedServices`, `createdBy`, `createdAt`, `updatedAt`) VALUES
(1, 1, 'fever', 'description', 'symptom', NULL, NULL, 1, '2026-02-27 11:16:47', '2026-02-27 11:16:47');

-- --------------------------------------------------------

--
-- Table structure for table `content`
--

CREATE TABLE `content` (
  `id` int(11) NOT NULL,
  `clientId` int(11) NOT NULL,
  `monthlyPlanId` int(11) NOT NULL,
  `scopeId` int(11) DEFAULT NULL,
  `strategyId` int(11) NOT NULL,
  `stage` enum('topic','plan','copy','creative','scheduled','published') NOT NULL DEFAULT 'topic',
  `status` enum('draft','pending_review','approved','needs_revision','rejected') NOT NULL DEFAULT 'draft',
  `topicTitle` varchar(255) DEFAULT NULL,
  `topicDescription` text DEFAULT NULL,
  `planTitle` varchar(255) DEFAULT NULL,
  `contentFormat` varchar(64) DEFAULT NULL,
  `copyBody` text DEFAULT NULL,
  `copyHashtags` text DEFAULT NULL,
  `copyCta` text DEFAULT NULL,
  `mediaUrls` text DEFAULT NULL,
  `publishedAt` timestamp NULL DEFAULT NULL,
  `publishedUrl` text DEFAULT NULL,
  `createdBy` int(11) DEFAULT NULL,
  `platform` enum('linkedin','facebook','instagram','twitter','tiktok','youtube','blog','newsletter','gmb') DEFAULT NULL,
  `contentType` varchar(64) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `copy` text DEFAULT NULL,
  `scheduledDate` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `content`
--

INSERT INTO `content` (`id`, `clientId`, `monthlyPlanId`, `scopeId`, `strategyId`, `stage`, `status`, `topicTitle`, `topicDescription`, `planTitle`, `contentFormat`, `copyBody`, `copyHashtags`, `copyCta`, `mediaUrls`, `publishedAt`, `publishedUrl`, `createdBy`, `platform`, `contentType`, `title`, `copy`, `scheduledDate`, `createdAt`, `updatedAt`) VALUES
(11, 1, 1, NULL, 1, 'creative', 'approved', 'no knife', 'action plan for nkn', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'linkedin', NULL, NULL, NULL, '2026-02-28 04:54:00', '2026-02-27 10:24:53', '2026-02-27 10:27:27'),
(12, 1, 1, NULL, 1, 'topic', 'draft', 'no knife insta post', 'appointment', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 'instagram', NULL, NULL, NULL, '2026-03-04 18:30:00', '2026-02-27 10:55:00', '2026-02-27 10:55:00');

-- --------------------------------------------------------

--
-- Table structure for table `content_calendar_topics`
--

CREATE TABLE `content_calendar_topics` (
  `id` int(11) NOT NULL,
  `clientid` int(11) NOT NULL,
  `monthlyplanid` int(11) NOT NULL,
  `strategyid` int(11) DEFAULT NULL,
  `scheduleddate` date NOT NULL,
  `topictitle` varchar(255) NOT NULL,
  `cta` text DEFAULT NULL,
  `audience` varchar(255) DEFAULT NULL,
  `platform` enum('linkedin','facebook','instagram','twitter','tiktok','youtube','blog','newsletter','gmb') NOT NULL,
  `status` enum('planned','in_progress','completed','published') NOT NULL DEFAULT 'planned',
  `contentid` int(11) DEFAULT NULL,
  `source` enum('monthly_plan','manual') NOT NULL DEFAULT 'manual',
  `notes` text DEFAULT NULL,
  `createdby` int(11) NOT NULL,
  `createdat` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedat` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `content_calendar_topics`
--

INSERT INTO `content_calendar_topics` (`id`, `clientid`, `monthlyplanid`, `strategyid`, `scheduleddate`, `topictitle`, `cta`, `audience`, `platform`, `status`, `contentid`, `source`, `notes`, `createdby`, `createdat`, `updatedat`) VALUES
(6, 1, 1, NULL, '2026-03-02', 'no knife', 'action plan for nkn', 'patients', 'linkedin', 'planned', NULL, 'manual', NULL, 1, '2026-02-27 09:41:16', '2026-02-27 09:41:16'),
(7, 1, 1, NULL, '2026-03-02', 'no knife', 'action plan for nkn', 'patients', 'linkedin', 'planned', NULL, 'manual', NULL, 1, '2026-02-27 09:41:46', '2026-02-27 09:41:46'),
(8, 1, 1, NULL, '2026-03-02', 'no knife', 'website', 'patients 40-50', 'twitter', 'planned', NULL, 'manual', NULL, 1, '2026-02-27 09:43:05', '2026-02-27 09:43:05'),
(9, 1, 8, NULL, '2026-04-08', 'no knife', 'test', 'patients 40-50', 'twitter', 'planned', NULL, 'manual', NULL, 1, '2026-02-27 09:46:03', '2026-02-27 09:46:03'),
(10, 1, 1, NULL, '2026-03-05', 'no knife insta post', 'appointment', 'patients 40-50', 'instagram', 'planned', NULL, 'manual', NULL, 1, '2026-02-27 10:00:57', '2026-02-27 10:00:57');

-- --------------------------------------------------------

--
-- Table structure for table `content_comments`
--

CREATE TABLE `content_comments` (
  `id` int(11) NOT NULL,
  `contentId` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `comment` text NOT NULL,
  `action` enum('comment','approve','request_changes','reject') DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `content_comments`
--

INSERT INTO `content_comments` (`id`, `contentId`, `userId`, `comment`, `action`, `createdAt`) VALUES
(1, 11, 1, 'test', 'approve', '2026-02-27 04:57:27');

-- --------------------------------------------------------

--
-- Table structure for table `content_scope`
--

CREATE TABLE `content_scope` (
  `id` int(11) NOT NULL,
  `monthlyPlanId` int(11) NOT NULL,
  `platform` varchar(64) NOT NULL,
  `contentType` varchar(64) NOT NULL,
  `quantity` int(11) NOT NULL,
  `budget` decimal(10,2) DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `content_scope`
--

INSERT INTO `content_scope` (`id`, `monthlyPlanId`, `platform`, `contentType`, `quantity`, `budget`, `createdAt`) VALUES
(25, 9, 'linkedin', 'post', 12, NULL, '2026-02-27 10:51:46'),
(26, 9, 'facebook', 'post', 16, NULL, '2026-02-27 10:51:46'),
(27, 9, 'instagram', 'post', 12, NULL, '2026-02-27 10:51:46');

-- --------------------------------------------------------

--
-- Table structure for table `content_tags`
--

CREATE TABLE `content_tags` (
  `id` int(11) NOT NULL,
  `contentId` int(11) NOT NULL,
  `tagType` enum('persona','service','condition','funnel_stage') NOT NULL,
  `tagId` int(11) NOT NULL,
  `tagValue` varchar(255) DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `monthly_plans`
--

CREATE TABLE `monthly_plans` (
  `id` int(11) NOT NULL,
  `clientId` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `month` varchar(7) NOT NULL,
  `status` enum('draft','approved','archived') NOT NULL DEFAULT 'draft',
  `notes` text DEFAULT NULL,
  `createdby` int(11) NOT NULL DEFAULT 1,
  `approvedby` int(11) DEFAULT NULL,
  `approvedat` timestamp NULL DEFAULT NULL,
  `lockedat` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `monthly_plans`
--

INSERT INTO `monthly_plans` (`id`, `clientId`, `name`, `month`, `status`, `notes`, `createdby`, `approvedby`, `approvedat`, `lockedat`, `createdAt`, `updatedAt`) VALUES
(1, 1, 'March 2026 Launch', '2026-03', 'approved', 'Grand opening month. Focus on physician referrals and launch week visibility. Week 1: Introducing STL IOIR. Week 2: Pinhole Advantage. Week 3: Launch Week (Mar 10-14). Week 4: Patient Success Stories.', 1, NULL, NULL, NULL, '2026-02-27 07:11:07', '2026-02-27 10:52:15'),
(9, 1, 'My strategy', '2026-04', '', 'no knife needed notese', 1, NULL, NULL, NULL, '2026-02-27 10:47:45', '2026-02-27 10:52:15');

-- --------------------------------------------------------

--
-- Table structure for table `monthly_plan_strategies`
--

CREATE TABLE `monthly_plan_strategies` (
  `id` int(11) NOT NULL,
  `monthlyPlanId` int(11) NOT NULL,
  `strategyId` int(11) NOT NULL,
  `allocation` int(11) NOT NULL DEFAULT 100,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `monthly_plan_strategies`
--

INSERT INTO `monthly_plan_strategies` (`id`, `monthlyPlanId`, `strategyId`, `allocation`, `createdAt`) VALUES
(16, 9, 10, 100, '2026-02-27 10:51:46');

-- --------------------------------------------------------

--
-- Table structure for table `personas`
--

CREATE TABLE `personas` (
  `id` int(11) NOT NULL,
  `clientId` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `demographics` text DEFAULT NULL,
  `psychographics` text DEFAULT NULL,
  `painPoints` text DEFAULT NULL,
  `goals` text DEFAULT NULL,
  `preferredChannels` text DEFAULT NULL,
  `createdBy` int(11) NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `personas`
--

INSERT INTO `personas` (`id`, `clientId`, `name`, `description`, `demographics`, `psychographics`, `painPoints`, `goals`, `preferredChannels`, `createdBy`, `createdAt`, `updatedAt`) VALUES
(3, 1, 'Akshay K', NULL, NULL, NULL, NULL, NULL, NULL, 1, '2026-02-27 11:06:19', '2026-02-27 11:06:19');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `clientId` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `benefits` text DEFAULT NULL,
  `targetPersonas` text DEFAULT NULL,
  `createdBy` int(11) NOT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `clientId`, `name`, `description`, `category`, `benefits`, `targetPersonas`, `createdBy`, `createdAt`, `updatedAt`) VALUES
(2, 1, 'Y90', NULL, NULL, NULL, NULL, 1, '2026-02-27 11:07:23', '2026-02-27 11:07:23');

-- --------------------------------------------------------

--
-- Table structure for table `strategies`
--

CREATE TABLE `strategies` (
  `id` int(11) NOT NULL,
  `clientId` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `version` varchar(32) DEFAULT NULL,
  `status` enum('draft','pending_approval','approved','archived') NOT NULL DEFAULT 'draft',
  `isDefault` tinyint(1) NOT NULL DEFAULT 0,
  `funnelConfig` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`funnelConfig`)),
  `platformAllocation` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`platformAllocation`)),
  `budgetAllocation` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`budgetAllocation`)),
  `timeline` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`timeline`)),
  `notes` text DEFAULT NULL,
  `createdBy` int(11) NOT NULL DEFAULT 1,
  `approvedBy` int(11) DEFAULT NULL,
  `approvedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `strategies`
--

INSERT INTO `strategies` (`id`, `clientId`, `name`, `version`, `status`, `isDefault`, `funnelConfig`, `platformAllocation`, `budgetAllocation`, `timeline`, `notes`, `createdBy`, `approvedBy`, `approvedAt`, `createdAt`, `updatedAt`) VALUES
(1, 1, 'Launch Strategy', '1.0', 'approved', 1, '{\"tiers\":[{\"name\":\"Tier 1: Authority\",\"description\":\"Establish Dr. Vaheesan as physician\'s choice\",\"channels\":[\"LinkedIn\",\"Physician Networks\",\"Tumor Boards\"]},{\"name\":\"Tier 2: Education\",\"description\":\"Answer what is IO/IR?\",\"channels\":[\"Facebook\",\"Website\",\"YouTube\"]},{\"name\":\"Tier 3: Action\",\"description\":\"Make it easy to refer or book\",\"channels\":[\"Google Search\",\"Referral Portal\",\"Direct Outreach\"]}]}', '{\"linkedin\":60,\"facebook\":30,\"instagram\":10}', '{\"linkedin\":800,\"facebook\":600,\"google\":200}', '{\"phases\":[{\"name\":\"Pre-Launch\",\"startDate\":\"2026-02-18\",\"endDate\":\"2026-03-07\",\"goals\":\"Build awareness & anticipation. 500+ followers, website traffic growth, physician awareness\"},{\"name\":\"Launch Week\",\"startDate\":\"2026-03-10\",\"endDate\":\"2026-03-14\",\"goals\":\"Maximize visibility & momentum. 2,000+ website visits, peak engagement, launch buzz\"},{\"name\":\"Post-Launch\",\"startDate\":\"2026-03-15\",\"endDate\":\"2026-05-31\",\"goals\":\"Sustain engagement & build pipeline. 1,500+ followers, 15+ referring physicians, 50+ reviews\"}]}', 'Authority First, Referrals Primary. One referring physician = 100 direct patients. Focus on LinkedIn for physician referrals (60%), Facebook for patient education (30%), Instagram for awareness (10%).', 1, NULL, NULL, '2026-02-27 07:11:07', '2026-02-27 07:11:07'),
(10, 1, 'My strategy', '1.0', 'draft', 0, '{\"tiers\":[{\"name\":\"Tier 1: Authority\",\"description\":\"Establish as physician\'s choice\",\"channels\":[\"LinkedIn\",\"Physician Networks\",\"Tumor Boards\"]},{\"name\":\"Tier 2: Education\",\"description\":\"Answer what is IO/IR\",\"channels\":[\"Facebook\",\"Website\",\"YouTube\"]},{\"name\":\"Tier 3: Action\",\"description\":\"Make it easy to refer or book\",\"channels\":[\"Google Search\",\"Referral Portal\",\"Direct Outreach\"]}]}', '{\"linkedin\":60,\"facebook\":10,\"instagram\":10}', '{\"linkedin\":800,\"facebook\":600,\"google\":200}', '{\"phases\":[{\"name\":\"Pre-Launch\",\"startDate\":\"2026-02-18\",\"endDate\":\"2026-03-07\",\"goals\":\"Build awareness & anticipation\"},{\"name\":\"Launch Week\",\"startDate\":\"2026-03-10\",\"endDate\":\"2026-03-14\",\"goals\":\"Maximize visibility & momentum\"},{\"name\":\"Post-Launch\",\"startDate\":\"2026-03-15\",\"endDate\":\"2026-05-31\",\"goals\":\"Sustain engagement & build pipeline\"}]}', 'New strategy to improve performance', 1, NULL, NULL, '2026-02-27 10:46:55', '2026-02-27 10:46:55');

-- --------------------------------------------------------

--
-- Table structure for table `strategy_conditions`
--

CREATE TABLE `strategy_conditions` (
  `id` int(11) NOT NULL,
  `strategyId` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `sortOrder` int(11) NOT NULL DEFAULT 0,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `strategy_conditions`
--

INSERT INTO `strategy_conditions` (`id`, `strategyId`, `name`, `description`, `sortOrder`, `createdAt`) VALUES
(9, 10, 'Liver Cancer', 'Primary and metastatic liver tumors', 0, '2026-02-27 10:46:55'),
(10, 10, 'Kidney Cancer', 'Renal cell carcinoma', 1, '2026-02-27 10:46:55');

-- --------------------------------------------------------

--
-- Table structure for table `strategy_personas`
--

CREATE TABLE `strategy_personas` (
  `id` int(11) NOT NULL,
  `strategyId` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `demographics` text DEFAULT NULL,
  `painPoints` text DEFAULT NULL,
  `goals` text DEFAULT NULL,
  `sortOrder` int(11) NOT NULL DEFAULT 0,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `strategy_personas`
--

INSERT INTO `strategy_personas` (`id`, `strategyId`, `name`, `description`, `demographics`, `painPoints`, `goals`, `sortOrder`, `createdAt`) VALUES
(5, 10, 'Referring Physician', 'Medical oncologists, surgeons', '40-65 years old, St. Louis area', 'Need fast turnaround for patients', 'Reliable referral partner', 0, '2026-02-27 10:46:55');

-- --------------------------------------------------------

--
-- Table structure for table `strategy_services`
--

CREATE TABLE `strategy_services` (
  `id` int(11) NOT NULL,
  `strategyId` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `sortOrder` int(11) NOT NULL DEFAULT 0,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `strategy_services`
--

INSERT INTO `strategy_services` (`id`, `strategyId`, `name`, `description`, `sortOrder`, `createdAt`) VALUES
(9, 10, 'Y90 Radioembolization', 'Liver cancer treatment', 0, '2026-02-27 10:46:55'),
(10, 10, 'TACE', 'Transarterial chemoembolization', 1, '2026-02-27 10:46:55');

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` int(11) NOT NULL,
  `clientId` int(11) NOT NULL,
  `createdBy` int(11) NOT NULL,
  `assignedTo` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `category` enum('content_request','design_request','technical_issue','question','other') NOT NULL,
  `priority` enum('low','medium','high','urgent') NOT NULL DEFAULT 'medium',
  `status` enum('open','in_progress','pending_client','resolved','closed') NOT NULL DEFAULT 'open',
  `slaDeadline` timestamp NULL DEFAULT NULL,
  `resolvedAt` timestamp NULL DEFAULT NULL,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`id`, `clientId`, `createdBy`, `assignedTo`, `title`, `description`, `category`, `priority`, `status`, `slaDeadline`, `resolvedAt`, `createdAt`, `updatedAt`) VALUES
(1, 1, 1, NULL, 'test', 'no knife insta postno knife insta post', 'other', 'medium', 'closed', NULL, '2026-02-27 05:02:48', '2026-02-27 10:32:38', '2026-02-27 10:32:48'),
(2, 1, 1, NULL, 'new ticket', 'test ticket creation', 'content_request', 'urgent', 'open', NULL, NULL, '2026-02-27 10:33:44', '2026-02-27 10:33:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_activity_log_client` (`clientId`);

--
-- Indexes for table `brand_assets`
--
ALTER TABLE `brand_assets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clientId` (`clientId`);

--
-- Indexes for table `brand_guidelines`
--
ALTER TABLE `brand_guidelines`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clientId` (`clientId`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `conditions`
--
ALTER TABLE `conditions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `content`
--
ALTER TABLE `content`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_content_client` (`clientId`),
  ADD KEY `fk_content_plan` (`monthlyPlanId`),
  ADD KEY `fk_content_strategy` (`strategyId`),
  ADD KEY `fk_content_scope` (`scopeId`);

--
-- Indexes for table `content_calendar_topics`
--
ALTER TABLE `content_calendar_topics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `content_comments`
--
ALTER TABLE `content_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_content_comments_content` (`contentId`);

--
-- Indexes for table `content_scope`
--
ALTER TABLE `content_scope`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `content_tags`
--
ALTER TABLE `content_tags`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `monthly_plans`
--
ALTER TABLE `monthly_plans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_monthly_plans_client` (`clientId`);

--
-- Indexes for table `monthly_plan_strategies`
--
ALTER TABLE `monthly_plan_strategies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personas`
--
ALTER TABLE `personas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `strategies`
--
ALTER TABLE `strategies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_strategies_client` (`clientId`);

--
-- Indexes for table `strategy_conditions`
--
ALTER TABLE `strategy_conditions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `strategy_personas`
--
ALTER TABLE `strategy_personas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `strategy_services`
--
ALTER TABLE `strategy_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `brand_assets`
--
ALTER TABLE `brand_assets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `brand_guidelines`
--
ALTER TABLE `brand_guidelines`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `conditions`
--
ALTER TABLE `conditions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `content`
--
ALTER TABLE `content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `content_calendar_topics`
--
ALTER TABLE `content_calendar_topics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `content_comments`
--
ALTER TABLE `content_comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `content_scope`
--
ALTER TABLE `content_scope`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `content_tags`
--
ALTER TABLE `content_tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `monthly_plans`
--
ALTER TABLE `monthly_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `monthly_plan_strategies`
--
ALTER TABLE `monthly_plan_strategies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `personas`
--
ALTER TABLE `personas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `strategies`
--
ALTER TABLE `strategies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `strategy_conditions`
--
ALTER TABLE `strategy_conditions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `strategy_personas`
--
ALTER TABLE `strategy_personas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `strategy_services`
--
ALTER TABLE `strategy_services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD CONSTRAINT `fk_activity_log_client` FOREIGN KEY (`clientId`) REFERENCES `clients` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `content`
--
ALTER TABLE `content`
  ADD CONSTRAINT `fk_content_client` FOREIGN KEY (`clientId`) REFERENCES `clients` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_content_plan` FOREIGN KEY (`monthlyPlanId`) REFERENCES `monthly_plans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_content_scope` FOREIGN KEY (`scopeId`) REFERENCES `content_scope` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_content_strategy` FOREIGN KEY (`strategyId`) REFERENCES `strategies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `content_comments`
--
ALTER TABLE `content_comments`
  ADD CONSTRAINT `fk_content_comments_content` FOREIGN KEY (`contentId`) REFERENCES `content` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `monthly_plans`
--
ALTER TABLE `monthly_plans`
  ADD CONSTRAINT `fk_monthly_plans_client` FOREIGN KEY (`clientId`) REFERENCES `clients` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `strategies`
--
ALTER TABLE `strategies`
  ADD CONSTRAINT `fk_strategies_client` FOREIGN KEY (`clientId`) REFERENCES `clients` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
