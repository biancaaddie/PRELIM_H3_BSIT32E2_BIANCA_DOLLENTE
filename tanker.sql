-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 10, 2026 at 07:07 AM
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
-- Database: `tanker`
--

-- --------------------------------------------------------

--
-- Table structure for table `compartment`
--

CREATE TABLE `compartment` (
  `compartment_id` int(11) NOT NULL,
  `tanker_id` int(11) NOT NULL,
  `compartment_code` varchar(10) NOT NULL,
  `fuel_type` varchar(30) NOT NULL,
  `capacity_liters` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `compartment`
--

INSERT INTO `compartment` (`compartment_id`, `tanker_id`, `compartment_code`, `fuel_type`, `capacity_liters`) VALUES
(1, 1, 'C1', 'Diesel', 7500),
(2, 1, 'C2', 'Gasoline', 7500),
(3, 1, 'C3', 'Kerosene', 7500),
(4, 1, 'C4', 'Jet Fuel', 7500),
(5, 2, 'C1', 'Diesel', 8500),
(7, 2, 'C3', 'Diesel', 8000),
(8, 3, 'C1', 'Diesel', 10000),
(9, 3, 'C2', 'Gasoline', 10000),
(10, 4, 'C1', 'Diesel', 7000),
(11, 4, 'C2', 'Diesel', 7000),
(12, 4, 'C3', 'Gasoline', 7000),
(13, 4, 'C4', 'Jet Fuel', 7000),
(14, 4, 'C5', 'Kerosene', 7000),
(15, 5, 'C1', 'Diesel', 10000),
(16, 5, 'C2', 'Diesel', 10000),
(17, 5, 'C3', 'Gasoline', 10000),
(18, 5, 'C4', 'Jet Fuel', 10000);

-- --------------------------------------------------------

--
-- Table structure for table `tanker`
--

CREATE TABLE `tanker` (
  `tanker_id` int(11) NOT NULL,
  `plate_number` varchar(20) NOT NULL,
  `status` enum('ACTIVE','MAINTENANCE') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tanker`
--

INSERT INTO `tanker` (`tanker_id`, `plate_number`, `status`) VALUES
(1, 'ABC-1234', 'ACTIVE'),
(2, 'XYZ-5678', 'ACTIVE'),
(3, 'DEF-9012', 'MAINTENANCE'),
(4, 'GHI-3456', 'ACTIVE'),
(5, 'JKL-7890', 'ACTIVE');

-- --------------------------------------------------------

--
-- Stand-in structure for view `tankers_list_view`
-- (See below for the actual view)
--
CREATE TABLE `tankers_list_view` (
`plate_number` varchar(20)
,`capacity` varchar(45)
,`compartments` mediumtext
,`status` enum('ACTIVE','MAINTENANCE')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `tanker_list_view`
-- (See below for the actual view)
--
CREATE TABLE `tanker_list_view` (
`tanker_id` int(11)
,`plate_number` varchar(20)
,`capacity` varchar(45)
,`compartments` mediumtext
,`status` enum('ACTIVE','MAINTENANCE')
);

-- --------------------------------------------------------

--
-- Structure for view `tankers_list_view`
--
DROP TABLE IF EXISTS `tankers_list_view`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `tankers_list_view`  AS SELECT `t`.`plate_number` AS `plate_number`, concat(format(sum(`c`.`capacity_liters`),0),' L') AS `capacity`, group_concat(concat(`c`.`compartment_code`,': ',format(`c`.`capacity_liters`,0),'L') order by `c`.`compartment_code` ASC separator ' | ') AS `compartments`, `t`.`status` AS `status` FROM (`tanker` `t` join `compartment` `c` on(`t`.`tanker_id` = `c`.`tanker_id`)) GROUP BY `t`.`plate_number`, `t`.`status` ;

-- --------------------------------------------------------

--
-- Structure for view `tanker_list_view`
--
DROP TABLE IF EXISTS `tanker_list_view`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `tanker_list_view`  AS SELECT `t`.`tanker_id` AS `tanker_id`, `t`.`plate_number` AS `plate_number`, concat(format(sum(`c`.`capacity_liters`),0),' L') AS `capacity`, group_concat(concat(`c`.`compartment_code`,': ',format(`c`.`capacity_liters`,0),'L') order by `c`.`compartment_code` ASC separator ' | ') AS `compartments`, `t`.`status` AS `status` FROM (`tanker` `t` join `compartment` `c` on(`t`.`tanker_id` = `c`.`tanker_id`)) GROUP BY `t`.`tanker_id`, `t`.`plate_number`, `t`.`status` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `compartment`
--
ALTER TABLE `compartment`
  ADD PRIMARY KEY (`compartment_id`),
  ADD KEY `fk_compartment_tanker` (`tanker_id`);

--
-- Indexes for table `tanker`
--
ALTER TABLE `tanker`
  ADD PRIMARY KEY (`tanker_id`),
  ADD UNIQUE KEY `plate_number` (`plate_number`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `compartment`
--
ALTER TABLE `compartment`
  MODIFY `compartment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `tanker`
--
ALTER TABLE `tanker`
  MODIFY `tanker_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `compartment`
--
ALTER TABLE `compartment`
  ADD CONSTRAINT `fk_compartment_tanker` FOREIGN KEY (`tanker_id`) REFERENCES `tanker` (`tanker_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
