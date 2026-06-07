-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Εξυπηρετητής: 127.0.0.1
-- Χρόνος δημιουργίας: 07 Ιουν 2026 στις 13:09:06
-- Έκδοση διακομιστή: 10.4.32-MariaDB
-- Έκδοση PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Βάση δεδομένων: `warehouse_db`
--

-- --------------------------------------------------------

--
-- Δομή πίνακα για τον πίνακα `defective_batches`
--

CREATE TABLE `defective_batches` (
  `id` int(11) NOT NULL,
  `batch_code` varchar(100) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `defect_type` varchar(100) NOT NULL,
  `quantity` int(11) NOT NULL,
  `status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Άδειασμα δεδομένων του πίνακα `defective_batches`
--

INSERT INTO `defective_batches` (`id`, `batch_code`, `product_name`, `defect_type`, `quantity`, `status`) VALUES
(1, 'B2025', 'Engine Part', 'Crack', 15, 'Pending'),
(2, 'B2026', 'BRAKE PAD', 'SCRATCH', 8, 'PENDING'),
(3, 'B2028', 'OIL FILTER', 'LEAKAGE', 20, 'REJECTED'),
(4, 'B2032', 'PISTON', 'SYRFAGE DAMAGE', 9, 'REJECTED');

--
-- Ευρετήρια για άχρηστους πίνακες
--

--
-- Ευρετήρια για πίνακα `defective_batches`
--
ALTER TABLE `defective_batches`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT για άχρηστους πίνακες
--

--
-- AUTO_INCREMENT για πίνακα `defective_batches`
--
ALTER TABLE `defective_batches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
