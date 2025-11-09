-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 08-11-2025 a las 01:56:00
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `puntolector`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `addresses`
--

CREATE TABLE `addresses` (
  `IDAddress` int(11) NOT NULL,
  `IDCustomer` int(11) NOT NULL,
  `AddressType` varchar(50) DEFAULT 'Shipping',
  `Street` varchar(255) NOT NULL,
  `City` varchar(100) NOT NULL,
  `State` varchar(100) NOT NULL,
  `PostalCode` varchar(20) NOT NULL,
  `Country` varchar(100) NOT NULL,
  `IsDefault` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `authors`
--

CREATE TABLE `authors` (
  `IDAuthors` int(11) NOT NULL,
  `FirstName` varchar(100) NOT NULL,
  `LastName` varchar(100) NOT NULL,
  `Biography` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `authors`
--

INSERT INTO `authors` (`IDAuthors`, `FirstName`, `LastName`, `Biography`) VALUES
(1, 'Penny', 'Reid', 'Penny Reid is the New York Times, Wall Street Journal, and USA Today bestselling author of the Winston Brothers and Knitting in the City series.'),
(2, 'Liz', 'Tomforde', 'Liz Tomforde es una autora de romance contemporáneo cuyas novelas deportivas representan relaciones realistas y sanas. En ellas encontrarás protagonistas masculinos fuertes pero al mismo tiempo vulnerables, y mujeres dispuestas a todo.'),
(3, 'Emily', 'Rath', 'Autora bestseller de USA Today de romance de fantasía, contemporáneo y por qué elegir. Vive en el sur de California.'),
(4, 'Whitney', 'Hanson', NULL),
(5, 'Miguel', 'Ruiz', NULL),
(6, 'Hannah Nicole', 'Maehrer', NULL),
(7, 'Bonnie', 'Garmus', NULL),
(8, 'Ali', 'Hazelwood', NULL),
(9, 'Mona', 'Kasten', NULL),
(10, 'Kate', 'Stewart', NULL),
(11, 'Elle', 'Kennedy', NULL),
(12, 'Natasha', 'Preston', NULL),
(13, 'Jennifer', 'Crusie', NULL),
(14, 'Penelope', 'Douglas', NULL),
(15, 'Julie', 'Garwood', NULL),
(32, 'Nicole', 'Snow', NULL),
(33, 'R.S.', 'Grey', NULL),
(34, 'Opal', 'Rider', NULL),
(35, 'Suzanne', 'Wright', NULL),
(36, 'Alexa', 'Riley', NULL),
(37, 'J.S.', 'Scott', NULL),
(38, 'Tillie', 'Cole', NULL),
(39, 'C.M.', 'Nascosta', NULL),
(40, 'J.R.', 'Ward', NULL),
(41, 'M.C.', 'Román', NULL),
(42, 'Honey', 'Phillips', NULL),
(43, 'Kylie', 'Scott', NULL),
(44, 'Laura', 'Thalassa', NULL),
(45, 'J.', 'Trepagnier', NULL),
(46, 'Claire', 'Contreras', NULL),
(47, 'Kristan', 'Higgins', NULL),
(48, 'R.J.', 'Scott', NULL),
(49, 'J.D.', 'Hawkins', NULL),
(50, 'Evangeline', 'Anderson', NULL),
(51, 'Cora', 'Reilly', NULL),
(52, 'J.J.', 'McAvoy', NULL),
(53, 'Kate', 'Canterbary', NULL),
(54, 'Kathryn', 'Moon', NULL),
(55, 'Michelle', 'Heard', NULL),
(56, 'Staci', 'Hart', NULL),
(57, 'B.B.', 'Reid', NULL),
(58, 'Michelle', 'Hodkin', NULL),
(59, 'Christina', 'Lauren', NULL),
(60, 'Lisa', 'Kleypas', NULL),
(61, 'Ruby', 'Dixon', NULL),
(62, 'Eva', 'Muñoz', NULL),
(63, 'Shantel', 'Tessier', NULL),
(64, 'J.', 'Reiss', NULL),
(65, 'Tiffany', 'Reisz', NULL),
(66, 'Ami', 'Wright', NULL),
(67, 'C.M.', 'Stunich', NULL),
(68, 'Jaymin', 'Eve', NULL),
(69, 'Kristy', 'Cunning', NULL),
(70, 'R.L.', 'Mathewson', NULL),
(71, 'S.T.', 'Abby', NULL),
(72, 'Olivia', 'Blake', NULL),
(73, 'Meghan', 'Quinn', NULL),
(74, 'Lauren', 'Asher', NULL),
(75, 'Tessa', 'Bailey', NULL),
(76, 'Carissa', 'Broadbent', NULL),
(77, 'Adelita', 'Adeline', NULL),
(78, 'Katy', 'Evans', NULL),
(79, 'Tessa', 'Dare', NULL),
(80, 'Richelle', 'Mead', NULL),
(81, 'Gena', 'Showalter', NULL),
(82, 'Anna', 'Zaires', NULL),
(83, 'Lauren', 'Billings', NULL),
(84, 'Meagan', 'Brandy', NULL),
(85, 'J.L.', 'Beck', NULL),
(86, 'H.D.', 'Carlton', NULL),
(87, 'Rosie', 'Danan', NULL),
(88, 'Adeline', 'Stone', NULL),
(89, 'Trisha', 'Wolfe', NULL),
(90, 'Dot', 'Hutchison', NULL),
(91, 'Hannah', 'Grace', NULL),
(92, 'T.L.', 'Swan', NULL),
(93, 'C.L.', 'Matthews', NULL),
(94, 'Alice', 'Kellen', NULL),
(95, 'Ana', 'Huang', NULL),
(96, 'Joana', 'Marcús', NULL),
(97, 'Taylor Jenkins', 'Reid', NULL),
(98, 'Cassie', 'Cole', NULL),
(99, 'Beth', 'O\'Leary', NULL),
(100, 'Abby', 'Jimenez', NULL),
(101, 'Katee', 'Robert', NULL),
(102, 'Sophie', 'Lark', NULL),
(103, 'Chloe', 'Walsh', NULL),
(104, 'Mariana', 'Zapata', NULL),
(105, 'Lylah', 'James', NULL),
(106, 'Elena', 'Armas', NULL),
(107, 'Stephanie', 'Perkins', NULL),
(108, 'Abbi', 'Glines', NULL),
(109, 'Tijan', '', NULL),
(110, 'K.', 'Ritchee', NULL),
(111, 'V.E.', 'Schwab', NULL),
(112, 'Colleen', 'Hoover', NULL),
(113, 'Sierra', 'Simone', NULL),
(114, 'Hanya', 'Yanagihara', NULL),
(115, 'Leigh', 'Bardugo', NULL),
(116, 'Marissa', 'Meyer', NULL),
(117, 'Kerri', 'Maniscalco', NULL),
(118, 'Ella', 'Maise', NULL),
(119, 'Marie', 'Lu', NULL),
(120, 'Tracy', 'Wolff', NULL),
(121, 'Laurann', 'Dohner', NULL),
(122, 'Paulo', 'Coelho', NULL),
(123, 'L.J.', 'Shen', NULL),
(124, 'Malenka', 'Ramos', NULL),
(125, 'Penelope', 'Sky', NULL),
(126, 'Lena', 'Valenti', NULL),
(127, 'Rina', 'Kent', NULL),
(128, 'Kody', 'Keplinger', NULL),
(129, 'P.C.', 'Cast', NULL),
(130, 'Sarah J.', 'Maas', NULL),
(131, 'Gayle', 'Forman', NULL),
(132, 'Sylvia', 'Day', NULL),
(133, 'Becca', 'Fitzpatrick', NULL),
(134, 'Kiera', 'Cass', NULL),
(135, 'Cassandra', 'Clare', NULL),
(136, 'Jodi Ellen', 'Malpas', NULL),
(137, 'Estelle', 'Maskame', NULL),
(138, 'Ana', 'Coello', NULL),
(139, 'Carolina L.', 'Aguirre', NULL),
(140, 'E.M.', 'Molleja', NULL),
(141, 'Violeta', 'Boyd', NULL),
(142, 'Leila', 'Ripiano', NULL),
(143, 'Darlis', 'Stefany', NULL),
(144, 'Wendy', 'Hernández', NULL),
(145, 'Sam', 'León', NULL),
(146, 'Jasmín', 'Martínez', NULL),
(148, 'Kate', 'Egan', NULL),
(149, 'Mercedes', 'Ron', NULL),
(150, 'Alex', 'Mírez', NULL),
(151, 'Ariana', 'Godoy', NULL),
(152, 'Alyson', 'Noel', NULL),
(153, 'Flor M.', 'Salvador', NULL),
(154, 'Jamie', 'McGuire', NULL),
(155, 'Lauren', 'Kate', NULL),
(156, 'Anna', 'Todd', NULL),
(157, 'Sally', 'Thorne', NULL),
(158, 'Veronica', 'Roth', NULL),
(159, 'Rainbow', 'Rowell', NULL),
(160, 'Neal', 'Shusterman', NULL),
(161, 'Laini', 'Taylor', NULL),
(162, 'Stephanie', 'Garber', NULL),
(163, 'Victoria', 'Aveyard', NULL),
(164, 'Shelby', 'Mahurin', NULL),
(165, 'Stephenie', 'Meyer', NULL),
(166, 'L.P.', 'Lovell', NULL),
(167, 'Kristen', 'Callihan', NULL),
(168, 'Lorelei', 'James', NULL),
(169, 'SenLin', 'Yu', NULL),
(170, 'K.B.', 'Ritchee', NULL),
(171, 'Rebecca', 'Ross', NULL),
(172, 'Nikki', 'St. Crowe', NULL),
(173, 'Roxie', 'Noir', NULL),
(174, 'Catharina', 'Maura', NULL),
(175, 'Jex', 'Lane', NULL),
(176, 'Natasha', 'Knight', NULL),
(177, 'A.', 'Zavarelli', NULL),
(178, 'K.A.', 'Knight', NULL),
(179, 'Tessa', 'Bailey', NULL),
(180, 'Lilian', 'Harris', NULL),
(181, 'Regine', 'Abel', NULL),
(182, 'Dana', 'Isaly', NULL),
(183, 'M.E.', 'Clayton', NULL),
(184, 'Jillian', 'Meadows', NULL),
(185, 'Danielle', 'L. Jensen', NULL),
(186, 'Mila', 'Crawford', NULL),
(187, 'L.', 'Reina', NULL),
(188, 'C.M.', 'Owens', NULL),
(189, 'Stacia', 'Stark', NULL),
(190, 'E.L.', 'James', NULL),
(191, 'Ava', 'Ross', NULL),
(192, 'Michele', 'Mills', NULL),
(193, 'Lena', 'Hendrix', NULL),
(194, 'Katie', 'Ashley', NULL),
(195, 'Kristen', 'Ashley', NULL),
(196, 'Linda', 'Howard', NULL),
(197, 'Pippa', 'Grant', NULL),
(198, 'Lexi', 'Ryan', NULL),
(199, 'James', 'Patterson', NULL),
(200, 'L.H.', 'Cosway', NULL),
(201, 'Parker', 'S. Huntington', NULL),
(202, 'Lucy', 'Score', NULL),
(203, 'Corinne', 'Michaels', NULL),
(204, 'Vi', 'Keeland', NULL),
(205, 'Louise', 'Bay', NULL),
(207, 'Rebecca', 'Yarros', NULL),
(208, 'Sarian', 'Royal', NULL),
(209, 'Callie', 'Rose', NULL),
(210, 'Sadie', 'Kincaid', NULL),
(211, 'Anna', 'Hackett', NULL),
(212, 'Joely', 'Sue Burkhart', NULL),
(213, 'Alice', 'Oseman', NULL),
(214, 'T.', 'Kingfisher', NULL),
(215, 'Giana', 'Darling', NULL),
(216, 'Victoria', 'Quinn', NULL),
(217, 'Stasia', 'Black', NULL),
(218, 'Bella', 'Klaus', NULL),
(219, 'C.', 'Rochelle', NULL),
(220, 'Lola', 'Rock', NULL),
(221, 'Celeste', 'Blue', NULL),
(222, 'V.', 'K. Ludwig', NULL),
(223, 'Julia', 'Quinn', NULL),
(224, 'Tillie', 'Cole (Goodreads Author)', NULL),
(225, 'Javier', 'Castillo', NULL),
(226, 'Holly', 'Black', NULL),
(227, 'Emily', 'McIntire', NULL),
(228, 'Veronica', 'Lancaster', NULL),
(229, 'Tarris', 'Marie', NULL),
(230, 'Tate', 'James', NULL),
(231, 'Raven', 'Kennedy', NULL),
(232, 'J.', 'Rose', NULL),
(233, 'Scarlett', 'St. Clair', NULL),
(234, 'H.', 'M. L.', NULL),
(235, 'Brynne', 'Weaver', NULL),
(236, 'Sen', 'Lin Yu', NULL),
(237, 'Helen', 'Hardt', NULL),
(238, 'J.K.', 'Rowling', NULL),
(239, 'Tahereh', 'Mafi', NULL),
(240, 'Kerstin', 'Gier', NULL),
(241, 'Annette', 'Marie', NULL),
(242, 'K.D.', 'Edwards', NULL),
(243, 'J.', 'Bree', NULL),
(244, 'Krista', 'Ritchie', NULL),
(245, 'M.H.', 'Stone', NULL),
(246, 'Bethany', 'Kris', NULL),
(247, 'Michelle', 'Phelps', NULL),
(248, 'Fiona', 'Fiona', NULL),
(249, 'Suzanne', 'Collins', NULL),
(250, 'S.L.', 'Prater', NULL),
(251, 'Lily', 'Gold', NULL),
(252, 'Avery', 'Nox', NULL),
(253, 'Greer', 'Rivers', NULL),
(254, 'Kelsey', 'Clayton', NULL),
(255, 'Lauren', 'Asher (Goodreads Author)', NULL),
(256, 'Tessa', 'Mueller', NULL),
(257, 'Olivia', 'Prior', NULL),
(258, 'Dot', 'Hutchison (Goodreads Author)', NULL),
(259, 'Lyssa', 'Kay Adams', NULL),
(261, 'C.', 'Hallman', NULL),
(262, 'Jay', 'Fields', NULL),
(263, 'R.', 'Castro', NULL),
(264, 'Jay', 'Glowen', NULL),
(265, 'Jillian', 'Frost', NULL),
(267, 'Hannah', 'Kanor', NULL),
(268, 'Mia', 'Knight', NULL),
(269, 'S.', 'J. Tilly', NULL),
(270, 'Kristy', 'Cunning (Goodreads Author)', NULL),
(272, 'Victoria', 'Aveline', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bookauthors`
--

CREATE TABLE `bookauthors` (
  `IDBooks` int(11) NOT NULL,
  `IDAuthors` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `bookauthors`
--

INSERT INTO `bookauthors` (`IDBooks`, `IDAuthors`) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 1),
(5, 2),
(7, 3),
(10, 6),
(11, 7),
(12, 8),
(16, 101),
(17, 272),
(18, 73),
(20, 9),
(21, 9),
(28, 11),
(29, 11),
(31, 11),
(37, 13),
(38, 14),
(40, 15),
(41, 1),
(42, 47),
(45, 8),
(46, 217),
(47, 69),
(49, 35),
(50, 36),
(56, 48),
(57, 37),
(60, 51),
(61, 51),
(62, 51),
(63, 51),
(64, 52),
(65, 191),
(66, 192),
(68, 193),
(72, 65),
(75, 39),
(76, 40),
(77, 40),
(82, 39),
(83, 39),
(84, 104),
(85, 43),
(86, 44),
(92, 112),
(96, 8),
(97, 60),
(98, 60),
(99, 8),
(103, 123),
(103, 201),
(104, 235),
(105, 42),
(107, 272),
(108, 272),
(109, 61),
(110, 8),
(111, 63),
(112, 63),
(113, 63),
(114, 35),
(117, 44),
(118, 243),
(119, 243),
(120, 243),
(121, 2),
(123, 121),
(126, 68),
(127, 68),
(135, 8),
(136, 189),
(137, 189),
(138, 189),
(139, 189),
(140, 189),
(141, 189),
(142, 259),
(144, 36),
(145, 2),
(146, 2),
(149, 86),
(150, 87),
(151, 89),
(157, 75),
(157, 179),
(161, 90),
(162, 8),
(171, 101),
(172, 101),
(173, 101),
(174, 101),
(175, 174),
(184, 76),
(191, 1),
(197, 57),
(198, 58),
(200, 59),
(201, 272),
(202, 272),
(203, 60),
(204, 251),
(205, 60),
(206, 60),
(207, 61),
(209, 61),
(210, 60),
(212, 123),
(213, 123),
(214, 44),
(215, 44),
(216, 44),
(217, 44),
(218, 1),
(220, 51),
(221, 51),
(222, 231),
(223, 226),
(224, 226),
(225, 71),
(226, 55),
(229, 14),
(230, 8),
(231, 97),
(232, 98),
(235, 14),
(237, 101),
(240, 74),
(241, 192),
(251, 167),
(252, 118),
(253, 96),
(255, 243),
(259, 8),
(260, 61),
(262, 272),
(263, 243),
(265, 51),
(266, 272),
(267, 59),
(268, 272),
(269, 96),
(270, 96),
(271, 96),
(272, 121),
(273, 42),
(274, 81),
(275, 81),
(276, 74),
(277, 76),
(279, 101),
(283, 73),
(284, 172),
(287, 217),
(290, 138),
(291, 244),
(292, 244),
(294, 249),
(295, 249),
(296, 239),
(297, 239),
(298, 239),
(299, 240),
(300, 231),
(301, 181),
(302, 61),
(303, 211),
(304, 74),
(305, 241),
(306, 241),
(308, 272),
(309, 8),
(310, 8),
(311, 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bookcategories`
--

CREATE TABLE `bookcategories` (
  `IDBooks` int(11) NOT NULL,
  `IDCategories` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `bookcategories`
--

INSERT INTO `bookcategories` (`IDBooks`, `IDCategories`) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 1),
(5, 2),
(6, 1),
(6, 20),
(7, 2),
(7, 20),
(10, 5),
(11, 13),
(11, 18),
(12, 1),
(16, 4),
(16, 5),
(17, 6),
(18, 1),
(20, 1),
(20, 11),
(21, 1),
(21, 2),
(21, 11),
(28, 2),
(28, 10),
(29, 1),
(29, 10),
(31, 1),
(31, 10),
(32, 1),
(37, 1),
(38, 3),
(40, 13),
(41, 1),
(42, 1),
(43, 1),
(44, 4),
(44, 5),
(45, 1),
(46, 6),
(46, 15),
(47, 4),
(49, 4),
(50, 1),
(52, 4),
(52, 5),
(55, 4),
(56, 1),
(57, 1),
(57, 23),
(59, 1),
(60, 3),
(60, 7),
(61, 3),
(61, 7),
(62, 3),
(62, 7),
(63, 3),
(63, 7),
(64, 3),
(64, 7),
(65, 4),
(65, 5),
(66, 4),
(66, 5),
(68, 1),
(70, 4),
(70, 20),
(71, 4),
(71, 20),
(72, 1),
(72, 20),
(75, 4),
(75, 5),
(76, 4),
(77, 4),
(78, 6),
(80, 4),
(80, 5),
(81, 4),
(81, 5),
(82, 4),
(82, 5),
(83, 4),
(83, 5),
(83, 20),
(84, 2),
(84, 25),
(85, 1),
(85, 22),
(86, 5),
(86, 15),
(88, 3),
(88, 23),
(89, 1),
(90, 1),
(92, 1),
(95, 1),
(95, 23),
(96, 1),
(97, 13),
(98, 13),
(99, 1),
(100, 1),
(101, 1),
(103, 3),
(104, 3),
(104, 16),
(105, 6),
(107, 6),
(108, 6),
(109, 6),
(110, 1),
(111, 3),
(111, 10),
(112, 3),
(112, 10),
(113, 3),
(113, 10),
(114, 1),
(117, 5),
(118, 3),
(118, 10),
(119, 3),
(119, 10),
(120, 3),
(120, 10),
(121, 2),
(123, 3),
(126, 4),
(127, 4),
(135, 1),
(135, 11),
(136, 4),
(137, 4),
(138, 4),
(139, 4),
(140, 4),
(141, 4),
(142, 1),
(144, 3),
(144, 20),
(145, 2),
(146, 1),
(149, 3),
(149, 16),
(150, 1),
(150, 20),
(151, 3),
(155, 5),
(155, 11),
(155, 21),
(156, 5),
(156, 11),
(156, 21),
(157, 1),
(157, 16),
(158, 5),
(158, 13),
(159, 1),
(159, 4),
(161, 16),
(162, 1),
(164, 2),
(164, 10),
(165, 3),
(166, 3),
(171, 4),
(171, 20),
(172, 4),
(173, 4),
(174, 4),
(175, 1),
(177, 1),
(180, 1),
(184, 4),
(184, 5),
(191, 1),
(193, 6),
(193, 11),
(193, 21),
(194, 5),
(197, 3),
(197, 16),
(198, 4),
(198, 11),
(198, 16),
(200, 1),
(201, 6),
(202, 6),
(203, 13),
(204, 1),
(205, 13),
(206, 13),
(207, 6),
(209, 6),
(210, 13),
(212, 3),
(212, 10),
(213, 3),
(213, 10),
(214, 4),
(214, 15),
(215, 4),
(215, 15),
(216, 4),
(216, 15),
(217, 4),
(217, 15),
(218, 1),
(220, 3),
(220, 7),
(221, 3),
(221, 7),
(222, 5),
(223, 5),
(223, 11),
(224, 5),
(224, 11),
(225, 3),
(225, 16),
(226, 3),
(226, 7),
(229, 3),
(230, 1),
(231, 13),
(231, 18),
(232, 1),
(233, 4),
(233, 11),
(235, 3),
(237, 4),
(237, 5),
(239, 1),
(239, 11),
(240, 2),
(241, 4),
(241, 5),
(245, 4),
(245, 5),
(250, 4),
(250, 5),
(251, 1),
(251, 22),
(252, 1),
(253, 5),
(255, 4),
(255, 14),
(258, 5),
(258, 14),
(259, 1),
(260, 4),
(262, 6),
(263, 4),
(263, 14),
(265, 3),
(265, 7),
(266, 6),
(267, 1),
(268, 6),
(269, 5),
(270, 5),
(271, 5),
(272, 4),
(273, 6),
(274, 4),
(275, 4),
(276, 1),
(276, 23),
(277, 5),
(278, 5),
(279, 4),
(279, 5),
(280, 5),
(281, 5),
(282, 5),
(282, 11),
(283, 1),
(284, 3),
(284, 5),
(284, 21),
(287, 6),
(287, 15),
(290, 1),
(291, 1),
(291, 10),
(292, 1),
(292, 10),
(294, 11),
(294, 15),
(295, 11),
(295, 15),
(296, 11),
(296, 15),
(297, 11),
(297, 15),
(298, 11),
(298, 15),
(299, 5),
(299, 11),
(300, 5),
(301, 6),
(302, 4),
(303, 6),
(304, 1),
(304, 23),
(305, 14),
(306, 14),
(307, 3),
(308, 6),
(309, 1),
(310, 1),
(311, 1),
(312, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `books`
--

CREATE TABLE `books` (
  `IDBooks` int(11) NOT NULL,
  `IDPublishers` int(11) DEFAULT NULL,
  `Title` varchar(255) NOT NULL,
  `ISBN` varchar(20) DEFAULT NULL,
  `Synopsis` text DEFAULT NULL,
  `PublicationDate` date DEFAULT NULL,
  `PageCount` int(11) DEFAULT NULL,
  `Price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `Stock` int(11) NOT NULL DEFAULT 0,
  `CoverURL` varchar(1000) DEFAULT NULL,
  `Format` varchar(50) DEFAULT NULL COMMENT 'E.g., Hardcover, Paperback, Ebook',
  `Language` varchar(50) DEFAULT 'Spanish'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `books`
--

INSERT INTO `books` (`IDBooks`, `IDPublishers`, `Title`, `ISBN`, `Synopsis`, `PublicationDate`, `PageCount`, `Price`, `Stock`, `CoverURL`, `Format`, `Language`) VALUES
(1, 1, 'Beauty and the Mustache', NULL, 'Winston Brothers prequel featuring a small-town romance with humor and heart', '2019-01-01', 372, 299.00, 15, 'https://i.pinimg.com/736x/da/7c/7e/da7c7e4d08f3f6f49c5a00f8f7cf9189.jpg', 'Kindle Edition', 'English'),
(2, 2, 'Love Hacked', NULL, 'A tech genius meets his match in this witty contemporary romance', '2014-01-01', 390, 299.00, 12, 'https://i.pinimg.com/736x/3b/1a/24/3b1a24d51fdb1db7a08d354de0422ade.jpg', 'Ebook', 'English'),
(3, 3, 'Rewind It Back', NULL, 'Windy City book 5 - A professional hockey romance with second chances', '2025-01-01', 404, 399.00, 20, 'https://i.pinimg.com/736x/71/48/6e/71486e3936f79e438778043d54fe47fa.jpg', 'Kindle Edition', 'English'),
(4, 1, 'Friends Without Benefits', NULL, 'A friends-to-lovers romance with nerdy charm', '2019-01-01', 406, 299.00, 10, 'https://i.pinimg.com/736x/8f/cf/ce/8fcfcedfcbbc80e9b552793751ace850.jpg', 'Kindle Edition', 'English'),
(5, 3, 'Play Along', NULL, 'Windy City book 4 - Sports romance with fake dating trope', '2024-01-01', 384, 349.00, 18, 'https://i.pinimg.com/736x/df/62/38/df62385d17b22f15da470a384dcb8c94.jpg', 'Ebook', 'English'),
(6, 4, 'Una noche y nada más', '8416970114', 'A steamy one-night stand that turns into something more', '2017-01-01', 350, 249.00, 8, 'https://i.pinimg.com/736x/a3/f7/48/a3f748858281c23128add21142cfd300.jpg', 'Kindle Edition', 'Spanish'),
(7, 5, 'Pucking Around', NULL, 'Jacksonville Rays book 1 - A spicy hockey romance', '2023-01-01', 594, 399.00, 15, 'https://i.pinimg.com/736x/26/33/df/2633df1000426dd6382cda663bf936b7.jpg', 'Kindle Edition', 'English'),
(10, 7, 'Assistant to the Villain', '1649375808', 'A fantasy romance with humor about an assistant to a notorious villain', '2023-01-01', 342, 329.00, 15, 'https://i.pinimg.com/1200x/14/2b/2f/142b2fd9733e5958dc5cbb4fc0959d91.jpg', 'Paperback', 'English'),
(11, 8, 'Lessons in Chemistry', NULL, 'Historical fiction about a female chemist in the 1960s', '2022-01-01', 390, 449.00, 22, 'https://i.pinimg.com/736x/2e/ae/5d/2eae5d89bf0599926a2bdd8bad4c3f5b.jpg', 'Hardcover', 'English'),
(12, 9, 'Problematic Summer Romance', NULL, 'Not in Love series book 2 - Academic romance with forced proximity', '2025-01-01', 416, 399.00, 20, 'https://i.pinimg.com/736x/59/f6/1a/59f61a78e1c79be753147288177948f3.jpg', 'Hardcover', 'English'),
(16, 11, 'The Gargoyle\'s Captive', NULL, 'Monster romance with captivity trope', '2023-01-01', 192, 249.00, 15, 'https://i.pinimg.com/736x/71/08/f7/7108f7943be2b2f8d08f642faf6e6408.jpg', 'Kindle Edition', 'English'),
(17, 14, 'Bewitching Rhaego', '9781958397657', 'Clecanian book 8 - Alien romance with adventure', '2025-01-01', 585, 399.00, 18, 'https://i.pinimg.com/1200x/98/e8/e6/98e8e63ebd4b8fa17043b360ad5b69eb.jpg', 'Kindle Edition', 'English'),
(18, 12, 'Till Summer Do Us Part', '1464243662', 'Summer romance with small-town setting', '2025-01-01', 432, 349.00, 12, 'https://i.pinimg.com/736x/5e/ef/6b/5eef6bc0cef266188e1643afb8052eaa.jpg', 'Paperback', 'English'),
(20, 13, 'Save You', '3736306245', 'Maxton Hall book 2 - German young adult romance', '2018-01-01', 384, 299.00, 8, 'https://i.pinimg.com/736x/24/bd/d2/24bdd2711ffa9f75c6067127bb06c92d.jpg', 'Paperback', 'German'),
(21, 13, 'Save Me', '3736305567', 'Maxton Hall book 1 - Enemies to lovers school romance', '2018-01-01', 416, 299.00, 10, 'https://i.pinimg.com/736x/20/aa/16/20aa1622e0eed42efd21c97f9778b872.jpg', 'Paperback', 'German'),
(28, 12, 'The Score', NULL, 'Off-Campus book 3 - College hockey romance', '2016-01-01', 384, 329.00, 15, 'https://i.pinimg.com/1200x/e1/d9/16/e1d9164f745f2feffbaac456ad6485c6.jpg', 'Paperback', 'English'),
(29, 12, 'The Mistake', NULL, 'Off-Campus book 2 - Second chance college romance', '2015-01-01', 283, 299.00, 12, 'https://i.pinimg.com/1200x/cf/0e/01/cf0e01c099101a6948b03b8db1cc0457.jpg', 'Paperback', 'English'),
(31, 12, 'The Deal', NULL, 'Off-Campus book 1 - Fake dating college romance', '2015-01-01', 360, 329.00, 18, 'https://i.pinimg.com/736x/6e/e6/76/6ee676ee0051185076f6ca5ed7cfacd1.jpg', 'Paperback', 'English'),
(32, 52, 'Unbreak My Heart', '1455537969', 'Fostering Love book 1 - Single parent romance', '2016-01-01', 368, 299.00, 10, 'https://i.pinimg.com/1200x/bb/32/7b/bb327bf1f8593528747b1eb3bf333025.jpg', 'Paperback', 'English'),
(37, 16, 'Bet Me', '0312987854', 'Contemporary romance with humor and food', '2004-01-01', 432, 279.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1388180606i/854757.jpg', 'Mass Market Paperback', 'English'),
(38, 17, 'Corrupt', '1518783872', 'Devil\'s Night book 1 - Dark bully romance', '2021-01-01', 516, 349.00, 15, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1634584267i/58124274.jpg', 'Paperback', 'English'),
(40, 18, 'The Bride', '0743452925', 'Lairds\' Fiancées book 1 - Medieval Scottish romance', '2002-01-01', 352, 299.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1352058492i/107779.jpg', 'Hardcover', 'English'),
(41, 1, 'Neanderthal Seeks Human', NULL, 'Knitting in the City book 1 - Quirky nerdy romance', '2019-01-01', 372, 299.00, 15, 'https://i.pinimg.com/736x/92/26/05/922605d4ae0c6c639c7cb83a630fa3c5.jpg', 'Kindle Edition', 'English'),
(42, 16, 'Too Good to Be True', '0373773552', 'Small town romance with humor', '2009-01-01', 384, 279.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1320484935i/5024334.jpg', 'Mass Market Paperback', 'English'),
(43, 14, 'The Love Theorem', '1837519072', 'First Comes Love book 4 - STEM romance', '2023-01-01', 266, 279.00, 8, 'https://i.pinimg.com/736x/0d/8b/67/0d8b67c24900960cc42542f467313b39.jpg', 'Kindle Edition', 'English'),
(44, 14, 'A Soul to Heal', '0645510440', 'Duskwalker Brides book 2 - Monster romance', '2022-01-01', 556, 349.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1641605896i/61927263.jpg', 'Kindle Edition', 'English'),
(45, 9, 'Deep End', NULL, 'STEMinist novella - Marine biology romance', '2025-01-01', 464, 399.00, 18, 'https://i.pinimg.com/1200x/dd/77/b7/dd77b708e0823a470321ca6ea2b83459.jpg', 'Kindle Edition', 'English'),
(46, 14, 'Theirs to Defy', NULL, 'Marriage Raffle book 4 - Dystopian reverse harem', '2018-01-01', 456, 329.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1540306813i/43894475.jpg', 'Ebook', 'English'),
(47, 14, 'Gypsy Blood', NULL, 'All The Pretty Monsters book 1 - Paranormal reverse harem', '2018-01-01', 278, 279.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1536530776i/43239166.jpg', 'Kindle Edition', 'English'),
(49, 14, 'Burn', NULL, 'Dark in You book 1 - Demon romance', '2015-01-01', 344, 299.00, 15, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1442855038i/25828477.jpg', 'Kindle Edition', 'English'),
(50, 14, 'Everything for Her', '1488022666', 'For Her book 1 - Instalove romance', '2016-01-01', 361, 289.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1466986074i/31424202.jpg', 'Kindle Edition', 'English'),
(52, 14, 'Ruby', '1951714997', 'Jewels Cafe series - Monster romance', '2019-01-01', 244, 259.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1572906318i/48842248.jpg', 'Kindle Edition', 'English'),
(55, 14, 'Ensnared by the Werewolf', '9798985181357', 'Monstrous Matches novella - Werewolf romance', '2022-01-01', 76, 149.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1643562056i/62970241.jpg', 'Kindle Edition', 'English'),
(56, 14, 'Single', '1785641700', 'Single Dads book 1 - M/M romance', '2019-01-01', 238, 269.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1462983906i/45445774.jpg', 'Ebook', 'English'),
(57, 14, 'No Ordinary Billionaire', '1477897984', 'The Sinclairs book 1 - Billionaire romance', '2015-01-01', 242, 279.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1408464906i/23748131.jpg', 'Kindle Edition', 'English'),
(59, 33, 'Kiss an Angel', '0380782332', 'Contemporary romance classic', '1996-01-01', 384, 289.00, 10, 'http://localhost/PuntoLector/portadas/59.jpg', 'Paperback', 'English'),
(60, 14, 'Bound by Honor', NULL, 'Born in Blood Mafia Chronicles book 1', '2014-01-01', 273, 279.00, 12, 'http://localhost/PuntoLector/portadas/60.jpg', 'Kindle Edition', 'English'),
(61, 14, 'Bound by Hatred', NULL, 'Born in Blood Mafia Chronicles book 3', '2015-01-01', 281, 279.00, 10, 'http://localhost/PuntoLector/portadas/61.jpg', 'Kindle Edition', 'English'),
(62, 14, 'Bound by Duty', '9798617522671', 'Born in Blood Mafia Chronicles book 2', '2015-01-01', 267, 279.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1564956903i/51661616.jpg', 'Kindle Edition', 'English'),
(63, 14, 'Luca Vitiello', NULL, 'Born in Blood Mafia Chronicles prequel', '2019-01-01', 351, 299.00, 8, 'http://localhost/PuntoLector/portadas/63.jpg', 'Ebook', 'English'),
(64, 14, 'Ruthless People', '1612133193', 'Ruthless People book 1 - Mafia romance', '2014-01-01', 511, 329.00, 12, 'http://localhost/PuntoLector/portadas/64.jpg', 'Paperback', 'English'),
(65, 14, 'Candy for My Orc Boss', '9781088245118', 'Monsterville USA book 1 - Orc romance', '2023-01-01', 194, 239.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1679935043i/75609755.jpg', 'Kindle Edition', 'English'),
(66, 14, 'Cookies for My Orc Neighbor', '9798871926207', 'Sweet Monster Treats book 1 - Holiday orc romance', '2023-01-01', 84, 149.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1679936159i/75648835.jpg', 'Kindle Edition', 'English'),
(68, 14, 'The Target', '9798986948232', 'Redemption Ranch book 4 - Small town romance', '2022-01-01', 388, 319.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1647211869i/63330009.jpg', 'Paperback', 'English'),
(70, 14, 'How to Discipline Your Vampire', '1476743525', 'DommeNation book 1 - BDSM vampire romance', '2013-01-01', 280, 279.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1476743525i/17571282.jpg', 'Kindle Edition', 'English'),
(71, 9, 'The Vampire Queen\'s Servant', '0425215903', 'Vampire Queen book 1 - BDSM paranormal', '2007-01-01', 373, 299.00, 10, 'http://localhost/PuntoLector/portadas/71.jpg', 'Paperback', 'English'),
(72, 14, 'The Siren', '0373605692', 'The Original Sinners book 1 - BDSM romance', '2012-01-01', 432, 329.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1344264857i/10970532.jpg', 'Paperback', 'English'),
(75, 53, 'A Blue Ribbon Romance', '9798392110419', 'Cambric Creek novella - Minotaur romance', '2023-01-01', 266, 269.00, 10, 'http://localhost/PuntoLector/portadas/75.jpg', 'Kindle Edition', 'English'),
(76, 29, 'Lover Eternal', NULL, 'Black Dagger Brotherhood book 2 - Vampire romance', '2006-01-01', 441, 299.00, 15, 'http://localhost/PuntoLector/portadas/76.jpg', 'Mass Market Paperback', 'English'),
(77, 29, 'Dark Lover', '0451216954', 'Black Dagger Brotherhood book 1 - Vampire romance', '2005-01-01', 393, 299.00, 15, 'http://localhost/PuntoLector/portadas/77.jpg', 'Mass Market Paperback', 'English'),
(78, 14, 'Grim', '1301227226', 'Tornians book 1 - Alien warrior romance', '2013-01-01', 438, 329.00, 12, 'http://localhost/PuntoLector/portadas/78.jpg', 'Kindle Edition', 'English'),
(80, 14, 'Captured by the Orc General', '9798987019221', 'Monstrous Mates book 2 - Orc romance', '2023-01-01', 254, 269.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1669216815i/64656298.jpg', 'Kindle Edition', 'English'),
(81, 14, 'Deceived by the Gargoyles', '9798985181319', 'Monstrous Matches book 2 - Gargoyle reverse harem', '2022-01-01', 414, 329.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1633734847i/59116203.jpg', 'Kindle Edition', 'English'),
(82, 53, 'Sweet Berries', NULL, 'Cambric Creek book 2 - Orc romance', '2022-01-01', 229, 249.00, 10, 'http://localhost/PuntoLector/portadas/82.jpg', 'Kindle Edition', 'English'),
(83, 53, 'Morning Glory Milking Farm', '9798716300433', 'Cambric Creek book 1 - Minotaur romance', '2021-01-01', 250, 259.00, 12, 'http://localhost/PuntoLector/portadas/83.jpg', 'Paperback', 'English'),
(84, 14, 'Kulti', NULL, 'Slow burn sports romance with soccer star', '2015-01-01', 570, 379.00, 15, 'http://localhost/PuntoLector/portadas/84.jpg', 'Nook', 'English'),
(85, 14, 'Lick', NULL, 'Stage Dive book 1 - Rock star romance', '2013-01-01', 286, 279.00, 12, 'http://localhost/PuntoLector/portadas/85.jpg', 'Ebook', 'English'),
(86, 14, 'The Queen of All that Dies', '1942662041', 'The Fallen World book 1 - Dystopian romance', '2021-01-01', 325, 289.00, 10, 'http://localhost/PuntoLector/portadas/86.jpg', 'Paperback', 'English'),
(88, 14, 'Breaking Him', '1628780401', 'Love is War book 1 - Dark billionaire romance', '2015-01-01', 338, 299.00, 10, 'http://localhost/PuntoLector/portadas/88.jpg', 'Paperback', 'English'),
(89, 14, 'The Unwanted Wife', '1477868062', 'Unwanted book 1 - Marriage of convenience', '2014-01-01', 247, 269.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1373418061i/17346553.jpg', 'Kindle Edition', 'English'),
(90, 14, 'Not in a Billion Years', '1837519447', 'True Love book 1 - Enemies to lovers', '2023-01-01', 370, 309.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1690297893i/174186566.jpg', 'Kindle Edition', 'English'),
(92, 18, 'It Ends with Us', '1668021048', 'Standalone contemporary romance with depth', '2023-01-01', 386, 349.00, 20, 'http://localhost/PuntoLector/portadas/92.jpg', 'Kindle Edition', 'English'),
(95, 14, 'A Deal with the Bossy Devil', '9798399478241', 'Bad Billionaire Bosses book 1 - Workplace romance', '2025-01-01', 434, 349.00, 12, 'https://i.pinimg.com/1200x/9c/7c/38/9c7c3809bd2ba584422e9fa622432ddc.jpg', 'Kindle Edition', 'English'),
(96, 14, 'Cruel Winter with You', '1662528396', 'Under the Mistletoe Collection - Holiday romance', '2024-01-01', 72, 149.00, 15, 'https://i.pinimg.com/736x/cf/f8/57/cff8575193910fa653eadfef8c266413.jpg', 'Kindle Edition', 'English'),
(97, 33, 'Scandal in Spring', '0060562536', 'Wallflowers book 4 - Historical romance', '2006-01-01', 374, 299.00, 10, 'http://localhost/PuntoLector/portadas/97.jpg', 'Mass Market Paperback', 'English'),
(98, 33, 'Devil in Winter', NULL, 'Wallflowers book 3 - Historical romance classic', '2006-01-01', 368, 299.00, 12, 'http://localhost/PuntoLector/portadas/98.jpg', 'Mass Market Paperback', 'English'),
(99, 9, 'Not in Love', '1408728915', 'Not in Love book 1 - STEM romance', '2024-01-01', 384, 369.00, 18, 'https://i.pinimg.com/736x/63/f6/96/63f696160f7892881ce8de9a5627638f.jpg', 'Kindle Edition', 'English'),
(100, 9, 'The Bride Test', '0451490827', 'The Kiss Quotient book 2 - Arranged marriage romance', '2019-01-01', 320, 329.00, 15, 'http://localhost/PuntoLector/portadas/100.jpg', 'Paperback', 'English'),
(101, 9, 'The Kiss Quotient', '0451490819', 'The Kiss Quotient book 1 - Autistic heroine romance', '2018-01-01', 323, 329.00, 18, 'http://localhost/PuntoLector/portadas/101.jpg', 'Kindle Edition', 'English'),
(103, 14, 'My Dark Romeo', '1950209075', 'Dark Prince Road book 1 - Dark romance', '2023-01-01', 366, 319.00, 10, 'http://localhost/PuntoLector/portadas/103.jpg', 'Paperback', 'English'),
(104, 26, 'Butcher & Blackbird', NULL, 'The Ruinous Love Trilogy book 1 - Dark romance', '2023-01-01', 355, 329.00, 15, 'http://localhost/PuntoLector/portadas/104.jpg', 'Kindle Edition', 'English'),
(105, 14, 'Artek', '9798846156531', 'Seven Brides for Seven Alien Brothers book 1', '2022-01-01', 152, 219.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1642449699i/61395038.jpg', 'Kindle Edition', 'English'),
(107, 14, 'Ruling Sikthand', '9781958397107', 'Clecanian book 7 - Alien romance', '2023-01-01', 482, 349.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1684948086i/171813227.jpg', 'Kindle Edition', 'English'),
(108, 14, 'Choosing Theo', NULL, 'Clecanian book 1 - Alien romance series starter', '2020-01-01', 369, 309.00, 15, 'http://localhost/PuntoLector/portadas/108.jpg', 'Kindle Edition', 'English'),
(109, 57, 'Ice Planet Barbarians', NULL, 'Ice Planet Barbarians book 1 - Alien romance', '2015-01-01', 188, 229.00, 20, 'http://localhost/PuntoLector/portadas/109.jpg', 'Kindle Edition', 'English'),
(110, 58, 'Novia', '9786075745374', 'Contemporary romance in Spanish', '2024-01-01', 450, 379.00, 15, 'https://i.pinimg.com/736x/bc/63/e9/bc63e9adfa9cede7f3cc64b6787819e7.jpg', 'Kindle Edition', 'Spanish'),
(111, 14, 'The Sacrifice', NULL, 'L.O.R.D.S. book 3 - Dark college romance', '2023-01-01', 626, 399.00, 12, 'http://localhost/PuntoLector/portadas/111.jpg', 'Kindle Edition', 'English'),
(112, 14, 'The Sinner', '9798985501323', 'L.O.R.D.S. book 2 - Dark college romance', '2022-01-01', 640, 399.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1639939959i/62345210.jpg', 'Unknown Binding', 'English'),
(113, 14, 'The Ritual', '9798985501309', 'L.O.R.D.S. book 1 - Dark college romance', '2021-01-01', 606, 389.00, 15, 'http://localhost/PuntoLector/portadas/113.jpg', 'Kindle Edition', 'English'),
(114, 14, 'The Favor', '9798689455082', 'Standalone contemporary romance', '2020-01-01', 388, 319.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1591818699i/53608355.jpg', 'Ebook', 'English'),
(117, 47, 'The Emperor of Evening Stars', NULL, 'The Bargainer novella - Fantasy romance', '2017-01-01', 219, 249.00, 10, 'http://localhost/PuntoLector/portadas/117.jpg', 'Kindle Edition', 'English'),
(118, 14, 'Play the Game', NULL, 'Hannaford Prep book 3 - Bully romance', '2019-01-01', 408, 329.00, 10, 'http://localhost/PuntoLector/portadas/118.jpg', 'Kindle Edition', 'English'),
(119, 14, 'Make Your Move', '9781923072077', 'Hannaford Prep book 2 - Bully romance', '2019-01-01', 320, 299.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1573745741i/49097688.jpg', 'Kindle Edition', 'English'),
(120, 14, 'Just Drop Out', NULL, 'Hannaford Prep book 1 - Bully romance', '2019-01-01', 304, 289.00, 12, 'http://localhost/PuntoLector/portadas/120.jpg', 'Kindle Edition', 'English'),
(121, 59, 'Caught Up', '139972858X', 'Windy City book 3 - Sports romance', '2023-01-01', 408, 349.00, 15, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1702571151i/199335111.jpg', 'Kindle Edition', 'English'),
(123, 60, 'Wrath', NULL, 'Malice Mafia book 2 - Dark romance', '2021-01-01', 253, 269.00, 8, 'http://localhost/PuntoLector/portadas/123.jpg', 'Ebook', 'English'),
(126, 62, 'Reclaimed', '9798595552059', 'Shadow Beast Shifters book 2 - Shifter romance', '2021-01-01', 386, 319.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1604431113i/56220780.jpg', 'Kindle Edition', 'English'),
(127, 14, 'Rejected', NULL, 'Shadow Beast Shifters book 1 - Shifter romance', '2020-01-01', 399, 319.00, 15, 'http://localhost/PuntoLector/portadas/127.jpg', 'Kindle Edition', 'English'),
(135, 35, 'Check & Mate', '0593619919', 'Young adult contemporary with chess theme', '2023-01-01', 353, 329.00, 15, 'http://localhost/PuntoLector/portadas/135.jpg', 'Paperback', 'English'),
(136, 14, 'Play the Demon', NULL, 'Deals with Demons book 6 - Demon reverse harem', '2022-01-01', 334, 299.00, 10, 'http://localhost/PuntoLector/portadas/136.jpg', 'Kindle Edition', 'English'),
(137, 14, 'Demon\'s Advocate', NULL, 'Deals with Demons book 5 - Demon reverse harem', '2022-01-01', 378, 309.00, 10, 'http://localhost/PuntoLector/portadas/137.jpg', 'Kindle Edition', 'English'),
(138, 14, 'Luck of the Demon', NULL, 'Deals with Demons book 4 - Demon reverse harem', '2022-01-01', NULL, 299.00, 10, 'http://localhost/PuntoLector/portadas/138.jpg', 'Unknown Binding', 'English'),
(139, 14, 'Inner Demons', NULL, 'Deals with Demons book 3 - Demon reverse harem', '2021-01-01', 394, 319.00, 10, 'http://localhost/PuntoLector/portadas/139.jpg', 'Kindle Edition', 'English'),
(140, 14, 'Dance with the Demon', NULL, 'Deals with Demons book 2 - Demon reverse harem', '2021-01-01', 370, 309.00, 10, 'http://localhost/PuntoLector/portadas/140.jpg', 'Kindle Edition', 'English'),
(141, 14, 'Speak of the Demon', NULL, 'Deals with Demons book 1 - Demon reverse harem', '2021-01-01', 345, 299.00, 12, 'http://localhost/PuntoLector/portadas/141.jpg', 'Kindle Edition', 'English'),
(142, 93, 'The Bromance Book Club', '1984806106', 'Bromance Book Club book 1 - Romantic comedy', '2019-01-01', 352, 319.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1546900084i/44019067.jpg', 'Kindle Edition', 'English'),
(144, 14, 'Taking What\'s Mine', '9781546903328', 'Forced Submission book 1 - Dark romance', '2015-01-01', 44, 99.00, 6, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1429830813i/25764491.jpg', 'Kindle Edition', 'English'),
(145, 3, 'The Right Move', '9798836965492', 'Windy City book 2 - Hockey romance', '2023-01-01', 499, 379.00, 15, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1669476889i/84943172.jpg', 'Kindle Edition', 'English'),
(146, 14, 'Mile High', '9798446572199', 'Windy City book 1 - Flight attendant romance', '2022-01-01', 603, 389.00, 18, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1641687078i/60909831.jpg', 'Paperback', 'English'),
(149, 14, 'Hunting Adeline', NULL, 'Cat and Mouse book 2 - Dark stalker romance', '2022-01-01', 684, 419.00, 15, 'http://localhost/PuntoLector/portadas/149.jpg', 'Kindle Edition', 'English'),
(150, 9, 'The Roommate', '059310160X', 'Shameless book 1 - Adult film industry romance', '2020-01-01', 325, 299.00, 10, 'http://localhost/PuntoLector/portadas/150.jpg', 'Paperback', 'English'),
(151, 14, 'Born, Darkly', '9781975957988', 'Darkly, Madly book 1 - Dark romance', '2017-01-01', 304, 289.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1503344933i/35560673.jpg', 'Kindle Edition', 'English'),
(155, 30, 'The Sea of Monsters', '0120000318', 'Percy Jackson book 2 - Young adult fantasy', '2006-01-01', 279, 289.00, 15, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1400602609i/40727118.jpg', 'Hardcover', 'English'),
(156, 30, 'The Lightning Thief', '0786838655', 'Percy Jackson book 1 - Young adult fantasy', '2006-01-01', 377, 299.00, 20, 'http://localhost/PuntoLector/portadas/156.jpg', 'Paperback', 'English'),
(157, 14, 'My Killer Vacation', '9798201353605', 'Romantic comedy with suspense', '2022-01-01', 295, 289.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1641604932i/60191114.jpg', 'Ebook', 'English'),
(158, 14, 'Half a Soul', '9780316462808', 'Regency Faerie Tales book 1 - Historical fantasy', '2022-01-01', 305, 299.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1641958479i/60717747.jpg', 'Kindle Edition', 'English'),
(159, 9, 'My Roommate Is a Vampire', '0593548914', 'My Vampires book 1 - Paranormal rom-com', '2023-01-01', 341, 309.00, 12, 'http://localhost/PuntoLector/portadas/159.jpg', 'Paperback', 'English'),
(161, 37, 'El jardín de las mariposas', '6070746910', 'Thriller psicológico en español', '2018-01-01', 326, 299.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1485217977i/38595865.jpg', 'Kindle Edition', 'Spanish'),
(162, 9, 'Love, Theoretically', '1408725797', 'Physics professor romance with dual identity', '2023-01-01', 389, 369.00, 18, 'http://localhost/PuntoLector/portadas/162.jpg', 'Paperback', 'English'),
(164, 18, 'Wildfire', '1668026279', 'Maple Hills book 2 - College sports romance', '2023-01-01', 387, 339.00, 15, 'http://localhost/PuntoLector/portadas/164.jpg', 'Paperback', 'English'),
(165, 14, 'Hacker', '1914242777', 'Sweet Little Sinners book 2 - Dark romance', '2022-01-01', 72, 129.00, 6, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1641605178i/60482770.jpg', 'Kindle Edition', 'English'),
(166, 14, 'Thief', '1914242769', 'Sweet Little Sinners book 1 - Dark romance', '2022-01-01', 64, 119.00, 6, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1641605359i/60560573.jpg', 'Kindle Edition', 'English'),
(171, 15, 'Court of the Vampire Queen', '1728264693', 'Paranormal vampire romance', '2022-01-01', 496, 349.00, 12, 'http://localhost/PuntoLector/portadas/171.jpg', 'Paperback', 'English'),
(172, 11, 'Queen', NULL, 'Bloodline Vampires book 3 - Vampire romance', '2021-01-01', 157, 219.00, 8, 'http://localhost/PuntoLector/portadas/172.jpg', 'Ebook', 'English'),
(173, 11, 'Heir', NULL, 'Bloodline Vampires book 2 - Vampire romance', '2021-01-01', 136, 199.00, 8, 'http://localhost/PuntoLector/portadas/173.jpg', 'Kindle Edition', 'English'),
(174, 11, 'Sacrifice', '1951329236', 'Bloodline Vampires book 1 - Vampire romance', '2020-01-01', 154, 209.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1599504003i/55295313.jpg', 'Ebook', 'English'),
(175, 14, 'The Wrong Bride', NULL, 'The Windsors book 1 - Marriage of convenience', '2022-01-01', 382, 319.00, 10, 'http://localhost/PuntoLector/portadas/175.jpg', 'Kindle Edition', 'English'),
(177, 14, 'Off to the Races', '9798743224272', 'Gold Rush Ranch book 1 - Small town romance', '2021-01-01', 334, 299.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1609087982i/57516722.jpg', 'Paperback', 'English'),
(180, 20, 'Las reglas del juego', '8466673679', 'Contemporary romance in Spanish', '2023-01-01', 352, 299.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1679941159i/75517615.jpg', 'Kindle Edition', 'Spanish'),
(184, 14, 'The Serpent and the Wings of Night', NULL, 'Crowns of Nyaxia book 1 - Vampire fantasy', '2022-01-01', 504, 349.00, 18, 'http://localhost/PuntoLector/portadas/184.jpg', 'Kindle Edition', 'English'),
(191, 1, 'Ninja At First Sight', '9781942874546', 'Knitting in the City novella', '2019-01-01', 195, 229.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1564964871i/50024219.jpg', 'Kindle Edition', 'English'),
(193, 22, 'Iron Widow', '0735269939', 'Science fiction with Chinese mythology', '2021-01-01', 394, 349.00, 15, 'http://localhost/PuntoLector/portadas/193.jpg', 'Hardcover', 'English'),
(194, 14, 'El Limite Del Caos, Libro I', '1535193573', 'Fantasy romance in Spanish', '2016-01-01', 617, 399.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1475162622i/31167974.jpg', 'Paperback', 'Spanish'),
(197, 14, 'Lilac', '9798581429471', 'Dark romantic suspense', '2020-01-01', 556, 369.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1596244862i/56180769.jpg', 'Kindle Edition', 'English'),
(198, 29, 'The Retribution of Mara Dyer', '1442484233', 'Mara Dyer book 3 - Paranormal thriller', '2014-01-01', 470, 339.00, 12, 'http://localhost/PuntoLector/portadas/198.jpg', 'Hardcover', 'English'),
(200, 25, 'The Soulmate Equation', '1982123966', 'Contemporary STEM romance', '2021-01-01', 360, 329.00, 12, 'http://localhost/PuntoLector/portadas/200.jpg', 'Hardcover', 'English'),
(201, 14, 'Releasing Maladek', '9781958397046', 'Clecanian novella - Alien romance', '2023-01-01', 152, 209.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1671508770i/98180866.jpg', 'Kindle Edition', 'English'),
(202, 14, 'Resisting Maxu', NULL, 'Clecanian book 6 - Alien romance', '2022-01-01', 332, 299.00, 10, 'http://localhost/PuntoLector/portadas/202.jpg', 'Kindle Edition', 'English'),
(203, 33, 'It Happened One Autumn', NULL, 'Wallflowers book 2 - Historical romance', '2005-01-01', 382, 299.00, 10, 'http://localhost/PuntoLector/portadas/203.jpg', 'Mass Market Paperback', 'English'),
(204, 14, 'Faking with Benefits', '9798783411731', 'Fake relationship romance', '2022-01-01', 552, 369.00, 12, 'http://localhost/PuntoLector/portadas/204.jpg', 'Paperback', 'English'),
(205, 33, 'Secrets of a Summer Night', '0061259349', 'Wallflowers book 1 - Historical romance', '2006-01-01', 384, 299.00, 10, 'http://localhost/PuntoLector/portadas/205.jpg', 'Mass Market Paperback', 'English'),
(206, 33, 'Dreaming of You', '038077352X', 'The Gamblers of Craven\'s book 2 - Historical', '2015-01-01', 373, 299.00, 10, 'http://localhost/PuntoLector/portadas/206.jpg', 'Mass Market Paperback', 'English'),
(207, 14, 'When She\'s Ready', '9798817969665', 'Risdaverse novella - Alien romance', '2019-01-01', 70, 139.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1565036785i/50796382.jpg', 'Ebook', 'English'),
(209, 14, 'The Alien\'s Mail-Order Bride', '9781720696229', 'Risdaverse novella - Alien romance', '2017-01-01', 84, 149.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1504642453i/36512375.jpg', 'Ebook', 'English'),
(210, 33, 'Then Came You', '038077013X', 'The Gamblers of Craven\'s book 1 - Historical', '2003-01-01', 371, 289.00, 10, 'http://localhost/PuntoLector/portadas/210.jpg', 'Mass Market Paperback', 'English'),
(212, 14, 'Ruckus', NULL, 'Sinners of Saint book 2 - Dark romance', '2017-01-01', 369, 309.00, 10, 'http://localhost/PuntoLector/portadas/212.jpg', 'Ebook', 'English'),
(213, 14, 'Vicious', NULL, 'Sinners of Saint book 1 - Bully romance', '2016-01-01', 339, 299.00, 12, 'http://localhost/PuntoLector/portadas/213.jpg', 'Kindle Edition', 'English'),
(214, 47, 'Death', NULL, 'The Four Horsemen book 4 - Apocalypse romance', '2021-01-01', 519, 359.00, 12, 'http://localhost/PuntoLector/portadas/214.jpg', 'Kindle Edition', 'English'),
(215, 47, 'Famine', '9781732057746', 'The Four Horsemen book 3 - Apocalypse romance', '2020-01-01', 472, 349.00, 12, 'http://localhost/PuntoLector/portadas/215.jpg', 'Kindle Edition', 'English'),
(216, 47, 'War', '9781732057722', 'The Four Horsemen book 2 - Apocalypse romance', '2019-01-01', 502, 349.00, 12, 'http://localhost/PuntoLector/portadas/216.jpg', 'Kindle Edition', 'English'),
(217, 47, 'Pestilence', NULL, 'The Four Horsemen book 1 - Apocalypse romance', '2018-01-01', 381, 329.00, 15, 'http://localhost/PuntoLector/portadas/217.jpg', 'Kindle Edition', 'English'),
(218, 2, 'Elements of Chemistry: Attraction', '9781942874089', 'Elements of Chemistry book 1 - STEM romance', '2020-01-01', 158, 219.00, 10, 'http://localhost/PuntoLector/portadas/218.jpg', 'Kindle Edition', 'English'),
(220, 14, 'Twisted Pride', NULL, 'The Camorra Chronicles book 3 - Mafia romance', '2023-01-01', 419, 349.00, 10, 'http://localhost/PuntoLector/portadas/220.jpg', 'Kindle Edition', 'English'),
(221, 14, 'Twisted Emotions', NULL, 'The Camorra Chronicles book 2 - Mafia romance', '2023-01-01', 343, 319.00, 10, 'http://localhost/PuntoLector/portadas/221.jpg', 'Kindle Edition', 'English'),
(222, 14, 'Gleam', '9781736001221', 'The Plated Prisoner book 3 - Fantasy romance', '2021-01-01', 674, 409.00, 15, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1609086969i/57214537.jpg', 'Kindle Edition', 'English'),
(223, 32, 'The Queen of Nothing', '0316310409', 'The Folk of the Air book 3 - Fae fantasy', '2019-01-01', 321, 329.00, 18, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1559135794i/26032912.jpg', 'Ebook', 'English'),
(224, 32, 'The Wicked King', '0316310336', 'The Folk of the Air book 2 - Fae fantasy', '2019-01-01', 336, 329.00, 18, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1526504935i/26032887.jpg', 'Ebook', 'English'),
(225, 14, 'The Risk', NULL, 'Mindf*ck book 1 - Dark romance thriller', '2016-01-01', 132, 189.00, 10, 'http://localhost/PuntoLector/portadas/225.jpg', 'Ebook', 'English'),
(226, 10, 'Merciless Saints', '9798744528355', 'The Saints book 1 - Dark mafia romance', '2021-01-01', 346, 309.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1610370954i/57842337.jpg', 'Kindle Edition', 'English'),
(229, 75, 'Kill Switch', '1952646022', 'Devil\'s Night book 3 - Dark romance', '2019-01-01', 668, 419.00, 15, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1628799208i/58080310.jpg', 'Kindle Edition', 'English'),
(230, 67, 'La química del amor', '8418945400', 'STEM romance in Spanish', '2022-01-01', 480, 379.00, 15, 'http://localhost/PuntoLector/portadas/230.jpg', 'Paperback', 'Spanish'),
(231, 48, 'Daisy Jones & The Six', '1524798622', 'Musical fiction about a 1970s rock band', '2019-01-01', 368, 359.00, 18, 'http://localhost/PuntoLector/portadas/231.jpg', 'Hardcover', 'English'),
(232, 68, 'Niñera para los Marines', '9798799401763', 'Reverse harem military romance in Spanish', '2022-01-01', 499, 379.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1641678699i/60723523.jpg', 'Kindle Edition', 'Spanish'),
(233, 45, 'El beso del infierno', '8416620970', 'Dark Elements book 1 in Spanish', '2016-01-01', 408, 329.00, 12, 'http://localhost/PuntoLector/portadas/233.jpg', 'Paperback', 'Spanish'),
(235, 75, 'Hideaway', NULL, 'Devil\'s Night book 2 - Dark romance', '2017-01-01', 466, 349.00, 12, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1485558620i/29082755.jpg', 'Nook', 'English'),
(237, 11, 'The Kraken\'s Sacrifice', '9781951329518', 'A Deal With a Demon book 2 - Kraken romance', '2022-01-01', 182, 229.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1641605249i/60313107.jpg', 'Kindle Edition', 'English'),
(239, 14, 'If I Fix You', '0373212402', 'Young adult contemporary romance', '2016-01-01', 328, 289.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1442783962i/29074768.jpg', 'Hardcover', 'English'),
(240, 14, 'Throttled', NULL, 'Dirty Air book 1 - Formula 1 romance', '2020-01-01', 355, 309.00, 12, 'http://localhost/PuntoLector/portadas/240.jpg', 'Ebook', 'English'),
(241, 14, 'His Human Nanny', '9798436066223', 'Monsters Love Curvy Girls book 1 - Orc romance', '2020-01-01', 166, 219.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1586545398i/53339735.jpg', 'Kindle Edition', 'English'),
(245, 14, 'Mistletoe Mates', '1959688006', 'Holiday monster romance', '2022-01-01', 146, 199.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1641687024i/60009974.jpg', 'Kindle Edition', 'English'),
(250, 14, 'A Soul to Keep', '0645510408', 'Duskwalker Brides book 1 - Monster romance', '2022-01-01', 544, 369.00, 15, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1639776076i/61208877.jpg', 'Kindle Edition', 'English'),
(251, 54, 'Idol', NULL, 'VIP book 1 - Rock star romance', '2016-01-01', 339, 299.00, 10, 'http://localhost/PuntoLector/portadas/251.jpg', 'Kindle Edition', 'English'),
(252, 14, 'Marriage for One', NULL, 'Marriage of convenience romance', '2019-01-01', 520, 359.00, 12, 'http://localhost/PuntoLector/portadas/252.jpg', 'Ebook', 'English'),
(253, 41, 'Ciudades de cenizas', NULL, 'Fuego book 2 in Spanish - Fantasy', '2021-01-01', 423, 349.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1609088183i/57621189.jpg', 'Ebook', 'Spanish'),
(255, 14, 'Broken Bonds', NULL, 'The Bonds that Tie book 1 - Reverse harem', '2021-01-01', 289, 279.00, 12, 'http://localhost/PuntoLector/portadas/255.jpg', 'Kindle Edition', 'English'),
(258, 26, 'The Atlas Six', '1250854547', 'Dark academia fantasy with secret society', '2022-01-01', 375, 339.00, 15, 'http://localhost/PuntoLector/portadas/258.jpg', 'Paperback', 'English'),
(259, 9, 'The Love Hypothesis', '0593336828', 'Fake dating STEM romance', '2021-01-01', 356, 329.00, 20, 'http://localhost/PuntoLector/portadas/259.jpg', 'Paperback', 'English'),
(260, 14, 'Fire in His Kiss', '152104077X', 'Fireblood Dragon book 2 - Dragon shifter', '2017-01-01', 406, 329.00, 10, 'http://localhost/PuntoLector/portadas/260.jpg', 'Paperback', 'English'),
(262, 14, 'Using Fejo', NULL, 'Clecanian book 5 - Alien romance', '2022-01-01', 313, 289.00, 10, 'http://localhost/PuntoLector/portadas/262.jpg', 'Kindle Edition', 'English'),
(263, 14, 'Savage Bonds', NULL, 'The Bonds That Tie book 2 - Reverse harem', '2021-01-01', 500, 349.00, 12, 'http://localhost/PuntoLector/portadas/263.jpg', 'Kindle Edition', 'English'),
(265, 14, 'Twisted Loyalties', NULL, 'The Camorra Chronicles book 1 - Mafia romance', '2018-01-01', 329, 299.00, 10, 'http://localhost/PuntoLector/portadas/265.jpg', 'Ebook', 'English'),
(266, 14, 'Saving Verakko', NULL, 'Clecanian book 3 - Alien romance', '2021-01-01', 410, 329.00, 12, 'http://localhost/PuntoLector/portadas/266.jpg', 'Kindle Edition', 'English'),
(267, 25, 'The Unhoneymooners', '1501128035', 'Enemies to lovers tropical romance', '2019-01-01', 432, 329.00, 12, 'http://localhost/PuntoLector/portadas/267.jpg', 'Paperback', 'English'),
(268, 14, 'Tempting Auzed', NULL, 'Clecanian book 4 - Alien romance', '2021-01-01', 373, 319.00, 12, 'http://localhost/PuntoLector/portadas/268.jpg', 'Kindle Edition', 'English'),
(269, 41, 'Ciudades de humo', NULL, 'Fuego book 1 in Spanish - Fantasy', '2019-01-01', NULL, 329.00, 12, 'http://localhost/PuntoLector/portadas/269.jpg', 'Ebook', 'Spanish'),
(270, 41, 'Sempiterno', NULL, 'Extraños book 2 in Spanish', '2020-01-01', 1518, 499.00, 8, 'http://localhost/PuntoLector/portadas/270.jpg', 'Ebook', 'Spanish'),
(271, 41, 'Etéreo', NULL, 'Extraños book 1 in Spanish - Fantasy', '2020-01-01', 410, 359.00, 10, 'http://localhost/PuntoLector/portadas/271.jpg', 'Ebook', 'Spanish'),
(272, 83, 'Smiley', '1419993615', 'New Species book 13 - Shifter romance', '2014-01-01', 303, 289.00, 10, 'http://localhost/PuntoLector/portadas/272.jpg', 'Kindle Edition', 'English'),
(273, 14, 'Mama and the Alien Warrior', NULL, 'Treasured by the Alien book 1 - Single mom alien', '2019-01-01', 242, 259.00, 10, 'http://localhost/PuntoLector/portadas/273.jpg', 'Kindle Edition', 'English'),
(274, 14, 'The Darkest Night', '0373772467', 'Lords of the Underworld book 1 - Paranormal', '2008-01-01', 379, 299.00, 12, 'http://localhost/PuntoLector/portadas/274.jpg', 'Mass Market Paperback', 'English'),
(275, 109, 'El beso más oscuro', '8467168854', 'Señores del Inframundo book 2 in Spanish', '2009-01-01', 349, 279.00, 10, 'http://localhost/PuntoLector/portadas/275.jpg', 'Mass Market Paperback', 'Spanish'),
(276, 14, 'Terms and Conditions', NULL, 'Dreamland Billionaires book 2 - Fake dating', '2022-01-01', 435, 349.00, 12, 'http://localhost/PuntoLector/portadas/276.jpg', 'Ebook', 'English'),
(277, 14, 'Daughter of No Worlds', NULL, 'The War of Lost Hearts book 1 - Fantasy', '2020-01-01', 520, 359.00, 12, 'http://localhost/PuntoLector/portadas/277.jpg', 'Kindle Edition', 'English'),
(278, 42, 'The Crown of Gilded Bones', '1952457254', 'Blood and Ash book 3 - Fantasy romance', '2021-01-01', 645, 419.00, 15, 'http://localhost/PuntoLector/portadas/278.jpg', 'Paperback', 'English'),
(279, 11, 'The Dragon\'s Bride', NULL, 'A Deal With a Demon book 1 - Dragon romance', '2022-01-01', 190, 229.00, 10, 'http://localhost/PuntoLector/portadas/279.jpg', 'Kindle Edition', 'English'),
(280, 42, 'A Kingdom of Flesh and Fire', '1952457106', 'Blood and Ash book 2 - Fantasy romance', '2020-01-01', 637, 399.00, 15, 'https://i.pinimg.com/736x/c0/77/25/c07725ea7d11a4b5a9c4cc42f12ec437.jpg', 'Kindle Edition', 'English'),
(281, 43, 'Un reino de carne y fuego', '8417854363', 'Sangre y cenizas book 2 in Spanish', '2022-01-01', 800, 449.00, 12, 'http://localhost/PuntoLector/portadas/281.jpg', 'Paperback', 'Spanish'),
(282, 14, 'Y vendrá la oscuridad', '841651724X', 'La era de la oscuridad book 1 in Spanish', '2019-01-01', 448, 339.00, 12, 'http://localhost/PuntoLector/portadas/282.jpg', 'Paperback', 'Spanish'),
(283, 14, 'A Not So Meet Cute', '9798755716187', 'Cane Brothers book 1 - Rom-com', '2021-01-01', 404, 329.00, 12, 'http://localhost/PuntoLector/portadas/283.jpg', 'Unknown Binding', 'English'),
(284, 14, 'The Never King', NULL, 'Vicious Lost Boys book 1 - Peter Pan retelling', '2022-01-01', 192, 229.00, 10, 'http://localhost/PuntoLector/portadas/284.jpg', 'Ebook', 'English'),
(287, 14, 'Unidos para desposarla', '1639000453', 'Marriage Raffle series in Spanish', '2020-01-01', 294, 279.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1602704777i/56405889.jpg', 'Kindle Edition', 'Spanish'),
(290, 41, 'Tú, Nada Más', NULL, 'Contemporary romance in Spanish', '2014-01-01', NULL, 279.00, 10, 'http://localhost/PuntoLector/portadas/290.jpg', 'Hardcover', 'Spanish'),
(291, 14, 'Ricochet', NULL, 'Addicted book 2 - New adult contemporary', '2020-01-01', 265, 269.00, 8, 'http://localhost/PuntoLector/portadas/291.jpg', 'Kindle Edition', 'English'),
(292, 36, 'Atrapada contigo', '8494557017', 'Addicted book 1 in Spanish', '2017-01-01', 320, 289.00, 10, 'http://localhost/PuntoLector/portadas/292.jpg', 'Paperback', 'Spanish'),
(294, 38, 'En llamas', '8408091093', 'Los juegos del hambre book 2 in Spanish', '2010-01-01', 407, 329.00, 15, 'http://localhost/PuntoLector/portadas/294.jpg', 'Paperback', 'Spanish'),
(295, 38, 'Los juegos del hambre', '8492907519', 'The Hunger Games book 1 in Spanish', '2009-01-01', 396, 329.00, 18, 'http://localhost/PuntoLector/portadas/295.jpg', 'Paperback', 'Spanish'),
(296, 39, 'Enciéndeme', '8416224307', 'Destrózame book 3 in Spanish', '2016-01-01', 314, 299.00, 10, 'http://localhost/PuntoLector/portadas/296.jpg', 'Paperback', 'Spanish'),
(297, 39, 'Libérame', '8416224188', 'Destrózame book 2 in Spanish', '2015-01-01', 360, 299.00, 12, 'http://localhost/PuntoLector/portadas/297.jpg', 'Paperback', 'Spanish'),
(298, 39, 'Destrózame', '849417293X', 'Shatter Me book 1 in Spanish', '2014-01-01', 279, 279.00, 15, 'http://localhost/PuntoLector/portadas/298.jpg', 'Paperback', 'Spanish'),
(299, 14, 'Rubinrot', '3401063340', 'Edelstein-Trilogie book 1 in German', '2009-01-01', 345, 299.00, 8, 'http://localhost/PuntoLector/portadas/299.jpg', 'Hardcover', 'German'),
(300, 14, 'Glint', NULL, 'The Plated Prisoner book 2 - Fantasy romance', '2021-01-01', 479, 359.00, 12, 'http://localhost/PuntoLector/portadas/300.jpg', 'Kindle Edition', 'English'),
(301, 14, 'Doom', '1989761089', 'Xian Warriors book 1 - Alien romance', '2020-01-01', 191, 229.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1582587002i/51934620.jpg', 'Kindle Edition', 'English'),
(302, 14, 'Fire in His Blood', '1520356684', 'Fireblood Dragon book 1 - Dragon shifter', '2017-01-01', 331, 299.00, 10, 'http://localhost/PuntoLector/portadas/302.jpg', 'Paperback', 'English'),
(303, 14, 'Gladiator', '1925539059', 'Galactic Gladiators book 1 - Sci-fi romance', '2016-01-01', 265, 269.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1470684932i/32738657.jpg', 'Kindle Edition', 'English'),
(304, 14, 'The Fine Print', NULL, 'Dreamland Billionaires book 1 - Amusement park', '2021-01-01', 450, 349.00, 12, 'http://localhost/PuntoLector/portadas/304.jpg', 'Ebook', 'English'),
(305, 14, 'Three Mages and a Margarita', '1988153220', 'The Guild Codex: Spellbound book 1', '2018-01-01', 312, 289.00, 10, 'http://localhost/PuntoLector/portadas/305.jpg', 'Ebook', 'English'),
(306, 14, 'The One and Only Crystal Druid', '198815359X', 'The Guild Codex: Unveiled book 1', '2021-01-01', 330, 299.00, 10, 'http://localhost/PuntoLector/portadas/306.jpg', 'Paperback', 'English'),
(307, 61, 'Death Wish', '195355380X', 'Deception Duet book 2 - Dark romance', '2021-01-01', 324, 299.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1633999744i/59971245.jpg', 'Paperback', 'English'),
(308, 14, 'Freeing Luka', NULL, 'Clecanian book 2 - Alien romance', '2020-01-01', 368, 309.00, 10, 'http://localhost/PuntoLector/portadas/308.jpg', 'Kindle Edition', 'English'),
(309, 9, 'Below Zero', '0593437837', 'The STEMinist Novellas book 3', '2022-01-01', 112, 179.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1633737190i/59651553.jpg', 'Kindle Edition', 'English'),
(310, 9, 'Stuck with You', '9780593437822', 'The STEMinist Novellas book 2', '2022-01-01', 127, 189.00, 10, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1633737213i/59651555.jpg', 'Kindle Edition', 'English'),
(311, 9, 'Under One Roof', '0593437810', 'The STEMinist Novellas book 1', '2022-01-01', 112, 179.00, 12, 'http://localhost/PuntoLector/portadas/311.jpg', 'Kindle Edition', 'English'),
(312, 61, 'Triple Threat', '1953553451', 'Deception Duet book 1 - Taboo romance', '2022-01-01', 366, 309.00, 8, 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1630879037i/58636977.jpg', 'Kindle Edition', 'English');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categories`
--

CREATE TABLE `categories` (
  `IDCategories` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categories`
--

INSERT INTO `categories` (`IDCategories`, `Name`, `Description`) VALUES
(1, 'Contemporary Romance', 'Modern-day romance stories'),
(2, 'Sports Romance', 'Romance featuring athletes or sports settings'),
(3, 'Dark Romance', 'Romance with darker, mature themes'),
(4, 'Paranormal Romance', 'Romance with supernatural elements'),
(5, 'Fantasy Romance', 'Romance set in fantasy worlds'),
(6, 'Sci-Fi Romance', 'Romance with science fiction elements'),
(7, 'Mafia Romance', 'Romance involving organized crime'),
(10, 'New Adult', 'Fiction targeting readers aged 18-30'),
(11, 'Young Adult', 'Fiction targeting teenage readers'),
(13, 'Historical Romance', 'Romance set in historical periods'),
(14, 'Urban Fantasy', 'Fantasy set in urban environments'),
(15, 'Dystopian', 'Stories set in oppressive societies'),
(16, 'Thriller', 'Suspenseful stories with mystery elements'),
(17, 'Self-Help', 'Non-fiction personal development'),
(18, 'Literary Fiction', 'Character-driven literary works'),
(20, 'Erotic Romance', 'Explicit romantic content'),
(21, 'Mythology Retelling', 'Modern retellings of myths'),
(22, 'Rock Star Romance', 'Romance featuring musicians'),
(23, 'Billionaire Romance', 'Romance with wealthy protagonists'),
(24, 'Western Romance', 'Romance set in western settings'),
(25, 'Slow Burn', 'Romance with gradual relationship development');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `customers`
--

CREATE TABLE `customers` (
  `IDCustomers` int(11) NOT NULL,
  `FirstName` varchar(100) NOT NULL,
  `LastName` varchar(100) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `PhoneNumber` varchar(25) DEFAULT NULL,
  `PasswordHash` varchar(255) NOT NULL,
  `ProfilePictureURL` varchar(255) DEFAULT NULL,
  `RegistrationDate` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orderdetails`
--

CREATE TABLE `orderdetails` (
  `IDOrderDetails` int(11) NOT NULL,
  `IDOrders` int(11) NOT NULL,
  `IDBooks` int(11) DEFAULT NULL,
  `Quantity` int(11) NOT NULL,
  `UnitPrice` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orders`
--

CREATE TABLE `orders` (
  `IDOrders` int(11) NOT NULL,
  `IDCustomers` int(11) NOT NULL,
  `ShippingAddressID` int(11) DEFAULT NULL,
  `BillingAddressID` int(11) DEFAULT NULL,
  `OrderDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `TotalAmount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `ShippingCost` decimal(10,2) DEFAULT 0.00,
  `Status` varchar(50) DEFAULT 'Pending',
  `TrackingNumber` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `publishers`
--

CREATE TABLE `publishers` (
  `IDPublishers` int(11) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `Country` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `publishers`
--

INSERT INTO `publishers` (`IDPublishers`, `Name`, `Country`) VALUES
(1, 'Cipher-Naught', 'United States'),
(2, 'Caped Publishing', 'United States'),
(3, 'Golden Boy Publishing LLC', 'United States'),
(4, 'Pámies', 'Spain'),
(5, 'Emily Rath Books', 'United States'),
(6, 'Amber Allen Publishing Inc.', 'United States'),
(7, 'Entangled Publishing: Red Tower Books', 'United States'),
(8, 'Doubleday Books', 'United States'),
(9, 'Berkley', 'United States'),
(10, 'MA HEARD', 'United States'),
(11, 'Trinkets and Tales LLC', 'United States'),
(12, 'Bloom Books', 'United States'),
(13, 'LYX Verlag', 'Germany'),
(14, 'Independently Published', 'United States'),
(15, 'Sourcebooks Casablanca', 'United States'),
(16, 'St. Martin\'s Paperbacks', 'United States'),
(17, 'CreateSpace Independent Publishing Platform', 'United States'),
(18, 'Atria', 'United States'),
(19, 'Selfpublished', 'United Kingdom'),
(20, 'Montena', 'Spain'),
(21, 'Alfaguara', 'Spain'),
(22, 'Penguin Teen', 'United States'),
(23, 'Flatiron Books', 'United States'),
(24, 'HarperTeen', 'United States'),
(25, 'Gallery Books', 'United States'),
(26, 'Tor Books', 'United States'),
(27, 'Henry Holt & Company', 'United States'),
(28, 'Feiwel & Friends', 'United States'),
(29, 'Simon & Schuster', 'United States'),
(30, 'Disney Hyperion Books', 'United States'),
(31, 'Puffin Books', 'United States'),
(32, 'Little, Brown Books for Young Readers', 'United States'),
(33, 'Avon', 'United States'),
(34, 'Bloomsbury USA Childrens', 'United States'),
(35, 'G.P. Putnam\'s Sons Books for Young Readers', 'United States'),
(36, 'Roca Editorial', 'Spain'),
(37, 'Planeta', 'Spain'),
(38, 'Molino', 'Spain'),
(39, 'Oz', 'Spain'),
(40, 'Crossbooks', 'Spain'),
(41, 'Wattpad', 'United States'),
(42, 'Blue Box Press', 'United States'),
(43, 'Puck', 'Spain'),
(44, 'Umbriel', 'Spain'),
(45, 'Plataforma Neo', 'Spain'),
(46, 'Spencer Hill Press', 'United States'),
(47, 'Lavabrook Publishing Group', 'United States'),
(48, 'Ballantine Books', 'United States'),
(49, 'Naranja', 'Spain'),
(50, 'William Morrow Paperbacks', 'United States'),
(51, 'St. Martin\'s Griffin', 'United States'),
(52, 'Penguin Publishing Group', 'United States'),
(53, 'Meduas Editoriale', 'United States'),
(54, 'Plain Jane', 'United States'),
(55, 'Peace Weaver Press Inc.', 'United States'),
(56, 'Pig & Bear Publishing', 'United States'),
(57, 'Ruby Dixon', 'United States'),
(58, 'Faeris Editorial', 'Spain'),
(59, 'Hodder & Stoughton', 'United Kingdom'),
(60, 'June Publishing', 'United States'),
(61, 'Dangerous Press', 'United States'),
(62, 'Amazon Digital Services', 'United States'),
(63, 'Jassy\'s Books', 'United States'),
(64, 'Lock Key Press', 'United States'),
(65, 'Editorial Hidra', 'Spain'),
(66, 'Orbit', 'United States'),
(67, 'Contraluz', 'Spain'),
(68, 'Juicy Gems Publishing', 'United States'),
(69, 'Mike Lightwood', 'Spain'),
(70, 'Ediciones B', 'Spain'),
(71, 'Black Cherry Publishing', 'United States'),
(72, 'Always Have LLC', 'United States'),
(73, 'Hartwick Publishing', 'United States'),
(74, 'K.A. Knight', 'United States'),
(75, 'Shelley Bradley LLC', 'United States'),
(76, 'Penelope Douglas LLC', 'United States'),
(77, 'Winners Publishing LLC', 'United States'),
(78, 'Regine Abel Publishing Inc.', 'United States'),
(79, 'Dana Isaly', 'United States'),
(80, 'BOATK Books', 'United States'),
(81, 'Dark Owl Fantasy Inc.', 'United States'),
(82, 'Ellora\'s Cave Publishing', 'United States'),
(83, 'Mila Crawford', 'United States'),
(84, 'Unbound', 'United States'),
(85, 'Laurann Dohner', 'United States'),
(86, 'C.M. Owens', 'United States'),
(87, 'Blackthorn Books LLC', 'United States'),
(88, 'Poppy', 'United States'),
(89, 'K.B. Ritchie', 'United States'),
(90, 'Bleeding Heart Press', 'United States'),
(91, 'Stacia Stark', 'United States'),
(92, 'Jove', 'United States'),
(93, 'The Writers Coffee Shop', 'United States'),
(94, 'Ava Ross via Amazon Data Services', 'United States'),
(95, 'Michele Mills via Amazon Digital Services', 'United States'),
(96, 'Lena Hendrix LLC', 'United States'),
(97, 'Katie Ashley Productions', 'United States'),
(98, 'Pocket Star', 'United States'),
(99, 'Berkley Trade', 'United States'),
(100, 'Mira', 'United States'),
(101, 'PSH Publishing', 'United States'),
(102, 'Zando', 'United States'),
(103, 'Jimmy Patterson Books', 'United States'),
(104, 'Phoebe', 'Spain'),
(105, 'Editorial Planeta', 'Spain'),
(106, 'Grijalbo Mondadori Sa', 'Spain'),
(107, 'PLAZA & JANÉS', 'Spain'),
(108, 'Harlequin Teen', 'United States'),
(109, 'HQN', 'United States'),
(110, 'Boldwood Books', 'United Kingdom'),
(111, 'Dutton Juvenile', 'United States'),
(112, 'Margaret K. McElderry Books', 'United States'),
(113, 'NAL Trade', 'United States'),
(114, 'Brilliance Audio', 'United States'),
(115, 'Putnam Juvenile', 'United States'),
(116, 'Sarian Royal', 'United States'),
(117, 'White Rabbit Publishing', 'United States'),
(118, 'ISBN Canada', 'Canada'),
(119, 'Anna Hackett', 'Australia'),
(120, 'VRYA', 'Mexico'),
(121, 'Harlequin Ibérica', 'Spain'),
(122, 'Blackwell House LLC', 'United States'),
(123, 'J.B. Trepagnier', 'United States'),
(124, 'Stasia Black Author LLC', 'United States'),
(125, 'Dirty Jeans Publishing', 'United States'),
(126, 'Coffee Break Publishing', 'United States'),
(127, 'Lumen', 'Spain'),
(128, 'Eva Muñoz', 'Spain'),
(129, 'Nova Casa Editorial', 'Spain'),
(130, 'Arena Verlag', 'Germany'),
(131, 'Raven Kennedy', 'United States'),
(132, 'Golden Boy Publishing', 'United States'),
(133, 'Harlequin', 'United States'),
(134, 'Le Rue Publishing', 'United States'),
(135, 'Scarlett St. Clair', 'United States'),
(136, 'The Ox Girls', 'United States'),
(137, 'Sterling Rue', 'United States'),
(138, 'Archive of Our Own', 'United States'),
(139, 'Sphere', 'United Kingdom'),
(140, 'Harvest Books', 'United States'),
(141, 'Katherine Tenen Books', 'United States');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vwbooksauthors`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vwbooksauthors` (
`IDBooks` int(11)
,`Title` varchar(255)
,`ISBN` varchar(20)
,`IDAuthors` int(11)
,`FirstName` varchar(100)
,`LastName` varchar(100)
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `wishlist`
--

CREATE TABLE `wishlist` (
  `IDWishlist` int(11) NOT NULL,
  `id` int(11) NOT NULL,
  `IDBook` int(11) NOT NULL,
  `AddedDate` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `wishlist`
--

INSERT INTO `wishlist` (`IDWishlist`, `id`, `IDBook`, `AddedDate`) VALUES
(6, 1, 3, '2025-11-05 17:00:41'),
(12, 2, 5, '2025-11-07 15:30:20'),
(15, 2, 17, '2025-11-07 16:29:07'),
(16, 5, 3, '2025-11-07 17:35:04'),
(17, 5, 12, '2025-11-07 17:35:07');

-- --------------------------------------------------------

--
-- Estructura para la vista `vwbooksauthors`
--
DROP TABLE IF EXISTS `vwbooksauthors`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vwbooksauthors`  AS SELECT `b`.`IDBooks` AS `IDBooks`, `b`.`Title` AS `Title`, `b`.`ISBN` AS `ISBN`, `a`.`IDAuthors` AS `IDAuthors`, `a`.`FirstName` AS `FirstName`, `a`.`LastName` AS `LastName` FROM ((`books` `b` join `bookauthors` `ba` on(`b`.`IDBooks` = `ba`.`IDBooks`)) join `authors` `a` on(`ba`.`IDAuthors` = `a`.`IDAuthors`)) ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`IDAddress`),
  ADD KEY `idx_addresses_customer` (`IDCustomer`);

--
-- Indices de la tabla `authors`
--
ALTER TABLE `authors`
  ADD PRIMARY KEY (`IDAuthors`),
  ADD KEY `idx_authors_lastname` (`LastName`);

--
-- Indices de la tabla `bookauthors`
--
ALTER TABLE `bookauthors`
  ADD PRIMARY KEY (`IDBooks`,`IDAuthors`),
  ADD KEY `IDAuthors` (`IDAuthors`);

--
-- Indices de la tabla `bookcategories`
--
ALTER TABLE `bookcategories`
  ADD PRIMARY KEY (`IDBooks`,`IDCategories`),
  ADD KEY `IDCategories` (`IDCategories`);

--
-- Indices de la tabla `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`IDBooks`),
  ADD UNIQUE KEY `ISBN` (`ISBN`),
  ADD KEY `IDPublishers` (`IDPublishers`),
  ADD KEY `idx_books_title` (`Title`);

--
-- Indices de la tabla `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`IDCategories`),
  ADD UNIQUE KEY `Name` (`Name`);

--
-- Indices de la tabla `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`IDCustomers`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indices de la tabla `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD PRIMARY KEY (`IDOrderDetails`),
  ADD KEY `IDOrders` (`IDOrders`),
  ADD KEY `IDBooks` (`IDBooks`);

--
-- Indices de la tabla `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`IDOrders`),
  ADD KEY `ShippingAddressID` (`ShippingAddressID`),
  ADD KEY `BillingAddressID` (`BillingAddressID`),
  ADD KEY `idx_orders_customer` (`IDCustomers`);

--
-- Indices de la tabla `publishers`
--
ALTER TABLE `publishers`
  ADD PRIMARY KEY (`IDPublishers`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indices de la tabla `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`IDWishlist`),
  ADD UNIQUE KEY `unique_wish` (`id`,`IDBook`),
  ADD KEY `IDBook` (`IDBook`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `addresses`
--
ALTER TABLE `addresses`
  MODIFY `IDAddress` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `authors`
--
ALTER TABLE `authors`
  MODIFY `IDAuthors` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=273;

--
-- AUTO_INCREMENT de la tabla `books`
--
ALTER TABLE `books`
  MODIFY `IDBooks` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=317;

--
-- AUTO_INCREMENT de la tabla `categories`
--
ALTER TABLE `categories`
  MODIFY `IDCategories` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `customers`
--
ALTER TABLE `customers`
  MODIFY `IDCustomers` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `orderdetails`
--
ALTER TABLE `orderdetails`
  MODIFY `IDOrderDetails` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `orders`
--
ALTER TABLE `orders`
  MODIFY `IDOrders` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `publishers`
--
ALTER TABLE `publishers`
  MODIFY `IDPublishers` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=142;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `IDWishlist` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_ibfk_1` FOREIGN KEY (`IDCustomer`) REFERENCES `customers` (`IDCustomers`) ON DELETE CASCADE;

--
-- Filtros para la tabla `bookauthors`
--
ALTER TABLE `bookauthors`
  ADD CONSTRAINT `bookauthors_ibfk_1` FOREIGN KEY (`IDBooks`) REFERENCES `books` (`IDBooks`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookauthors_ibfk_2` FOREIGN KEY (`IDAuthors`) REFERENCES `authors` (`IDAuthors`) ON DELETE CASCADE;

--
-- Filtros para la tabla `bookcategories`
--
ALTER TABLE `bookcategories`
  ADD CONSTRAINT `bookcategories_ibfk_1` FOREIGN KEY (`IDBooks`) REFERENCES `books` (`IDBooks`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookcategories_ibfk_2` FOREIGN KEY (`IDCategories`) REFERENCES `categories` (`IDCategories`) ON DELETE CASCADE;

--
-- Filtros para la tabla `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `books_ibfk_1` FOREIGN KEY (`IDPublishers`) REFERENCES `publishers` (`IDPublishers`) ON DELETE SET NULL;

--
-- Filtros para la tabla `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD CONSTRAINT `orderdetails_ibfk_1` FOREIGN KEY (`IDOrders`) REFERENCES `orders` (`IDOrders`) ON DELETE CASCADE,
  ADD CONSTRAINT `orderdetails_ibfk_2` FOREIGN KEY (`IDBooks`) REFERENCES `books` (`IDBooks`) ON DELETE SET NULL;

--
-- Filtros para la tabla `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`IDCustomers`) REFERENCES `customers` (`IDCustomers`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`ShippingAddressID`) REFERENCES `addresses` (`IDAddress`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`BillingAddressID`) REFERENCES `addresses` (`IDAddress`) ON DELETE SET NULL;

--
-- Filtros para la tabla `wishlist`
--
ALTER TABLE `wishlist`
  ADD CONSTRAINT `fk_wishlist_customer` FOREIGN KEY (`id`) REFERENCES `customers` (`IDCustomers`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `wishlist_ibfk_2` FOREIGN KEY (`IDBook`) REFERENCES `books` (`IDBooks`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
