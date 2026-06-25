-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jun 25, 2026 at 04:32 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `food_and_drink`
--

-- --------------------------------------------------------

--
-- Table structure for table `banner_promos`
--

CREATE TABLE `banner_promos` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `imageUrl` varchar(500) NOT NULL,
  `url` varchar(500) DEFAULT NULL,
  `displayOrder` int(11) DEFAULT 0,
  `isActive` tinyint(1) DEFAULT 1,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `banner_promos`
--

INSERT INTO `banner_promos` (`id`, `title`, `imageUrl`, `url`, `displayOrder`, `isActive`, `createdAt`, `updatedAt`) VALUES
(1, 'Summer Sale 50%', 'https://images.unsplash.com/photo-1542838132-92c53300491e', 'https://www.amazon.com', 1, 1, '2026-06-22 16:30:27', '2026-06-22 16:30:27'),
(2, 'Fresh Fruits', 'https://images.unsplash.com/photo-1619566636858-adf3ef46400b', 'https://www.walmart.com', 2, 1, '2026-06-22 16:30:27', '2026-06-22 16:30:27'),
(3, 'Free Delivery', 'https://images.unsplash.com/photo-1526367790999-0150786686a2', 'https://www.foodpanda.com', 3, 1, '2026-06-22 16:30:27', '2026-06-22 16:30:27');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `image`, `created_at`) VALUES
(4, 'Vegetables', 'https://source.unsplash.com/featured/?vegetables', '2026-06-22 06:20:34'),
(5, 'Fruits', 'https://source.unsplash.com/featured/?fruits', '2026-06-22 06:20:34'),
(6, 'Meat', 'https://source.unsplash.com/featured/?meat', '2026-06-22 06:20:34'),
(7, 'Seafood', 'https://source.unsplash.com/featured/?seafood', '2026-06-22 06:20:34'),
(8, 'Spices', 'https://source.unsplash.com/featured/?spices', '2026-06-22 06:20:34');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `fullName` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `profileImageUrl` varchar(500) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `isActive` tinyint(1) DEFAULT 1,
  `createdAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `updatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `fullName`, `email`, `phone`, `password`, `profileImageUrl`, `address`, `isActive`, `createdAt`, `updatedAt`) VALUES
(1, 'Narong', 'john@example.com', '+85512345678', '123456', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e', 'Selected delivery location', 1, '2026-06-22 17:17:16', '2026-06-22 18:57:54'),
(2, 'Jane Smith', 'jane@example.com', '+85598765432', 'password123', 'https://images.unsplash.com/photo-1494790108377-be9c29b29330', 'Delivery address selected', 1, '2026-06-22 17:17:16', '2026-06-22 19:09:17'),
(3, 'Than', '', '087202237', '12345678', '', 'ខណ្ឌ​ចំការមន', 1, '2026-06-22 17:43:22', '2026-06-25 13:23:36');

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `status` enum('pending','preparing','delivering','completed','cancelled') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `imageUrl` varchar(255) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `imageUrl`, `stock`, `created_at`) VALUES
(53, 4, 'Carrot', 'Fresh carrots', 1.50, 'https://i.pinimg.com/736x/6d/bb/ee/6dbbee2a1939501b4dd835c2e7feb7f6.jpg', 100, '2026-06-22 06:23:43'),
(54, 4, 'Tomato', 'Fresh tomatoes', 1.20, 'https://i.pinimg.com/1200x/8a/ff/51/8aff5149b1f019c2d13e0cbf1b6db1b0.jpg', 100, '2026-06-22 06:23:43'),
(55, 4, 'Potato', 'Organic potatoes', 1.80, 'https://i.pinimg.com/736x/1a/f0/f4/1af0f44c36a75fff5e1d2beb447c1b8f.jpg', 100, '2026-06-22 06:23:43'),
(56, 5, 'Apple', 'Fresh apples', 2.50, 'https://i.pinimg.com/1200x/62/a8/bd/62a8bd58fbc9bb5d7e5517ac0d2d1ce6.jpg', 80, '2026-06-22 06:23:43'),
(57, 5, 'Banana', 'Fresh bananas', 1.70, 'https://i.pinimg.com/1200x/02/49/5f/02495fb1b8bd32a24fb8eb483a18a074.jpg', 100, '2026-06-22 06:23:43'),
(58, 5, 'Orange', 'Sweet oranges', 2.00, 'https://i.pinimg.com/736x/7a/aa/a5/7aaaa545e00e8a434850e80b8910dd94.jpg', 90, '2026-06-22 06:23:43'),
(59, 6, 'Chicken Breast', 'Fresh chicken breast', 6.50, 'https://i.pinimg.com/736x/be/6a/01/be6a0196bf2bb15d9e2c4199b05039ee.jpg', 40, '2026-06-22 06:23:43'),
(60, 6, 'Beef Steak', 'Premium beef steak', 12.00, 'https://i.pinimg.com/1200x/15/92/df/1592dfa9b19d76ed8525d150d2691f5e.jpg', 30, '2026-06-22 06:23:43'),
(61, 6, 'Pork Belly', 'Fresh pork belly', 8.50, 'https://i.pinimg.com/1200x/1a/7d/35/1a7d35012d9d899bd27c4fd3ab51a9ed.jpg', 35, '2026-06-22 06:23:43'),
(62, 7, 'Salmon', 'Fresh salmon', 15.00, 'https://i.pinimg.com/1200x/c6/42/8e/c6428ea0efd9680846bf83c34c95bf87.jpg', 25, '2026-06-22 06:23:43'),
(63, 7, 'Shrimp', 'Fresh shrimp', 10.50, 'https://i.pinimg.com/736x/89/1f/61/891f6121595cc57be37389b52b650824.jpg', 40, '2026-06-22 06:23:43'),
(64, 8, 'Black Pepper', 'Ground black pepper', 2.00, 'https://i.pinimg.com/1200x/6b/d3/bb/6bd3bb25b64fc92255df21c112a324d8.jpg', 100, '2026-06-22 06:23:43'),
(65, 8, 'Turmeric Powder', 'Natural turmeric powder', 2.50, 'https://i.pinimg.com/1200x/00/38/5c/00385c9ed7281fc3976033165073d314.jpg', 80, '2026-06-22 06:23:43'),
(66, 8, 'Cinnamon', 'Cinnamon sticks', 3.00, 'https://i.pinimg.com/736x/80/f2/8c/80f28c0352eee6f1d077e875e3bbed8d.jpg', 70, '2026-06-22 06:23:43');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'John Doe', 'john@example.com', '123456', 'user', '2026-06-21 13:09:46'),
(2, 'Jane Smith', 'jane@example.com', 'password123', 'user', '2026-06-21 13:09:46'),
(3, 'Admin User', 'admin@example.com', 'admin123', 'admin', '2026-06-21 13:09:46');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `banner_promos`
--
ALTER TABLE `banner_promos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `product_id` (`product_id`);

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
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_favorite` (`user_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `product_id` (`product_id`);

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
-- AUTO_INCREMENT for table `banner_promos`
--
ALTER TABLE `banner_promos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
