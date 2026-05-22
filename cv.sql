-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 22 May 2026, 18:11:14
-- Sunucu sürümü: 8.0.45
-- PHP Sürümü: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `cv`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `basic_info`
--

CREATE TABLE `basic_info` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `city` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Tablo döküm verisi `basic_info`
--

INSERT INTO `basic_info` (`id`, `name`, `email`, `phone`, `city`) VALUES
(1, 'Zehra Çetinkaya', 'cetinkayaz25@itu.edu.tr', '0530 914 xx xx', 'İstanbul');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `certificates`
--

CREATE TABLE `certificates` (
  `id` int NOT NULL,
  `certificate_name` varchar(150) NOT NULL,
  `institution` varchar(150) NOT NULL,
  `issue_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Tablo döküm verisi `certificates`
--

INSERT INTO `certificates` (`id`, `certificate_name`, `institution`, `issue_date`) VALUES
(1, 'İTÜ Yeterlilik Sınavı (Proficiency) - Skor: 88/100', 'İstanbul Teknik Üniversitesi', '2025-09-15');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `hobbies`
--

CREATE TABLE `hobbies` (
  `id` int NOT NULL,
  `hobby_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Tablo döküm verisi `hobbies`
--

INSERT INTO `hobbies` (`id`, `hobby_name`) VALUES
(1, 'Görsel Sanatlar ve Resim'),
(2, 'Kod Yazma');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `jobs`
--

CREATE TABLE `jobs` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Tablo döküm verisi `jobs`
--

INSERT INTO `jobs` (`id`, `name`, `title`, `start_date`, `end_date`, `description`) VALUES
(1, 'İTÜ İnfoSec Öğrenci Kulübü', 'Koordinasyon Ekibi Üyesi', '2025-12-01', NULL, 'Kulüp içi siber güvenlik etkinliklerinin koordinasyonu, sponsorluk süreçlerinin yönetimi ve CYBERCON gibi büyük kongrelerin organizasyon faaliyetlerinde aktif rol alma.');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `schools`
--

CREATE TABLE `schools` (
  `id` int NOT NULL,
  `school_name` varchar(150) NOT NULL,
  `department` varchar(150) NOT NULL,
  `graduation_year` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Tablo döküm verisi `schools`
--

INSERT INTO `schools` (`id`, `school_name`, `department`, `graduation_year`) VALUES
(1, 'İstanbul Teknik Üniversitesi', 'Siber Güvenlik Analistliği ve Operatörlüğü', 2027);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `skills`
--

CREATE TABLE `skills` (
  `id` int NOT NULL,
  `skill_name` varchar(100) NOT NULL,
  `level` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Tablo döküm verisi `skills`
--

INSERT INTO `skills` (`id`, `skill_name`, `level`) VALUES
(1, 'Cisco Packet Tracer (Ağ Simülasyonu)', 'Orta Düzey'),
(2, 'MySQL / Veritabanı Yönetimi', 'Temel Seviye'),
(3, 'Linux İşletim Sistemi (Ubuntu / Kali)', 'Orta Düzey'),
(4, 'Windows İşletim Sistemi', 'Orta Düzey'),
(5, 'C++', 'Temel Seviye'),
(6, 'Python', 'Temel Seviye'),
(7, 'pfSense (Güvenlik Duvarı & Yönlendirme)', 'Temel Seviye');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `basic_info`
--
ALTER TABLE `basic_info`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `certificates`
--
ALTER TABLE `certificates`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `hobbies`
--
ALTER TABLE `hobbies`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `schools`
--
ALTER TABLE `schools`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`id`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `basic_info`
--
ALTER TABLE `basic_info`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `certificates`
--
ALTER TABLE `certificates`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `hobbies`
--
ALTER TABLE `hobbies`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Tablo için AUTO_INCREMENT değeri `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `schools`
--
ALTER TABLE `schools`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `skills`
--
ALTER TABLE `skills`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
