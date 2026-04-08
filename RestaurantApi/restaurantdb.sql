-- phpMyAdmin SQL Dump
-- version 5.0.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 14, 2021 at 07:25 PM
-- Server version: 10.4.14-MariaDB
-- PHP Version: 7.4.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `restaurantdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `bill`
--

CREATE TABLE `bill` (
  `bill_id` int(11) NOT NULL,
  `cus_id` int(11) DEFAULT NULL,
  `del_id` int(11) DEFAULT NULL,
  `bill_regdate` datetime DEFAULT NULL,
  `bill_address` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bill_before_note` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bill_rate` varchar(100) COLLATE utf8mb4_bin DEFAULT NULL,
  `bill_after_note` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `cat_id` int(11) NOT NULL,
  `cat_name` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cat_name_en` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cat_regdate` date DEFAULT NULL,
  `cat_thumbnail` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cat_image` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`cat_id`, `cat_name`, `cat_name_en`, `cat_regdate`, `cat_thumbnail`, `cat_image`) VALUES
(3, 'مشويات', 'Food', '2021-09-18', '140d6ca437b934bed77482cf813e74fe.jpg', 'c88fca02044ee95b8540c705fdaaa479.jpg'),
(4, 'فطائر', 'Ftayer', '2021-09-18', '2213ddbcd2161bf83f90164e47a00279.jpg', '469f75769bed717a749831469bf2dc65.jpg'),
(5, 'عصائر', 'Juices', '2021-09-18', 'f49cbdae9f15c4de086f17ff87a7df9a.jpg', '9f3e8b6e3216decec30e8041ff4a7a60.jpg'),
(6, 'سمك', 'Fish', '2021-09-18', 'bc1f1663c08bd2a3b70cfa99c6249d4a.jpg', 'cbb326bb764855b43e9056e24b014a43.jpg'),
(7, 'مشروبات', 'Drinks', '2021-09-18', '51f6ec95a419a3edf38b8bc7b21211e9.jpg', '97861abf038dbe025c134ecefb1ca829.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `cus_id` int(11) NOT NULL,
  `cus_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cus_mobile` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cus_pwd` varchar(250) COLLATE utf8mb4_bin DEFAULT NULL,
  `cus_email` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cus_regdate` datetime DEFAULT NULL,
  `cus_block` int(11) DEFAULT NULL,
  `cus_token` varchar(500) COLLATE utf8mb4_bin DEFAULT NULL,
  `cus_address` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cus_lan` varchar(150) COLLATE utf8mb4_bin DEFAULT NULL,
  `cus_lat` varchar(150) COLLATE utf8mb4_bin DEFAULT NULL,
  `cus_note` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cus_thumbnail` varchar(250) COLLATE utf8mb4_bin DEFAULT NULL,
  `cus_image` varchar(250) COLLATE utf8mb4_bin DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`cus_id`, `cus_name`, `cus_mobile`, `cus_pwd`, `cus_email`, `cus_regdate`, `cus_block`, `cus_token`, `cus_address`, `cus_lan`, `cus_lat`, `cus_note`, `cus_thumbnail`, `cus_image`) VALUES
(1, 'sh1', '777777777', '123456', 'sh@gmail.com', '2021-06-18 23:41:15', NULL, NULL, NULL, NULL, NULL, NULL, '', ''),
(2, 'sh2', '777777777', '123456', 'sh2@gmail.com', '2021-06-18 23:44:59', NULL, NULL, NULL, NULL, NULL, NULL, '', ''),
(3, 'sh3', '777777777', '123456', 'sh3@gmail.com', '2021-06-18 23:52:28', NULL, NULL, NULL, NULL, NULL, NULL, '', ''),
(4, 'sh4', '777777777', '123456', 'sh4@gmail.com', '2021-06-19 00:09:24', NULL, NULL, NULL, NULL, NULL, NULL, '', ''),
(5, 'sh5', '777777777', '123456', 'sh5@gmail.com', '2021-06-19 00:26:28', NULL, NULL, NULL, NULL, NULL, NULL, '', ''),
(6, 'sh6', '777777777', '123456', 'sh6@gmail.com', '2021-06-19 00:32:35', NULL, NULL, NULL, NULL, NULL, NULL, '', '');

-- --------------------------------------------------------

--
-- Table structure for table `delivery`
--

