-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 22, 2025 at 10:54 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `project`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookedseats`
--

CREATE TABLE `bookedseats` (
  `booked_seat_id` int(11) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `seat_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `showtime_id` int(11) NOT NULL,
  `booking_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('Confirmed','Pending','Cancelled') NOT NULL DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cinemas`
--

CREATE TABLE `cinemas` (
  `cinema_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `location_address` varchar(255) NOT NULL,
  `city` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cinemas`
--

INSERT INTO `cinemas` (`cinema_id`, `name`, `location_address`, `city`) VALUES
(1, 'silver city', 'ghaziabad 209001', 'ghaziabad'),
(2, 'Guar RDC', 'RDC Ghaziadad', 'Ghaziabad'),
(3, 'PVR some', 'let it be', 'some city'),
(4, 'PVR some', 'let it be', 'some city'),
(5, 'aut', 'quo', 'quisquam'),
(6, 'eius', 'facere', 'et'),
(7, 'quo', 'aliquid', 'atque'),
(8, 'esse', 'molestiae', 'sunt'),
(9, 'ut', 'dolorem', 'quae'),
(10, 'consequatur', 'esse', 'ducimus'),
(11, 'dolorum', 'sapiente', 'eos'),
(12, 'sed', 'vitae', 'a'),
(13, 'vel', 'maiores', 'odio'),
(14, 'tenetur', 'ut', 'animi'),
(15, 'officia', 'inventore', 'qui'),
(16, 'quisquam', 'eum', 'maiores'),
(17, 'fuga', 'at', 'harum'),
(18, 'facilis', 'ullam', 'soluta'),
(19, 'ipsa', 'fugiat', 'laborum'),
(20, 'nostrum', 'odit', 'molestiae'),
(21, 'veniam', 'quod', 'quam'),
(22, 'numquam', 'ut', 'et'),
(23, 'quos', 'omnis', 'dolores'),
(24, 'id', 'nam', 'voluptates'),
(25, 'qui', 'nihil', 'eveniet'),
(26, 'deserunt', 'nemo', 'perferendis'),
(27, 'occaecati', 'natus', 'atque'),
(28, 'et', 'eaque', 'earum'),
(29, 'nobis', 'qui', 'deleniti'),
(30, 'qui', 'saepe', 'voluptates'),
(31, 'voluptatem', 'perferendis', 'suscipit'),
(32, 'voluptas', 'quos', 'inventore'),
(33, 'ad', 'aperiam', 'doloribus'),
(34, 'non', 'velit', 'sit'),
(35, 'iure', 'sed', 'repellat'),
(36, 'quas', 'ratione', 'aliquid'),
(37, 'eaque', 'ut', 'quo'),
(38, 'et', 'ut', 'quos'),
(39, 'vel', 'velit', 'qui'),
(40, 'beatae', 'beatae', 'error'),
(41, 'error', 'rerum', 'cum'),
(42, 'fuga', 'autem', 'in'),
(43, 'quis', 'quod', 'impedit'),
(44, 'a', 'quisquam', 'fuga'),
(45, 'et', 'enim', 'accusamus'),
(46, 'expedita', 'veritatis', 'et'),
(47, 'eveniet', 'est', 'dolores'),
(48, 'vitae', 'culpa', 'repellendus'),
(49, 'id', 'et', 'consequatur'),
(50, 'numquam', 'voluptatem', 'velit'),
(51, 'in', 'voluptatem', 'dolor'),
(52, 'harum', 'quia', 'consectetur'),
(53, 'quis', 'voluptas', 'nemo'),
(54, 'ut', 'nostrum', 'maxime'),
(55, 'ut', 'omnis', 'ut'),
(56, 'odio', 'eum', 'voluptatibus'),
(57, 'ipsum', 'quia', 'odit'),
(58, 'atque', 'est', 'est'),
(59, 'sequi', 'nostrum', 'molestiae'),
(60, 'labore', 'eaque', 'minima'),
(61, 'corrupti', 'in', 'dolores'),
(62, 'minima', 'beatae', 'cumque'),
(63, 'iusto', 'facilis', 'impedit'),
(64, 'similique', 'magni', 'autem'),
(65, 'qui', 'cumque', 'et'),
(66, 'et', 'illum', 'illum'),
(67, 'voluptatum', 'repudiandae', 'et'),
(68, 'reiciendis', 'molestiae', 'atque'),
(69, 'molestiae', 'dignissimos', 'atque'),
(70, 'quis', 'dolorum', 'ea'),
(71, 'libero', 'fuga', 'officiis'),
(72, 'eius', 'quae', 'saepe'),
(73, 'culpa', 'corporis', 'et'),
(74, 'recusandae', 'sunt', 'omnis'),
(75, 'consequatur', 'consequatur', 'aut'),
(76, 'praesentium', 'non', 'modi'),
(77, 'expedita', 'reprehenderit', 'qui'),
(78, 'voluptatem', 'reiciendis', 'rerum'),
(79, 'dolor', 'exercitationem', 'cumque'),
(80, 'sed', 'praesentium', 'aut'),
(81, 'libero', 'omnis', 'corporis'),
(82, 'voluptates', 'officiis', 'incidunt'),
(83, 'cum', 'sed', 'voluptatem'),
(84, 'nihil', 'dolorum', 'unde'),
(85, 'ullam', 'dicta', 'doloremque'),
(86, 'nulla', 'quasi', 'minus'),
(87, 'qui', 'omnis', 'eaque'),
(88, 'possimus', 'qui', 'neque'),
(89, 'at', 'sequi', 'enim'),
(90, 'blanditiis', 'soluta', 'sit'),
(91, 'cupiditate', 'asperiores', 'velit'),
(92, 'tempore', 'totam', 'et'),
(93, 'nihil', 'in', 'ut'),
(94, 'maiores', 'ut', 'perspiciatis'),
(95, 'harum', 'perferendis', 'laudantium'),
(96, 'et', 'eum', 'qui'),
(97, 'earum', 'beatae', 'dolorem'),
(98, 'omnis', 'rerum', 'laboriosam'),
(99, 'fuga', 'ratione', 'sit'),
(103, 'sint', 'enim', 'dolorem'),
(104, 'quibusdam', 'sed', 'exercitationem'),
(105, 'minus', 'ipsam', 'quas'),
(106, 'soluta', 'ratione', 'vel'),
(107, 'laudantium', 'voluptate', 'nostrum'),
(108, 'iste', 'quo', 'quaerat'),
(109, 'minus', 'voluptatem', 'et'),
(110, 'suscipit', 'atque', 'in'),
(111, 'dolor', 'doloremque', 'sed'),
(112, 'cum', 'recusandae', 'est'),
(113, 'qui', 'autem', 'aut'),
(114, 'maxime', 'quia', 'aut'),
(115, 'fugit', 'consectetur', 'deleniti'),
(116, 'consequatur', 'eaque', 'laborum'),
(117, 'dolor', 'rerum', 'tenetur'),
(118, 'cupiditate', 'quis', 'eum'),
(119, 'iusto', 'qui', 'harum'),
(120, 'minus', 'accusamus', 'minima'),
(121, 'tempora', 'dolore', 'nihil'),
(122, 'non', 'accusantium', 'cumque'),
(123, 'porro', 'velit', 'quia'),
(124, 'soluta', 'illo', 'necessitatibus'),
(125, 'ullam', 'fugit', 'quos'),
(126, 'ut', 'asperiores', 'cupiditate'),
(127, 'molestiae', 'ullam', 'ex'),
(128, 'quisquam', 'nemo', 'inventore'),
(129, 'ut', 'nam', 'voluptatum'),
(130, 'neque', 'labore', 'est'),
(131, 'quo', 'temporibus', 'tempora'),
(132, 'officiis', 'necessitatibus', 'aut'),
(133, 'dolorem', 'corrupti', 'et'),
(134, 'vel', 'voluptas', 'nostrum'),
(135, 'accusamus', 'sunt', 'aperiam'),
(136, 'sunt', 'labore', 'et'),
(137, 'vel', 'nesciunt', 'quia'),
(138, 'nulla', 'eos', 'corporis'),
(139, 'est', 'perspiciatis', 'quis'),
(140, 'quisquam', 'rerum', 'sapiente'),
(141, 'praesentium', 'voluptatibus', 'dolores'),
(142, 'velit', 'hic', 'consectetur'),
(143, 'possimus', 'harum', 'veniam'),
(144, 'voluptas', 'adipisci', 'praesentium'),
(145, 'dolorum', 'voluptatum', 'voluptatem'),
(146, 'praesentium', 'quisquam', 'laboriosam'),
(147, 'quia', 'perferendis', 'et'),
(148, 'delectus', 'ut', 'pariatur'),
(149, 'nostrum', 'necessitatibus', 'ullam'),
(150, 'soluta', 'perspiciatis', 'quam'),
(151, 'autem', 'odit', 'nesciunt'),
(152, 'corrupti', 'qui', 'est'),
(153, 'rerum', 'pariatur', 'minima'),
(154, 'neque', 'veritatis', 'veritatis'),
(155, 'libero', 'fuga', 'ex'),
(156, 'aut', 'reprehenderit', 'placeat'),
(157, 'debitis', 'sunt', 'ratione'),
(158, 'sunt', 'provident', 'quo'),
(159, 'et', 'laudantium', 'velit'),
(160, 'rerum', 'est', 'et'),
(161, 'aliquid', 'officia', 'repellat'),
(162, 'ipsa', 'quaerat', 'alias'),
(163, 'voluptates', 'sunt', 'doloribus'),
(164, 'molestias', 'sit', 'officia'),
(165, 'et', 'molestiae', 'debitis'),
(166, 'accusamus', 'ad', 'qui'),
(167, 'aperiam', 'rerum', 'cupiditate'),
(168, 'praesentium', 'doloribus', 'quia'),
(169, 'et', 'nihil', 'ad'),
(170, 'et', 'qui', 'eius'),
(171, 'doloribus', 'quos', 'aut'),
(172, 'molestias', 'dolores', 'aut'),
(173, 'similique', 'distinctio', 'in'),
(174, 'voluptatem', 'nihil', 'aut'),
(175, 'ducimus', 'doloremque', 'facere'),
(176, 'reiciendis', 'debitis', 'quisquam'),
(177, 'incidunt', 'nesciunt', 'qui'),
(178, 'voluptatem', 'voluptatem', 'cum'),
(179, 'provident', 'ipsum', 'voluptates'),
(180, 'eaque', 'quis', 'commodi'),
(181, 'quam', 'qui', 'aut'),
(182, 'temporibus', 'enim', 'est'),
(183, 'accusamus', 'quibusdam', 'rem'),
(184, 'error', 'veniam', 'quod'),
(185, 'iure', 'qui', 'et'),
(186, 'dolorem', 'quia', 'dolore'),
(187, 'consequatur', 'in', 'nemo'),
(188, 'neque', 'necessitatibus', 'nihil'),
(189, 'nam', 'molestiae', 'aliquid'),
(190, 'debitis', 'dignissimos', 'id'),
(191, 'quia', 'voluptate', 'rerum'),
(192, 'excepturi', 'nam', 'est'),
(193, 'voluptas', 'eaque', 'accusantium'),
(194, 'dolor', 'voluptas', 'laudantium'),
(195, 'necessitatibus', 'explicabo', 'dolorum'),
(196, 'repellendus', 'eveniet', 'optio'),
(197, 'quos', 'omnis', 'sit'),
(198, 'quaerat', 'quia', 'sit'),
(199, 'ut', 'ullam', 'non'),
(200, 'maxime', 'ad', 'dolorem'),
(201, 'ut', 'in', 'quia'),
(202, 'inventore', 'ut', 'autem'),
(203, 'assumenda', 'tempora', 'error'),
(204, 'repudiandae', 'eligendi', 'similique'),
(205, 'vel', 'et', 'blanditiis'),
(206, 'nam', 'inventore', 'dignissimos'),
(207, 'mollitia', 'et', 'odio'),
(208, 'iure', 'qui', 'modi'),
(209, 'repellat', 'quo', 'laborum'),
(210, 'aspernatur', 'earum', 'nisi'),
(211, 'et', 'quidem', 'et'),
(212, 'dignissimos', 'et', 'quo'),
(213, 'iusto', 'et', 'voluptatem'),
(214, 'libero', 'qui', 'ea');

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
(1, '2025_11_14_113735_create_sessions_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `movie_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `genre` varchar(100) DEFAULT NULL,
  `duration_min` int(11) NOT NULL,
  `rating` varchar(10) DEFAULT NULL,
  `release_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`movie_id`, `title`, `genre`, `duration_min`, `rating`, `release_date`) VALUES
(1, 'nun', 'horrer', 180, '4', '2025-11-19'),
(2, 'Aliquam maiores aut.', 'Comedy', 154, '1', '2024-10-31'),
(3, 'Nisi expedita cumque ut.', 'Horror', 119, '1', '1996-02-02'),
(4, 'Sequi totam modi.', 'Horror', 140, '1', '2004-03-15'),
(5, 'Omnis qui quasi.', 'Horror', 151, '1', '2003-10-04'),
(6, 'Reiciendis commodi ab.', 'Drama', 146, '1', '2013-07-05'),
(7, 'Facere qui doloribus consequatur.', 'Sci-Fi', 163, '1', '2010-10-31'),
(8, 'Est voluptatem excepturi impedit perferendis.', 'Comedy', 180, '1', '2001-12-08'),
(9, 'Et odio facilis error porro voluptatum.', 'Sci-Fi', 117, '1', '2023-01-03'),
(10, 'Eos temporibus sed in.', 'Horror', 153, '1', '2025-07-27'),
(11, 'Commodi unde consectetur.', 'Action', 173, '1', '2022-09-25');

-- --------------------------------------------------------

--
-- Table structure for table `screens`
--

CREATE TABLE `screens` (
  `screen_id` int(11) NOT NULL,
  `cinema_id` int(11) NOT NULL,
  `screen_number` varchar(10) NOT NULL,
  `capacity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `screens`
--

INSERT INTO `screens` (`screen_id`, `cinema_id`, `screen_number`, `capacity`) VALUES
(5, 1, '20', 20),
(6, 1, '9', 9),
(7, 2, '56', 56),
(8, 2, '85', 85);

-- --------------------------------------------------------

--
-- Table structure for table `seats`
--

CREATE TABLE `seats` (
  `seat_id` int(11) NOT NULL,
  `screen_id` int(11) NOT NULL,
  `seat_row` char(2) NOT NULL,
  `seat_number` int(11) NOT NULL,
  `seat_type` enum('Standard','Premium','Recliner') NOT NULL DEFAULT 'Standard'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
('JRnqqOOZyqlvOPw4NyxwTPWqxML5ez5oPdi2Cskn', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ3NBTGxiZnI1S241SG44YzFHNzhwWEVGM3VFVXpMU0p3bzJiM3B0VyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9ib29rc2VhdC81Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1763802357);

-- --------------------------------------------------------

--
-- Table structure for table `showtimes`
--

CREATE TABLE `showtimes` (
  `showtime_id` int(11) NOT NULL,
  `movie_id` int(11) NOT NULL,
  `screen_id` int(11) NOT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  `ticket_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `showtimes`
--

INSERT INTO `showtimes` (`showtime_id`, `movie_id`, `screen_id`, `start_time`, `end_time`, `ticket_price`) VALUES
(1, 5, 6, '2025-11-20 10:37:55', '2025-11-20 10:37:55', '350.00'),
(7, 2, 5, '2025-11-20 10:37:55', '2025-11-20 10:37:55', '450.00'),
(9, 10, 6, '2025-11-20 10:43:57', '2025-11-20 10:43:57', '100.00'),
(10, 4, 5, '2025-11-20 10:45:03', '2025-11-20 10:45:03', '850.00'),
(11, 1, 7, '2025-11-21 10:29:02', '2025-11-21 10:29:02', '680.00'),
(12, 4, 8, '2025-11-21 10:31:42', '2025-11-21 10:31:42', '850.00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookedseats`
--
ALTER TABLE `bookedseats`
  ADD PRIMARY KEY (`booked_seat_id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `seat_id` (`seat_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `showtime_id` (`showtime_id`);

--
-- Indexes for table `cinemas`
--
ALTER TABLE `cinemas`
  ADD PRIMARY KEY (`cinema_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`movie_id`),
  ADD KEY `idx_movie_title` (`title`);

--
-- Indexes for table `screens`
--
ALTER TABLE `screens`
  ADD PRIMARY KEY (`screen_id`),
  ADD KEY `cinema_id` (`cinema_id`);

--
-- Indexes for table `seats`
--
ALTER TABLE `seats`
  ADD PRIMARY KEY (`seat_id`),
  ADD UNIQUE KEY `screen_id` (`screen_id`,`seat_row`,`seat_number`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `showtimes`
--
ALTER TABLE `showtimes`
  ADD PRIMARY KEY (`showtime_id`),
  ADD KEY `movie_id` (`movie_id`),
  ADD KEY `screen_id` (`screen_id`),
  ADD KEY `idx_showtime_start_time` (`start_time`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_user_email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookedseats`
--
ALTER TABLE `bookedseats`
  MODIFY `booked_seat_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cinemas`
--
ALTER TABLE `cinemas`
  MODIFY `cinema_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=215;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `movie_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `screens`
--
ALTER TABLE `screens`
  MODIFY `screen_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `seats`
--
ALTER TABLE `seats`
  MODIFY `seat_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `showtimes`
--
ALTER TABLE `showtimes`
  MODIFY `showtime_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookedseats`
--
ALTER TABLE `bookedseats`
  ADD CONSTRAINT `bookedseats_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookedseats_ibfk_2` FOREIGN KEY (`seat_id`) REFERENCES `seats` (`seat_id`) ON DELETE CASCADE;

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`showtime_id`) REFERENCES `showtimes` (`showtime_id`) ON DELETE CASCADE;

--
-- Constraints for table `screens`
--
ALTER TABLE `screens`
  ADD CONSTRAINT `screens_ibfk_1` FOREIGN KEY (`cinema_id`) REFERENCES `cinemas` (`cinema_id`) ON DELETE CASCADE;

--
-- Constraints for table `seats`
--
ALTER TABLE `seats`
  ADD CONSTRAINT `seats_ibfk_1` FOREIGN KEY (`screen_id`) REFERENCES `screens` (`screen_id`) ON DELETE CASCADE;

--
-- Constraints for table `showtimes`
--
ALTER TABLE `showtimes`
  ADD CONSTRAINT `showtimes_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`movie_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `showtimes_ibfk_2` FOREIGN KEY (`screen_id`) REFERENCES `screens` (`screen_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
