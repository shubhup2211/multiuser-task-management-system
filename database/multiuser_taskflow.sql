-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 15, 2026 at 03:12 PM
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
-- Database: `multiuser_taskflow`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Others'),
(2, 'Development'),
(3, 'Design'),
(4, 'Testing');

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `status` varchar(20) DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `title`, `description`, `status`, `created_at`, `user_id`) VALUES
(1, 'Updated Task', 'Edited using PUT API', 'Pending', '2026-03-21 12:50:18', 1),
(3, 'Fix Logo Alignment', 'Logo is 10px too high on the landing page.', 'Pending', '2026-03-21 12:52:39', 3),
(6, 'Create task management app', 'Task management app using html, css, js, node.js.', 'Completed', '2026-03-22 17:41:29', 2),
(7, 'Add fields for phone number and address in the settings page.', 'Add fields for phone number and address in the settings page.', 'Pending', '2026-03-22 17:50:47', 1),
(8, 'Update Employee Handbook', 'Add new remote work policy section.', 'Completed', '2026-03-22 17:51:57', 2),
(10, 'Fix Broken Link', 'The \"Contact Us\" link in the footer goes to a 404 page.', 'Completed', '2026-03-22 18:33:37', 1),
(11, 'Create Marketing Banner', 'Design a 600x200 banner for the newsletter.', 'Pending', '2026-03-22 18:41:44', 2),
(13, 'Create a demo video', 'Record a short screen recording of task management system app.', 'Completed', '2026-03-23 07:32:24', 3),
(14, 'Build User Authentication', 'Ensure passwords are hashed using bcrypt.', 'Completed', '2026-05-05 09:53:07', 1),
(17, 'Testing', 'This is testing task', 'Completed', '2026-05-06 09:55:21', 1),
(18, 'Testing 2', 'testing', 'Pending', '2026-05-06 10:10:48', 4),
(19, 'Task check', 'Task added successfully', 'Pending', '2026-05-06 10:14:03', 4),
(21, 'Test add task', 'working', 'Pending', '2026-05-06 16:01:09', 12),
(22, 'Register Task checking', 'Done', 'Completed', '2026-05-13 07:35:27', 19),
(23, 'Project demonstration at viva', 'project done in front of examiner', 'Pending', '2026-05-13 07:48:07', 1);

-- --------------------------------------------------------

--
-- Table structure for table `task_assignments`
--

CREATE TABLE `task_assignments` (
  `id` int(11) NOT NULL,
  `task_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `task_assignments`
--

INSERT INTO `task_assignments` (`id`, `task_id`, `user_id`) VALUES
(1, 1, 2),
(2, 3, 1),
(3, 6, 3),
(4, 7, 1),
(5, 8, 2),
(6, 10, 3);

-- --------------------------------------------------------

--
-- Table structure for table `task_category`
--

CREATE TABLE `task_category` (
  `id` int(11) NOT NULL,
  `task_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `task_category`
--

INSERT INTO `task_category` (`id`, `task_id`, `category_id`) VALUES
(7, 1, 1),
(8, 3, 3),
(9, 6, 2),
(10, 7, 4),
(11, 8, 4),
(12, 10, 4),
(14, 11, 3),
(15, 13, 1),
(16, 14, 2),
(17, 17, 4),
(18, 18, 4),
(19, 19, 2),
(20, 21, 4),
(21, 22, 4),
(22, 23, 4);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(1, 'Shubham', 'Shubham@gmail.com', 'shubham22'),
(2, 'Rahul', 'rahul@gmail.com', '123456'),
(3, 'Priya', 'priya@gmail.com', '123456'),
(4, 'Karan', 'karan@gmail.com', '123456'),
(5, 'Rakesh Bapat', 'rakesh@gmail.com', '123456'),
(9, 'Aniket Sharma', 'aniket@gmail.com', '123456'),
(10, 'Rohit', 'rohit@gmail.com', '123456'),
(11, 'kiran', 'kiran@gmail.com', '123456'),
(12, 'Sheetal', 'sheetal@gmail.com', '123456'),
(16, 'divya', 'divya@gmail.com', 'divya'),
(19, 'shamal', 'shamal@gmail.com', '123456'),
(22, 'Saniya', 'saniya@gmail.com', '123456'),
(23, 'rohit', 'rohitsharma@gmail.com', '123456');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_UserReference` (`user_id`);

--
-- Indexes for table `task_assignments`
--
ALTER TABLE `task_assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `task_category`
--
ALTER TABLE `task_category`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `task_assignments`
--
ALTER TABLE `task_assignments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `task_category`
--
ALTER TABLE `task_category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `FK_UserReference` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_assignments`
--
ALTER TABLE `task_assignments`
  ADD CONSTRAINT `task_assignments_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_assignments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_category`
--
ALTER TABLE `task_category`
  ADD CONSTRAINT `task_category_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_category_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