CREATE TABLE `delivery` (
  `del_id` int(11) NOT NULL,
  `del_name` varchar(250) COLLATE utf8mb4_bin DEFAULT NULL,
  `del_mobile` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `del_pwd` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `del_regdate` datetime DEFAULT NULL,
  `del_lastdate` datetime DEFAULT NULL,
  `del_thumbnail` varchar(250) COLLATE utf8mb4_bin DEFAULT NULL,
  `del_image` varchar(250) COLLATE utf8mb4_bin DEFAULT NULL,
  `del_note` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- --------------------------------------------------------

--
-- Table structure for table `detail_bill`
--

CREATE TABLE `detail_bill` (
  `det_id` int(11) NOT NULL,
  `foo_id` int(11) NOT NULL,
  `det_price` int(11) NOT NULL,
  `det_qty` int(11) NOT NULL,
  `bil_id` int(11) NOT NULL,
  `det_regdate` datetime DEFAULT NULL,
  `det_note` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

-- --------------------------------------------------------

--
-- Table structure for table `favorite`
--

CREATE TABLE `favorite` (
  `fav_id` int(11) NOT NULL,
  `foo_id` int(11) NOT NULL,
  `cus_id` int(11) NOT NULL,
  `fav_regdate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- --------------------------------------------------------

--
-- Table structure for table `food`
--

CREATE TABLE `food` (
  `food_id` int(11) NOT NULL,
  `cat_id` int(11) NOT NULL,
  `food_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `food_name_en` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `food_regdate` datetime DEFAULT NULL,
  `food_image` varchar(250) COLLATE utf8_bin DEFAULT NULL,
  `food_thumbnail` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `food_price` int(11) DEFAULT NULL,
  `food_offer` int(11) DEFAULT NULL,
  `food_info` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `food_info_en` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `food_note` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `user_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_mobile` int(11) NOT NULL,
  `user_pwd` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_datetime` datetime NOT NULL,
  `user_active` tinyint(1) NOT NULL,
  `user_token` varchar(500) COLLATE utf8mb4_bin NOT NULL,
  `user_lastdate` datetime NOT NULL,
  `user_note` varchar(500) COLLATE utf8mb4_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `user_name`, `user_mobile`, `user_pwd`, `user_datetime`, `user_active`, `user_token`, `user_lastdate`, `user_note`) VALUES
(1, 'Shuaib', 777777, '123456', '0000-00-00 00:00:00', 1, 'kldfjowldfkasldjfieowa;ldkfjowlakjokero', '0000-00-00 00:00:00', 'مستخدم تجريبي'),
(3, 'Fahmy', 777777, '123456', '0000-00-00 00:00:00', 1, 'kldfjowldfkasldjfieowa;ldkfjowlakjokero', '0000-00-00 00:00:00', 'مستخدم تجريبي'),
(4, 'Waheed', 777777, '123456', '0000-00-00 00:00:00', 1, 'kldfjowldfkasldjfieowa;ldkfjowlakjokero', '0000-00-00 00:00:00', 'مستخدم تجريبي'),
(6, 'Mohammed', 777777, '123456', '0000-00-00 00:00:00', 1, 'kldfjowldfkasldjfieowa;ldkfjowlakjokero', '0000-00-00 00:00:00', 'مستخدم تجريبي'),
(7, 'Qaid', 777777, '123456', '0000-00-00 00:00:00', 1, 'kldfjowldfkasldjfieowa;ldkfjowlakjokero', '0000-00-00 00:00:00', 'مستخدم تجريبي'),
(8, 'Salim', 777777, '123456', '0000-00-00 00:00:00', 1, 'kldfjowldfkasldjfieowa;ldkfjowlakjokero', '0000-00-00 00:00:00', 'مستخدم تجريبي'),
(9, 'Dhafer', 777777, '123456', '0000-00-00 00:00:00', 1, 'kldfjowldfkasldjfieowa;ldkfjowlakjokero', '0000-00-00 00:00:00', 'مستخدم تجريبي'),
(10, 'Yahia', 777777, '123456', '0000-00-00 00:00:00', 1, 'kldfjowldfkasldjfieowa;ldkfjowlakjokero', '0000-00-00 00:00:00', 'مستخدم تجريبي'),
(11, 'Khalid', 777777, '123456', '0000-00-00 00:00:00', 1, 'kldfjowldfkasldjfieowa;ldkfjowlakjokero', '0000-00-00 00:00:00', 'مستخدم تجريبي'),
(12, 'Shuaib ‎Almasri', 123456, '773046555', '2021-05-13 06:17:52', 1, '', '2021-05-13 06:17:52', 'Any Things');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bill`
--
ALTER TABLE `bill`
  ADD PRIMARY KEY (`bill_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`cat_id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`cus_id`);

--
-- Indexes for table `delivery`
--
ALTER TABLE `delivery`
  ADD PRIMARY KEY (`del_id`);

--
-- Indexes for table `detail_bill`
--
ALTER TABLE `detail_bill`
  ADD PRIMARY KEY (`det_id`);

--
-- Indexes for table `favorite`
--
ALTER TABLE `favorite`
  ADD PRIMARY KEY (`fav_id`);

--
-- Indexes for table `food`
--
ALTER TABLE `food`
  ADD PRIMARY KEY (`food_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bill`
--
ALTER TABLE `bill`
  MODIFY `bill_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `cat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `cus_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `delivery`
--
ALTER TABLE `delivery`
  MODIFY `del_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `detail_bill`
--
ALTER TABLE `detail_bill`
  MODIFY `det_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `favorite`
--
ALTER TABLE `favorite`
  MODIFY `fav_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `food`
--
ALTER TABLE `food`
  MODIFY `food_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
