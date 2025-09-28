-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Sep 26, 2025 at 09:25 PM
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
-- Database: `inventory_management_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Laptops', 'laptops', '2025-09-15 07:33:06', NULL),
(2, 'Hardware', 'hardware', '2025-09-15 07:33:06', NULL),
(3, 'Smartphones', 'smartphones', '2025-09-15 07:33:06', NULL),
(4, 'Speakers', 'speakers', '2025-09-15 07:33:06', NULL),
(5, 'Software', 'software', '2025-09-15 07:33:06', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `account_holder` varchar(255) DEFAULT NULL,
  `account_number` varchar(255) DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `name`, `email`, `phone`, `address`, `photo`, `account_holder`, `account_number`, `bank_name`, `created_at`, `updated_at`) VALUES
(1, 'Emilio Howell', 'oberbrunner.guadalupe@example.com', '(404) 891-7413', '594 Ferry Port Apt. 107\nEast Selenaland, VA 36167-4700', NULL, 'Ms. Cordia Wilderman Sr.', '18018124', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(2, 'Amir Goodwin', 'oswald91@example.com', '(785) 437-4663', '82456 Merl Bridge\nAlvertafurt, SC 65529', NULL, 'Hadley Heathcote', '42331457', 'Mandiri', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(3, 'Jeromy Block', 'modesto.spinka@example.org', '1-580-273-0052', '751 Jamie Ford Apt. 014\nStammview, GA 93416-3934', NULL, 'Eddie Spencer', '90515122', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(4, 'Abigail Jacobs', 'dion.green@example.org', '+18062993763', '925 Octavia Fall\nEarlport, KY 54876-7670', NULL, 'Jacklyn Blick IV', '27702521', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(5, 'Weldon Stanton', 'lavina06@example.com', '617-827-6719', '102 Sporer Isle\nRettafort, NC 77629', NULL, 'Prof. Garnet Klocko', '72246256', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(6, 'Darwin Sawayn MD', 'valentine37@example.com', '+1.337.865.4818', '75014 Halvorson Curve\nHoppeborough, PA 19846-9117', NULL, 'Prof. Rita Hansen Sr.', '65761471', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(7, 'Sonya Bradtke', 'sheidenreich@example.net', '+1 (571) 877-6108', '14371 Elise Cliff Suite 032\nOrtizmouth, WV 98775', NULL, 'Tyrique Hegmann', '55043040', 'Mandiri', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(8, 'Itzel Eichmann', 'theron.zieme@example.org', '(540) 748-4276', '95376 Hickle Common\nNorth June, GA 69897-9124', NULL, 'Dr. Conner Brakus V', '27054857', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(9, 'Miss Alanis Stoltenberg', 'celestine.cremin@example.net', '952-279-4852', '53514 Pollich Pass Apt. 719\nWest Lula, WY 86788-3505', NULL, 'Leonardo Stehr', '14678569', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(10, 'Abdul McLaughlin', 'vpurdy@example.net', '(862) 303-3958', '4010 Dicki Roads\nWittinghaven, OK 84514-6848', NULL, 'Dr. Tyrique Graham', '71954180', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(11, 'Dr. Luciano Larson', 'carter.earline@example.com', '(573) 966-2683', '3546 Greenfelder Run Apt. 135\nWest Aurelieberg, IL 71184', NULL, 'Irving Reichel', '97332798', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(12, 'Coleman Conn', 'tcrona@example.net', '+1-352-212-9836', '20173 Nick Fall\nShyannhaven, DE 84297-7488', NULL, 'Dr. Eloise Rau', '97758044', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(13, 'Reece Jaskolski', 'moore.margie@example.com', '620-758-4533', '7416 Wiegand Passage\nIgnatiusfurt, NC 04488', NULL, 'Bo Steuber', '67459415', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(14, 'Miss Yoshiko Ward I', 'otho41@example.org', '+1-218-787-5694', '8916 Schmeler Harbor\nShaunshire, SC 90029', NULL, 'Kevon Kirlin Sr.', '50293439', 'Mandiri', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(15, 'Rahul Luettgen', 'pablo.welch@example.org', '+1.929.494.5582', '68248 Raphael Ridge\nSawaynland, OH 43275-8597', NULL, 'Verna Langosh', '62255704', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(16, 'Prof. Noe Hudson', 'qdibbert@example.org', '+1 (908) 222-0081', '43473 Bahringer Tunnel\nSouth Nathanborough, DE 15920-5758', NULL, 'Berry Schamberger', '69906680', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(17, 'Shyanne Rosenbaum', 'kamren.grimes@example.com', '(337) 515-4290', '75251 Kuphal Spurs\nKohlerchester, CT 04123', NULL, 'Ettie Parisian III', '28471646', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(18, 'Chyna Howell', 'xlegros@example.com', '864.443.0148', '393 Hintz Circles Apt. 862\nOrieburgh, ME 63923', NULL, 'Miss Lupe Wilkinson V', '80808785', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(19, 'Ms. Shea Leannon II', 'senger.reyna@example.net', '820.999.2442', '28924 Kristoffer Views Suite 587\nNorth Arno, UT 33468', NULL, 'Virgil McKenzie', '14700165', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(20, 'Araceli Schoen', 'tpfannerstill@example.com', '267-785-1149', '64612 Darby Station Suite 316\nEast Maximoville, SD 22352', NULL, 'Nelson Hintz', '79270548', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(21, 'Leola Price', 'favian.carter@example.net', '+1-216-927-0177', '8396 Anna Crossroad Suite 139\nNorth George, NV 54461', NULL, 'Roselyn Marquardt', '69130518', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(22, 'Bessie Wintheiser', 'kilback.garett@example.org', '380.493.9129', '2873 Tina Plaza Apt. 242\nWest Lavina, MT 78725', NULL, 'Vince Romaguera', '97676432', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(23, 'Dr. Malcolm Halvorson', 'dameon.keebler@example.net', '+1.878.399.8546', '371 Elyse Extensions\nSouth Hazle, AZ 75317', NULL, 'Joey Cole IV', '84605888', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(24, 'Yazmin Weimann Sr.', 'uhodkiewicz@example.net', '+1-412-409-6137', '691 Lessie Ridge\nEast Royalfurt, AR 50855-2513', NULL, 'Nelda Smith V', '83008757', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(25, 'Ariel Gulgowski', 'anabelle.jacobson@example.net', '260.493.8517', '283 Wendy Rapid\nLake Desmond, WI 99249', NULL, 'Prof. Adalberto Kub', '85808171', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(26, 'Jerry Dickens', 'hayden68@example.net', '+1.650.349.4189', '635 Dee Knoll Apt. 710\nJammiestad, AK 67544-1941', NULL, 'Prof. Mellie Herzog I', '24186972', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(27, 'Giovanny Emard Sr.', 'meggie.schultz@example.com', '1-936-212-2367', '7989 Abernathy Key\nDonnellystad, AL 28272-4998', NULL, 'Buford McDermott Sr.', '14109179', 'Mandiri', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(28, 'Jade Lehner', 'stephania.lubowitz@example.net', '773-647-8865', '161 Franz Prairie\nGaylordshire, MN 31378', NULL, 'Marjory Weber', '89786682', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(29, 'Mr. Arch Hintz', 'stromp@example.com', '+1.786.338.5010', '86436 Kerluke Rue Apt. 979\nDavisbury, MI 28823', NULL, 'Conner Senger', '47016972', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(30, 'Ms. Tina Ferry', 'elwin52@example.org', '1-914-926-5431', '169 Manuela Trail Apt. 351\nWalkerborough, AZ 34511-5213', NULL, 'Katherine Gottlieb', '16549266', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(31, 'Mr. Zakary Kshlerin', 'josefina27@example.org', '1-234-586-5302', '849 Kenyatta Hollow Suite 339\nSouth Berenice, WV 78369-4029', NULL, 'Mrs. Lavonne Halvorson DDS', '19384983', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(32, 'Melyssa Gerlach', 'gmorar@example.com', '+1-484-734-4554', '8526 Jaskolski Light Apt. 634\nSouth Reilly, TX 30389-8542', NULL, 'Eleonore Botsford Sr.', '64161092', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(33, 'Bethany Cassin', 'collier.hans@example.net', '1-281-767-4246', '589 Abbie Spur\nWest Delaney, MO 56467-1094', NULL, 'Aida Hegmann', '67992131', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(34, 'Cheyenne Ziemann III', 'milford02@example.org', '1-650-414-7919', '239 Jakubowski Point Apt. 784\nNicolashaven, NE 29180', NULL, 'Delmer Shanahan', '10246699', 'Mandiri', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(35, 'Valentina Crona', 'aubrey.ritchie@example.org', '+1-252-819-9114', '9704 Alverta Creek Suite 783\nLake Marioshire, LA 02146-7705', NULL, 'Matt Schmeler', '65492104', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(36, 'Otilia Lubowitz', 'vidal.bogisich@example.net', '(520) 233-9237', '181 Howe Junction Apt. 928\nSouth Kevenstad, CA 77752-5082', NULL, 'Salvatore O\'Conner', '71873207', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(37, 'Drake Predovic MD', 'daryl37@example.net', '816.515.8550', '174 Olen Highway Apt. 702\nDeanfort, MS 96578', NULL, 'Chris VonRueden', '37095142', 'Mandiri', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(38, 'Flossie Stiedemann', 'wiza.antwon@example.net', '352-540-5121', '3063 Gutkowski Well Apt. 132\nWest Susannaville, MI 92833', NULL, 'Charles Morar', '45127710', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(39, 'Ewald Schinner III', 'uwill@example.org', '870-738-1511', '369 Heaney Track\nLake Jalentown, MA 67854', NULL, 'Dr. Chance Gerhold I', '38250954', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(40, 'Opal Berge', 'leffler.chelsey@example.net', '+1 (770) 936-7924', '44525 Kuvalis Spur Suite 797\nSouth Eden, NC 68159', NULL, 'Schuyler Bayer II', '74481477', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(41, 'Shany Reilly Sr.', 'roger45@example.com', '(442) 633-4984', '685 Brendan Pass\nBurleyborough, NY 78488', NULL, 'Dr. Joesph Dietrich MD', '21585354', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(42, 'Miss Marquise Kohler', 'hahn.emerald@example.net', '+1.947.581.4725', '783 Mia Stream\nNorth Abdielstad, TX 05011-6865', NULL, 'Zita Skiles', '61019246', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(43, 'Terrell Tremblay II', 'tbreitenberg@example.com', '(971) 749-2045', '456 Graciela Fields Suite 377\nPort Pietrobury, WY 20958', NULL, 'Dax Strosin', '37330201', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(44, 'Ettie Lemke', 'kovacek.ruben@example.org', '+18722142200', '6273 Celine Mall\nRicemouth, AR 32862', NULL, 'Clementina Bode', '61836487', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(45, 'Mattie Kozey', 'asia.grimes@example.net', '+1-631-832-4141', '86931 Grady Neck\nPort Betty, RI 57515', NULL, 'Noemi McGlynn', '74138120', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(46, 'Shea Pouros', 'keara99@example.org', '(773) 433-4046', '603 Dino Divide\nKovacekberg, NJ 55007', NULL, 'Hilbert Hermiston', '67662104', 'Mandiri', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(47, 'Desiree Volkman', 'daugherty.vladimir@example.net', '1-669-948-0990', '111 Davis Freeway\nJudahstad, CA 46063-4968', NULL, 'Dr. Bryce Bartoletti Sr.', '85168615', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(48, 'Dr. Josh McLaughlin I', 'sydni01@example.com', '+1.928.957.3148', '798 Jacey Parkway\nNorth Elza, IA 80194', NULL, 'Waylon Mueller', '25150047', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(49, 'Luis Ziemann', 'nmcglynn@example.com', '(708) 819-1929', '30636 Deonte Trace\nNew Carolanne, KY 69421-1769', NULL, 'Maddison Hansen Sr.', '48139872', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(50, 'Dr. Marvin Mayert', 'rokeefe@example.com', '385.645.0226', '96352 Eden Flats Apt. 752\nRhodatown, DE 93803-6843', NULL, 'Mrs. Gudrun Kessler', '43673530', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(51, 'Dr. Garett Schuster', 'carroll.eudora@example.net', '1-423-830-3795', '913 Watson Mountain Suite 379\nLake Lizzie, ME 17125-7573', NULL, 'Lottie Hoppe', '56273019', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(52, 'Vladimir Kris DVM', 'kunde.alberto@example.net', '+1 (930) 582-4157', '45942 Adelia Station Apt. 515\nNorth Daltonland, NM 67136', NULL, 'Dr. Garry Herzog', '34715312', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(53, 'Mustafa Stracke', 'lexus90@example.net', '+1 (847) 748-7631', '170 McDermott Squares Suite 668\nStoltenbergshire, LA 24825', NULL, 'Chaim Schaden', '53902538', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(54, 'Prof. Fredy Franecki DVM', 'ajones@example.org', '+1-425-625-4503', '6040 Pacocha Village\nAbbieborough, MN 58581-3008', NULL, 'Gaetano Schulist', '85362410', 'Mandiri', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(55, 'Eli Bayer', 'bryce.beahan@example.net', '1-678-579-1206', '11181 Sheila Manor Apt. 512\nHarberton, LA 75442-2252', NULL, 'Cordelia Kozey', '35952692', 'Mandiri', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(56, 'Prof. Omari Crona I', 'joe29@example.org', '360.766.1426', '809 Jalen Crossing Suite 292\nNorth Marian, NC 34307', NULL, 'Arjun Brown', '83802985', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(57, 'Dr. Gerald Beatty DDS', 'lazaro.kutch@example.net', '248.800.4087', '59616 D\'angelo Summit Suite 600\nPricetown, MN 36016-1030', NULL, 'Catherine Wunsch', '97858071', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(58, 'Dr. Noel Hayes DVM', 'eichmann.sylvia@example.org', '743.477.9797', '607 Abbey Village Suite 551\nPort Lonie, AK 05215-2243', NULL, 'Monty Kulas', '75006973', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(59, 'Gus Hane', 'xheidenreich@example.org', '(303) 751-8183', '40564 Huel Ranch Apt. 824\nPort Cullen, WV 65925-5747', NULL, 'Stephania Kerluke', '99375312', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(60, 'Tiana Mante', 'ogrady@example.com', '(773) 839-6429', '474 Rosenbaum Mission\nKoelpinchester, MA 17004-3755', NULL, 'Brandon Bosco', '75178045', 'Mandiri', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(61, 'Mr. Granville Conroy V', 'lmedhurst@example.net', '(216) 660-9375', '219 Rosenbaum Brook\nSouth Maurine, SC 02250-8892', NULL, 'Abe Wehner', '73057434', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(62, 'Mr. Hadley Senger III', 'torp.mellie@example.com', '(507) 665-5645', '45101 Effertz Spur Suite 990\nPort Kelly, GA 13037-0790', NULL, 'Alexane Howe', '25787501', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(63, 'Malachi Fadel', 'ondricka.estell@example.com', '(272) 905-5222', '96540 Earnestine Manor Apt. 406\nNoraview, MT 44902', NULL, 'Prof. Timmy O\'Reilly', '41784158', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(64, 'Mattie Muller', 'hill.domenica@example.org', '(419) 845-3258', '25008 Destinee Spurs\nMantebury, DC 24398', NULL, 'Merle Smitham MD', '59727941', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(65, 'Gudrun Okuneva V', 'bbayer@example.com', '540.939.3652', '466 Welch Estates Suite 160\nNorth Larontown, IA 52843', NULL, 'Berniece Wilkinson III', '35726829', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(66, 'Marjolaine Trantow', 'shansen@example.net', '+15049826430', '52413 Stracke Springs Apt. 005\nWest Devyn, UT 42980', NULL, 'Mr. Khalil Nikolaus', '31922996', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(67, 'Estella Prosacco', 'bednar.dannie@example.org', '+15514207621', '1702 Cassin Skyway Apt. 534\nKautzerchester, TX 55987', NULL, 'Rachel Labadie', '72993465', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(68, 'Maymie Quitzon', 'lynch.uriel@example.org', '(909) 433-6364', '649 Hill Mission Apt. 890\nNew Everett, ID 46514-0054', NULL, 'Lorenz Langworth', '33915698', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(69, 'Eugenia Reynolds', 'elda54@example.net', '(320) 952-8982', '1917 Karlee Summit Apt. 715\nPort Reva, MN 85235', NULL, 'Mrs. Earline Dicki', '36228800', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(70, 'Dr. Nicholaus Kerluke I', 'joanny21@example.net', '551-841-1702', '4005 Will Estate Suite 811\nWeberburgh, NH 99805', NULL, 'Dr. Loy Schuster', '59497042', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(71, 'Cale Swaniawski', 'dejah.keeling@example.net', '801-946-9871', '837 Webster Station\nPort Monicaburgh, IN 66439-0195', NULL, 'Dr. Maia Keeling Sr.', '45097755', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(72, 'Elfrieda Schroeder', 'abbott.andy@example.com', '+1-781-696-2574', '62051 Waelchi Curve\nEast Conradtown, IN 10237', NULL, 'Miss Ariane Hessel IV', '87874236', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(73, 'Jaycee Leannon', 'fidel35@example.com', '(779) 863-5953', '153 Melvin Expressway\nWest Roslyn, WY 02214-9524', NULL, 'Mose Kemmer', '29281390', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(74, 'Prof. Meghan Kirlin PhD', 'trudie24@example.net', '714.793.4887', '8980 Melisa Pines Apt. 793\nLake Alysson, VA 65427', NULL, 'Lonnie Von', '25146517', 'Mandiri', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(75, 'Prof. Meredith Kilback IV', 'arnold.pfeffer@example.com', '520.375.5822', '3304 Lucile Rue Apt. 676\nWymanmouth, AL 61891-5632', NULL, 'Maegan Gorczany', '96508925', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(76, 'Walton Becker', 'ledner.virginia@example.net', '380.499.6355', '433 Labadie Shores Apt. 165\nNew Napoleon, NM 48450', NULL, 'Penelope Pfeffer', '35700791', 'BRI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(77, 'Dr. Westley Ortiz Jr.', 'shields.reese@example.net', '325-881-2330', '862 Fritsch Ville\nWest Pearlieton, NC 93592', NULL, 'Fidel Wisozk', '21373319', 'BCA', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(78, 'Bianka Volkman', 'janae.daniel@example.com', '1-402-281-8904', '129 Trantow Via\nWest Rorymouth, NM 59236-7160', NULL, 'Mr. Juvenal Botsford', '13329584', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(79, 'Ayana Casper', 'lucienne21@example.org', '1-845-856-3116', '6059 Christop Ranch Suite 876\nLake Silas, CA 97959', NULL, 'Erich McClure', '61238698', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(80, 'Charlotte Douglas', 'deborah90@example.org', '+1 (724) 291-8446', '13186 Gislason Drive\nLake Alport, ID 87566-2375', NULL, 'Prof. Theresia Zemlak DVM', '78355064', 'BSI', '2025-09-15 07:33:06', '2025-09-15 07:33:06');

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
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_04_30_150318_create_customers_table', 1),
(6, '2023_05_01_111143_create_suppliers_table', 1),
(7, '2023_05_02_114617_create_categories_table', 1),
(8, '2023_05_02_122454_create_units_table', 1),
(9, '2023_05_02_140630_create_products_table', 1),
(10, '2023_05_04_084431_create_orders_table', 1),
(11, '2023_05_04_084646_create_order_details_table', 1),
(12, '2023_05_04_173440_create_shoppingcart_table', 1),
(13, '2023_05_06_142348_create_purchases_table', 1),
(14, '2023_05_06_143104_create_purchase_details_table', 1),
(15, '2023_11_03_140528_create_quotations_table', 1),
(16, '2023_11_03_140529_create_quotation_details_table', 1),
(17, '2023_11_17_183122_create_notifications_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `order_date` varchar(255) NOT NULL,
  `order_status` tinyint(4) NOT NULL COMMENT '0 - Pending / 1 - Complete',
  `total_products` int(11) NOT NULL,
  `sub_total` int(11) NOT NULL,
  `vat` int(11) NOT NULL,
  `total` int(11) NOT NULL,
  `invoice_no` varchar(255) NOT NULL,
  `payment_type` varchar(255) NOT NULL,
  `pay` int(11) NOT NULL,
  `due` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `order_date`, `order_status`, `total_products`, `sub_total`, `vat`, `total`, `invoice_no`, `payment_type`, `pay`, `due`, `created_at`, `updated_at`) VALUES
(1, 1, '2023-07-18 05:50:39', 0, 15, 32121, 6, 83371, 'INV-4641884831', 'due', 40746, 83239, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(2, 2, '1995-08-16 07:57:17', 1, 10, 55168, 15, 25049, 'INV-4778102423', 'due', 90636, 47711, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(3, 3, '1986-07-08 07:40:50', 1, 1, 44577, 6, 73147, 'INV-3722093480', 'cheque', 41309, 88632, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(4, 4, '1989-02-20 19:11:07', 2, 15, 27549, 24, 43452, 'INV-6933085659', 'due', 86070, 95524, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(5, 5, '1989-08-10 04:59:35', 1, 5, 27512, 6, 37454, 'INV-9811081564', 'cash', 41319, 11253, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(6, 6, '1976-07-02 17:51:40', 2, 15, 34111, 6, 27206, 'INV-7752665141', 'cash', 29035, 14511, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(7, 7, '1980-06-10 11:16:06', 2, 15, 84250, 24, 62621, 'INV-7093240198', 'cash', 62023, 78954, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(8, 8, '1982-07-05 05:45:40', 2, 1, 82802, 24, 20512, 'INV-0668372508', 'cash', 43950, 25033, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(9, 9, '1975-07-21 07:20:21', 2, 5, 96738, 24, 71749, 'INV-6674463475', 'cash', 91339, 95218, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(10, 10, '1994-05-15 10:02:35', 1, 15, 36031, 6, 98515, 'INV-0314668340', 'cheque', 73370, 84714, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(11, 11, '2016-08-13 21:53:44', 0, 15, 45004, 6, 95151, 'INV-8032884867', 'due', 64853, 53486, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(12, 12, '2025-07-21 05:10:22', 0, 10, 85575, 15, 96987, 'INV-1849175278', 'cash', 88010, 22493, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(13, 13, '1979-04-26 10:20:21', 0, 1, 59094, 6, 50017, 'INV-7330504610', 'cheque', 77303, 87234, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(14, 14, '1991-12-12 00:58:42', 2, 10, 65405, 6, 19743, 'INV-1024502790', 'cheque', 14861, 33271, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(15, 15, '1990-09-20 20:06:55', 2, 15, 73989, 24, 59254, 'INV-0243036517', 'cash', 83487, 67052, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(16, 16, '1989-04-08 14:09:06', 1, 1, 73206, 24, 70320, 'INV-9598648442', 'due', 94298, 84111, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(17, 17, '1979-08-13 17:03:35', 1, 10, 79417, 24, 42471, 'INV-8730750061', 'due', 87897, 36102, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(18, 18, '1973-11-25 03:41:02', 1, 5, 97124, 15, 90121, 'INV-7885393359', 'cheque', 47791, 53479, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(19, 19, '1980-05-14 08:17:10', 2, 15, 65639, 6, 95944, 'INV-5979903744', 'cheque', 14997, 34731, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(20, 20, '1976-02-11 17:11:20', 1, 1, 35243, 24, 72629, 'INV-6328597257', 'cash', 98677, 69333, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(21, 21, '1978-05-18 23:05:38', 0, 5, 43422, 15, 10043, 'INV-3080355701', 'cheque', 33216, 45623, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(22, 22, '1981-02-23 03:34:28', 1, 5, 18175, 15, 76119, 'INV-4294364988', 'cheque', 57723, 94611, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(23, 23, '1985-07-14 11:39:18', 0, 10, 68452, 24, 25980, 'INV-5175529985', 'cheque', 91427, 81929, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(24, 24, '2012-07-06 21:47:21', 1, 15, 64691, 6, 33285, 'INV-5074454352', 'due', 29008, 28500, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(25, 25, '1999-08-01 06:08:17', 1, 1, 76262, 24, 86707, 'INV-6080200049', 'cheque', 27773, 30203, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(26, 26, '2023-05-15 19:24:36', 2, 10, 96863, 15, 71060, 'INV-0835190445', 'due', 97691, 36568, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(27, 27, '1973-07-17 01:54:30', 2, 15, 14172, 15, 84217, 'INV-3347780122', 'cheque', 32020, 27214, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(28, 28, '1978-10-18 20:04:49', 1, 15, 34021, 15, 82595, 'INV-2924971139', 'due', 35893, 63765, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(29, 29, '2018-04-25 02:40:50', 2, 15, 35920, 15, 31999, 'INV-1935460785', 'due', 73790, 69934, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(30, 30, '1983-06-27 20:48:34', 1, 15, 10991, 6, 41959, 'INV-1632569586', 'cheque', 50697, 22604, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(31, 31, '1986-06-25 15:55:39', 0, 15, 14865, 24, 73634, 'INV-1149516245', 'cheque', 81953, 29750, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(32, 32, '1976-05-29 07:39:00', 1, 5, 51050, 6, 27995, 'INV-6243979917', 'cheque', 30816, 67999, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(33, 33, '1993-05-21 18:35:24', 2, 1, 51217, 15, 86153, 'INV-2646851050', 'due', 60398, 13508, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(34, 34, '2016-07-07 06:35:54', 0, 5, 93414, 24, 83538, 'INV-8368287054', 'cash', 48330, 80015, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(35, 35, '1991-04-07 07:33:10', 0, 5, 45632, 15, 36843, 'INV-2559406243', 'cheque', 29535, 59924, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(36, 36, '1975-10-07 12:58:30', 0, 1, 17310, 24, 24019, 'INV-8545167223', 'cheque', 32548, 62757, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(37, 37, '1986-12-18 21:16:35', 2, 1, 97568, 6, 44934, 'INV-1296457204', 'due', 80321, 30027, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(38, 38, '1976-10-09 10:52:11', 1, 15, 58031, 24, 68688, 'INV-0638691629', 'cash', 40521, 51605, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(39, 39, '1971-02-04 20:47:27', 2, 15, 94831, 15, 57755, 'INV-7995657264', 'cash', 75205, 42548, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(40, 40, '2017-12-15 00:44:21', 2, 5, 22072, 6, 48481, 'INV-9076041181', 'cheque', 57802, 84387, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(41, 41, '2012-10-28 03:20:20', 2, 10, 57063, 15, 33884, 'INV-6965908062', 'cash', 96519, 32943, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(42, 42, '2009-08-18 07:13:04', 0, 15, 98828, 15, 50755, 'INV-0114291150', 'due', 53839, 78790, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(43, 43, '1982-09-12 07:58:52', 1, 15, 83286, 24, 11365, 'INV-1109267837', 'cheque', 78069, 16026, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(44, 44, '1997-05-16 14:16:12', 1, 15, 64052, 6, 56271, 'INV-7921807989', 'due', 78038, 75403, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(45, 45, '2021-05-01 07:52:35', 0, 1, 72287, 15, 26164, 'INV-8338948040', 'cheque', 63712, 68690, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(46, 46, '1989-09-17 03:20:38', 0, 5, 61876, 24, 14397, 'INV-9933644362', 'cheque', 11313, 35453, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(47, 47, '2003-09-21 06:57:11', 2, 1, 50450, 15, 89667, 'INV-5256883349', 'due', 25811, 80044, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(48, 48, '2014-02-22 06:38:22', 2, 5, 42143, 6, 34722, 'INV-5242276060', 'cheque', 11276, 33993, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(49, 49, '1994-08-12 20:18:42', 1, 10, 23856, 24, 57920, 'INV-2815713761', 'due', 79385, 83555, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(50, 50, '1977-09-28 12:20:28', 2, 1, 97979, 6, 37453, 'INV-2587769043', 'cheque', 88096, 17136, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(51, 20, '2025-09-16 00:00:00', 1, 5, 350000, 84000, 434000, 'INV-993365', 'HandCash', 434000, 0, '2025-09-16 06:48:18', '2025-09-16 06:50:35'),
(52, 4, '2025-09-16 00:00:00', 0, 2, 1800, 432, 2232, 'INV-993366', 'Due', 2232, 0, '2025-09-16 09:01:53', '2025-09-16 09:01:53'),
(53, 2, '2025-09-26 00:00:00', 1, 5, 400000, 96000, 496000, 'INV-993367', 'HandCash', 496000, 0, '2025-09-26 08:46:01', '2025-09-26 08:46:48'),
(54, 4, '2025-09-26 00:00:00', 1, 5, 4500, 1080, 5580, 'INV-993368', 'HandCash', 5580, 0, '2025-09-26 09:01:35', '2025-09-26 09:02:05'),
(55, 25, '2025-09-26 00:00:00', 1, 5, 4500, 1080, 5580, 'INV-993369', 'HandCash', 5580, 0, '2025-09-26 11:02:44', '2025-09-26 11:03:09'),
(56, 4, '2025-09-26 00:00:00', 1, 3, 2700, 648, 3348, 'INV-993370', 'HandCash', 3348, 0, '2025-09-26 11:35:22', '2025-09-26 11:35:44'),
(57, 79, '2025-09-26 00:00:00', 0, 2, 1800, 432, 2232, 'INV-993371', 'Cheque', 2232, 0, '2025-09-26 11:53:45', '2025-09-26 11:53:45'),
(59, 25, '2025-09-26 00:00:00', 1, 4, 3600, 864, 4464, 'INV-993372', 'Due', 4464, 0, '2025-09-26 12:11:20', '2025-09-26 12:15:33'),
(60, 18, '2025-09-26 00:00:00', 0, 6, 5400, 1296, 6696, 'INV-993373', 'HandCash', 6696, 0, '2025-09-26 12:19:53', '2025-09-26 12:19:53');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `unitcost` int(11) NOT NULL,
  `total` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `quantity`, `unitcost`, `total`, `created_at`, `updated_at`) VALUES
(2, 52, 1, 2, 900, 1800, '2025-09-16 09:01:53', NULL),
(4, 54, 1, 5, 900, 4500, '2025-09-26 09:01:35', NULL),
(5, 55, 2, 5, 900, 4500, '2025-09-26 11:02:44', NULL),
(6, 56, 1, 3, 900, 2700, '2025-09-26 11:35:22', NULL),
(7, 57, 2, 2, 900, 1800, '2025-09-26 11:53:45', NULL),
(8, 59, 3, 4, 900, 3600, '2025-09-26 12:11:20', NULL),
(9, 60, 4, 6, 900, 5400, '2025-09-26 12:19:53', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `code` varchar(255) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `buying_price` int(11) NOT NULL COMMENT 'Buying Price',
  `selling_price` int(11) NOT NULL COMMENT 'Selling Price',
  `quantity_alert` int(11) NOT NULL,
  `tax` int(11) DEFAULT NULL,
  `tax_type` tinyint(4) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `product_image` varchar(255) DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `code`, `quantity`, `buying_price`, `selling_price`, `quantity_alert`, `tax`, `tax_type`, `notes`, `product_image`, `category_id`, `unit_id`, `created_at`, `updated_at`) VALUES
(1, 'iPhone 14 Pro', 'iphone-14-pro', '1', 9, 90000, 140000, 10, 24, 1, NULL, NULL, 3, 3, '2025-09-15 07:33:06', '2025-09-26 11:35:44'),
(2, 'ASUS Laptop', 'asus-laptop', '2', 23, 90000, 140000, 10, 24, 0, NULL, NULL, 1, 3, '2025-09-15 07:33:06', '2025-09-26 11:03:09'),
(3, 'Logitech Keyboard', 'logitech-keyboard', '3', 6, 90000, 140000, 10, 24, 1, NULL, NULL, 2, 3, '2025-09-15 07:33:06', '2025-09-26 12:15:33'),
(4, 'Logitech Speakers', 'logitech-speakers', '4', 10, 90000, 140000, 10, 24, 1, NULL, NULL, 4, 3, '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(5, 'AutoCAD v7.0', 'autocad-v7.0', '5', 10, 90000, 140000, 10, 24, 1, NULL, NULL, 5, 3, '2025-09-15 07:33:06', '2025-09-15 07:33:06');

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `date` varchar(255) NOT NULL,
  `purchase_no` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0=Pending, 1=Approved',
  `total_amount` int(11) NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchases`
