-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 19, 2026 at 10:46 PM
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
-- Database: `db_parkir_mal`
--

-- --------------------------------------------------------

--
-- Table structure for table `jenis_kendaraan`
--

CREATE TABLE `jenis_kendaraan` (
  `ID_Jenis` varchar(10) NOT NULL,
  `Nama_Jenis` varchar(50) NOT NULL,
  `Tarif_Per_Jam` decimal(10,2) NOT NULL,
  `Tarif_Denda_Hilang` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jenis_kendaraan`
--

INSERT INTO `jenis_kendaraan` (`ID_Jenis`, `Nama_Jenis`, `Tarif_Per_Jam`, `Tarif_Denda_Hilang`) VALUES
('JNS-01', 'Motor', 5000.00, 10000.00);

-- --------------------------------------------------------

--
-- Table structure for table `kendaraan`
--

CREATE TABLE `kendaraan` (
  `Nomor_Polisi` varchar(20) NOT NULL,
  `ID_Jenis` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kendaraan`
--

INSERT INTO `kendaraan` (`Nomor_Polisi`, `ID_Jenis`) VALUES
('PA6483DC', 'JNS-01');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `batch` int(11) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `petugas`
--

CREATE TABLE `petugas` (
  `ID_Petugas` varchar(10) NOT NULL,
  `Nama_Petugas` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `petugas`
--

INSERT INTO `petugas` (`ID_Petugas`, `Nama_Petugas`) VALUES
('0061', 'Petugas Kasir 0061');

-- --------------------------------------------------------

--
-- Table structure for table `pintu_parkir`
--

CREATE TABLE `pintu_parkir` (
  `ID_Pintu` varchar(10) NOT NULL,
  `Nama_Pintu` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_parkir`
--

CREATE TABLE `transaksi_parkir` (
  `ID_Transaksi` varchar(20) NOT NULL,
  `Nomor_Kartu` varchar(20) NOT NULL,
  `Nomor_Polisi` varchar(20) NOT NULL,
  `ID_Pintu_Masuk` varchar(10) DEFAULT NULL,
  `ID_Petugas_Masuk` varchar(10) DEFAULT NULL,
  `ID_Petugas_Keluar` varchar(10) NOT NULL,
  `Waktu_Masuk` datetime NOT NULL,
  `Waktu_Keluar` datetime NOT NULL,
  `Status_Tiket` varchar(20) DEFAULT 'Normal',
  `Uang_Denda` decimal(10,2) DEFAULT 0.00,
  `Uang_Sewa_Parkir` decimal(10,2) NOT NULL,
  `Total_Bayar` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi_parkir`
--

INSERT INTO `transaksi_parkir` (`ID_Transaksi`, `Nomor_Kartu`, `Nomor_Polisi`, `ID_Pintu_Masuk`, `ID_Petugas_Masuk`, `ID_Petugas_Keluar`, `Waktu_Masuk`, `Waktu_Keluar`, `Status_Tiket`, `Uang_Denda`, `Uang_Sewa_Parkir`, `Total_Bayar`) VALUES
('TRX-8770-01', '8770', 'PA6483DC', NULL, NULL, '0061', '2026-08-21 11:40:04', '2026-08-21 12:47:03', 'Hilang', 10000.00, 5000.00, 15000.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jenis_kendaraan`
--
ALTER TABLE `jenis_kendaraan`
  ADD PRIMARY KEY (`ID_Jenis`);

--
-- Indexes for table `kendaraan`
--
ALTER TABLE `kendaraan`
  ADD PRIMARY KEY (`Nomor_Polisi`),
  ADD KEY `fk_kendaraan_jenis` (`ID_Jenis`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `petugas`
--
ALTER TABLE `petugas`
  ADD PRIMARY KEY (`ID_Petugas`);

--
-- Indexes for table `pintu_parkir`
--
ALTER TABLE `pintu_parkir`
  ADD PRIMARY KEY (`ID_Pintu`);

--
-- Indexes for table `transaksi_parkir`
--
ALTER TABLE `transaksi_parkir`
  ADD PRIMARY KEY (`ID_Transaksi`),
  ADD KEY `fk_transaksi_kendaraan` (`Nomor_Polisi`),
  ADD KEY `fk_transaksi_pintu` (`ID_Pintu_Masuk`),
  ADD KEY `fk_transaksi_petugas_masuk` (`ID_Petugas_Masuk`),
  ADD KEY `fk_transaksi_petugas_keluar` (`ID_Petugas_Keluar`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `kendaraan`
--
ALTER TABLE `kendaraan`
  ADD CONSTRAINT `fk_kendaraan_jenis` FOREIGN KEY (`ID_Jenis`) REFERENCES `jenis_kendaraan` (`ID_Jenis`) ON UPDATE CASCADE;

--
-- Constraints for table `transaksi_parkir`
--
ALTER TABLE `transaksi_parkir`
  ADD CONSTRAINT `fk_transaksi_kendaraan` FOREIGN KEY (`Nomor_Polisi`) REFERENCES `kendaraan` (`Nomor_Polisi`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_transaksi_petugas_keluar` FOREIGN KEY (`ID_Petugas_Keluar`) REFERENCES `petugas` (`ID_Petugas`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_transaksi_petugas_masuk` FOREIGN KEY (`ID_Petugas_Masuk`) REFERENCES `petugas` (`ID_Petugas`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_transaksi_pintu` FOREIGN KEY (`ID_Pintu_Masuk`) REFERENCES `pintu_parkir` (`ID_Pintu`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
