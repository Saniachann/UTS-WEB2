-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 18, 2025 at 05:08 AM
-- Server version: 5.7.31
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `2025_uts_web2`
--

-- --------------------------------------------------------

--
-- Table structure for table `pos_transaksi`
--

CREATE TABLE `pos_transaksi` (
  `transaksi_id` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `diskon` decimal(10,2) NOT NULL DEFAULT '0.00',
  `pajak_persen` int(5) NOT NULL DEFAULT '0',
  `pajak_nominal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `ongkir` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total` decimal(10,2) NOT NULL,
  `user_id_kasir` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `pos_transaksi`
--

INSERT INTO `pos_transaksi` (`transaksi_id`, `subtotal`, `diskon`, `pajak_persen`, `pajak_nominal`, `ongkir`, `total`, `user_id_kasir`, `created_at`) VALUES
(1, '1000.00', '0.00', 0, '0.00', '0.00', '1000.00', NULL, '2025-11-18 04:49:41'),
(2, '7000.00', '0.00', 0, '0.00', '0.00', '7000.00', NULL, '2025-11-18 04:51:21');

-- --------------------------------------------------------

--
-- Table structure for table `pos_transaksi_item`
--

CREATE TABLE `pos_transaksi_item` (
  `item_id` int(11) NOT NULL,
  `transaksi_id` int(11) NOT NULL,
  `produk_id` int(11) NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `harga` decimal(10,2) NOT NULL,
  `qty` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `pos_transaksi_item`
--

INSERT INTO `pos_transaksi_item` (`item_id`, `transaksi_id`, `produk_id`, `nama_produk`, `harga`, `qty`, `subtotal`) VALUES
(1, 1, 10, '0', '500.00', 1, '500.00'),
(2, 1, 11, '0', '500.00', 1, '500.00'),
(3, 2, 10, '0', '500.00', 1, '500.00'),
(4, 2, 11, '0', '500.00', 1, '500.00'),
(5, 2, 12, '0', '1000.00', 1, '1000.00'),
(6, 2, 13, '0', '2000.00', 1, '2000.00'),
(7, 2, 14, '0', '3000.00', 1, '3000.00');

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id_produk` int(11) NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `kategori_produk` varchar(100) NOT NULL,
  `harga_jual` decimal(10,2) NOT NULL,
  `harga_beli` decimal(10,2) DEFAULT NULL,
  `stok` int(11) NOT NULL DEFAULT '0',
  `deskripsi` text,
  `gambar_produk` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id_produk`, `nama_produk`, `kategori_produk`, `harga_jual`, `harga_beli`, `stok`, `deskripsi`, `gambar_produk`, `created_at`) VALUES
(10, 'Kertas HVS', 'atk', '500.00', NULL, 4, 'kertas hvs\r\nharga 500 / 4 lembar', 'prod_6919b399afc8c.png', '2025-11-16 11:20:57'),
(11, 'Kertas Folio Bergaris', 'atk', '500.00', NULL, 4, 'Kertas Folio Bergaris', 'prod_6919b3d8f3d41.png', '2025-11-16 11:22:00'),
(12, 'Kertas Bufalo', 'atk', '1000.00', NULL, 4, 'Kertas Bufalo', 'prod_691ac512d4b0d.png', '2025-11-16 11:23:11'),
(13, 'StopMap', 'atk', '2000.00', NULL, 4, 'Stop map\r\n', 'prod_691bed9e39ee6.png', '2025-11-18 03:53:02'),
(14, 'Bolpoint', 'atk', '3000.00', NULL, 4, 'Bolpoint Garis', 'prod_691beec18a39f.png', '2025-11-18 03:57:53');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int(11) NOT NULL,
  `no_nota` varchar(50) NOT NULL,
  `tanggal` datetime NOT NULL,
  `total` int(11) NOT NULL,
  `bayar` int(11) NOT NULL,
  `kembalian` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_detail`
--

CREATE TABLE `transaksi_detail` (
  `id_detail` int(11) NOT NULL,
  `id_transaksi` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `nama_produk` varchar(150) NOT NULL,
  `qty` int(11) NOT NULL,
  `harga` int(11) NOT NULL,
  `subtotal` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `mail` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL,
  `create_at` varchar(255) NOT NULL,
  `ip` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password`, `mail`, `role`, `create_at`, `ip`) VALUES
(1, 'iyan', 'iyan', 'iyan@gmail.com', 'admin', '2025-11-15 10:09:12', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pos_transaksi`
--
ALTER TABLE `pos_transaksi`
  ADD PRIMARY KEY (`transaksi_id`);

--
-- Indexes for table `pos_transaksi_item`
--
ALTER TABLE `pos_transaksi_item`
  ADD PRIMARY KEY (`item_id`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `transaksi_detail`
--
ALTER TABLE `transaksi_detail`
  ADD PRIMARY KEY (`id_detail`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pos_transaksi`
--
ALTER TABLE `pos_transaksi`
  MODIFY `transaksi_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pos_transaksi_item`
--
ALTER TABLE `pos_transaksi_item`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id_produk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi_detail`
--
ALTER TABLE `transaksi_detail`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