--

INSERT INTO `purchases` (`id`, `supplier_id`, `date`, `purchase_no`, `status`, `total_amount`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 1, '2002-05-22 16:33:05', '5', 0, 22, 1, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(2, 2, '2003-06-30 22:08:53', '1', 0, 33, 2, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(3, 3, '2013-11-28 04:39:25', '2', 0, 5, 3, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(4, 4, '2011-11-16 22:35:09', '4', 0, 10, 4, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(5, 5, '2006-10-16 04:24:58', '4', 1, 12, 5, 72, '2025-09-15 07:33:11', '2025-09-26 07:42:26'),
(6, 6, '2011-09-27 21:18:24', '5', 0, 99, 6, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(7, 7, '1996-12-27 08:51:24', '1', 0, 28, 7, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(8, 8, '2012-09-19 17:15:29', '2', 1, 90, 8, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(9, 9, '2012-08-14 10:11:51', '5', 0, 60, 9, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(10, 10, '2023-12-23 13:51:39', '3', 0, 86, 10, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(11, 11, '2003-10-17 05:40:44', '4', 0, 57, 11, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(12, 12, '2008-03-01 03:34:38', '4', 0, 1, 12, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(13, 13, '2020-11-30 10:42:29', '1', 0, 14, 13, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(14, 14, '1998-04-06 02:38:09', '1', 1, 3, 14, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(15, 15, '2017-02-13 00:46:41', '2', 0, 58, 15, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(16, 16, '2001-08-12 03:17:33', '2', 0, 75, 16, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(17, 17, '2011-05-07 15:12:54', '1', 0, 33, 17, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(18, 18, '2017-01-31 21:10:50', '5', 1, 10, 18, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(19, 19, '2021-02-15 21:45:18', '4', 1, 75, 19, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(20, 20, '2020-02-01 16:27:43', '5', 0, 10, 20, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(21, 21, '2018-12-14 16:09:54', '5', 0, 68, 21, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(22, 22, '2009-12-18 12:35:51', '1', 0, 4, 22, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(23, 23, '2003-03-02 11:20:29', '4', 1, 38, 23, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(24, 24, '2003-03-10 10:05:44', '1', 0, 35, 24, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(25, 25, '2008-01-31 12:34:55', '4', 0, 38, 25, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(26, 26, '2011-11-07 05:25:02', '3', 1, 85, 26, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(27, 27, '1996-05-09 08:45:21', '4', 1, 92, 27, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(28, 28, '2017-03-12 04:34:41', '2', 1, 79, 28, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(29, 29, '2019-07-19 17:51:41', '2', 1, 0, 29, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(30, 30, '2016-11-21 21:13:53', '2', 1, 63, 30, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(31, 31, '1996-12-16 16:32:50', '2', 0, 70, 31, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(32, 32, '1996-11-18 05:26:17', '1', 1, 75, 32, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(33, 33, '1999-03-12 10:38:17', '2', 0, 74, 33, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(34, 34, '2022-08-07 21:12:07', '4', 1, 24, 34, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(35, 35, '2014-02-24 19:13:56', '4', 0, 43, 35, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(36, 36, '1997-02-23 19:38:40', '5', 1, 9, 36, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(37, 37, '2020-04-24 08:29:58', '1', 0, 25, 37, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(38, 38, '1999-04-07 14:50:34', '4', 0, 51, 38, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(39, 39, '2016-02-14 17:45:05', '3', 0, 2, 39, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(40, 40, '2016-08-15 04:36:58', '4', 0, 4, 40, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(41, 41, '2019-07-05 07:12:09', '2', 0, 29, 41, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(42, 42, '2021-05-21 02:15:13', '1', 0, 79, 42, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(43, 43, '2008-12-25 14:14:47', '4', 0, 42, 43, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(44, 44, '2018-10-27 06:23:46', '2', 0, 13, 44, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(45, 45, '2000-07-20 21:11:27', '4', 1, 39, 45, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(46, 46, '2007-10-27 11:24:27', '3', 1, 3, 46, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(47, 47, '2000-04-30 00:43:21', '5', 1, 89, 47, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(48, 48, '1999-01-17 19:00:45', '3', 1, 36, 48, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(49, 49, '1999-12-05 18:12:28', '2', 0, 98, 49, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(50, 50, '2021-04-02 17:24:17', '1', 0, 98, 50, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(51, 51, '2001-04-18 06:04:10', '4', 1, 30, 51, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(52, 52, '2009-09-26 12:15:04', '3', 0, 61, 52, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(53, 53, '2020-12-29 23:24:21', '5', 0, 13, 53, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(54, 54, '2002-01-20 04:02:22', '5', 1, 43, 54, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(55, 55, '1997-06-13 16:53:04', '3', 1, 13, 55, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(56, 56, '2017-08-31 07:25:07', '2', 1, 74, 56, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(57, 57, '2009-09-03 07:11:48', '2', 0, 26, 57, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(58, 58, '1996-01-26 18:30:37', '1', 0, 90, 58, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(59, 59, '2023-01-21 07:55:06', '2', 1, 14, 59, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(60, 60, '2012-10-31 16:42:16', '2', 0, 6, 60, NULL, '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(61, 75, '2025-09-15 00:00:00', 'PRS-000001', 0, 3600, 72, NULL, '2025-09-15 11:14:49', '2025-09-15 11:14:49'),
(62, 52, '2025-09-16 00:00:00', 'PRS-000002', 0, 350000, 72, NULL, '2025-09-16 06:55:19', '2025-09-16 06:55:19'),
(63, 79, '2025-09-26 00:00:00', 'PRS-000003', 0, 4500, 72, NULL, '2025-09-26 07:35:04', '2025-09-26 07:35:04'),
(64, 43, '2025-09-26 00:00:00', 'PRS-000004', 1, 5400, 72, 72, '2025-09-26 07:40:54', '2025-09-26 07:43:42'),
(65, 35, '2025-09-26 00:00:00', 'PRS-000005', 0, 480000, 72, NULL, '2025-09-26 08:50:30', '2025-09-26 08:50:30'),
(66, 43, '2025-09-26 00:00:00', 'PRS-000006', 0, 480000, 72, NULL, '2025-09-26 08:53:53', '2025-09-26 08:53:53'),
(67, 43, '2025-09-26 00:00:00', 'PRS-000007', 0, 480000, 72, NULL, '2025-09-26 08:54:24', '2025-09-26 08:54:24'),
(68, 43, '2025-09-26 00:00:00', 'PRS-000008', 0, 7200, 72, NULL, '2025-09-26 08:55:20', '2025-09-26 08:55:20'),
(69, 43, '2025-09-26 00:00:00', 'PRS-000009', 1, 5400, 72, 72, '2025-09-26 09:03:50', '2025-09-26 09:04:17'),
(70, 35, '2025-09-26 00:00:00', 'PRS-000010', 0, 350000, 72, NULL, '2025-09-26 09:16:58', '2025-09-26 09:16:58'),
(71, 75, '2025-09-26 00:00:00', 'PRS-000011', 1, 900, 72, 72, '2025-09-26 09:17:42', '2025-09-26 09:18:14');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_details`
--

CREATE TABLE `purchase_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `unitcost` int(11) NOT NULL,
  `total` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_details`
--

INSERT INTO `purchase_details` (`id`, `purchase_id`, `product_id`, `quantity`, `unitcost`, `total`, `created_at`, `updated_at`) VALUES
(1, 61, 1, 4, 900, 3600, '2025-09-15 11:14:49', NULL),
(2, 63, 1, 5, 900, 4500, '2025-09-26 07:35:04', NULL),
(3, 64, 2, 6, 900, 5400, '2025-09-26 07:40:54', NULL),
(4, 68, 1, 8, 900, 7200, '2025-09-26 08:55:20', NULL),
(5, 69, 1, 6, 900, 5400, '2025-09-26 09:03:50', NULL),
(6, 71, 1, 1, 900, 900, '2025-09-26 09:17:42', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `quotations`
--

CREATE TABLE `quotations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `reference` varchar(255) NOT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `customer_name` varchar(255) NOT NULL,
  `tax_percentage` int(11) NOT NULL DEFAULT 0,
  `tax_amount` int(11) NOT NULL DEFAULT 0,
  `discount_percentage` int(11) NOT NULL DEFAULT 0,
  `discount_amount` int(11) NOT NULL DEFAULT 0,
  `shipping_amount` int(11) NOT NULL DEFAULT 0,
  `total_amount` int(11) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quotations`
--

INSERT INTO `quotations` (`id`, `date`, `reference`, `customer_id`, `customer_name`, `tax_percentage`, `tax_amount`, `discount_percentage`, `discount_amount`, `shipping_amount`, `total_amount`, `status`, `note`, `created_at`, `updated_at`) VALUES
(1, '2025-09-16', 'QT-00001', 3, 'Jeromy Block', 0, 0, 0, 0, 0, 0, 1, NULL, '2025-09-16 07:34:56', '2025-09-16 07:34:56');

-- --------------------------------------------------------

--
-- Table structure for table `quotation_details`
--

CREATE TABLE `quotation_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quotation_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_code` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `unit_price` int(11) NOT NULL,
  `sub_total` int(11) NOT NULL,
  `product_discount_amount` int(11) NOT NULL,
  `product_discount_type` varchar(255) NOT NULL DEFAULT 'fixed',
  `product_tax_amount` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shoppingcart`
--

CREATE TABLE `shoppingcart` (
  `identifier` varchar(255) NOT NULL,
  `instance` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `shopname` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `account_holder` varchar(255) DEFAULT NULL,
  `account_number` varchar(255) DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `email`, `phone`, `address`, `shopname`, `type`, `photo`, `account_holder`, `account_number`, `bank_name`, `created_at`, `updated_at`) VALUES
(1, 'Mr. Ali Simonis III', 'ullrich.catherine@example.org', '754-877-6022', '12075 Lonzo Street Apt. 097\nKihnborough, SD 81131-1009', 'Wolf, Labadie and Crooks', 'wholesaler', NULL, 'Prof. Zelda Rutherford', '45403146', 'BNI', '2025-09-15 07:33:06', '2025-09-15 07:33:06'),
(2, 'Dr. Nicola Brakus', 'iwilliamson@example.com', '(618) 660-2349', '376 Selina Burg\nWest Celialand, NV 94982', 'Wintheiser, Christiansen and Nader', 'producer', NULL, 'Damien Zieme', '53314909', 'BRI', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(3, 'Ms. Gina Feeney', 'benny.senger@example.org', '+1-281-873-9586', '89199 Pearline Curve Apt. 541\nGilesmouth, OK 33577', 'Paucek, Windler and Kuhic', 'distributor', NULL, 'Preston Stehr Jr.', '41190243', 'BRI', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(4, 'Loren Walter', 'qsporer@example.org', '+1-574-947-5234', '177 Shanahan Key Apt. 900\nAdrianmouth, KY 36219-7349', 'Sanford Inc', 'producer', NULL, 'Danielle Pacocha', '74175162', 'Mandiri', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(5, 'Kadin Koch', 'hudson.jarrell@example.com', '1-283-655-6756', '74605 Blanda Estate\nMcCulloughview, TX 61663-5614', 'Abernathy-Kessler', 'producer', NULL, 'Prof. Waldo Price', '86560274', 'BRI', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(6, 'Dr. Rico Johnson I', 'bode.josefa@example.org', '1-717-886-7774', '45632 Windler Camp\nLake Colby, TN 40521', 'Gulgowski-Beer', 'distributor', NULL, 'Alexane Huel', '87804951', 'BCA', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(7, 'Dr. Geoffrey Christiansen MD', 'davon91@example.net', '386.614.3239', '1239 Eloise Village\nWilkinsonside, AZ 52714-5641', 'Will, Fritsch and Huel', 'distributor', NULL, 'Lenore Kozey', '54472535', 'Mandiri', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(8, 'Gail Eichmann', 'vickie36@example.com', '845.421.9071', '87300 Wiza Haven\nWalkershire, NJ 26726', 'Schamberger, Runolfsdottir and Spinka', 'wholesaler', NULL, 'Verona Balistreri', '77034649', 'Mandiri', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(9, 'Shania Ziemann', 'reginald.braun@example.com', '410.774.4959', '30639 Ludwig Squares Suite 370\nLelamouth, NC 48210', 'Herman-Gorczany', 'producer', NULL, 'Carley Schroeder', '33085091', 'BRI', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(10, 'Devan Abbott', 'jayson32@example.net', '(628) 867-1067', '7645 Mariana Garden Apt. 788\nSouth Myrnamouth, MI 92547', 'Gutmann LLC', 'producer', NULL, 'Dr. Kenyatta Marquardt', '89904909', 'BRI', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(11, 'Dr. Claudine Durgan I', 'gutmann.jolie@example.org', '1-585-631-2926', '3187 Rempel Station Suite 118\nSouth Gus, OK 71818', 'Weber LLC', 'producer', NULL, 'Gia Heathcote', '13267993', 'BNI', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(12, 'Mable Kling', 'sporer.laurel@example.org', '567-674-2653', '46489 Connelly Point\nNew Johnathan, AZ 88850-6054', 'Altenwerth, Swift and Hahn', 'distributor', NULL, 'Blaze VonRueden', '76265516', 'Mandiri', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(13, 'Conrad Quitzon', 'sydnie.lynch@example.org', '+1.223.307.8199', '54066 Jaydon Tunnel\nEast Geovanny, MN 35226', 'Moore Inc', 'producer', NULL, 'Douglas Toy', '24650688', 'BSI', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(14, 'Orpha VonRueden', 'turner.dylan@example.net', '757.436.0917', '932 Clotilde Court Suite 232\nTorreyfort, AL 94741-0416', 'Considine Group', 'producer', NULL, 'Dolly Reynolds', '39106733', 'BNI', '2025-09-15 07:33:07', '2025-09-15 07:33:07'),
(15, 'Arne Waters', 'hallie.leffler@example.org', '219-829-7167', '2804 Kristopher Walk Suite 923\nLake Cheyenne, MD 21144-2515', 'Marks-Pagac', 'wholesaler', NULL, 'Ignatius Bruen', '26922924', 'Mandiri', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(16, 'Princess Schmitt', 'hammes.issac@example.org', '541.932.8732', '2920 Stoltenberg Rapid\nNorth Luella, VA 45197-8970', 'Stehr, Rowe and Murphy', 'producer', NULL, 'Miller Sawayn', '75522008', 'BCA', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(17, 'Kiel Senger II', 'donnell.oberbrunner@example.net', '+1-909-466-1093', '9781 Tromp Mews\nSouth Mae, MD 03913', 'Blanda Group', 'wholesaler', NULL, 'Brandt Jacobi IV', '64062322', 'BSI', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(18, 'Sydni Mante DDS', 'rodriguez.rosalind@example.net', '(781) 584-5105', '941 Peter Plaza Apt. 832\nJuniormouth, KY 90980', 'Ward LLC', 'wholesaler', NULL, 'Hillary Watsica III', '66957573', 'BRI', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(19, 'Cheyenne Streich', 'reggie62@example.net', '+1-878-762-5637', '2451 Violet Rest Apt. 760\nDasiaberg, NC 01053', 'Lindgren, Fadel and Wilderman', 'wholesaler', NULL, 'Adelle VonRueden', '91626944', 'BCA', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(20, 'Prof. Ivy Little PhD', 'katlyn.hayes@example.net', '706.517.6156', '28568 Harber Fort\nAshleeville, LA 16069-5614', 'Morissette, Bednar and Hickle', 'distributor', NULL, 'Jolie Fadel I', '34534256', 'BSI', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(21, 'Charles McCullough', 'walsh.matteo@example.net', '+1.636.654.9988', '188 Donnelly Expressway\nLake Gildaview, NJ 47017', 'Brown LLC', 'distributor', NULL, 'Cielo Gutmann', '55749213', 'BNI', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(22, 'Dr. Alexandrine Ritchie Sr.', 'welch.hollis@example.com', '+1-530-571-4136', '413 Jacobs Pike\nLake Fatima, UT 20123-9398', 'Sauer-D\'Amore', 'distributor', NULL, 'Nathaniel Steuber V', '70370100', 'BNI', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(23, 'Lafayette McCullough', 'moen.albert@example.net', '714-431-2271', '3911 Eliseo Ford Apt. 885\nNew Delmerview, NH 35346', 'Gaylord-McCullough', 'distributor', NULL, 'Donnie Dibbert', '84575641', 'BCA', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(24, 'Carole Mann', 'elyssa.bradtke@example.net', '802.637.5095', '62528 Jeff Pine\nEast Loyaltown, TX 26358-1338', 'Kerluke-Conn', 'distributor', NULL, 'Jacinto Aufderhar', '50257611', 'BRI', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(25, 'Kareem Schroeder', 'joey88@example.com', '(931) 557-0357', '6710 Pietro Viaduct Apt. 309\nLuzbury, WI 20433-2680', 'Bednar-Wehner', 'producer', NULL, 'Mr. Bobby D\'Amore', '74599456', 'BCA', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(26, 'Dr. Devyn Crona PhD', 'clubowitz@example.net', '+16828469918', '3601 Zola Gardens\nWest Burniceport, ME 63375-0546', 'Hudson LLC', 'producer', NULL, 'Dorthy Will II', '51778602', 'BRI', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(27, 'Mike Turner', 'baron32@example.net', '1-229-839-0668', '94656 Schowalter Courts Apt. 171\nSidshire, AK 97483', 'Wuckert, Abernathy and Botsford', 'producer', NULL, 'Abel Marquardt', '93887253', 'BRI', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(28, 'Gavin Wilkinson', 'emckenzie@example.com', '(253) 391-3277', '3601 Joel Manors\nEast Nicomouth, CA 42647-4265', 'Paucek-Mohr', 'wholesaler', NULL, 'Estefania Kuvalis Jr.', '13532586', 'BCA', '2025-09-15 07:33:08', '2025-09-15 07:33:08'),
(29, 'Finn Cruickshank', 'mohr.lorenza@example.com', '978.210.0550', '33947 Prosacco Mills Apt. 390\nBrycenfort, VT 19335-8189', 'Vandervort-Barrows', 'producer', NULL, 'Dudley O\'Conner', '25023916', 'BNI', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(30, 'Ethelyn Heathcote', 'raleigh.wilderman@example.net', '458-582-6007', '23044 Sally Ferry Suite 802\nPfefferborough, CA 14716', 'Hoppe, Auer and Hill', 'producer', NULL, 'Karianne O\'Reilly', '75682744', 'BRI', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(31, 'Mr. Ethel Prohaska III', 'chandler.streich@example.com', '928-272-1973', '151 Prohaska Manor\nTurnerland, MN 12972', 'Rogahn, Berge and Collier', 'distributor', NULL, 'Owen Beahan', '42704142', 'BSI', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(32, 'Rene Haag III', 'christiansen.keon@example.com', '+12624090962', '94343 Schroeder Circle\nEast Margaretview, MI 41571', 'Hintz-Mills', 'wholesaler', NULL, 'Lupe Rosenbaum', '93034187', 'BNI', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(33, 'Elva Keeling', 'skylar.bashirian@example.org', '1-272-595-5140', '446 Loraine Row\nGloriahaven, ND 14682', 'Stamm, Kerluke and Kutch', 'wholesaler', NULL, 'Nigel Huels', '72356013', 'BSI', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(34, 'Jordi Bashirian', 'ustoltenberg@example.com', '680.444.7624', '354 Ziemann Estate Suite 905\nLake Onieview, ID 73045', 'Prosacco, Collier and Heathcote', 'wholesaler', NULL, 'Lupe Hane', '70561474', 'BCA', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(35, 'Alessia Zemlak', 'nwisoky@example.com', '1-443-233-5659', '5495 Kunze Stream\nSchultzbury, ND 80474-7830', 'Harber Inc', 'distributor', NULL, 'Kian Corkery I', '18012943', 'BSI', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(36, 'Ms. Era Rowe', 'nicolas.rath@example.net', '+1.502.220.1164', '8878 Conroy Ridges Apt. 644\nCristhaven, WI 92033-3300', 'Runolfsdottir LLC', 'distributor', NULL, 'Gerda Schoen', '11714472', 'Mandiri', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(37, 'Mason Howell', 'jayda98@example.net', '1-341-975-4825', '751 Romaguera Curve Apt. 340\nEast Andreanne, KY 76893-9560', 'Torphy-Stroman', 'distributor', NULL, 'Dr. Amy Dooley', '67798456', 'BRI', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(38, 'Estevan Pfeffer III', 'ycronin@example.net', '+1-925-733-8532', '6576 Bettye View Suite 022\nPort Angela, TN 82340', 'Kihn-Ledner', 'wholesaler', NULL, 'Miss Dina Kub Jr.', '59533816', 'BRI', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(39, 'Prof. Neoma Kiehn', 'uoberbrunner@example.org', '+1-985-664-9749', '22337 Hill Meadows\nEichmannmouth, OH 24176', 'Runolfsdottir and Sons', 'distributor', NULL, 'Amari Jaskolski', '66680679', 'BRI', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(40, 'Zander McKenzie', 'block.nikko@example.org', '(785) 898-2262', '72155 Mayert Valley Apt. 805\nKoelpinfort, NE 52766', 'Oberbrunner-Cole', 'distributor', NULL, 'Dolores Bosco Sr.', '26211617', 'BCA', '2025-09-15 07:33:09', '2025-09-15 07:33:09'),
(41, 'Miss Shaylee Raynor DVM', 'gledner@example.org', '+15028467715', '1932 Bergstrom Common\nAlexannefurt, IL 67979-5210', 'Swift-Ferry', 'producer', NULL, 'Mr. Kyler Frami MD', '59537743', 'Mandiri', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(42, 'Anthony Walter', 'stroman.dessie@example.org', '1-740-570-6328', '8449 Gusikowski Radial Apt. 848\nLednermouth, WV 44453', 'Shanahan Ltd', 'producer', NULL, 'Dr. Velda Breitenberg III', '14418070', 'BRI', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(43, 'Aditya Wilkinson', 'amara.leuschke@example.org', '(847) 239-0742', '4659 Spencer Common\nElainaside, KS 17716-8517', 'Hodkiewicz Group', 'distributor', NULL, 'Cade Frami', '40488390', 'BNI', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(44, 'Hollie Heidenreich', 'maximo30@example.org', '580.414.8908', '85684 Lehner Isle\nO\'Connerfurt, SD 83397-8349', 'Ankunding and Sons', 'producer', NULL, 'Prof. Federico Blick V', '99760934', 'BCA', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(45, 'Drake Ebert', 'jerald30@example.net', '1-321-340-7423', '35364 Kshlerin Fields Suite 586\nHoppetown, OH 31570', 'Emmerich-Will', 'producer', NULL, 'Loyce Trantow', '46824678', 'BSI', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(46, 'Mrs. Ressie Wolf', 'klein.lottie@example.com', '1-848-563-8241', '77830 Abshire Curve\nWest Antwonfurt, RI 70738', 'Haley-Jaskolski', 'wholesaler', NULL, 'Roscoe Rohan', '41302568', 'BSI', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(47, 'Prof. Abner Daniel', 'sanford.elnora@example.net', '+1-954-256-5977', '8359 Lavinia Expressway Suite 013\nSengershire, AL 44808-6521', 'Bogisich, McLaughlin and Hahn', 'distributor', NULL, 'Alisha Senger', '68667209', 'Mandiri', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(48, 'Bessie O\'Connell', 'oconner.meda@example.net', '+1.607.507.9156', '52348 Ziemann Cape Suite 032\nFelicityland, OR 77492', 'Kerluke Inc', 'wholesaler', NULL, 'Lisette Glover', '88554975', 'BCA', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(49, 'Norval Bartell', 'leonor71@example.net', '952.952.1370', '952 Bernhard Passage\nPort Eugeniaside, MI 84074-3891', 'Cruickshank-Smith', 'distributor', NULL, 'Angelina Reinger', '25664941', 'BCA', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(50, 'Isaac Kertzmann', 'emerald.heidenreich@example.net', '1-934-781-6697', '5269 Koelpin Wall Apt. 668\nSporerland, UT 32910', 'Strosin, Carter and Quitzon', 'distributor', NULL, 'Naomi Hettinger I', '23725199', 'BCA', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(51, 'Jayce Beier', 'kaia.kshlerin@example.org', '662-778-0304', '25956 Rey Knolls\nEmardton, OK 10686-5041', 'Keeling-Runolfsson', 'wholesaler', NULL, 'Loren Mraz', '81199146', 'BRI', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(52, 'Ansley Braun I', 'daphne.wiegand@example.org', '+1 (559) 469-9058', '68021 Pouros Isle\nWest Heavenfurt, LA 94857-6451', 'Trantow-Crist', 'distributor', NULL, 'Lois Corwin', '71643655', 'BRI', '2025-09-15 07:33:10', '2025-09-15 07:33:10'),
(53, 'Dr. Ramon Pagac', 'lesch.louvenia@example.net', '(319) 564-8001', '28346 Audie Point Suite 823\nPort Kaycee, IA 90219', 'Stroman Ltd', 'wholesaler', NULL, 'Prof. Paolo Hessel II', '86368224', 'Mandiri', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(54, 'Dr. Camron Beer', 'erdman.sheldon@example.net', '+1-361-279-2637', '76473 Nikolaus Rapid\nNorth Eliza, NJ 10073-3413', 'Bashirian, Leffler and Cruickshank', 'producer', NULL, 'Vada Rau', '20794900', 'Mandiri', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(55, 'Kaitlyn Goyette', 'rogelio75@example.net', '843-786-7500', '4163 Lizzie Plain Apt. 291\nAntwanview, CT 42092', 'Harvey and Sons', 'distributor', NULL, 'Jabari Koch DDS', '74055984', 'BSI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(56, 'Eriberto Gleichner', 'denesik.wilford@example.com', '+1-319-353-8716', '4625 Evans Parks Apt. 023\nLarkinport, NJ 42935', 'Mitchell-Stehr', 'producer', NULL, 'Samara Denesik', '27113444', 'BCA', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(57, 'Dr. Dalton Heathcote I', 'norma75@example.org', '904-847-7547', '490 Kasandra Lodge\nNorth Chasityville, WY 65649', 'Schultz PLC', 'distributor', NULL, 'Toby Toy', '85338177', 'Mandiri', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(58, 'Daren Padberg II', 'murphy.victoria@example.org', '+1 (678) 998-0417', '8545 Anya Common Apt. 173\nEast Chauncey, IN 61655-5504', 'Wintheiser, Hagenes and Stoltenberg', 'producer', NULL, 'Mr. Kenneth Lehner', '40312925', 'BRI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(59, 'Trevor Hamill', 'ziemann.anais@example.org', '+1.463.352.5535', '3829 Terrence View\nNew Isaiahberg, NC 40470', 'Ebert, Anderson and Dare', 'producer', NULL, 'Frederik Mante DDS', '78639780', 'BCA', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(60, 'Elyssa Bergnaum', 'isaias83@example.com', '512.744.7139', '66152 Rosanna Loop Suite 081\nSavionchester, OR 11976', 'Bergnaum LLC', 'producer', NULL, 'Dr. Shanny Kshlerin PhD', '45066325', 'BCA', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(61, 'Dr. Johnpaul Friesen', 'brian99@example.com', '551-856-2297', '7963 Cathrine Radial\nDurganfurt, AL 15235', 'McDermott Group', 'distributor', NULL, 'Miss Maggie Emard II', '86574439', 'BNI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(62, 'Claire Volkman', 'feest.chelsie@example.net', '+1 (930) 549-6470', '9844 Kaitlin Crossroad Suite 189\nWest Ellaview, AL 79266-3931', 'Feest Inc', 'wholesaler', NULL, 'Gisselle Walsh', '49321577', 'BNI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(63, 'Ms. America Konopelski III', 'lucile.kautzer@example.org', '1-385-829-8451', '98583 Hildegard Brook Apt. 416\nMurazikshire, RI 81966-1174', 'Heaney-Gerlach', 'producer', NULL, 'Dr. Asia Cremin I', '87865912', 'BCA', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(64, 'Prof. Sherwood Schumm', 'ahettinger@example.com', '607.654.5356', '85952 Ritchie Turnpike Suite 529\nPort Grover, DE 96795', 'Feil-Hamill', 'distributor', NULL, 'Dr. Andrew Bashirian I', '88893769', 'Mandiri', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(65, 'Princess Rolfson Jr.', 'cboehm@example.org', '+1 (702) 586-9756', '425 King Harbor Apt. 337\nCreminburgh, NH 93069-8331', 'Hermiston-Terry', 'wholesaler', NULL, 'Marilyne McLaughlin', '23568561', 'BSI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(66, 'Brooks Goodwin', 'mireille94@example.net', '1-838-862-1042', '2393 Marge Burgs Apt. 126\nSouth Payton, LA 52706-9238', 'Turner, Cummerata and Romaguera', 'wholesaler', NULL, 'Mrs. Serena Zieme', '84264387', 'BNI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(67, 'Gladyce Rempel', 'gerhold.destiney@example.net', '862-358-2833', '27072 Yazmin Port\nDeborahhaven, NY 87539', 'Franecki Ltd', 'producer', NULL, 'Prof. Ryan King Jr.', '20630688', 'BRI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(68, 'Missouri Douglas', 'champlin.vella@example.org', '+1.828.550.1214', '72873 Maximilian Forge Apt. 004\nMarquardtmouth, TX 70967-8396', 'Witting-Nicolas', 'wholesaler', NULL, 'Desiree Huels', '61109264', 'BCA', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(69, 'Junius Windler', 'orie35@example.net', '(848) 574-4562', '14704 Gleason Ranch Suite 123\nSouth Elisha, HI 04581', 'Gaylord and Sons', 'distributor', NULL, 'Davion Goyette', '58757216', 'BSI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(70, 'Mr. Luther Koss Jr.', 'domenic33@example.com', '341.889.2824', '795 Fay Inlet\nCorkeryfort, NE 32432-4023', 'Will, Abbott and Auer', 'distributor', NULL, 'Olaf Graham', '84191545', 'BRI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(71, 'Zane Torphy DVM', 'uharvey@example.com', '+1-770-229-2637', '3530 Crona Union\nNew Carlosville, SD 05820', 'McDermott Inc', 'wholesaler', NULL, 'Oda Hamill', '13797356', 'BCA', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(72, 'Francis Walter', 'leola.hermann@example.com', '737.251.0641', '86174 Wehner Rue Suite 318\nWest Tavares, MI 40157', 'Yundt, Padberg and Gottlieb', 'distributor', NULL, 'Carli Schneider', '87676659', 'Mandiri', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(73, 'Donato Leffler PhD', 'msteuber@example.org', '1-828-779-0630', '62035 Nettie Well Suite 503\nLake Marcosfurt, MT 20248', 'Morar-Graham', 'producer', NULL, 'Eloise Schiller', '38788816', 'Mandiri', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(74, 'Sadie Auer', 'abigail.gleason@example.net', '+17544165618', '4437 Mackenzie Squares Apt. 774\nNorth Rosina, SD 00181', 'Nicolas-Senger', 'distributor', NULL, 'Raymundo Feeney', '99919592', 'BRI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(75, 'Allen Muller', 'gorczany.zaria@example.net', '561.537.3741', '2665 Cali Junction Apt. 495\nNorth Elouise, NM 75834', 'Yost-Zieme', 'producer', NULL, 'Loyal Auer IV', '81098548', 'BNI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(76, 'Javonte Deckow', 'deborah.pacocha@example.net', '+1-760-589-4220', '605 Hodkiewicz Trace Apt. 356\nWest Tara, NH 40039', 'Pollich Group', 'wholesaler', NULL, 'Prof. Kian Schultz', '44557673', 'BNI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(77, 'Tatum Nicolas PhD', 'donnell95@example.org', '+14803191634', '135 Ulices Gardens\nMurlmouth, MT 89478-0510', 'Herzog Inc', 'producer', NULL, 'Marcus Hyatt', '39834815', 'BNI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(78, 'Mr. Clint Kunze', 'vwintheiser@example.com', '551.209.6354', '284 Trantow Isle\nNicholausborough, VT 79818', 'Doyle-O\'Hara', 'wholesaler', NULL, 'Bette Koepp Jr.', '33786681', 'BNI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(79, 'Abel Barton', 'ukovacek@example.net', '1-220-562-1961', '307 Ada Square\nSchultzville, WI 34723-0837', 'Grady-Abshire', 'wholesaler', NULL, 'Felix Grimes', '96719184', 'BRI', '2025-09-15 07:33:11', '2025-09-15 07:33:11'),
(80, 'Marcelle Bogan DVM', 'edwina87@example.org', '+1 (814) 427-1350', '2623 Durgan Green\nPort Macy, MO 21384-2391', 'Shields LLC', 'producer', NULL, 'Bradford Friesen', '79625751', 'BRI', '2025-09-15 07:33:11', '2025-09-15 07:33:11');

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `short_code` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `name`, `slug`, `short_code`, `created_at`, `updated_at`) VALUES
(1, 'Meters', 'meters', 'm', NULL, NULL),
(2, 'Centimeters', 'centimeters', 'cm', NULL, NULL),
(3, 'Piece', 'piece', 'pc', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `photo`) VALUES
(71, 'admin', 'mariah.legros', 'admin@admin.com', '2025-09-15 07:33:12', '$2y$10$jBUkHyM6LFxIDotshLwdWOQbPkkY2AYOXumAJn/LRJWxeY7GNRBUG', 'ftMjWJ1GqO', '2025-09-15 07:33:12', '2025-09-15 07:33:12', NULL),
(72, 'sufian', 'sufian', 'msufianbd92@gmail.com', NULL, '$2y$10$c.qNr9GniDRWXjgVrZ4H..UGo3s3CcRnKvW2VS9utR2ra4/TILtsC', NULL, '2025-09-15 07:56:52', '2025-09-15 11:20:11', '1843351321615875.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_unique` (`name`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customers_email_unique` (`email`),
  ADD UNIQUE KEY `customers_phone_unique` (`phone`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_details_order_id_foreign` (`order_id`),
  ADD KEY `order_details_product_id_foreign` (`product_id`);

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
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_code_unique` (`code`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_unit_id_foreign` (`unit_id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchases_supplier_id_foreign` (`supplier_id`);

--
-- Indexes for table `purchase_details`
--
ALTER TABLE `purchase_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_details_purchase_id_foreign` (`purchase_id`),
  ADD KEY `purchase_details_product_id_foreign` (`product_id`);

--
-- Indexes for table `quotations`
--
ALTER TABLE `quotations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotations_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `quotation_details`
--
ALTER TABLE `quotation_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotation_details_quotation_id_foreign` (`quotation_id`),
  ADD KEY `quotation_details_product_id_foreign` (`product_id`);

--
-- Indexes for table `shoppingcart`
--
ALTER TABLE `shoppingcart`
  ADD PRIMARY KEY (`identifier`,`instance`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `suppliers_email_unique` (`email`),
  ADD UNIQUE KEY `suppliers_phone_unique` (`phone`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `units_name_unique` (`name`),
  ADD UNIQUE KEY `units_slug_unique` (`slug`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `purchase_details`
--
ALTER TABLE `purchase_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `quotations`
--
ALTER TABLE `quotations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `quotation_details`
--
ALTER TABLE `quotation_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_unit_id_foreign` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`);

--
-- Constraints for table `purchase_details`
--
ALTER TABLE `purchase_details`
  ADD CONSTRAINT `purchase_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_details_purchase_id_foreign` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quotations`
--
ALTER TABLE `quotations`
  ADD CONSTRAINT `quotations_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `quotation_details`
--
ALTER TABLE `quotation_details`
  ADD CONSTRAINT `quotation_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `quotation_details_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
