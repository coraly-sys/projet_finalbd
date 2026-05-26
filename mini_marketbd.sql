-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: May 22, 2026 at 01:01 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mini_marketbd`
--

-- --------------------------------------------------------

--
-- Table structure for table `client`
--

DROP TABLE IF EXISTS `client`;
CREATE TABLE IF NOT EXISTS `client` (
  `id_client` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) NOT NULL,
  `telephone` varchar(30) NOT NULL,
  `email` varchar(50) NOT NULL,
  PRIMARY KEY (`id_client`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `client`
--

INSERT INTO `client` (`id_client`, `nom`, `telephone`, `email`) VALUES
(1, 'jean', '38475622', 'jean@gmail.com'),
(2, 'marie', '47281930', 'marie@gmail.com'),
(3, 'davidson', '39281746', 'davidson@gmail.com'),
(4, 'rose', '48192037', 'rose@gmail.com'),
(5, 'paul', '37482910', 'paul@gmail.com'),
(6, 'guillaume', '42285963', 'guillaume@gmail.com'),
(7, 'clara', '31050988', 'clara@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `employes`
--

DROP TABLE IF EXISTS `employes`;
CREATE TABLE IF NOT EXISTS `employes` (
  `id_emp` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `id_client` int NOT NULL,
  PRIMARY KEY (`id_emp`),
  KEY `id_client` (`id_client`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `employes`
--

INSERT INTO `employes` (`id_emp`, `nom`, `email`, `id_client`) VALUES
(1, 'charles', 'charles@gmail.com', 1),
(2, 'melissa', 'melissa@gmail.com', 2),
(3, 'david', 'david@gmail.com', 3),
(4, 'gregoire', 'gregoire@gmail.com', 1),
(5, 'monica', 'monica@gmail.com', 4),
(6, 'joseph', 'joseph@gmail.com', 4),
(7, 'jean', 'jean@gmail.com', 6);

-- --------------------------------------------------------

--
-- Table structure for table `produits`
--

DROP TABLE IF EXISTS `produits`;
CREATE TABLE IF NOT EXISTS `produits` (
  `id_produit` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) NOT NULL,
  `prix` decimal(10,2) NOT NULL,
  `stock` int NOT NULL,
  PRIMARY KEY (`id_produit`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `produits`
--

INSERT INTO `produits` (`id_produit`, `nom`, `prix`, `stock`) VALUES
(4, 'sucre', 40.00, 15),
(2, 'riz', 50.00, 20),
(3, 'huile', 100.00, 10),
(5, 'lait', 75.00, 8),
(6, 'savon', 25.00, 30),
(7, 'pomme', 20.00, 10),
(8, 'chips', 15.00, 12);

-- --------------------------------------------------------

--
-- Table structure for table `ventes`
--

DROP TABLE IF EXISTS `ventes`;
CREATE TABLE IF NOT EXISTS `ventes` (
  `id_vente` int NOT NULL AUTO_INCREMENT,
  `date_vente` date NOT NULL,
  `montant` decimal(10,0) NOT NULL,
  `id_client` int NOT NULL,
  PRIMARY KEY (`id_vente`),
  KEY `id_client` (`id_client`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `ventes`
--

INSERT INTO `ventes` (`id_vente`, `date_vente`, `montant`, `id_client`) VALUES
(1, '2026-05-20', 120, 1),
(2, '2026-05-22', 250, 2),
(3, '2026-05-23', 300, 1),
(4, '2026-05-24', 90, 3),
(5, '2026-05-28', 150, 4),
(6, '2026-06-01', 200, 5),
(7, '2026-06-02', 200, 6);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employes`
--
ALTER TABLE `employes`
  ADD CONSTRAINT `employes_ibfk_1` FOREIGN KEY (`id_client`) REFERENCES `client` (`id_client`);

--
-- Constraints for table `ventes`
--
ALTER TABLE `ventes`
  ADD CONSTRAINT `ventes_ibfk_1` FOREIGN KEY (`id_client`) REFERENCES `client` (`id_client`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
