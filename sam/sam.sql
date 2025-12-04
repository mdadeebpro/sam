-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 01 ديسمبر 2025 الساعة 20:45
-- إصدار الخادم: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sam`
--

-- --------------------------------------------------------

--
-- بنية الجدول `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `must_change_password` tinyint(4) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `admins`
--

INSERT INTO `admins` (`id`, `email`, `password`, `must_change_password`) VALUES
(1, 'admin@sam.com', '$2y$10$nJ/wjaypIHMI.1ysjDpZD.duXsnk9E2o/HNu4oWRb4V8sg8WSLGRK', 0),
(2, 'dev@sam.com', '$2y$10$WrPfn1Z0uiDAQsJg/qC1OezyvbETo4WLAIZw4HVMdQLqapUHeX9OG', 0);

-- --------------------------------------------------------

--
-- بنية الجدول `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT 1,
  `size` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `cart`
--

INSERT INTO `cart` (`id`, `session_id`, `product_id`, `qty`, `size`) VALUES
(168, 'ca72095b326d8c2f1496232bf1b3865a', 26, 1, NULL),
(169, 'ca72095b326d8c2f1496232bf1b3865a', 25, 2, NULL),
(171, 'ca72095b326d8c2f1496232bf1b3865a', 23, 1, NULL),
(172, 'ca72095b326d8c2f1496232bf1b3865a', 22, 2, NULL),
(173, 'ca72095b326d8c2f1496232bf1b3865a', 20, 1, NULL),
(174, 'ca72095b326d8c2f1496232bf1b3865a', 19, 1, NULL),
(175, 'ca72095b326d8c2f1496232bf1b3865a', 18, 1, NULL),
(176, 'ca72095b326d8c2f1496232bf1b3865a', 27, 1, NULL),
(177, 'ca72095b326d8c2f1496232bf1b3865a', 17, 1, NULL),
(179, '5b87d17695bef6c022e84a4edb61d508', 24, 1, NULL),
(180, '5b87d17695bef6c022e84a4edb61d508', 25, 1, NULL),
(181, '5b87d17695bef6c022e84a4edb61d508', 27, 1, 'S'),
(182, '5b87d17695bef6c022e84a4edb61d508', 20, 1, NULL),
(183, '5b87d17695bef6c022e84a4edb61d508', 21, 1, NULL),
(184, '5b87d17695bef6c022e84a4edb61d508', 15, 4, NULL),
(185, '5b87d17695bef6c022e84a4edb61d508', 14, 1, NULL),
(186, '5b87d17695bef6c022e84a4edb61d508', 13, 1, NULL),
(187, '5b87d17695bef6c022e84a4edb61d508', 12, 1, NULL),
(188, '5b87d17695bef6c022e84a4edb61d508', 16, 1, NULL),
(189, '5b87d17695bef6c022e84a4edb61d508', 17, 1, NULL);

-- --------------------------------------------------------

--
-- بنية الجدول `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(9, 'احذية رجالية'),
(8, 'احذية نسائية '),
(10, 'ملابس رجالية');

-- --------------------------------------------------------

--
-- بنية الجدول `favorites`
--

