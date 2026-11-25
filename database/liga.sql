-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: mi-db
-- Generation Time: Nov 15, 2026 at 07:42 PM
-- Server version: 13.0.2-MariaDB-ubu2604
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `liga`
--

-- --------------------------------------------------------


--
-- Table structure for table `entrenadores`
--

CREATE TABLE `entrenadores` (
  `id` int(11) NOT NULL,
  `nombre_completo` varchar(100) NOT NULL,
  `disciplinas` varchar(150) NOT NULL,
  `zonas_cobertura` varchar(200) NOT NULL,
  `bio` text NOT NULL,
  `precio_sesion` decimal(8,2) NOT NULL,
  `telefono_publico` varchar(20) NOT NULL,
  `disponibilidad_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`disponibilidad_json`)),
  `foto_url` varchar(255) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `entrenadores`
--

INSERT INTO `entrenadores` (`id`, `nombre_completo`, `disciplinas`, `zonas_cobertura`, `bio`, `precio_sesion`, `telefono_publico`, `disponibilidad_json`, `foto_url`, `activo`) VALUES
(1, 'Mariana Estrada', 'Boxeo Defensivo, Acondicionamiento Funcional, Kickboxing', 'Cuauhtémoc, Juárez, Roma-Condesa, San Rafael', 'Ex-pugilista profesional y entrenadora certificada en autodefensa feminista. Especialista en resistencia cardiovascular, técnica de golpeo y empoderamiento a través del deporte.', 450, '+52 55 1234 5678', '{"lunes":{"activo":true,"horas":["07:00 - 08:30","18:00 - 19:30","19:30 - 21:00"]},"martes":{"activo":true,"horas":["07:00 - 08:30","18:00 - 19:30"]},"miercoles":{"activo":true,"horas":["07:00 - 08:30","18:00 - 19:30","19:30 - 21:00"]},"jueves":{"activo":true,"horas":["07:00 - 08:30","18:00 - 19:30"]},"viernes":{"activo":true,"horas":["07:00 - 08:30","16:00 - 17:30"]},"sabado":{"activo":true,"horas":["08:00 - 10:00","10:30 - 12:30"]},"domingo":{"activo":false,"horas":[]}}', 'https://images.unsplash.com/photo-1594381898411-846e7d193883?w=300&auto=format&fit=crop&q=80', 1),
(2, 'Renato Domínguez', 'Karate-Do, Movilidad Articular, Prevención de Lesiones en Fútbol', 'Coyoacán, Benito Juárez, Del Valle, Narvarte', 'Cinta negra 3er Dan en Karate-Do y fisioterapeuta deportivo. Enfocado en estabilidad neuromuscular para futbolistas, fortalecimiento de rodilla y tobillo, y disciplina marcial.', 500, '+52 55 2345 6789', '{"lunes":{"activo":true,"horas":["06:30 - 08:00","19:00 - 20:30"]},"martes":{"activo":true,"horas":["06:30 - 08:00","17:00 - 18:30","19:00 - 20:30"]},"miercoles":{"activo":true,"horas":["06:30 - 08:00","19:00 - 20:30"]},"jueves":{"activo":true,"horas":["06:30 - 08:00","17:00 - 18:30","19:00 - 20:30"]},"viernes":{"activo":true,"horas":["06:30 - 08:00","15:00 - 16:30"]},"sabado":{"activo":true,"horas":["09:00 - 11:00"]},"domingo":{"activo":false,"horas":[]}}', 'https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?w=300&auto=format&fit=crop&q=80', 1),
(3, 'Ariadna Silva', 'Fuerza & Potencia, HIIT, Preparación Física de Alto Rendimiento', 'Miguel Hidalgo, Polanco, Anzures, Escandón', 'Preparadora física de atletas de alto rendimiento en fútbol femenil. Especializada en pliometría, aceleración, cambios de ritmo y fortalecimiento de core.', 480, '+52 55 3456 7890', '{"lunes":{"activo":true,"horas":["07:00 - 09:00","17:00 - 19:00"]},"martes":{"activo":true,"horas":["07:00 - 09:00","17:00 - 19:00"]},"miercoles":{"activo":true,"horas":["07:00 - 09:00","17:00 - 19:00"]},"jueves":{"activo":true,"horas":["07:00 - 09:00","17:00 - 19:00"]},"viernes":{"activo":true,"horas":["07:00 - 09:00","16:00 - 18:00"]},"sabado":{"activo":true,"horas":["08:00 - 11:00"]},"domingo":{"activo":false,"horas":[]}}', 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=300&auto=format&fit=crop&q=80', 1),
(4, 'Alex Morales', 'Calistenia, Flexibilidad, Yoga Deportivo y Meditación de Competencia', 'Tlalpan, Xochimilco, Coyoacán Sur', 'Instructor/e certificado/a en acondicionamiento funcional y calistenia. Enfoque holístico que une resistencia física, respiración consciente y mentalidad deportiva en espacios seguros.', 420, '+52 55 4567 8901', '{"lunes":{"activo":true,"horas":["08:00 - 10:00","16:00 - 18:00"]},"martes":{"activo":true,"horas":["08:00 - 10:00","16:00 - 18:00"]},"miercoles":{"activo":true,"horas":["08:00 - 10:00","16:00 - 18:00"]},"jueves":{"activo":true,"horas":["08:00 - 10:00","16:00 - 18:00"]},"viernes":{"activo":true,"horas":["08:00 - 10:00","15:00 - 17:00"]},"sabado":{"activo":true,"horas":["10:00 - 13:00"]},"domingo":{"activo":false,"horas":[]}}', 'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=300&auto=format&fit=crop&q=80', 1),
(5, 'Camila Valenzuela', 'Fútbol Femenil, Velocidad & Agilidad, Prevención de Lesiones', 'Coyoacán, Tlalpan, Benito Juárez, San Ángel', 'Directora técnica y preparadora con experiencia en torneos universitarios femeniles. Especialista en fundamentos de golpeo, velocidad de reacción y calentamiento preventivo.', 420, '+52 55 5678 9012', '{"lunes":{"activo":true,"horas":["07:00 - 09:00","18:00 - 20:00"]},"martes":{"activo":true,"horas":["07:00 - 09:00","18:00 - 20:00"]},"miercoles":{"activo":true,"horas":["07:00 - 09:00","18:00 - 20:00"]},"jueves":{"activo":true,"horas":["07:00 - 09:00","18:00 - 20:00"]},"viernes":{"activo":true,"horas":["07:00 - 09:00","17:00 - 19:00"]},"sabado":{"activo":true,"horas":["09:00 - 12:00"]},"domingo":{"activo":false,"horas":[]}}', 'https://images.unsplash.com/photo-1517838277536-f5f99be501cd?w=600&auto=format&fit=crop&q=80', 1),
(6, 'Daniela Orozco', 'Autodefensa Urbana, Muay Thai, Fuerza & Resistencia', 'Cuauhtémoc, Roma Norte, Condesa, Tabacalera', 'Instructora de artes marciales mixtas y defensa personal integral. Talleres dinámicos para construir confianza, técnica efectiva de desvío y acondicionamiento cardiovascular.', 460, '+52 55 6789 0123', '{"lunes":{"activo":true,"horas":["06:30 - 08:30","19:00 - 21:00"]},"martes":{"activo":true,"horas":["06:30 - 08:30","19:00 - 21:00"]},"miercoles":{"activo":true,"horas":["06:30 - 08:30","19:00 - 21:00"]},"jueves":{"activo":true,"horas":["06:30 - 08:30","19:00 - 21:00"]},"viernes":{"activo":true,"horas":["06:30 - 08:30","18:00 - 20:00"]},"sabado":{"activo":true,"horas":["08:30 - 11:30"]},"domingo":{"activo":false,"horas":[]}}', 'https://images.unsplash.com/photo-1548690312-e3b507d8c110?w=600&auto=format&fit=crop&q=80', 1);

-- --------------------------------------------------------

--
-- Table structure for table `equipos`
--

CREATE TABLE `equipos` (
  `id` int(11) NOT NULL,
  `capitana_id` int(11) DEFAULT NULL,
  `nombre` varchar(80) NOT NULL,
  `escudo_url` varchar(255) DEFAULT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `equipos`
--

INSERT INTO `equipos` (`id`, `capitana_id`, `nombre`, `escudo_url`, `video_url`, `creado_en`) VALUES
(1, 2, 'QUEER GOALS', '/images/Escudos/Queer_goals.jpeg', NULL, '2026-11-12 05:02:09'),
(2, 3, 'VALQUIRIAS', '/images/Escudos/Valquirias.jpeg', NULL, '2026-11-12 05:02:09'),
(3, 4, 'GOOD VIBES', '/images/Escudos/Good_vibes.jpeg', '/videos/good_vibes.mp4', '2026-11-12 05:02:09'),
(4, 5, 'ALL STARS GV', '/images/Escudos/all_stars.jpeg', NULL, '2026-11-12 05:02:09'),
(5, 6, 'TBD UNITED', '/images/Escudos/TBD_united.jpeg', NULL, '2026-11-12 05:02:09'),
(6, 7, 'UNKNOWN', '/images/Escudos/unknown.jpeg', NULL, '2026-11-12 05:02:09'),
(7, 8, 'F.C. LIONESSES', '/images/Escudos/Lionesses.jpeg', NULL, '2026-11-12 05:02:09'),
(8, 9, 'BANDIDAS F.C.', '/images/Escudos/bandidas.jpeg', NULL, '2026-11-12 05:02:09'),
(9, 10, 'REAL MADRID', '/images/Escudos/real_madrid.jpeg', NULL, '2026-11-12 05:02:09'),
(10, 11, 'FÉNIX F.C.', '/images/Escudos/fenix.jpeg', NULL, '2026-11-12 05:02:09'),
(11, 12, 'LOBAS MÉXICO', '/images/Escudos/lobas.jpeg', NULL, '2026-11-12 05:02:09');

-- --------------------------------------------------------

--
-- Table structure for table `incidencias_partido`
--

CREATE TABLE `incidencias_partido` (
  `id` int(11) NOT NULL,
  `partido_id` int(11) NOT NULL,
  `jugadora_id` int(11) NOT NULL,
  `equipo_id` int(11) NOT NULL,
  `tipo` enum('gol','autogol','tarjeta_amarilla','tarjeta_roja','falta') NOT NULL,
  `minuto` tinyint(3) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `incidencias_partido`
--

INSERT INTO `incidencias_partido` (`id`, `partido_id`, `jugadora_id`, `equipo_id`, `tipo`, `minuto`) VALUES
(100, 1, 160, 11, 'gol', 18),
(101, 1, 161, 11, 'gol', 40),
(102, 2, 40, 3, 'gol', 12),
(103, 2, 41, 3, 'gol', 32),
(104, 2, 42, 3, 'gol', 52),
(105, 2, 145, 10, 'gol', 18),
(106, 3, 55, 4, 'gol', 12),
(107, 3, 56, 4, 'gol', 32),
(108, 4, 70, 5, 'gol', 12),
(109, 4, 115, 8, 'gol', 18),
(110, 4, 116, 8, 'gol', 40),
(111, 5, 100, 7, 'gol', 18),
(112, 6, 160, 11, 'gol', 12),
(113, 6, 161, 11, 'gol', 32),
(114, 6, 162, 11, 'gol', 52),
(115, 6, 10, 1, 'gol', 18),
(116, 7, 25, 2, 'gol', 18),
(117, 7, 26, 2, 'gol', 40),
(118, 8, 115, 8, 'gol', 12),
(119, 8, 116, 8, 'gol', 32),
(120, 8, 117, 8, 'gol', 52),
(121, 9, 100, 7, 'gol', 12),
(122, 9, 101, 7, 'gol', 32),
(123, 9, 55, 4, 'gol', 18),
(124, 10, 85, 6, 'gol', 12),
(125, 10, 70, 5, 'gol', 18),
(126, 10, 71, 5, 'gol', 40),
(127, 11, 145, 10, 'gol', 18),
(128, 12, 160, 11, 'gol', 12),
(129, 13, 100, 7, 'gol', 18),
(130, 14, 40, 3, 'gol', 12),
(131, 14, 41, 3, 'gol', 32),
(132, 14, 42, 3, 'gol', 52),
(133, 15, 55, 4, 'gol', 12),
(134, 15, 56, 4, 'gol', 32),
(135, 15, 70, 5, 'gol', 18),
(136, 15, 71, 5, 'gol', 40),
(137, 16, 130, 9, 'gol', 12),
(138, 16, 10, 1, 'gol', 18),
(139, 17, 145, 10, 'gol', 18),
(140, 18, 100, 7, 'gol', 12),
(141, 18, 101, 7, 'gol', 32),
(142, 18, 102, 7, 'gol', 52),
(143, 18, 160, 11, 'gol', 18),
(144, 18, 161, 11, 'gol', 40),
(145, 19, 25, 2, 'gol', 18),
(146, 19, 26, 2, 'gol', 40),
(147, 20, 55, 4, 'gol', 12),
(148, 20, 56, 4, 'gol', 32),
(149, 20, 57, 4, 'gol', 52),
(150, 21, 10, 1, 'gol', 14),
(151, 21, 115, 8, 'gol', 27);

-- --------------------------------------------------------

--
-- Table structure for table `jornadas`
--

CREATE TABLE `jornadas` (
  `id` int(11) NOT NULL,
  `torneo_id` int(11) NOT NULL,
  `numero_jornada` tinyint(3) UNSIGNED NOT NULL,
  `fecha_domingo` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jornadas`
--

INSERT INTO `jornadas` (`id`, `torneo_id`, `numero_jornada`, `fecha_domingo`) VALUES
(1, 1, 1, '2026-10-04'),
(2, 1, 2, '2026-10-11'),
(3, 1, 3, '2026-10-18'),
(4, 1, 4, '2026-10-25'),
(5, 1, 5, '2026-11-01'),
(6, 1, 6, '2026-11-08'),
(7, 1, 7, '2026-11-15'),
(8, 1, 8, '2026-11-22'),
(9, 1, 9, '2026-11-29'),
(10, 1, 10, '2026-12-06'),
(11, 1, 11, '2026-12-13');

-- --------------------------------------------------------

--
-- Table structure for table `jugadoras`
--

CREATE TABLE `jugadoras` (
  `id` int(11) NOT NULL,
  `equipo_id` int(11) DEFAULT NULL,
  `nombre_deportivo` varchar(80) NOT NULL,
  `dorsal` tinyint(3) UNSIGNED DEFAULT NULL,
  `posicion` enum('Portera','Defensa','Medio','Delantera') NOT NULL,
  `nivel_experiencia` enum('Iniciación','Intermedio','Avanzado') DEFAULT NULL,
  `edad` tinyint(3) UNSIGNED DEFAULT NULL,
  `foto_url` varchar(255) DEFAULT NULL,
  `autoriza_imagen` tinyint(1) NOT NULL DEFAULT 0,
  `nombre_legal` varchar(120) NOT NULL,
  `telefono_contacto` varchar(20) NOT NULL,
  `contacto_emergencia_nombre` varchar(100) NOT NULL,
  `contacto_emergencia_telefono` varchar(20) NOT NULL,
  `contacto_emergencia_parentesco` varchar(30) DEFAULT NULL,
  `aviso_privacidad_aceptado` tinyint(1) NOT NULL DEFAULT 1,
  `es_independiente` tinyint(1) NOT NULL DEFAULT 0,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jugadoras`
--

INSERT INTO `jugadoras` (`id`, `equipo_id`, `nombre_deportivo`, `dorsal`, `posicion`, `foto_url`, `autoriza_imagen`, `nombre_legal`, `telefono_contacto`, `contacto_emergencia_nombre`, `contacto_emergencia_telefono`, `aviso_privacidad_aceptado`, `es_independiente`, `activo`, `creado_en`, `contacto_emergencia_parentesco`, `edad`, `nivel_experiencia`) VALUES
(1, 1, 'Mariana López Hernández', 1, 'Portera', '/images/jugadoras/queer-goals/jugadora_01.jpg', 1, 'Mariana López Hernández', '55 0550 7698', 'Silvia López Díaz', '55 0360 4233', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 33, 'Iniciación'),
(2, 1, 'Daniela Ramírez Cruz', 2, 'Defensa', '/images/jugadoras/queer-goals/jugadora_02.jpg', 1, 'Daniela Ramírez Cruz', '55 0277 8709', 'Patricia Gutiérrez Cruz', '55 0961 7137', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 29, 'Intermedio'),
(3, 1, 'Fernanda Castillo Morales', 3, 'Defensa', '/images/jugadoras/queer-goals/jugadora_03.jpg', 1, 'Fernanda Castillo Morales', '55 0940 4683', 'Rosa Castillo Flores', '55 0462 2681', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 24, 'Avanzado'),
(4, 1, 'Andrea Sánchez Flores', 4, 'Defensa', '/images/jugadoras/queer-goals/jugadora_04.jpg', 1, 'Andrea Sánchez Flores', '55 0645 2278', 'Verónica Sánchez Cruz', '55 0429 8035', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 27, 'Intermedio'),
(5, 1, 'Paola Jiménez Torres', 5, 'Defensa', '/images/jugadoras/queer-goals/jugadora_05.jpg', 1, 'Paola Jiménez Torres', '55 0948 6900', 'Miguel Jiménez Martínez', '55 0545 8572', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 21, 'Intermedio'),
(6, 1, 'Valeria Mendoza Ruiz', 6, 'Medio', '/images/jugadoras/queer-goals/jugadora_06.jpg', 1, 'Valeria Mendoza Ruiz', '55 0462 4785', 'Gabriela Mendoza González', '55 0968 8255', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 26, 'Avanzado'),
(7, 1, 'Karla Pérez García', 7, 'Medio', '/images/jugadoras/queer-goals/jugadora_07.jpg', 1, 'Karla Pérez García', '55 0696 9665', 'Leticia Pérez Gómez', '55 0852 7949', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 27, 'Intermedio'),
(8, 1, 'Alejandra Reyes Luna', 8, 'Medio', '/images/jugadoras/queer-goals/jugadora_08.jpg', 1, 'Alejandra Reyes Luna', '55 0888 3538', 'Carlos Martínez Vázquez', '55 0415 8692', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 37, 'Avanzado'),
(9, 1, 'Gabriela Ortiz Vega', 10, 'Medio', '/images/jugadoras/queer-goals/jugadora_09.jpg', 1, 'Gabriela Ortiz Vega', '55 0755 1752', 'Laura Ortiz Jiménez', '55 0319 4487', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 31, 'Intermedio'),
(10, 1, 'Sofía Navarro Díaz', 9, 'Delantera', '/images/jugadoras/queer-goals/jugadora_10.jpg', 1, 'Sofía Navarro Díaz', '55 0741 6736', 'Leticia García Morales', '55 0602 8499', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 30, 'Intermedio'),
(11, 1, 'Natalia Romero Silva', 11, 'Delantera', '/images/jugadoras/queer-goals/jugadora_11.jpg', 1, 'Natalia Romero Silva', '55 0821 5037', 'Alejandra Romero Ramírez', '55 0587 1201', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 27, 'Intermedio'),
(12, 1, 'Brenda Aguilar Ríos', 12, 'Delantera', '/images/jugadoras/queer-goals/jugadora_12.jpg', 1, 'Brenda Aguilar Ríos', '55 0888 3659', 'Verónica Aguilar Gutiérrez', '55 0873 8784', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 28, 'Avanzado'),
(13, 1, 'Ximena Flores Castro', 13, 'Medio', '/images/jugadoras/queer-goals/jugadora_13.jpg', 1, 'Ximena Flores Castro', '55 0149 9773', 'Patricia Flores Flores', '55 0769 1793', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 31, 'Intermedio'),
(14, 1, 'Melissa Vargas León', 14, 'Defensa', '/images/jugadoras/queer-goals/jugadora_14.jpg', 1, 'Melissa Vargas León', '55 0738 9875', 'Norma López Sánchez', '55 0577 6513', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 35, 'Avanzado'),
(15, 1, 'Regina Torres Méndez', 15, 'Delantera', '/images/jugadoras/queer-goals/jugadora_15.jpg', 1, 'Regina Torres Méndez', '55 0561 3292', 'Leticia Ruiz Jiménez', '55 0637 7093', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 26, 'Intermedio'),
(16, 2, 'Laura Martínez Silva', 1, 'Portera', '/images/jugadoras/valquirias/jugadora_01.jpg', 1, 'Laura Martínez Silva', '55 0216 7257', 'Guadalupe Cruz Ruiz', '55 0905 2317', 1, 0, 1, '2026-11-12 05:02:09', 'Tutor/a', 19, 'Intermedio'),
(17, 2, 'Mónica Herrera López', 2, 'Defensa', '/images/jugadoras/valquirias/jugadora_02.jpg', 1, 'Mónica Herrera López', '55 0866 3643', 'Manuel Gutiérrez Flores', '55 0916 4172', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 21, 'Avanzado'),
(18, 2, 'Itzel García Romero', 3, 'Defensa', '/images/jugadoras/valquirias/jugadora_03.jpg', 1, 'Itzel García Romero', '55 0230 3955', 'Guadalupe García Ruiz', '55 0361 6207', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 21, 'Iniciación'),
(19, 2, 'Claudia Sánchez Rivas', 4, 'Defensa', '/images/jugadoras/valquirias/jugadora_04.jpg', 1, 'Claudia Sánchez Rivas', '55 0645 6356', 'Roberto Torres López', '55 0263 4647', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 23, 'Iniciación'),
(20, 2, 'Jimena Morales Cruz', 5, 'Defensa', '/images/jugadoras/valquirias/jugadora_05.jpg', 1, 'Jimena Morales Cruz', '55 0422 1732', 'Luis Morales Hernández', '55 0175 9559', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 21, 'Intermedio'),
(21, 2, 'Diana Flores Mendoza', 6, 'Medio', '/images/jugadoras/valquirias/jugadora_06.jpg', 1, 'Diana Flores Mendoza', '55 0383 4182', 'Gabriela Flores Jiménez', '55 0426 1547', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 29, 'Intermedio'),
(22, 2, 'Renata Pérez Castillo', 7, 'Medio', '/images/jugadoras/valquirias/jugadora_07.jpg', 1, 'Renata Pérez Castillo', '55 0588 1128', 'Verónica Cruz Ramírez', '55 0748 7752', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 22, 'Intermedio'),
(23, 2, 'Araceli Torres Jiménez', 8, 'Medio', '/images/jugadoras/valquirias/jugadora_08.jpg', 1, 'Araceli Torres Jiménez', '55 0595 8544', 'Alejandra Torres López', '55 0654 2657', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 23, 'Iniciación'),
(24, 2, 'Lucía Ramírez Vega', 10, 'Medio', '/images/jugadoras/valquirias/jugadora_09.jpg', 1, 'Lucía Ramírez Vega', '55 0990 3726', 'María Sánchez Gutiérrez', '55 0921 7691', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 33, 'Intermedio'),
(25, 2, 'Evelyn Reyes Navarro', 9, 'Delantera', '/images/jugadoras/valquirias/jugadora_10.jpg', 1, 'Evelyn Reyes Navarro', '55 0848 2028', 'Leticia Reyes Reyes', '55 0841 4934', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 27, 'Intermedio'),
(26, 2, 'Abril Castro Díaz', 11, 'Delantera', '/images/jugadoras/valquirias/jugadora_11.jpg', 1, 'Abril Castro Díaz', '55 0321 1618', 'Arturo Ramírez Jiménez', '55 0791 7221', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 20, 'Iniciación'),
(27, 2, 'Karina León Aguilar', 12, 'Delantera', '/images/jugadoras/valquirias/jugadora_12.jpg', 1, 'Karina León Aguilar', '55 0758 2895', 'Adriana León García', '55 0681 1397', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 32, 'Intermedio'),
(28, 2, 'Fátima Ríos Hernández', 13, 'Medio', '/images/jugadoras/valquirias/jugadora_13.jpg', 1, 'Fátima Ríos Hernández', '55 0287 4434', 'Silvia Gutiérrez Jiménez', '55 0990 3665', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 26, 'Intermedio'),
(29, 2, 'Verónica Luna Ortiz', 14, 'Defensa', '/images/jugadoras/valquirias/jugadora_14.jpg', 1, 'Verónica Luna Ortiz', '55 0861 8561', 'Carlos Luna Morales', '55 0737 8198', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 28, 'Iniciación'),
(30, 2, 'Natalia Méndez Ruiz', 15, 'Delantera', '/images/jugadoras/valquirias/jugadora_15.jpg', 1, 'Natalia Méndez Ruiz', '55 0706 9609', 'Guadalupe Morales Martínez', '55 0843 2278', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 18, 'Intermedio'),
(31, 3, 'Alejandra Sánchez López', 1, 'Portera', '/images/jugadoras/good-vibes/jugadora_01.jpg', 1, 'Alejandra Sánchez López', '55 0446 6978', 'Manuel Sánchez Flores', '55 0267 4771', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 37, 'Iniciación'),
(32, 3, 'Blanca Andrade Pérez', 2, 'Defensa', '/images/jugadoras/good-vibes/jugadora_02.jpg', 1, 'Blanca Andrade Pérez', '55 0233 4409', 'Teresa Andrade Vázquez', '55 0986 8446', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 23, 'Iniciación'),
(33, 3, 'Carolina Jiménez Ríos', 3, 'Defensa', '/images/jugadoras/good-vibes/jugadora_03.jpg', 1, 'Carolina Jiménez Ríos', '55 0419 4789', 'Adriana Jiménez Morales', '55 0858 4870', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 38, 'Avanzado'),
(34, 3, 'Jessica Morales Vega', 4, 'Defensa', '/images/jugadoras/good-vibes/jugadora_04.jpg', 1, 'Jessica Morales Vega', '55 0710 4484', 'Leticia Morales Ramírez', '55 0708 2070', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 38, 'Intermedio'),
(35, 3, 'Paulina Castro Ruiz', 5, 'Defensa', '/images/jugadoras/good-vibes/jugadora_05.jpg', 1, 'Paulina Castro Ruiz', '55 0762 4397', 'José Castro Ramírez', '55 0475 6748', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 21, 'Intermedio'),
(36, 3, 'Mariana Torres Flores', 6, 'Medio', '/images/jugadoras/good-vibes/jugadora_06.jpg', 1, 'Mariana Torres Flores', '55 0707 6306', 'Rosa Sánchez López', '55 0671 4020', 1, 0, 1, '2026-11-12 05:02:09', 'Tutor/a', 34, 'Intermedio'),
(37, 3, 'Andrea Navarro Cruz', 7, 'Medio', '/images/jugadoras/good-vibes/jugadora_07.jpg', 1, 'Andrea Navarro Cruz', '55 0208 1782', 'Patricia Navarro Torres', '55 0249 8362', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 31, 'Avanzado'),
(38, 3, 'Leslie Ramírez García', 8, 'Medio', '/images/jugadoras/good-vibes/jugadora_08.jpg', 1, 'Leslie Ramírez García', '55 0543 8014', 'José Ramírez Cruz', '55 0786 4681', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 24, 'Avanzado'),
(39, 3, 'Gabriela Mendoza Silva', 10, 'Medio', '/images/jugadoras/good-vibes/jugadora_09.jpg', 1, 'Gabriela Mendoza Silva', '55 0478 1460', 'Leticia Mendoza González', '55 0364 5627', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 34, 'Intermedio'),
(40, 3, 'Valentina Romero Díaz', 9, 'Delantera', '/images/jugadoras/good-vibes/jugadora_10.jpg', 1, 'Valentina Romero Díaz', '55 0635 4802', 'Gabriela Flores Ruiz', '55 0359 4558', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 30, 'Intermedio'),
(41, 3, 'Michelle Reyes Hernández', 11, 'Delantera', '/images/jugadoras/good-vibes/jugadora_11.jpg', 1, 'Michelle Reyes Hernández', '55 0597 8265', 'Patricia Jiménez García', '55 0813 9987', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 28, 'Avanzado'),
(42, 3, 'Brenda Ortiz Luna', 12, 'Delantera', '/images/jugadoras/good-vibes/jugadora_12.jpg', 1, 'Brenda Ortiz Luna', '55 0321 6816', 'María Sánchez Rodríguez', '55 0215 3695', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 22, 'Intermedio'),
(43, 3, 'Fernanda Aguilar León', 13, 'Medio', '/images/jugadoras/good-vibes/jugadora_13.jpg', 1, 'Fernanda Aguilar León', '55 0781 7311', 'María Aguilar Gómez', '55 0850 1839', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 30, 'Intermedio'),
(44, 3, 'Sofía Herrera Méndez', 14, 'Defensa', '/images/jugadoras/good-vibes/jugadora_14.jpg', 1, 'Sofía Herrera Méndez', '55 0573 2554', 'Claudia Ramírez Flores', '55 0283 2936', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 38, 'Iniciación'),
(45, 3, 'Natalia Castillo Rivas', 15, 'Delantera', '/images/jugadoras/good-vibes/jugadora_15.jpg', 1, 'Natalia Castillo Rivas', '55 0797 4867', 'Adriana Castillo López', '55 0666 5085', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 23, 'Intermedio'),
(46, 4, 'Daniela Flores Martínez', 1, 'Portera', '/images/jugadoras/all-stars-gv/jugadora_01.jpg', 1, 'Daniela Flores Martínez', '55 0187 2898', 'María Flores Vázquez', '55 0413 4482', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 36, 'Intermedio'),
(47, 4, 'Paola Ramírez López', 2, 'Defensa', '/images/jugadoras/all-stars-gv/jugadora_02.jpg', 1, 'Paola Ramírez López', '55 0738 2978', 'Leticia Ramírez González', '55 0521 5760', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 33, 'Avanzado'),
(48, 4, 'Karla Mendoza Cruz', 3, 'Defensa', '/images/jugadoras/all-stars-gv/jugadora_03.jpg', 1, 'Karla Mendoza Cruz', '55 0988 6485', 'Sergio Mendoza Sánchez', '55 0362 1351', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 26, 'Intermedio'),
(49, 4, 'Ingrid Santana Moya', 4, 'Defensa', '/images/jugadoras/all-stars-gv/jugadora_04.jpg', 1, 'Ingrid Santana Moya', '55 0746 4852', 'Silvia Santana Martínez', '55 0537 3041', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 34, 'Intermedio'),
(50, 4, 'Ximena Torres García', 5, 'Defensa', '/images/jugadoras/all-stars-gv/jugadora_05.jpg', 1, 'Ximena Torres García', '55 0990 2845', 'Elena Gutiérrez Reyes', '55 0990 2879', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 31, 'Intermedio'),
(51, 4, 'Melissa Jiménez Ríos', 6, 'Medio', '/images/jugadoras/all-stars-gv/jugadora_06.jpg', 1, 'Melissa Jiménez Ríos', '55 0700 6459', 'José Jiménez Vázquez', '55 0160 7073', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 29, 'Avanzado'),
(52, 4, 'Mariana Reyes Silva', 7, 'Medio', '/images/jugadoras/all-stars-gv/jugadora_07.jpg', 1, 'Mariana Reyes Silva', '55 0352 7784', 'Roberto Reyes Morales', '55 0551 1554', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 22, 'Iniciación'),
(53, 4, 'Regina Navarro Pérez', 8, 'Medio', '/images/jugadoras/all-stars-gv/jugadora_08.jpg', 1, 'Regina Navarro Pérez', '55 0421 3180', 'Gabriela Cruz Torres', '55 0550 9431', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 22, 'Intermedio'),
(54, 4, 'Andrea Castillo Vega', 10, 'Medio', '/images/jugadoras/all-stars-gv/jugadora_09.jpg', 1, 'Andrea Castillo Vega', '55 0522 9888', 'Silvia Castillo Reyes', '55 0841 2085', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 28, 'Iniciación'),
(55, 4, 'Valeria Ortiz Hernández', 9, 'Delantera', '/images/jugadoras/all-stars-gv/jugadora_10.jpg', 1, 'Valeria Ortiz Hernández', '55 0393 4871', 'Elena Pérez Cruz', '55 0131 1166', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 37, 'Intermedio'),
(56, 4, 'Sofía León Morales', 11, 'Delantera', '/images/jugadoras/all-stars-gv/jugadora_11.jpg', 1, 'Sofía León Morales', '55 0526 5349', 'Jorge Rodríguez Hernández', '55 0500 5026', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 24, 'Intermedio'),
(57, 4, 'Fernanda Aguilar Ruiz', 12, 'Delantera', '/images/jugadoras/all-stars-gv/jugadora_12.jpg', 1, 'Fernanda Aguilar Ruiz', '55 0998 9293', 'Juan Aguilar Flores', '55 0254 1883', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 23, 'Avanzado'),
(58, 4, 'Lucía Herrera Díaz', 13, 'Medio', '/images/jugadoras/all-stars-gv/jugadora_13.jpg', 1, 'Lucía Herrera Díaz', '55 0883 1465', 'Raúl Reyes García', '55 0517 8096', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 30, 'Avanzado'),
(59, 4, 'Diana Romero Flores', 14, 'Defensa', '/images/jugadoras/all-stars-gv/jugadora_14.jpg', 1, 'Diana Romero Flores', '55 0712 1991', 'Teresa Hernández Gutiérrez', '55 0153 4099', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 34, 'Iniciación'),
(60, 4, 'Natalia Sánchez Luna', 15, 'Delantera', '/images/jugadoras/all-stars-gv/jugadora_15.jpg', 1, 'Natalia Sánchez Luna', '55 0254 2056', 'Eduardo Sánchez Martínez', '55 0385 5352', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 32, 'Intermedio'),
(61, 5, 'Gabriela Martínez Cruz', 1, 'Portera', '/images/jugadoras/tbd-united/jugadora_01.jpg', 1, 'Gabriela Martínez Cruz', '55 0648 6881', 'Rosa Pérez Flores', '55 0410 7712', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 22, 'Iniciación'),
(62, 5, 'Fernanda López Ríos', 2, 'Defensa', '/images/jugadoras/tbd-united/jugadora_02.jpg', 1, 'Fernanda López Ríos', '55 0326 7969', 'José Reyes Flores', '55 0107 2272', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 29, 'Intermedio'),
(63, 5, 'Alejandra Torres Silva', 3, 'Defensa', '/images/jugadoras/tbd-united/jugadora_03.jpg', 1, 'Alejandra Torres Silva', '55 0276 8754', 'María Torres Hernández', '55 0436 8336', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 25, 'Intermedio'),
(64, 5, 'Daniela Pérez Mendoza', 4, 'Defensa', '/images/jugadoras/tbd-united/jugadora_04.jpg', 1, 'Daniela Pérez Mendoza', '55 0654 3635', 'Claudia Pérez Martínez', '55 0824 2325', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 23, 'Avanzado'),
(65, 5, 'Karina Romero Vega', 5, 'Defensa', '/images/jugadoras/tbd-united/jugadora_05.jpg', 1, 'Karina Romero Vega', '55 0577 1717', 'Arturo Romero Hernández', '55 0331 2586', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 27, 'Avanzado'),
(66, 5, 'Valeria Sánchez Ruiz', 6, 'Medio', '/images/jugadoras/tbd-united/jugadora_06.jpg', 1, 'Valeria Sánchez Ruiz', '55 0206 2390', 'Sergio Sánchez Torres', '55 0137 1277', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 21, 'Intermedio'),
(67, 5, 'Mónica Castillo Flores', 7, 'Medio', '/images/jugadoras/tbd-united/jugadora_07.jpg', 1, 'Mónica Castillo Flores', '55 0821 8719', 'Alejandra Castillo Rodríguez', '55 0691 4198', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 31, 'Intermedio'),
(68, 5, 'Itzel Navarro Hernández', 8, 'Medio', '/images/jugadoras/tbd-united/jugadora_08.jpg', 1, 'Itzel Navarro Hernández', '55 0640 9565', 'Verónica Navarro Pérez', '55 0728 1932', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 37, 'Avanzado'),
(69, 5, 'Paola Aguilar Díaz', 10, 'Medio', '/images/jugadoras/tbd-united/jugadora_09.jpg', 1, 'Paola Aguilar Díaz', '55 0777 8583', 'Raúl Aguilar Rodríguez', '55 0891 8110', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 27, 'Intermedio'),
(70, 5, 'Regina Morales León', 9, 'Delantera', '/images/jugadoras/tbd-united/jugadora_10.jpg', 1, 'Regina Morales León', '55 0144 3487', 'Norma Morales Torres', '55 0625 4711', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 27, 'Intermedio'),
(71, 5, 'Jimena Reyes Ortiz', 11, 'Delantera', '/images/jugadoras/tbd-united/jugadora_11.jpg', 1, 'Jimena Reyes Ortiz', '55 0971 3333', 'Elena Ramírez Ramírez', '55 0830 8227', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 23, 'Intermedio'),
(72, 5, 'Andrea García Luna', 12, 'Delantera', '/images/jugadoras/tbd-united/jugadora_12.jpg', 1, 'Andrea García Luna', '55 0215 4359', 'María García González', '55 0523 5628', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 25, 'Intermedio'),
(73, 5, 'Laura Méndez Castro', 13, 'Medio', '/images/jugadoras/tbd-united/jugadora_13.jpg', 1, 'Laura Méndez Castro', '55 0887 3095', 'Ricardo Gómez García', '55 0383 9641', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 30, 'Intermedio'),
(74, 5, 'Evelyn Ríos Jiménez', 14, 'Defensa', '/images/jugadoras/tbd-united/jugadora_14.jpg', 1, 'Evelyn Ríos Jiménez', '55 0215 9965', 'Adriana Rodríguez Gómez', '55 0943 8333', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 26, 'Intermedio'),
(75, 5, 'Ximena Herrera Ramírez', 15, 'Delantera', '/images/jugadoras/tbd-united/jugadora_15.jpg', 1, 'Ximena Herrera Ramírez', '55 0663 5652', 'Carlos Herrera Rodríguez', '55 0413 2112', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 37, 'Avanzado'),
(76, 6, 'Claudia Ramírez Flores', 1, 'Portera', '/images/jugadoras/unknown/jugadora_01.jpg', 1, 'Claudia Ramírez Flores', '55 0207 5573', 'Jorge Ruiz Pérez', '55 0627 1732', 1, 0, 1, '2026-11-12 05:02:09', 'Tutor/a', 22, 'Intermedio'),
(77, 6, 'Natalia Pérez López', 2, 'Defensa', '/images/jugadoras/unknown/jugadora_02.jpg', 1, 'Natalia Pérez López', '55 0395 6945', 'Claudia Pérez Ramírez', '55 0327 1471', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 37, 'Iniciación'),
(78, 6, 'Melissa Torres Cruz', 3, 'Defensa', '/images/jugadoras/unknown/jugadora_03.jpg', 1, 'Melissa Torres Cruz', '55 0438 9503', 'Roberto Rodríguez Díaz', '55 0721 5504', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 30, 'Intermedio'),
(79, 6, 'Diana Sánchez Vega', 4, 'Defensa', '/images/jugadoras/unknown/jugadora_04.jpg', 1, 'Diana Sánchez Vega', '55 0897 4677', 'Miguel Sánchez Jiménez', '55 0805 7779', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 28, 'Intermedio'),
(80, 6, 'Abril Mendoza Ruiz', 5, 'Defensa', '/images/jugadoras/unknown/jugadora_05.jpg', 1, 'Abril Mendoza Ruiz', '55 0434 9955', 'Norma Martínez Gómez', '55 0259 6164', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 23, 'Iniciación'),
(81, 6, 'Valentina García Ríos', 6, 'Medio', '/images/jugadoras/unknown/jugadora_06.jpg', 1, 'Valentina García Ríos', '55 0159 2291', 'Elena Hernández Díaz', '55 0462 1077', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 24, 'Intermedio'),
(82, 6, 'Jessica Navarro Silva', 7, 'Medio', '/images/jugadoras/unknown/jugadora_07.jpg', 1, 'Jessica Navarro Silva', '55 0600 4612', 'Teresa Navarro Sánchez', '55 0458 8520', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 27, 'Iniciación'),
(83, 6, 'Fátima Romero Díaz', 8, 'Medio', '/images/jugadoras/unknown/jugadora_08.jpg', 1, 'Fátima Romero Díaz', '55 0244 4518', 'Roberto Rodríguez Morales', '55 0927 8220', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 37, 'Intermedio'),
(84, 6, 'Mariana Ortiz Hernández', 10, 'Medio', '/images/jugadoras/unknown/jugadora_09.jpg', 1, 'Mariana Ortiz Hernández', '55 0937 1407', 'Raúl Ortiz Gutiérrez', '55 0487 9439', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 28, 'Intermedio'),
(85, 6, 'Karla Castillo Morales', 9, 'Delantera', '/images/jugadoras/unknown/jugadora_10.jpg', 1, 'Karla Castillo Morales', '55 0675 1649', 'Juan Vázquez Ramírez', '55 0885 3340', 1, 0, 1, '2026-11-12 05:02:09', 'Tutor/a', 22, 'Avanzado'),
(86, 6, 'Paola Herrera León', 11, 'Delantera', '/images/jugadoras/unknown/jugadora_11.jpg', 1, 'Paola Herrera León', '55 0389 5269', 'Luis Pérez Vázquez', '55 0837 2139', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 32, 'Avanzado'),
(87, 6, 'Renata Aguilar Méndez', 12, 'Delantera', '/images/jugadoras/unknown/jugadora_12.jpg', 1, 'Renata Aguilar Méndez', '55 0653 5666', 'Adriana Aguilar Gutiérrez', '55 0568 5273', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 20, 'Intermedio'),
(88, 6, 'Sofía Jiménez Luna', 13, 'Medio', '/images/jugadoras/unknown/jugadora_13.jpg', 1, 'Sofía Jiménez Luna', '55 0379 5026', 'Manuel Jiménez Díaz', '55 0493 9358', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 23, 'Intermedio'),
(89, 6, 'Andrea Flores Castro', 14, 'Defensa', '/images/jugadoras/unknown/jugadora_14.jpg', 1, 'Andrea Flores Castro', '55 0375 7809', 'Verónica Flores Torres', '55 0932 8013', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 34, 'Iniciación'),
(90, 6, 'Verónica Reyes Martínez', 15, 'Delantera', '/images/jugadoras/unknown/jugadora_15.jpg', 1, 'Verónica Reyes Martínez', '55 0418 2063', 'Claudia Reyes Ruiz', '55 0696 5904', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 35, 'Iniciación'),
(91, 7, 'Jessica Aguilar Torres', 1, 'Portera', '/images/jugadoras/fc-lionesses/jugadora_01.jpg', 1, 'Jessica Aguilar Torres', '55 0161 5858', 'Arturo Aguilar Torres', '55 0779 5537', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 25, 'Intermedio'),
(92, 7, 'Fernanda López García', 2, 'Defensa', '/images/jugadoras/fc-lionesses/jugadora_02.jpg', 1, 'Fernanda López García', '55 0306 6643', 'Laura López Rodríguez', '55 0805 1599', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 25, 'Iniciación'),
(93, 7, 'Mariana Castillo Ruiz', 3, 'Defensa', '/images/jugadoras/fc-lionesses/jugadora_03.jpg', 1, 'Mariana Castillo Ruiz', '55 0180 9015', 'Carlos Castillo Rodríguez', '55 0319 9027', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 26, 'Avanzado'),
(94, 7, 'Daniela Romero Cruz', 4, 'Defensa', '/images/jugadoras/fc-lionesses/jugadora_04.jpg', 1, 'Daniela Romero Cruz', '55 0602 9432', 'Carlos Romero García', '55 0806 4798', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 26, 'Iniciación'),
(95, 7, 'Karla Sánchez Vega', 5, 'Defensa', '/images/jugadoras/fc-lionesses/jugadora_05.jpg', 1, 'Karla Sánchez Vega', '55 0713 5379', 'Elena Sánchez Jiménez', '55 0194 4015', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 26, 'Avanzado'),
(96, 7, 'Valeria Martínez Flores', 6, 'Medio', '/images/jugadoras/fc-lionesses/jugadora_06.jpg', 1, 'Valeria Martínez Flores', '55 0892 3435', 'Luis Martínez Martínez', '55 0367 9313', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 33, 'Intermedio'),
(97, 7, 'Alejandra Mendoza Díaz', 7, 'Medio', '/images/jugadoras/fc-lionesses/jugadora_07.jpg', 1, 'Alejandra Mendoza Díaz', '55 0954 6375', 'Manuel Vázquez González', '55 0943 9998', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 25, 'Intermedio'),
(98, 7, 'Ximena Ramírez Ortiz', 8, 'Medio', '/images/jugadoras/fc-lionesses/jugadora_08.jpg', 1, 'Ximena Ramírez Ortiz', '55 0140 1461', 'Elena Ramírez Ruiz', '55 0140 4160', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 31, 'Intermedio'),
(99, 7, 'Natalia Herrera Silva', 10, 'Medio', '/images/jugadoras/fc-lionesses/jugadora_09.jpg', 1, 'Natalia Herrera Silva', '55 0592 4447', 'Norma Vázquez Torres', '55 0696 2043', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 32, 'Iniciación'),
(100, 7, 'Paola Reyes Luna', 9, 'Delantera', '/images/jugadoras/fc-lionesses/jugadora_10.jpg', 1, 'Paola Reyes Luna', '55 0888 6385', 'Roberto Flores García', '55 0851 2059', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 38, 'Intermedio'),
(101, 7, 'Regina Jiménez Ríos', 11, 'Delantera', '/images/jugadoras/fc-lionesses/jugadora_11.jpg', 1, 'Regina Jiménez Ríos', '55 0777 8910', 'Ricardo Martínez Gutiérrez', '55 0660 6793', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 26, 'Iniciación'),
(102, 7, 'Gabriela Navarro León', 12, 'Delantera', '/images/jugadoras/fc-lionesses/jugadora_12.jpg', 1, 'Gabriela Navarro León', '55 0147 1898', 'Ricardo Sánchez López', '55 0222 9855', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 25, 'Avanzado'),
(103, 7, 'Lucía Pérez Morales', 13, 'Medio', '/images/jugadoras/fc-lionesses/jugadora_13.jpg', 1, 'Lucía Pérez Morales', '55 0506 6391', 'Gabriela Pérez Flores', '55 0888 2318', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 18, 'Avanzado'),
(104, 7, 'Evelyn Torres Hernández', 14, 'Defensa', '/images/jugadoras/fc-lionesses/jugadora_14.jpg', 1, 'Evelyn Torres Hernández', '55 0840 1323', 'Jorge Torres Reyes', '55 0442 9064', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 18, 'Intermedio'),
(105, 7, 'Mónica Flores Castro', 15, 'Delantera', '/images/jugadoras/fc-lionesses/jugadora_15.jpg', 1, 'Mónica Flores Castro', '55 0316 2421', 'José Flores Gutiérrez', '55 0910 7410', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 25, 'Iniciación'),
(106, 8, 'Andrea Morales Ríos', 1, 'Portera', '/images/jugadoras/bandidas-fc/jugadora_01.jpg', 1, 'Andrea Morales Ríos', '55 0413 6077', 'Adriana Morales García', '55 0472 1974', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 33, 'Iniciación'),
(107, 8, 'Esmeralda Sosa Martínez', 2, 'Defensa', '/images/jugadoras/bandidas-fc/jugadora_02.jpg', 1, 'Esmeralda Sosa Martínez', '55 0317 9247', 'Luis Sosa Sánchez', '55 0756 4032', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 24, 'Avanzado'),
(108, 8, 'Paulina García López', 3, 'Defensa', '/images/jugadoras/bandidas-fc/jugadora_03.jpg', 1, 'Paulina García López', '55 0980 9657', 'Jorge Torres García', '55 0373 7745', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 28, 'Intermedio'),
(109, 8, 'Diana Reyes Cruz', 4, 'Defensa', '/images/jugadoras/bandidas-fc/jugadora_04.jpg', 1, 'Diana Reyes Cruz', '55 0940 8794', 'Gabriela Reyes Vázquez', '55 0594 7274', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 23, 'Intermedio'),
(110, 8, 'Jimena Navarro Vega', 5, 'Defensa', '/images/jugadoras/bandidas-fc/jugadora_05.jpg', 1, 'Jimena Navarro Vega', '55 0722 2929', 'Jorge Navarro Gómez', '55 0118 7157', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 21, 'Intermedio'),
(111, 8, 'Karina Torres Silva', 6, 'Medio', '/images/jugadoras/bandidas-fc/jugadora_06.jpg', 1, 'Karina Torres Silva', '55 0106 4089', 'Carlos Torres Pérez', '55 0900 8248', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 19, 'Intermedio'),
(112, 8, 'Fernanda Castillo Ruiz', 7, 'Medio', '/images/jugadoras/bandidas-fc/jugadora_07.jpg', 1, 'Fernanda Castillo Ruiz', '55 0649 4052', 'Elena Martínez Torres', '55 0426 5857', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 19, 'Iniciación'),
(113, 8, 'Valeria Mendoza Flores', 8, 'Medio', '/images/jugadoras/bandidas-fc/jugadora_08.jpg', 1, 'Valeria Mendoza Flores', '55 0954 1137', 'Raúl Cruz García', '55 0848 9137', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 29, 'Intermedio'),
(114, 8, 'Brenda Ramírez Díaz', 10, 'Medio', '/images/jugadoras/bandidas-fc/jugadora_09.jpg', 1, 'Brenda Ramírez Díaz', '55 0201 1576', 'Arturo Ramírez Reyes', '55 0730 7378', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 33, 'Avanzado'),
(115, 8, 'Sofía Aguilar Hernández', 9, 'Delantera', '/images/jugadoras/bandidas-fc/jugadora_10.jpg', 1, 'Sofía Aguilar Hernández', '55 0293 8160', 'José Aguilar Ramírez', '55 0630 2492', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 27, 'Iniciación'),
(116, 8, 'Mariana Pérez León', 11, 'Delantera', '/images/jugadoras/bandidas-fc/jugadora_11.jpg', 1, 'Mariana Pérez León', '55 0236 4982', 'Elena González López', '55 0161 5818', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 38, 'Avanzado'),
(117, 8, 'Regina Herrera Ortiz', 12, 'Delantera', '/images/jugadoras/bandidas-fc/jugadora_12.jpg', 1, 'Regina Herrera Ortiz', '55 0467 7321', 'Carlos Ramírez Díaz', '55 0419 3193', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 19, 'Intermedio'),
(118, 8, 'Melissa Jiménez Luna', 13, 'Medio', '/images/jugadoras/bandidas-fc/jugadora_13.jpg', 1, 'Melissa Jiménez Luna', '55 0546 5796', 'Rosa Díaz Gómez', '55 0407 8201', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 38, 'Iniciación'),
(119, 8, 'Claudia Romero Castro', 14, 'Defensa', '/images/jugadoras/bandidas-fc/jugadora_14.jpg', 1, 'Claudia Romero Castro', '55 0696 1287', 'Fernando Romero Pérez', '55 0727 5012', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 26, 'Intermedio'),
(120, 8, 'Natalia Sánchez Méndez', 15, 'Delantera', '/images/jugadoras/bandidas-fc/jugadora_15.jpg', 1, 'Natalia Sánchez Méndez', '55 0890 3536', 'María Sánchez Vázquez', '55 0333 9033', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 28, 'Iniciación'),
(121, 9, 'Sofía Gallegos Hernández', 1, 'Portera', '/images/jugadoras/real-madrid/jugadora_01.jpg', 1, 'Sofía Gallegos Hernández', '55 0987 2075', 'Patricia Gallegos Pérez', '55 0417 2402', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 37, 'Avanzado'),
(122, 9, 'Debora Gallegos Ruiz', 2, 'Defensa', '/images/jugadoras/real-madrid/jugadora_02.jpg', 1, 'Debora Gallegos Ruiz', '55 0677 2541', 'Guadalupe Pérez Torres', '55 0869 2960', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 25, 'Intermedio'),
(123, 9, 'Valeria Martínez Cruz', 3, 'Defensa', '/images/jugadoras/real-madrid/jugadora_03.jpg', 1, 'Valeria Martínez Cruz', '55 0762 1281', 'Teresa Flores Gutiérrez', '55 0373 9846', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 36, 'Avanzado'),
(124, 9, 'Mariana López Vega', 4, 'Defensa', '/images/jugadoras/real-madrid/jugadora_04.jpg', 1, 'Mariana López Vega', '55 0934 9593', 'Teresa López Flores', '55 0660 5995', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 36, 'Iniciación'),
(125, 9, 'Fernanda Torres Silva', 5, 'Defensa', '/images/jugadoras/real-madrid/jugadora_05.jpg', 1, 'Fernanda Torres Silva', '55 0753 8155', 'José Morales Morales', '55 0185 1221', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 30, 'Intermedio'),
(126, 9, 'Daniela Castillo Ríos', 6, 'Medio', '/images/jugadoras/real-madrid/jugadora_06.jpg', 1, 'Daniela Castillo Ríos', '55 0652 1877', 'Rosa Sánchez Hernández', '55 0471 3644', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 34, 'Iniciación'),
(127, 9, 'Andrea Reyes Flores', 7, 'Medio', '/images/jugadoras/real-madrid/jugadora_07.jpg', 1, 'Andrea Reyes Flores', '55 0665 4286', 'José Reyes Gómez', '55 0420 2071', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 37, 'Intermedio'),
(128, 9, 'Paola Navarro Díaz', 8, 'Medio', '/images/jugadoras/real-madrid/jugadora_08.jpg', 1, 'Paola Navarro Díaz', '55 0709 3209', 'Ricardo Hernández Jiménez', '55 0293 6957', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 31, 'Intermedio'),
(129, 9, 'Karla Jiménez Morales', 10, 'Medio', '/images/jugadoras/real-madrid/jugadora_09.jpg', 1, 'Karla Jiménez Morales', '55 0183 3182', 'Luis Martínez Cruz', '55 0121 4103', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 21, 'Intermedio'),
(130, 9, 'Ximena Mendoza León', 9, 'Delantera', '/images/jugadoras/real-madrid/jugadora_10.jpg', 1, 'Ximena Mendoza León', '55 0784 9134', 'Patricia Sánchez Díaz', '55 0556 8680', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 26, 'Intermedio'),
(131, 9, 'Regina Sánchez Ortiz', 11, 'Delantera', '/images/jugadoras/real-madrid/jugadora_11.jpg', 1, 'Regina Sánchez Ortiz', '55 0919 3509', 'Claudia Sánchez Flores', '55 0558 9231', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 26, 'Intermedio'),
(132, 9, 'Gabriela Herrera Luna', 12, 'Delantera', '/images/jugadoras/real-madrid/jugadora_12.jpg', 1, 'Gabriela Herrera Luna', '55 0428 6049', 'Silvia Herrera Díaz', '55 0254 8650', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 31, 'Avanzado'),
(133, 9, 'Melissa Ramírez Castro', 13, 'Medio', '/images/jugadoras/real-madrid/jugadora_13.jpg', 1, 'Melissa Ramírez Castro', '55 0269 7999', 'Javier Ramírez Rodríguez', '55 0480 2321', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 18, 'Iniciación'),
(134, 9, 'Lucía Aguilar Pérez', 14, 'Defensa', '/images/jugadoras/real-madrid/jugadora_14.jpg', 1, 'Lucía Aguilar Pérez', '55 0287 6592', 'Miguel Aguilar González', '55 0519 6374', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 38, 'Avanzado'),
(135, 9, 'Natalia Romero García', 15, 'Delantera', '/images/jugadoras/real-madrid/jugadora_15.jpg', 1, 'Natalia Romero García', '55 0821 3013', 'Verónica Romero Vázquez', '55 0942 4071', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 28, 'Avanzado'),
(136, 10, 'Renata Flores Martínez', 1, 'Portera', '/images/jugadoras/fenix-fc/jugadora_01.jpg', 1, 'Renata Flores Martínez', '55 0787 3870', 'Elena Flores Ramírez', '55 0123 1966', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 20, 'Intermedio'),
(137, 10, 'Alejandra Cruz López', 2, 'Defensa', '/images/jugadoras/fenix-fc/jugadora_02.jpg', 1, 'Alejandra Cruz López', '55 0839 7512', 'Luis Cruz García', '55 0114 2382', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 22, 'Intermedio'),
(138, 10, 'Karina Ríos Hernández', 3, 'Defensa', '/images/jugadoras/fenix-fc/jugadora_03.jpg', 1, 'Karina Ríos Hernández', '55 0657 9170', 'Carlos Ríos Hernández', '55 0998 4471', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 31, 'Avanzado'),
(139, 10, 'Daniela Vega Torres', 4, 'Defensa', '/images/jugadoras/fenix-fc/jugadora_04.jpg', 1, 'Daniela Vega Torres', '55 0373 3863', 'Adriana Cruz Gutiérrez', '55 0779 3059', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 31, 'Intermedio'),
(140, 10, 'Fernanda Silva Morales', 5, 'Defensa', '/images/jugadoras/fenix-fc/jugadora_05.jpg', 1, 'Fernanda Silva Morales', '55 0983 1250', 'Guadalupe Silva Gutiérrez', '55 0425 7342', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 34, 'Avanzado'),
(141, 10, 'Valeria Ortiz Ramírez', 6, 'Medio', '/images/jugadoras/fenix-fc/jugadora_06.jpg', 1, 'Valeria Ortiz Ramírez', '55 0895 5981', 'Luis Ortiz González', '55 0939 8953', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 28, 'Avanzado'),
(142, 10, 'Mariana León García', 7, 'Medio', '/images/jugadoras/fenix-fc/jugadora_07.jpg', 1, 'Mariana León García', '55 0357 8875', 'Patricia León Martínez', '55 0944 4821', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 27, 'Intermedio'),
(143, 10, 'Andrea Luna Pérez', 8, 'Medio', '/images/jugadoras/fenix-fc/jugadora_08.jpg', 1, 'Andrea Luna Pérez', '55 0667 8818', 'Claudia Luna Cruz', '55 0775 9188', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 23, 'Iniciación'),
(144, 10, 'Melissa Castro Jiménez', 10, 'Medio', '/images/jugadoras/fenix-fc/jugadora_09.jpg', 1, 'Melissa Castro Jiménez', '55 0518 2656', 'Adriana Castro Gutiérrez', '55 0903 9919', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 33, 'Intermedio'),
(145, 10, 'Paola Díaz Romero', 9, 'Delantera', '/images/jugadoras/fenix-fc/jugadora_10.jpg', 1, 'Paola Díaz Romero', '55 0430 9565', 'Fernando González Gutiérrez', '55 0328 6640', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 24, 'Iniciación'),
(146, 10, 'Natalia Flores Sánchez', 11, 'Delantera', '/images/jugadoras/fenix-fc/jugadora_11.jpg', 1, 'Natalia Flores Sánchez', '55 0320 5507', 'Roberto Jiménez Torres', '55 0729 3668', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 18, 'Avanzado'),
(147, 10, 'Jimena Herrera Mendoza', 12, 'Delantera', '/images/jugadoras/fenix-fc/jugadora_12.jpg', 1, 'Jimena Herrera Mendoza', '55 0128 9735', 'Gabriela Herrera Sánchez', '55 0180 2771', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 33, 'Avanzado'),
(148, 10, 'Claudia Reyes Navarro', 13, 'Medio', '/images/jugadoras/fenix-fc/jugadora_13.jpg', 1, 'Claudia Reyes Navarro', '55 0255 9630', 'Gabriela Reyes Vázquez', '55 0556 4508', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 19, 'Intermedio'),
(149, 10, 'Sofía Torres Aguilar', 14, 'Defensa', '/images/jugadoras/fenix-fc/jugadora_14.jpg', 1, 'Sofía Torres Aguilar', '55 0741 2691', 'Claudia Torres Jiménez', '55 0809 4441', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 26, 'Iniciación'),
(150, 10, 'Evelyn Martínez Ruiz', 15, 'Delantera', '/images/jugadoras/fenix-fc/jugadora_15.jpg', 1, 'Evelyn Martínez Ruiz', '55 0914 8857', 'Arturo Martínez Pérez', '55 0224 7933', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 31, 'Iniciación'),
(151, 11, 'Thalia Aguilera González', 1, 'Portera', '/images/jugadoras/lobas-mexico/jugadora_01.jpg', 1, 'Thalia Aguilera González', '55 0342 6696', 'Elena Aguilera Cruz', '55 0234 1267', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 27, 'Intermedio'),
(152, 11, 'Olivia Pineda Martínez', 2, 'Defensa', '/images/jugadoras/lobas-mexico/jugadora_02.jpg', 1, 'Olivia Pineda Martínez', '55 0105 8926', 'Carlos Rodríguez Hernández', '55 0773 4469', 1, 0, 1, '2026-11-12 05:02:09', 'Tutor/a', 19, 'Intermedio'),
(153, 11, 'Britani García López', 3, 'Defensa', '/images/jugadoras/lobas-mexico/jugadora_03.jpg', 1, 'Britani García López', '55 0814 7965', 'Verónica García Reyes', '55 0451 6613', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 18, 'Avanzado'),
(154, 11, 'Mariana Sánchez Cruz', 4, 'Defensa', '/images/jugadoras/lobas-mexico/jugadora_04.jpg', 1, 'Mariana Sánchez Cruz', '55 0947 7739', 'Guadalupe Vázquez Ruiz', '55 0783 4697', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 37, 'Avanzado'),
(155, 11, 'Fernanda Reyes Flores', 5, 'Defensa', '/images/jugadoras/lobas-mexico/jugadora_05.jpg', 1, 'Fernanda Reyes Flores', '55 0135 1948', 'Eduardo Reyes Ruiz', '55 0582 4478', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 20, 'Intermedio'),
(156, 11, 'Valeria Torres Mendoza', 6, 'Medio', '/images/jugadoras/lobas-mexico/jugadora_06.jpg', 1, 'Valeria Torres Mendoza', '55 0339 2757', 'Carlos Torres Martínez', '55 0974 8117', 1, 0, 1, '2026-11-12 05:02:09', 'Hermana/o', 26, 'Intermedio'),
(157, 11, 'Karla Jiménez Ruiz', 7, 'Medio', '/images/jugadoras/lobas-mexico/jugadora_07.jpg', 1, 'Karla Jiménez Ruiz', '55 0766 5778', 'Javier Jiménez Morales', '55 0983 4499', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 20, 'Avanzado'),
(158, 11, 'Andrea Ramírez Silva', 8, 'Medio', '/images/jugadoras/lobas-mexico/jugadora_08.jpg', 1, 'Andrea Ramírez Silva', '55 0458 5009', 'Roberto Díaz Sánchez', '55 0529 5247', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 18, 'Intermedio'),
(159, 11, 'Daniela Navarro Ortiz', 10, 'Medio', '/images/jugadoras/lobas-mexico/jugadora_09.jpg', 1, 'Daniela Navarro Ortiz', '55 0673 8494', 'Arturo Morales Gutiérrez', '55 0526 7792', 1, 0, 1, '2026-11-12 05:02:09', 'Amiga/o', 27, 'Intermedio'),
(160, 11, 'Regina Castillo Vega', 9, 'Delantera', '/images/jugadoras/lobas-mexico/jugadora_10.jpg', 1, 'Regina Castillo Vega', '55 0815 4974', 'Leticia Rodríguez Jiménez', '55 0566 5233', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 34, 'Intermedio'),
(161, 11, 'Paola Herrera Díaz', 11, 'Delantera', '/images/jugadoras/lobas-mexico/jugadora_11.jpg', 1, 'Paola Herrera Díaz', '55 0428 3946', 'Leticia Reyes Sánchez', '55 0400 8760', 1, 0, 1, '2026-11-12 05:02:09', 'Pareja', 19, 'Intermedio'),
(162, 11, 'Ximena Morales León', 12, 'Delantera', '/images/jugadoras/lobas-mexico/jugadora_12.jpg', 1, 'Ximena Morales León', '55 0883 5449', 'Carlos Morales Cruz', '55 0193 5106', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 28, 'Intermedio'),
(163, 11, 'Gabriela Flores Ríos', 13, 'Medio', '/images/jugadoras/lobas-mexico/jugadora_13.jpg', 1, 'Gabriela Flores Ríos', '55 0912 8078', 'Gabriela Flores González', '55 0557 3911', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 37, 'Iniciación'),
(164, 11, 'Lucía Pérez Castro', 14, 'Defensa', '/images/jugadoras/lobas-mexico/jugadora_14.jpg', 1, 'Lucía Pérez Castro', '55 0950 2407', 'Manuel Pérez Pérez', '55 0338 6718', 1, 0, 1, '2026-11-12 05:02:09', 'Padre', 26, 'Iniciación'),
(165, 11, 'Natalia Romero Luna', 15, 'Delantera', '/images/jugadoras/lobas-mexico/jugadora_15.jpg', 1, 'Natalia Romero Luna', '55 0676 2767', 'Adriana Romero López', '55 0751 4791', 1, 0, 1, '2026-11-12 05:02:09', 'Madre', 22, 'Intermedio');

-- --------------------------------------------------------

--
-- Table structure for table `jugadoras_datos_medicos`
-- Datos de salud (datos personales sensibles). Solo los consulta la Directora.
--

CREATE TABLE `jugadoras_datos_medicos` (
  `jugadora_id` int(11) NOT NULL,
  `tipo_sangre` enum('O+','O-','A+','A-','B+','B-','AB+','AB-','Desconocido') NOT NULL DEFAULT 'Desconocido',
  `alergias_condiciones` text DEFAULT NULL,
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jugadoras_datos_medicos`
-- Datos de salud ficticios para la demo
--

INSERT INTO `jugadoras_datos_medicos` (`jugadora_id`, `tipo_sangre`, `alergias_condiciones`) VALUES
(1, 'O+', NULL),
(2, 'O+', NULL),
(3, 'O+', NULL),
(4, 'A+', NULL),
(5, 'O+', NULL),
(6, 'O+', NULL),
(7, 'O+', NULL),
(8, 'O+', NULL),
(9, 'O+', NULL),
(10, 'O+', NULL),
(11, 'O+', NULL),
(12, 'O+', NULL),
(13, 'O+', NULL),
(14, 'A+', NULL),
(15, 'B+', NULL),
(16, 'A+', NULL),
(17, 'O+', NULL),
(18, 'O+', NULL),
(19, 'A+', NULL),
(20, 'O+', NULL),
(21, 'O+', NULL),
(22, 'O+', NULL),
(23, 'A+', NULL),
(24, 'O+', 'Alergia al polen'),
(25, 'O+', NULL),
(26, 'A+', 'Alergia a la aspirina'),
(27, 'A+', NULL),
(28, 'O+', 'Alergia al polen'),
(29, 'O+', NULL),
(30, 'O+', NULL),
(31, 'O+', NULL),
(32, 'A+', NULL),
(33, 'B+', NULL),
(34, 'O-', 'Asma leve (usa inhalador)'),
(35, 'O+', NULL),
(36, 'O+', NULL),
(37, 'A+', NULL),
(38, 'O-', NULL),
(39, 'B+', NULL),
(40, 'O+', NULL),
(41, 'O+', NULL),
(42, 'A-', NULL),
(43, 'O-', NULL),
(44, 'AB+', NULL),
(45, 'A+', 'Asma leve (usa inhalador)'),
(46, 'O+', NULL),
(47, 'A+', NULL),
(48, 'O+', NULL),
(49, 'A+', NULL),
(50, 'O+', 'Alergia a la aspirina'),
(51, 'A+', NULL),
(52, 'O+', NULL),
(53, 'O+', 'Alergia a los mariscos'),
(54, 'B-', NULL),
(55, 'A+', NULL),
(56, 'O+', NULL),
(57, 'O-', NULL),
(58, 'O+', NULL),
(59, 'O+', NULL),
(60, 'O+', 'Asma leve (usa inhalador)'),
(61, 'O+', NULL),
(62, 'O+', NULL),
(63, 'AB+', 'Asma leve (usa inhalador)'),
(64, 'O+', NULL),
(65, 'O+', NULL),
(66, 'A+', NULL),
(67, 'O+', NULL),
(68, 'O+', 'Esguince de tobillo previo (usa vendaje)'),
(69, 'O+', NULL),
(70, 'O+', NULL),
(71, 'O+', NULL),
(72, 'B+', NULL),
(73, 'A+', NULL),
(74, 'A+', NULL),
(75, 'O+', 'Alergia a los mariscos'),
(76, 'A+', NULL),
(77, 'O+', NULL),
(78, 'A+', NULL),
(79, 'O+', NULL),
(80, 'B+', NULL),
(81, 'O+', NULL),
(82, 'A+', NULL),
(83, 'O+', NULL),
(84, 'O+', NULL),
(85, 'A+', NULL),
(86, 'O+', 'Rinitis alérgica'),
(87, 'A+', NULL),
(88, 'AB+', NULL),
(89, 'A+', NULL),
(90, 'O+', NULL),
(91, 'O+', NULL),
(92, 'O+', NULL),
(93, 'O+', NULL),
(94, 'O+', NULL),
(95, 'A+', NULL),
(96, 'B+', NULL),
(97, 'A+', NULL),
(98, 'O+', NULL),
(99, 'O+', NULL),
(100, 'A+', NULL),
(101, 'O+', NULL),
(102, 'A+', NULL),
(103, 'A+', NULL),
(104, 'O+', NULL),
(105, 'O+', NULL),
(106, 'AB+', NULL),
(107, 'O+', NULL),
(108, 'O+', 'Alergia a los mariscos'),
(109, 'O+', NULL),
(110, 'O+', NULL),
(111, 'O+', 'Alergia a la aspirina'),
(112, 'A+', 'Esguince de tobillo previo (usa vendaje)'),
(113, 'B+', NULL),
(114, 'A+', NULL),
(115, 'A+', NULL),
(116, 'O+', NULL),
(117, 'O+', NULL),
(118, 'B+', NULL),
(119, 'O+', NULL),
(120, 'O+', NULL),
(121, 'O+', 'Alergia a la aspirina'),
(122, 'B+', NULL),
(123, 'B+', NULL),
(124, 'B-', 'Alergia a la penicilina'),
(125, 'O+', NULL),
(126, 'AB+', NULL),
(127, 'O+', NULL),
(128, 'O+', NULL),
(129, 'AB+', NULL),
(130, 'A+', NULL),
(131, 'O+', NULL),
(132, 'O+', NULL),
(133, 'O+', NULL),
(134, 'O+', NULL),
(135, 'O+', NULL),
(136, 'O+', NULL),
(137, 'O+', NULL),
(138, 'O+', NULL),
(139, 'B+', NULL),
(140, 'O+', NULL),
(141, 'O+', NULL),
(142, 'B+', NULL),
(143, 'A+', NULL),
(144, 'O+', 'Alergia a la aspirina'),
(145, 'B+', NULL),
(146, 'A+', NULL),
(147, 'O+', 'Rinitis alérgica'),
(148, 'O+', NULL),
(149, 'A+', NULL),
(150, 'A+', NULL),
(151, 'O-', NULL),
(152, 'A+', NULL),
(153, 'O+', NULL),
(154, 'O+', NULL),
(155, 'O+', NULL),
(156, 'A+', NULL),
(157, 'A+', 'Asma leve (usa inhalador)'),
(158, 'O-', 'Alergia a la aspirina'),
(159, 'O+', NULL),
(160, 'O+', NULL),
(161, 'A-', NULL),
(162, 'O+', 'Asma leve (usa inhalador)'),
(163, 'A+', NULL),
(164, 'O+', NULL),
(165, 'A+', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `partidos`
--

CREATE TABLE `partidos` (
  `id` int(11) NOT NULL,
  `jornada_id` int(11) NOT NULL,
  `equipo_local_id` int(11) NOT NULL,
  `equipo_visitante_id` int(11) NOT NULL,
  `horario` time NOT NULL,
  `goles_local` tinyint(3) UNSIGNED DEFAULT 0,
  `goles_visitante` tinyint(3) UNSIGNED DEFAULT 0,
  `empate_minuto_18` tinyint(1) DEFAULT 0,
  `penales_local` tinyint(3) UNSIGNED DEFAULT NULL,
  `penales_visitante` tinyint(3) UNSIGNED DEFAULT NULL,
  `ganador_id` int(11) DEFAULT NULL,
  `estado` enum('programado','en_juego','finalizado','suspendido') NOT NULL DEFAULT 'programado',
  `cancha` varchar(50) DEFAULT 'Cancha 1',
  `notas_mesa` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `partidos`
--

INSERT INTO `partidos` (`id`, `jornada_id`, `equipo_local_id`, `equipo_visitante_id`, `horario`, `goles_local`, `goles_visitante`, `empate_minuto_18`, `penales_local`, `penales_visitante`, `ganador_id`, `estado`, `cancha`, `notas_mesa`) VALUES
(1, 1, 2, 11, '09:00:00', 0, 2, 0, NULL, NULL, 11, 'finalizado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 1'),
(2, 1, 3, 10, '10:15:00', 3, 1, 0, NULL, NULL, 3, 'finalizado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 1'),
(3, 1, 4, 9, '11:30:00', 2, 0, 0, NULL, NULL, 4, 'finalizado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 1'),
(4, 1, 5, 8, '12:45:00', 1, 2, 0, NULL, NULL, 8, 'finalizado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 1'),
(5, 1, 6, 7, '14:00:00', 0, 1, 0, NULL, NULL, 7, 'finalizado', 'Cancha Principal', 'Partido de la 4.ª Edición - Jornada 1'),
(6, 2, 11, 1, '09:00:00', 3, 1, 0, NULL, NULL, 11, 'finalizado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 2'),
(7, 2, 9, 2, '10:15:00', 0, 2, 0, NULL, NULL, 2, 'finalizado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 2'),
(8, 2, 8, 3, '11:30:00', 3, 0, 0, NULL, NULL, 8, 'finalizado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 2'),
(9, 2, 7, 4, '12:45:00', 2, 1, 0, NULL, NULL, 7, 'finalizado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 2'),
(10, 2, 6, 5, '14:00:00', 1, 2, 0, NULL, NULL, 5, 'finalizado', 'Cancha Principal', 'Partido de la 4.ª Edición - Jornada 2'),
(11, 3, 1, 10, '09:00:00', 0, 1, 0, NULL, NULL, 10, 'finalizado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 3'),
(12, 3, 11, 9, '10:15:00', 1, 0, 0, NULL, NULL, 11, 'finalizado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 3'),
(13, 3, 2, 7, '11:30:00', 0, 1, 0, NULL, NULL, 7, 'finalizado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 3'),
(14, 3, 3, 6, '12:45:00', 3, 0, 0, NULL, NULL, 3, 'finalizado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 3'),
(15, 3, 4, 5, '14:00:00', 2, 2, 1, 4, 3, 4, 'finalizado', 'Cancha Principal', 'Partido de la 4.ª Edición - Jornada 3'),
(16, 4, 9, 1, '09:00:00', 1, 1, 1, 3, 4, 1, 'finalizado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 4'),
(17, 4, 8, 10, '10:15:00', 0, 1, 0, NULL, NULL, 10, 'finalizado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 4'),
(18, 4, 7, 11, '11:30:00', 3, 2, 0, NULL, NULL, 7, 'finalizado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 4'),
(19, 4, 5, 2, '12:45:00', 0, 2, 0, NULL, NULL, 2, 'finalizado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 4'),
(20, 4, 4, 3, '14:00:00', 3, 0, 0, NULL, NULL, 4, 'finalizado', 'Cancha Principal', 'Partido de la 4.ª Edición - Jornada 4'),
(21, 5, 1, 8, '09:00:00', 1, 1, 0, NULL, NULL, NULL, 'en_juego', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 5'),
(22, 5, 9, 7, '10:15:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 5'),
(23, 5, 10, 6, '11:30:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 5'),
(24, 5, 11, 5, '12:45:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 5'),
(25, 5, 2, 3, '14:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha Principal', 'Partido de la 4.ª Edición - Jornada 5'),
(26, 6, 7, 1, '09:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 6'),
(27, 6, 6, 8, '10:15:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 6'),
(28, 6, 5, 9, '11:30:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 6'),
(29, 6, 4, 10, '12:45:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 6'),
(30, 6, 3, 11, '14:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha Principal', 'Partido de la 4.ª Edición - Jornada 6'),
(31, 7, 1, 6, '09:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 7'),
(32, 7, 7, 5, '10:15:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 7'),
(33, 7, 8, 4, '11:30:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 7'),
(34, 7, 9, 3, '12:45:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 7'),
(35, 7, 10, 2, '14:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha Principal', 'Partido de la 4.ª Edición - Jornada 7'),
(36, 8, 5, 1, '09:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 8'),
(37, 8, 4, 6, '10:15:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 8'),
(38, 8, 3, 7, '11:30:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 8'),
(39, 8, 2, 8, '12:45:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 8'),
(40, 8, 11, 10, '14:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha Principal', 'Partido de la 4.ª Edición - Jornada 8'),
(41, 9, 1, 4, '09:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 9'),
(42, 9, 5, 3, '10:15:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 9'),
(43, 9, 6, 2, '11:30:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 9'),
(44, 9, 8, 11, '12:45:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 9'),
(45, 9, 9, 10, '14:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha Principal', 'Partido de la 4.ª Edición - Jornada 9'),
(46, 10, 3, 1, '09:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 10'),
(47, 10, 2, 4, '10:15:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 10'),
(48, 10, 11, 6, '11:30:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 10'),
(49, 10, 10, 7, '12:45:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 10'),
(50, 10, 9, 8, '14:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha Principal', 'Partido de la 4.ª Edición - Jornada 10'),
(51, 11, 1, 2, '09:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 11'),
(52, 11, 4, 11, '10:15:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 11'),
(53, 11, 5, 10, '11:30:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 1', 'Partido de la 4.ª Edición - Jornada 11'),
(54, 11, 6, 9, '12:45:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha 2', 'Partido de la 4.ª Edición - Jornada 11'),
(55, 11, 7, 8, '14:00:00', 0, 0, 0, NULL, NULL, NULL, 'programado', 'Cancha Principal', 'Partido de la 4.ª Edición - Jornada 11');

-- --------------------------------------------------------

--
-- Table structure for table `torneos`
--

CREATE TABLE `torneos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `torneos`
--

INSERT INTO `torneos` (`id`, `nombre`, `fecha_inicio`, `activo`) VALUES
(1, '4.ª Edición - Liga de Fútbol Mujeres Diversas México', '2026-11-01', 1);

-- --------------------------------------------------------

--
-- Table structure for table `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `rol` enum('superadmin','capitana','entrenador') NOT NULL DEFAULT 'capitana',
  `nombre_contacto` varchar(100) NOT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `usuarios`
--

INSERT INTO `usuarios` (`id`, `email`, `password_hash`, `rol`, `nombre_contacto`, `creado_en`) VALUES
(1, 'admin@ligafemenil.mx', '$2y$10$u8aAA6AogPG46aPXK3mj3u.jShQ1Cyw8T4sRjGTmTn4lBDuYow6Dy', 'superadmin', 'Directora de Liga', '2026-11-12 05:02:09'),
(2, 'capitana.queergoals@ligafemenil.mx', '$2y$10$Jfs0sL223/8qkKTXhIL9kueSgiH9xZQxysFAO7toSDXMWunHcRdFC', 'capitana', 'Capitana QUEER GOALS', '2026-11-12 05:02:09'),
(3, 'capitana.valquirias@ligafemenil.mx', '$2y$10$Jfs0sL223/8qkKTXhIL9kueSgiH9xZQxysFAO7toSDXMWunHcRdFC', 'capitana', 'Capitana VALQUIRIAS', '2026-11-12 05:02:09'),
(4, 'capitana.goodvibes@ligafemenil.mx', '$2y$10$Jfs0sL223/8qkKTXhIL9kueSgiH9xZQxysFAO7toSDXMWunHcRdFC', 'capitana', 'Capitana GOOD VIBES', '2026-11-12 05:02:09'),
(5, 'capitana.allstars@ligafemenil.mx', '$2y$10$Jfs0sL223/8qkKTXhIL9kueSgiH9xZQxysFAO7toSDXMWunHcRdFC', 'capitana', 'Capitana ALL STARS GV', '2026-11-12 05:02:09'),
(6, 'capitana.tbd@ligafemenil.mx', '$2y$10$Jfs0sL223/8qkKTXhIL9kueSgiH9xZQxysFAO7toSDXMWunHcRdFC', 'capitana', 'Capitana TBD UNITED', '2026-11-12 05:02:09'),
(7, 'capitana.unknown@ligafemenil.mx', '$2y$10$Jfs0sL223/8qkKTXhIL9kueSgiH9xZQxysFAO7toSDXMWunHcRdFC', 'capitana', 'Capitana UNKNOWN', '2026-11-12 05:02:09'),
(8, 'capitana.lionesses@ligafemenil.mx', '$2y$10$Jfs0sL223/8qkKTXhIL9kueSgiH9xZQxysFAO7toSDXMWunHcRdFC', 'capitana', 'Capitana F.C. LIONESSES', '2026-11-12 05:02:09'),
(9, 'capitana.bandidas@ligafemenil.mx', '$2y$10$Jfs0sL223/8qkKTXhIL9kueSgiH9xZQxysFAO7toSDXMWunHcRdFC', 'capitana', 'Capitana BANDIDAS F.C.', '2026-11-12 05:02:09'),
(10, 'capitana.realmadrid@ligafemenil.mx', '$2y$10$Jfs0sL223/8qkKTXhIL9kueSgiH9xZQxysFAO7toSDXMWunHcRdFC', 'capitana', 'Capitana REAL MADRID', '2026-11-12 05:02:09'),
(11, 'capitana.fenix@ligafemenil.mx', '$2y$10$Jfs0sL223/8qkKTXhIL9kueSgiH9xZQxysFAO7toSDXMWunHcRdFC', 'capitana', 'Capitana FÉNIX F.C.', '2026-11-12 05:02:09'),
(12, 'capitana.lobas@ligafemenil.mx', '$2y$10$Jfs0sL223/8qkKTXhIL9kueSgiH9xZQxysFAO7toSDXMWunHcRdFC', 'capitana', 'Capitana LOBAS MÉXICO', '2026-11-12 05:02:09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `entrenadores`
--
ALTER TABLE `entrenadores`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `equipos`
--
ALTER TABLE `equipos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`),
  ADD KEY `fk_equipo_capitana` (`capitana_id`);

--
-- Indexes for table `incidencias_partido`
--
ALTER TABLE `incidencias_partido`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_incidencia_partido` (`partido_id`),
  ADD KEY `fk_incidencia_jugadora` (`jugadora_id`),
  ADD KEY `fk_incidencia_equipo` (`equipo_id`);

--
-- Indexes for table `jornadas`
--
ALTER TABLE `jornadas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_jornada_torneo` (`torneo_id`);

--
-- Indexes for table `jugadoras`
--
ALTER TABLE `jugadoras`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_jugadora_equipo` (`equipo_id`);

--
-- Indexes for table `jugadoras_datos_medicos`
--
ALTER TABLE `jugadoras_datos_medicos`
  ADD PRIMARY KEY (`jugadora_id`);

--
-- Indexes for table `partidos`
--
ALTER TABLE `partidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_partido_jornada` (`jornada_id`),
  ADD KEY `fk_partido_local` (`equipo_local_id`),
  ADD KEY `fk_partido_visitante` (`equipo_visitante_id`),
  ADD KEY `fk_partido_ganador` (`ganador_id`);

--
-- Indexes for table `torneos`
--
ALTER TABLE `torneos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `entrenadores`
--
ALTER TABLE `entrenadores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `incidencias_partido`
--
ALTER TABLE `incidencias_partido`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jornadas`
--
ALTER TABLE `jornadas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jugadoras`
--
ALTER TABLE `jugadoras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=166;

--
-- AUTO_INCREMENT for table `partidos`
--
ALTER TABLE `partidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `torneos`
--
ALTER TABLE `torneos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `equipos`
--
ALTER TABLE `equipos`
  ADD CONSTRAINT `fk_equipo_capitana` FOREIGN KEY (`capitana_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `incidencias_partido`
--
ALTER TABLE `incidencias_partido`
  ADD CONSTRAINT `fk_incidencia_equipo` FOREIGN KEY (`equipo_id`) REFERENCES `equipos` (`id`),
  ADD CONSTRAINT `fk_incidencia_jugadora` FOREIGN KEY (`jugadora_id`) REFERENCES `jugadoras` (`id`),
  ADD CONSTRAINT `fk_incidencia_partido` FOREIGN KEY (`partido_id`) REFERENCES `partidos` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `jornadas`
--
ALTER TABLE `jornadas`
  ADD CONSTRAINT `fk_jornada_torneo` FOREIGN KEY (`torneo_id`) REFERENCES `torneos` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `jugadoras`
--
ALTER TABLE `jugadoras`
  ADD CONSTRAINT `fk_jugadora_equipo` FOREIGN KEY (`equipo_id`) REFERENCES `equipos` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `jugadoras_datos_medicos`
--
ALTER TABLE `jugadoras_datos_medicos`
  ADD CONSTRAINT `fk_medicos_jugadora` FOREIGN KEY (`jugadora_id`) REFERENCES `jugadoras` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `partidos`
--
ALTER TABLE `partidos`
  ADD CONSTRAINT `fk_partido_ganador` FOREIGN KEY (`ganador_id`) REFERENCES `equipos` (`id`),
  ADD CONSTRAINT `fk_partido_jornada` FOREIGN KEY (`jornada_id`) REFERENCES `jornadas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_partido_local` FOREIGN KEY (`equipo_local_id`) REFERENCES `equipos` (`id`),
  ADD CONSTRAINT `fk_partido_visitante` FOREIGN KEY (`equipo_visitante_id`) REFERENCES `equipos` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- --------------------------------------------------------

--
-- Vista: tabla de posiciones (solo equipos activos). Uso: SELECT * FROM vista_posiciones;
--

CREATE OR REPLACE VIEW vista_posiciones AS
SELECT
    ROW_NUMBER() OVER (
        ORDER BY base.Pts DESC, base.DG DESC, base.GF DESC, base.equipo ASC
    ) AS pos,
    base.*
FROM (
    SELECT
        e.id         AS equipo_id,
        e.nombre     AS equipo,
        e.escudo_url AS escudo_url,

        (SELECT COUNT(*) FROM partidos pa
         WHERE pa.estado = 'finalizado'
           AND (pa.equipo_local_id = e.id OR pa.equipo_visitante_id = e.id)) AS PJ,

        (SELECT COUNT(*) FROM partidos pa
         WHERE pa.estado = 'finalizado'
           AND pa.ganador_id = e.id) AS PG,

        (SELECT COUNT(*) FROM partidos pa
         WHERE pa.estado = 'finalizado'
           AND (pa.equipo_local_id = e.id OR pa.equipo_visitante_id = e.id)
           AND pa.ganador_id IS NULL) AS PE,

        (SELECT COUNT(*) FROM partidos pa
         WHERE pa.estado = 'finalizado'
           AND (pa.equipo_local_id = e.id OR pa.equipo_visitante_id = e.id)
           AND pa.ganador_id IS NOT NULL AND pa.ganador_id <> e.id) AS PP,

        (SELECT COALESCE(SUM(CASE WHEN pa.equipo_local_id = e.id THEN pa.goles_local ELSE pa.goles_visitante END), 0)
         FROM partidos pa
         WHERE pa.estado = 'finalizado'
           AND (pa.equipo_local_id = e.id OR pa.equipo_visitante_id = e.id)) AS GF,

        (SELECT COALESCE(SUM(CASE WHEN pa.equipo_local_id = e.id THEN pa.goles_visitante ELSE pa.goles_local END), 0)
         FROM partidos pa
         WHERE pa.estado = 'finalizado'
           AND (pa.equipo_local_id = e.id OR pa.equipo_visitante_id = e.id)) AS GC,

        (SELECT COALESCE(SUM(CASE WHEN pa.equipo_local_id = e.id THEN pa.goles_local ELSE pa.goles_visitante END)
                       - SUM(CASE WHEN pa.equipo_local_id = e.id THEN pa.goles_visitante ELSE pa.goles_local END), 0)
         FROM partidos pa
         WHERE pa.estado = 'finalizado'
           AND (pa.equipo_local_id = e.id OR pa.equipo_visitante_id = e.id)) AS DG,

        (SELECT COUNT(*) * 3 FROM partidos pa
         WHERE pa.estado = 'finalizado'
           AND pa.ganador_id = e.id) AS Pts
    FROM equipos e
    WHERE e.activo = 1
) base
ORDER BY base.Pts DESC, base.DG DESC, base.GF DESC, base.equipo ASC;

-- --------------------------------------------------------

--
-- Vista: porteria / valla invicta (solo equipos activos). Uso: SELECT * FROM vista_porteria;
--

CREATE OR REPLACE VIEW vista_porteria AS
SELECT
    e.id         AS equipo_id,
    e.nombre     AS equipo,
    e.escudo_url AS escudo_url,

    (SELECT COUNT(*) FROM partidos pa
     WHERE pa.estado = 'finalizado'
       AND (pa.equipo_local_id = e.id OR pa.equipo_visitante_id = e.id)) AS PJ,

    (SELECT COUNT(*) FROM partidos pa
     WHERE pa.estado = 'finalizado'
       AND ((pa.equipo_local_id = e.id AND pa.goles_visitante = 0)
         OR (pa.equipo_visitante_id = e.id AND pa.goles_local = 0))) AS vallas_invictas,

    COALESCE(ROUND(
        (SELECT COUNT(*) FROM partidos pa
         WHERE pa.estado = 'finalizado'
           AND ((pa.equipo_local_id = e.id AND pa.goles_visitante = 0)
             OR (pa.equipo_visitante_id = e.id AND pa.goles_local = 0)))
        /
        NULLIF((SELECT COUNT(*) FROM partidos pa
                WHERE pa.estado = 'finalizado'
                  AND (pa.equipo_local_id = e.id OR pa.equipo_visitante_id = e.id)), 0)
    , 3), 0) AS promedio
FROM equipos e
WHERE e.activo = 1
ORDER BY vallas_invictas DESC, e.nombre ASC;