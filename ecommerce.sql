-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 30, 2025 at 06:28 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecommerce`
--

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id_cart` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id_order` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `total_price` decimal(12,2) NOT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id_order`, `id_user`, `total_price`, `order_date`) VALUES
(26, 4, 57000000.00, '2025-10-02 02:00:41'),
(27, 4, 60000000.00, '2025-10-02 03:38:04'),
(28, 4, 5000000.00, '2025-10-02 03:46:01'),
(29, 10, 105000000.00, '2025-10-02 03:51:20'),
(30, 10, 15000000.00, '2025-10-02 04:13:12');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id_order_item` int(11) NOT NULL,
  `id_order` int(11) NOT NULL,
  `id_product` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id_product` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id_product`, `name`, `price`, `description`, `image_url`, `created_at`) VALUES
(1, 'AsusROGAlly', 11000000.00, 'Recomendasi Bermain game TripleA', 'asus-rog-ally-x-review-550x309.jpg', '2025-10-01 00:05:18'),
(2, 'Samsung Galaxy Super25 Ultra', 23300000.00, 'Smartphone multifungsi dengan kemampuan AI dan multitasking', 'S25_astrophotography_Thumb04_MO_720x540.jpg', '2025-10-01 00:05:18'),
(3, 'Lenovo Legion Pro 7i Gen 9', 60000000.00, 'Laptop dengan kemampuan game tinggi', 'csm_PXL_20240330_0440202112_6cd6138611.jpg', '2025-10-01 00:05:18'),
(4, 'Smart watch', 5000000.00, 'dengan tehnologi AI', 'hand-using-smartwatch-close-up_2.jpg', '2025-10-01 03:03:32'),
(5, 'Ac', 1000000.00, 'Pendingin Ruangan', 'hvac-installation.jpg', '2025-10-01 03:03:32'),
(6, 'Speaker DolbyAtmos ULTIMEA', 2500000.00, 'Pengeras Suara', 'download (3).jpg', '2025-10-01 03:03:56'),
(7, 'Kulkas', 5000000.00, 'menyimpan dan mengawetkan makanan', 'download (4).jpg', '2025-10-01 03:03:56'),
(8, 'Tv 8K', 57000000.00, 'Resolusi Qled layar tertinggi 144hz', '1556247319.jpg', '2025-10-01 03:04:10'),
(9, 'TWS Sultan', 2000000.00, 'Pengalaman mendengarkan secara realtime', 'download (1).jpg', '2025-10-01 03:04:10'),
(10, 'Keyboard EL.Noir', 15000000.00, 'GetTouch', 'download.jpg', '2025-10-01 03:04:21');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password`, `email`, `is_admin`, `created_at`) VALUES
(1, 'orang', '1945', 'admin@example.com', 1, '2025-10-01 00:05:18'),
(2, 'user', '$2y$10$KIXK1G5Jr8xQ1E3f1qO.Oen5R6aWq2q0P1ZVv0PpB3QO6uZ3kE5m', 'user@example.com', 0, '2025-10-01 00:05:18'),
(4, 'dymas', '$2y$10$6CIquAD44Wnd9BttIuTPoO.MgK1vORApJ1KF6cP0Ft/Vk9aH7lUqG', 'sandwigara@gmail.com', 0, '2025-10-01 03:39:53'),
(5, 'dymass', '$2y$10$POsulAcO1y.dNPjtOA/7ru7Er1Q2lUObexeFZmNQdylG2E7dCOqry', 's@gmail.com', 0, '2025-10-02 01:27:51'),
(6, 'dymasww', '$2y$10$aUiw.slEy0/L5TBJeE.k4.AfB3Rb/DVba22RWUhItrVSDBXG2q8b.', 's3@gmail.com', 0, '2025-10-02 01:28:37'),
(7, 'admin2', '$2y$10$pjaXme8TwFejQ9iJw5SKf.aFTJGoUfho.iav.lyQBQGQR7lmd/y9C', 's34@gmail.com', 0, '2025-10-02 01:31:26'),
(8, 'pepe', '$2y$10$Y49Ly/OmFjErEfwrlg9VTOSMzsueiKRc7zbmbDxYaM/ssNlkEwSUu', 'sandwigaragara@gmail.com', 0, '2025-10-02 01:51:12'),
(9, 'wui', '$2y$10$/FDfy6FTpUAaC8d2JZUXseHCYlsuUeU8wFMhwzfBW6MJtmnq2swYi', 'sandwigaraaa@gmail.com', 0, '2025-10-02 01:51:59'),
(10, 'dymas3', '$2y$10$0dPWeyiD8ku6d0h5YjzoCuoYFvpFCdI6kyX.h.kmG3eRl71ZcTtr2', 'sandwigar1a@gmail.com', 0, '2025-10-02 03:50:57');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id_cart`),
  ADD UNIQUE KEY `user_product` (`id_user`,`id_product`),
  ADD KEY `id_product` (`id_product`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id_order`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id_order_item`),
  ADD KEY `id_order` (`id_order`),
  ADD KEY `id_product` (`id_product`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id_product`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id_cart` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id_order` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id_order_item` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id_product` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_ibfk_2` FOREIGN KEY (`id_product`) REFERENCES `products` (`id_product`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id_order`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`id_product`) REFERENCES `products` (`id_product`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
