-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: mysql_db
-- Generation Time: Dec 04, 2026 at 12:31 PM
-- Server version: 26.10.0
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `webshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `producten`
--

CREATE TABLE `producten` (
  `id` int NOT NULL,
  `naam` varchar(100) NOT NULL,
  `prijs` decimal(6,2) NOT NULL,
  `omschrijving` text,
  `wiki` text,
  `afbeelding` varchar(100) DEFAULT NULL,
  `background` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `producten`
--

INSERT INTO `producten` (`id`, `naam`, `prijs`, `omschrijving`, `wiki`, `afbeelding`, `background`) VALUES
(1, 'Unicorn', 999.99, 'The unicorn is a legendary creature that has been described since antiquity as a beast with a single horn projecting from its forehead.\r\n', 'https://en.wikipedia.org/wiki/Unicorn', 'unicorn.jpg', ''),
(2, 'leprechaun', 599.99, 'A leprechaun is a diminutive supernatural being in Irish folklore, classed by some as a type of solitary fairy. ', 'https://en.wikipedia.org/wiki/Unicorn', 'leprachaun.jpg', ''),
(3, 'Mothman', 199.99, 'Mothman is the name given to a humanoid creature that was purportedly seen around Point Pleasant.', 'https://en.wikipedia.org/wiki/Mothman', 'mothmanfr.jpg', ''),
(4, 'Siren', 1499.99, 'In Greek mythology, sirens are female humanlike beings with alluring voices;\r\nthey appear in a scene in the Odyssey in which Odysseus saves his crew\'s lives.', 'https://en.wikipedia.org/wiki/Siren_(mythology)', 'siren.jpg', ''),
(5, 'Slenderman', 1999.99, 'SlenderMan is a fictional supernatural character that originated as a creepypasta Internet meme.\r\n', 'https://en.wikipedia.org/wiki/Slender_Man', 'slender.jpg', ''),
(6, 'Medusa', 2499.99, 'Medusa is een monsterlijke chtonische figuur uit de Griekse mythologie.', 'https://en.wikipedia.org/wiki/Medusa_(mythology)', 'medusa.jpg', ''),
(7, 'Cyclops', 999.99, 'The Cyclopes are giant one-eyed creatures. Three kinds of Cyclopes can be distinguished.', 'https://en.wikipedia.org/wiki/Cyclopes', 'cyclops.jpg', NULL),
(8, 'Bugbear', 699.99, 'Bugbears are hairy goblinoids born for battle and mayhem.', 'https://www.dndbeyond.com/monsters/16817-bugbear?srsltid=AYCX9vJCcnrbC0Sf8XkxITAZDpg0f0WdqBIG-tL56oW-CCT43LDfMwhN', 'bugbear.jpg', NULL),
(9, 'Gary', 4.99, 'You do not want to know about gary.', 'https://en.wikipedia.org/wiki/Gary', 'gary.jpg', NULL),
(10, 'Pheonix', 999.99, 'The phoenix is a legendary immortal bird that cyclically regenerates or is otherwise born again.', 'https://en.wikipedia.org/wiki/Phoenix_(mythology)', 'pheonix.jpg', NULL),
(11, 'Pegasus', 699.99, 'Storm Pegasus is an Attack Type Beyblade released as part of the Hybrid Wheel System.', 'https://beyblade.fandom.com/wiki/Storm_Pegasus_105RF', 'StormPegasis.webp', NULL),
(12, 'Ouroboros', 49.99, 'De Ouroboros is een symbool uit de alchemie, en een van de oudste mythische symbolen ter wereld.', 'https://nl.wikipedia.org/wiki/Ouroboros', 'ouroboros.jpg', NULL),
(13, 'Dragon', 59.99, 'The ender dragon is a flying hostile boss mob.', 'https://minecraft.wiki/w/Ender_Dragon', 'dragon.jpg', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `producten`
--
ALTER TABLE `producten`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `producten`
--
ALTER TABLE `producten`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
