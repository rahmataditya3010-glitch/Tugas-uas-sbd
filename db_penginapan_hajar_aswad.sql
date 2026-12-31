-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 31, 2026 at 03:21 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_penginapan_hajar_aswad`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail_registrasi`
--

CREATE TABLE `detail_registrasi` (
  `ID_Registrasi` varchar(20) NOT NULL,
  `No_Detail` int NOT NULL,
  `Tanggal` date DEFAULT NULL,
  `Uraian` varchar(50) DEFAULT NULL,
  `Qty` int DEFAULT NULL,
  `Tarif` decimal(12,2) DEFAULT NULL,
  `Jumlah` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `detail_registrasi`
--

INSERT INTO `detail_registrasi` (`ID_Registrasi`, `No_Detail`, `Tanggal`, `Uraian`, `Qty`, `Tarif`, `Jumlah`) VALUES
('OBS-REG-01', 1, '2026-06-03', 'Kamar Superior', 1, 250000.00, 250000.00),
('OBS-REG-01', 2, '2026-06-03', 'Extra bed', 1, 50000.00, 50000.00),
('OBS-REG-01', 3, '2026-06-04', 'Kamar Superior', 1, 250000.00, 250000.00),
('OBS-REG-01', 4, '2026-06-04', 'Extra bed', 1, 50000.00, 50000.00),
('OBS-REG-01', 5, '2026-06-05', 'Kamar Superior', 1, 250000.00, 250000.00),
('OBS-REG-01', 6, '2026-06-05', 'Extra bed', 1, 50000.00, 50000.00),
('OBS-REG-01', 7, '2026-06-06', 'Kamar Superior', 1, 250000.00, 250000.00),
('OBS-REG-01', 8, '2026-06-06', 'Extra bed', 1, 50000.00, 50000.00);

-- --------------------------------------------------------

--
-- Table structure for table `kamar`
--

CREATE TABLE `kamar` (
  `No_Kamar` int NOT NULL,
  `Kategori` varchar(30) DEFAULT NULL,
  `Tempat_Tidur` varchar(20) DEFAULT NULL,
  `Fasilitas` varchar(30) DEFAULT NULL,
  `Tarif` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kamar`
--

INSERT INTO `kamar` (`No_Kamar`, `Kategori`, `Tempat_Tidur`, `Fasilitas`, `Tarif`) VALUES
(101, 'Standar', 'Single', 'Kipas', 160000.00),
(102, 'Standar', 'Single', 'Kipas', 150000.00),
(103, 'Standar', 'Single', 'Kipas', 150000.00),
(104, 'Standar', 'Double', 'Kipas', 150000.00),
(105, 'Standar', 'Double', 'Kipas', 150000.00),
(106, 'Standar', 'Double', 'Kipas', 150000.00),
(107, 'Standar', 'Double', 'Kipas', 150000.00),
(108, 'Superior', 'Double', 'AC', 220000.00),
(109, 'Superior', 'Single', 'AC', 220000.00),
(110, 'Standar', 'Single', 'Kipas', 150000.00),
(111, 'Superior', 'Single', 'AC', 230000.00),
(112, 'Superior', 'Single', 'AC', 230000.00),
(113, 'Superior', 'Single', 'AC', 230000.00),
(114, 'Superior', 'Double', 'AC', 230000.00),
(115, 'Superior', 'Double', 'AC', 230000.00),
(116, 'Superior', 'Double', 'AC', 230000.00),
(117, 'Standar', 'Single', 'Kipas', 120000.00),
(118, 'Standar', 'Double', 'Kipas', 150000.00);

-- --------------------------------------------------------

--
-- Table structure for table `registrasi`
--

CREATE TABLE `registrasi` (
  `ID_Registrasi` varchar(20) NOT NULL,
  `No_Kamar` int DEFAULT NULL,
  `Tgl_CheckIn` date DEFAULT NULL,
  `Tgl_CheckOut` date DEFAULT NULL,
  `Waktu_CheckIn` time DEFAULT NULL,
  `Waktu_CheckOut` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `registrasi`
--

INSERT INTO `registrasi` (`ID_Registrasi`, `No_Kamar`, `Tgl_CheckIn`, `Tgl_CheckOut`, `Waktu_CheckIn`, `Waktu_CheckOut`) VALUES
('OBS-REG-01', 114, '2026-06-02', '2026-06-06', '13:00:00', '13:00:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_registrasi`
--
ALTER TABLE `detail_registrasi`
  ADD PRIMARY KEY (`ID_Registrasi`,`No_Detail`);

--
-- Indexes for table `kamar`
--
ALTER TABLE `kamar`
  ADD PRIMARY KEY (`No_Kamar`);

--
-- Indexes for table `registrasi`
--
ALTER TABLE `registrasi`
  ADD PRIMARY KEY (`ID_Registrasi`),
  ADD KEY `No_Kamar` (`No_Kamar`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_registrasi`
--
ALTER TABLE `detail_registrasi`
  ADD CONSTRAINT `detail_registrasi_ibfk_1` FOREIGN KEY (`ID_Registrasi`) REFERENCES `registrasi` (`ID_Registrasi`);

--
-- Constraints for table `registrasi`
--
ALTER TABLE `registrasi`
  ADD CONSTRAINT `registrasi_ibfk_1` FOREIGN KEY (`No_Kamar`) REFERENCES `kamar` (`No_Kamar`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
