-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 25, 2025 at 08:48 AM
-- Server version: 10.4.19-MariaDB
-- PHP Version: 8.0.7

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `staff_permission_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `reason` text NOT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `user_id`, `full_name`, `start_date`, `end_date`, `reason`, `status`, `created_at`) VALUES
(9, 12, 'frank rafael', '2025-08-08', '2025-08-28', 'sick', 'rejected', '2025-08-20 08:10:55'),
(10, 12, 'frank rafael', '2025-08-08', '2025-08-28', 'sick', 'approved', '2025-08-20 08:11:00'),
(11, 11, 'malon martin sumbizi', '2025-08-30', '2025-09-07', 'sick', 'approved', '2025-08-20 08:11:45'),
(12, 11, 'malon martin sumbizi', '2025-08-30', '2025-09-07', 'sick', 'approved', '2025-08-20 08:11:53'),
(13, 11, 'malon martin sumbizi', '2025-08-22', '2025-08-29', 'sick', 'rejected', '2025-08-20 08:26:35'),
(14, 12, 'frank rafael', '2025-08-24', '2025-09-06', 'sick', 'approved', '2025-08-20 08:27:24'),
(15, 11, 'malon martin sumbizi', '2025-08-15', '2025-08-31', 'sick\r\n', 'rejected', '2025-08-25 06:12:24');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','staff','user') NOT NULL DEFAULT 'user',
  `full_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_expires` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `full_name`, `created_at`, `reset_token`, `reset_expires`) VALUES
(1, 'admin', '12345', 'admin', 'Admin User', '2025-08-14 07:26:19', NULL, NULL),
(11, 'MALON', '$2y$10$zVaM3W6xxcN2XBwYUJyqqeVmzve0KuTDF9ch1spSH8mvl/O15KRl6', 'staff', '', '2025-08-20 08:09:21', NULL, NULL),
(12, 'frank', '$2y$10$KnaKX4kXOUQQ8ZQQBhHhMu7UjjYVySl4D3456.C9SUMGU.9G5Z/Eu', 'user', '', '2025-08-20 08:10:05', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `permissions`
--
ALTER TABLE `permissions`
  ADD CONSTRAINT `permissions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