CREATE TABLE `favorites` (
  `id` int(11) NOT NULL,
  `session_id` varchar(255) NOT NULL,
  `product_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(255) NOT NULL,
  `customer_phone` varchar(50) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `address` text DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `orders`
--

INSERT INTO `orders` (`id`, `customer_name`, `customer_phone`, `total_amount`, `created_at`, `address`, `notes`) VALUES
(1, 'محمد اديب', '7333333333', 25500.00, '2025-12-01 18:13:32', NULL, NULL),
(2, 'محمد اديب', '7333333333', 27500.00, '2025-12-01 18:27:37', NULL, NULL),
(3, 'محمد اديب', '', 183000.00, '2025-12-01 18:44:59', NULL, NULL),
(4, 'محمد اديب', '7333333333', 54000.00, '2025-12-01 19:01:18', NULL, NULL),
(5, 'محمد اديب', '7333333333', 2000.00, '2025-12-01 19:34:05', 'تعز المدينة', ''),
(6, 'محمد اديب', '7333333333', 7500.00, '2025-12-01 19:35:21', 'تعز المدينة', 'ا'),
(7, 'محمد اديب', '733333', 7500.00, '2025-12-01 19:36:29', 'تعز المدينة', 'ااا'),
(8, 'محمد اديب', '737337', 9500.00, '2025-12-01 19:39:10', 'تعز المدينة', 'ا'),
(9, 'محمد اديب', '73737676', 9500.00, '2025-12-01 19:40:14', 'تعز المدينة', 'ب'),
(10, 'محمد اديب', '767655644', 9500.00, '2025-12-01 19:40:46', 'تعز المدينة', 'ؤ'),
(11, 'محمد اديب', '737373737373', 9500.00, '2025-12-01 19:41:44', 'تعز المدينة', 'اا');

-- --------------------------------------------------------

--
-- بنية الجدول `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `qty` int(11) NOT NULL,
  `size` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_name`, `price`, `qty`, `size`) VALUES
(1, 1, 'بذلة offer size ', 10500.00, 1, NULL),
(2, 1, 'جزمة رياضية', 3500.00, 2, NULL),
(3, 1, 'جزمة سامبا', 4000.00, 1, NULL),
(4, 1, 'حذاء كعب شفاف', 4000.00, 1, NULL),
(5, 2, 'بذلة رياضية', 7500.00, 1, NULL),
(6, 2, 'بذلة offer size ', 10500.00, 1, NULL),
(7, 2, 'جزمة عادية', 2000.00, 1, NULL),
(8, 2, 'جزمة رياضية', 3500.00, 1, NULL),
(9, 2, 'حذاء كلاسيكي ', 4000.00, 1, NULL),
(10, 3, 'بذلة offer size ', 10500.00, 7, NULL),
(11, 3, 'بذلة رياضية', 7500.00, 7, NULL),
(12, 3, 'بذلة ', 9500.00, 2, NULL),
(13, 3, 'جزمة رياضية', 3500.00, 1, NULL),
(14, 3, 'جزمة عادية', 2000.00, 1, NULL),
(15, 3, 'حذاء لوفر', 3000.00, 1, NULL),
(16, 3, 'جزمة سامبا', 4000.00, 1, NULL),
(17, 3, 'جزمة جلد', 5500.00, 1, NULL),
(18, 3, 'حذاء كعب شفاف', 4000.00, 1, NULL),
(19, 3, 'حذاء كلاسيكي ', 4000.00, 1, NULL),
(20, 3, 'حذاء كلاسيكي', 4500.00, 1, NULL),
(21, 3, 'حذاء ريش', 3500.00, 1, NULL),
(22, 3, 'حذاء عادي', 4000.00, 1, NULL),
(23, 4, 'بذلة ', 9500.00, 1, NULL),
(24, 4, 'بذلة رياضية', 7500.00, 1, 'S'),
(25, 4, 'حذاء كعب شفاف', 4000.00, 1, NULL),
(26, 4, 'حذاء كلاسيكي ', 4000.00, 1, NULL),
(27, 4, 'حذاء كلاسيكي', 4500.00, 1, NULL),
(28, 4, 'حذاء ريش', 3500.00, 1, NULL),
(29, 4, 'حذاء عادي', 4000.00, 1, NULL),
(30, 4, 'حذاء باليرينا', 4500.00, 1, NULL),
(31, 4, 'جزمة جلد', 5500.00, 1, NULL),
(32, 4, 'جزمة سامبا', 4000.00, 1, NULL),
(33, 4, 'حذاء لوفر', 3000.00, 1, NULL),
(34, 5, 'جزمة عادية', 2000.00, 1, NULL),
(35, 6, 'بذلة رياضية', 7500.00, 1, 'M'),
(36, 7, 'بذلة رياضية', 7500.00, 1, 'S'),
(37, 8, 'بذلة ', 9500.00, 1, NULL),
(38, 9, 'بذلة ', 9500.00, 1, NULL),
(39, 10, 'بذلة ', 9500.00, 1, NULL),
(40, 11, 'بذلة ', 9500.00, 1, NULL);

-- --------------------------------------------------------

--
-- بنية الجدول `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `discount_price` decimal(10,2) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `admin_note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `sizes` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `image`, `price`, `discount_price`, `quantity`, `admin_note`, `created_at`, `sizes`) VALUES
(12, 8, 'حذاء باليرينا', 'حذاء نسائي مسطح (فلات) بتصميم أنيق وبسيط.', '1764610411_bf5d1b5a3cbcdb3f30701986662795f0.jpg', 5000.00, 4500.00, 99, 'محل .....', '2025-12-01 17:33:31', NULL),
(13, 8, 'حذاء عادي', 'بدون كعب.', '1764610536_959a41ec7790ffdbb5357350e1c33a64 (1).jpg', 4500.00, 4000.00, 98, '', '2025-12-01 17:35:36', NULL),
(14, 8, 'حذاء ريش', '.....', '1764611083_1e87deb9baa6192cc397b817f47a52af.jpg', 4000.00, 3500.00, 13, '..', '2025-12-01 17:44:43', NULL),
(15, 8, 'حذاء كلاسيكي', 'كعب عالي', '1764611114_4dbd3b3d3151339a69c58958a642190a.jpg', 5000.00, 4500.00, 18, '..', '2025-12-01 17:45:14', NULL),
(16, 8, 'حذاء كعب شفاف', 'كعب عالي', '1764611155_76b26a78a7d60a00bb58a69d7f594708.jpg', 4500.00, 4000.00, 17, '.', '2025-12-01 17:45:55', NULL),
(17, 8, 'حذاء كلاسيكي ', 'ابيض كعب عالي ', '1764611193_6ef40d4146b42e291d2e33a0febe228e.jpg', 4500.00, 4000.00, 17, '.', '2025-12-01 17:46:33', NULL),
(18, 9, 'جزمة جلد', 'جزمة جلد رسمي ', '1764611377_cd42e0abf5347bfb79b1a8ba18da5971.jpg', 6000.00, 5500.00, 8, '..', '2025-12-01 17:49:37', NULL),
(19, 9, 'جزمة سامبا', 'ستايل كلاسيكي من أديداس.', '1764611688_IMG_20251201_205337_288.jpg', 4500.00, 4000.00, 16, '.', '2025-12-01 17:54:48', NULL),
(20, 9, 'حذاء لوفر', 'جلد طبيعي، ماركة قوية.', '1764611912_2741cf8f6a4942d9a38d76a8f2011b07.jpg', 3500.00, 3000.00, 7, '.', '2025-12-01 17:58:32', NULL),
(21, 9, 'جزمة رياضية', '', '1764612064_57b375498fa0549890303033fc51a77a.jpg', 3800.00, 3500.00, 1, '', '2025-12-01 18:01:04', NULL),
(22, 9, 'جزمة عادية', '', '1764612160_e3325ccebcf602dd20d64060b6765f1e.jpg', 2500.00, 2000.00, 5, '', '2025-12-01 18:02:40', NULL),
(23, 10, 'بذلة رياضية', '', '1764612430_cefe56029070614aefe6fa4a47b59aa5.jpg', 10000.00, 9500.00, 10, '.', '2025-12-01 18:07:10', NULL),
(24, 10, 'طقم كامل ', '', '1764612485_c76c601bd1153409f9cb98b96b6028f0.jpg', 12000.00, 11000.00, 5, '', '2025-12-01 18:08:05', NULL),
(25, 10, 'بذلة ', '', '1764612526_b3053b368ff570dd2dbf088790c5b850.jpg', 10000.00, 9500.00, 3, '', '2025-12-01 18:08:46', NULL),
(26, 10, 'بذلة offer size ', '', '1764612571_1b01e7f18b22760d7b338978e6d30f24.jpg', 11000.00, 10500.00, 1, '.', '2025-12-01 18:09:31', NULL),
(27, 10, 'بذلة رياضية', '', '1764612618_bb7fa4c9e5bf16a8d8ad9e143cc49de7.jpg', 8000.00, 7500.00, 37, '\r\n', '2025-12-01 18:10:18', 'S,M,XL');

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `session_id` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`session_id`, `created_at`) VALUES
('2c2b28dee02508f37a133f0205fed6f9', '2025-12-01 13:10:48'),
('43f907d06561d9731e841a7387b03abb', '2025-12-01 17:19:00'),
('4ec7ad81bdb42abbac1b0de1e6468195', '2025-11-30 12:02:13'),
('5b87d17695bef6c022e84a4edb61d508', '2025-11-30 12:00:09'),
('7494e7788737e7ae97e1951693229763', '2025-12-01 19:36:02'),
('8cb93639a1176567859b80b3dbc71c22', '2025-11-30 19:02:24'),
('9174ed88aeb4030a2d98c0cc51f4dc36', '2025-12-01 10:56:01'),
('a152da783739a5a40b3d1f92de3ca96d', '2025-11-30 17:06:21'),
('b2e5af64a31ad4b17761ca9a560e9f39', '2025-11-30 16:55:56'),
('ca72095b326d8c2f1496232bf1b3865a', '2025-11-30 12:53:24');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `session_id` (`session_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `name` (`name`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_fav` (`session_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`session_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=209;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- قيود الجداول المُلقاة.
--

--
-- قيود الجداول `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `users` (`session_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- قيود الجداول `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
