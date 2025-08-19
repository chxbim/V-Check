-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.40 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for vcheck
CREATE DATABASE IF NOT EXISTS `vcheck` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `vcheck`;

-- Dumping structure for table vcheck.dosen
CREATE TABLE IF NOT EXISTS `dosen` (
  `id_dosen` int NOT NULL AUTO_INCREMENT,
  `password` varchar(50) DEFAULT NULL,
  `nama` varchar(50) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  PRIMARY KEY (`id_dosen`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table vcheck.dosen: ~0 rows (approximately)
INSERT IGNORE INTO `dosen` (`id_dosen`, `password`, `nama`, `email`) VALUES
	(1, 'cek', 'Putra', 'cek@gmail.com');

-- Dumping structure for table vcheck.kehadiran
CREATE TABLE IF NOT EXISTS `kehadiran` (
  `id` int NOT NULL AUTO_INCREMENT,
  `NPM` varchar(50) NOT NULL DEFAULT '0',
  `kode` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0',
  `waktu` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `matkul` varchar(50) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table vcheck.kehadiran: ~10 rows (approximately)
INSERT IGNORE INTO `kehadiran` (`id`, `NPM`, `kode`, `waktu`, `matkul`) VALUES
	(1, '2308100001', 'anomali', '2025-06-19 06:06:02', 'RPL'),
	(25, '23081010200', 'putih', '2025-06-19 12:24:27', 'RPL'),
	(26, '2308100002', 'putih', '2025-06-19 12:25:36', 'RPL'),
	(27, '2308100001', 'putih', '2025-06-19 12:27:57', 'RPL'),
	(28, '23081010215', 'putih', '2025-06-19 12:32:43', 'RPL'),
	(29, '23081010215', 'hitam', '2025-06-19 12:38:49', 'RPL'),
	(30, '2308100001', 'hehe', '2025-06-19 13:39:54', 'Database'),
	(31, '23081010215', 'shani', '2025-06-19 13:50:58', 'Database'),
	(32, '2308100002', 'cappucino', '2025-06-19 14:07:18', 'RPL'),
	(33, '2308100001', 'cappucino', '2025-06-19 14:15:22', 'RPL');

-- Dumping structure for table vcheck.kodeabsen
CREATE TABLE IF NOT EXISTS `kodeabsen` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode` varchar(50) NOT NULL DEFAULT '0',
  `matkul` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table vcheck.kodeabsen: ~21 rows (approximately)
INSERT IGNORE INTO `kodeabsen` (`id`, `kode`, `matkul`) VALUES
	(1, 'anomali', 'RPL'),
	(2, 'SKIRK', 'PL'),
	(3, 'hitam', 'RPL'),
	(4, 'putih', 'RPL'),
	(5, 'shani', 'Database'),
	(6, 'luminewangi', 'Web Programming'),
	(7, 'hehe', 'Database'),
	(8, 'tungtungsahur', 'Database'),
	(9, 'prrprr', 'RPL'),
	(10, 'ballerina', 'Pemweb'),
	(11, 'cappucino', 'RPL'),
	(12, 'akumenang', 'RPL_B'),
	(13, 'kuliah', 'RPL_B'),
	(14, 'hehe', 'RPL'),
	(15, 'kuliah', 'PEMWEB'),
	(17, 'kuliah', 'RPL'),
	(28, 'kuliah', 'PEMWEB'),
	(30, 'akumenang', 'PEMWEB'),
	(31, 'Pemweb B', 'PEMWEB'),
	(34, 'coolyeah', 'UI'),
	(35, 'omaga', 'AI'),
	(38, 'oit', 'oit');

-- Dumping structure for table vcheck.oyen
CREATE TABLE IF NOT EXISTS `oyen` (
  `user_id` int NOT NULL,
  `nama` varchar(50) DEFAULT 'Oyen',
  `levelKenyang` int DEFAULT '5',
  `catfood` int DEFAULT '0',
  PRIMARY KEY (`user_id`),
  CONSTRAINT `oyen_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table vcheck.oyen: ~6 rows (approximately)
INSERT IGNORE INTO `oyen` (`user_id`, `nama`, `levelKenyang`, `catfood`) VALUES
	(1, 'Oyen', 5, 0),
	(2, 'Oyen', 7, 0),
	(3, 'Oyen', 8, 0),
	(4, 'Oyen', 6, 0),
	(5, 'Oyen', 6, 0),
	(6, 'Oyen', 7, 0);

-- Dumping structure for table vcheck.skpm_activities
CREATE TABLE IF NOT EXISTS `skpm_activities` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `nama_kegiatan` varchar(255) NOT NULL,
  `jenis_kegiatan` varchar(100) DEFAULT NULL,
  `status` enum('Diajukan','Diproses','Disetujui','Ditolak') NOT NULL DEFAULT 'Diajukan',
  `poin` int DEFAULT '0',
  `tanggal_pengajuan` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `skpm_activities_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table vcheck.skpm_activities: ~3 rows (approximately)
INSERT IGNORE INTO `skpm_activities` (`id`, `user_id`, `nama_kegiatan`, `jenis_kegiatan`, `status`, `poin`, `tanggal_pengajuan`) VALUES
	(1, 1, 'Panitia Dies Natalis FIK', NULL, 'Disetujui', 70, '2025-06-18 11:42:12'),
	(2, 1, 'Peserta Lomba Desain Grafis Nasional', NULL, 'Disetujui', 50, '2025-06-18 11:42:12'),
	(3, 1, 'Pengajuan Lomba Catur', NULL, 'Diajukan', 0, '2025-06-18 11:42:12');

-- Dumping structure for table vcheck.study_partners
CREATE TABLE IF NOT EXISTS `study_partners` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_one_id` int NOT NULL,
  `user_two_id` int NOT NULL,
  `status` enum('pending','accepted','declined','blocked') NOT NULL DEFAULT 'pending',
  `action_user_id` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_partner_pair` (`user_one_id`,`user_two_id`),
  KEY `user_two_id` (`user_two_id`),
  CONSTRAINT `study_partners_ibfk_1` FOREIGN KEY (`user_one_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `study_partners_ibfk_2` FOREIGN KEY (`user_two_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table vcheck.study_partners: ~2 rows (approximately)
INSERT IGNORE INTO `study_partners` (`id`, `user_one_id`, `user_two_id`, `status`, `action_user_id`, `created_at`) VALUES
	(1, 1, 2, 'accepted', 1, '2025-06-18 11:50:11'),
	(2, 1, 3, 'declined', 3, '2025-06-18 11:50:11'),
	(3, 2, 5, 'accepted', 5, '2025-06-30 08:28:46'),
	(4, 2, 6, 'accepted', 6, '2025-06-30 13:14:38');

-- Dumping structure for table vcheck.uploads
CREATE TABLE IF NOT EXISTS `uploads` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `keterangan` text,
  `filename` varchar(255) DEFAULT NULL,
  `upload_at` timestamp NULL DEFAULT (now()),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table vcheck.uploads: ~3 rows (approximately)
INSERT IGNORE INTO `uploads` (`id`, `user_id`, `nama`, `keterangan`, `filename`, `upload_at`) VALUES
	(2, 3, 'Alhaitham', 'hiyaaa', '6852e2ef012cb-asukaB.jpg', '2025-06-18 16:01:51'),
	(3, 3, 'Alhaitham', 'Surat Dokter', '6853b941aabfa-WhatsApp Image 2025-06-13 at 16.47.26_73a4a107.jpg', '2025-06-19 07:16:17'),
	(4, 6, 'cimo', 'Surat Tes', '68628ef02c948-tes.docx', '2025-06-30 13:19:44');

-- Dumping structure for table vcheck.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0',
  `npm` varchar(50) NOT NULL DEFAULT '0',
  `fakultas` varchar(50) NOT NULL DEFAULT '0',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '0',
  `ipk` decimal(3,2) DEFAULT '0.00',
  `level` int(10) unsigned zerofill DEFAULT '0000000001',
  `profile_pic` varchar(255) NOT NULL DEFAULT 'default.png',
  `catfood` int DEFAULT '0',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table vcheck.users: ~6 rows (approximately)
INSERT IGNORE INTO `users` (`id`, `nama`, `npm`, `fakultas`, `email`, `password`, `ipk`, `level`, `profile_pic`, `catfood`) VALUES
	(1, 'Zada', '23081010209', 'FIK', '209@upn.com', '123', 4.00, 0000000005, 'nahihi.jpg', 0),
	(2, 'Nana', '23081010215', 'FIK', '215@upn.com', '123', 3.00, 0000000004, 'nahihi.jpg', 0),
	(3, 'Alhaitham', '2308100001', 'FIK', 'haitham@upn.com', '123', 4.00, 0000000005, 'default.png', 4),
	(4, 'Kaveh', '2308100002', 'FAD', 'kaveh@upn.com', '123', 4.00, 0000000005, 'default.png', 1),
	(5, 'ai', '23081010200', 'FIK', 'aiai@upn.com', '123', 4.00, 0000000005, 'nahihi.jpg', 0),
	(6, 'cimo', '23081010223', 'FIK', '223@upn.com', '123', 4.00, 0000000001, 'default.png', 4);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
