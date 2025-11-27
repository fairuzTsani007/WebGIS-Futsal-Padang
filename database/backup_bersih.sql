-- ================================================================
-- WebGIS Futsal Padang - Production Database Backup
-- ================================================================
-- Database backup lengkap dengan 38 lapangan futsal di Kota Padang
-- 
-- CARA IMPORT:
-- 1. mysql -u root -p < backup_bersih.sql
-- 2. Atau: mysql -u root -p
--          source /path/to/backup_bersih.sql
--
-- Kredensial Default:
-- Username: admin
-- Email: admin@futsal.com  
-- Password: admin123
--
-- PENTING: Ganti password admin setelah login!
-- ================================================================
-- Original MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
-- Backup Date: 2025-11-26 16:34:41
-- ================================================================

-- Drop database jika sudah ada (HATI-HATI!)
DROP DATABASE IF EXISTS futsal_db;

-- Buat database baru
CREATE DATABASE futsal_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Gunakan database
USE futsal_db;

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `lapangan_futsal`
--

DROP TABLE IF EXISTS `lapangan_futsal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lapangan_futsal` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama_lapangan` varchar(100) NOT NULL,
  `alamat` text NOT NULL,
  `latitude` decimal(10,8) NOT NULL,
  `longitude` decimal(11,8) NOT NULL,
  `harga_sewa` int NOT NULL,
  `deskripsi` text,
  `fasilitas` text,
  `foto` varchar(255) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `jam_operasional` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lapangan_futsal`
--

LOCK TABLES `lapangan_futsal` WRITE;
/*!40000 ALTER TABLE `lapangan_futsal` DISABLE KEYS */;
INSERT INTO `lapangan_futsal` VALUES (14,'Kanda Futsal','4952+57Q, Air Tawar Bar., Kec. Padang Utara, Kota Padang, Sumatera Barat 25173',-0.88967100,100.35138700,110000,'Lapangan ini menurut informasi terbuka 24 jam — alias dapat diakses sepanjang hari. \nSemuaBis\n Lokasinya berada di kawasan perumahan/permukiman di bagian utara Padang, sehingga akses relatif mudah bagi warga sekitar; karena termasuk area urban, kemungkinan tersedianya fasilitas pendukung lokal cukup baik, meskipun data detail tambahan terbatas.','Pintu masuk khusus pengguna kursi roda, \nTempat parkir khusus pengguna kursi roda','default.jpg','082389783803','00.00 - 00.00','2025-11-26 05:36:22','2025-11-26 05:37:31'),(15,'Rafhely Futsal Ulak Karang','Jl. Palembang No.12, Ulak Karang Sel., Kec. Padang Utara, Kota Padang, Sumatera Barat',-0.91430200,100.35139300,150000,'Lapangan ini berada di lingkungan perumahan/perkotaan Ulak Karang — aksesnya relatif mudah di kawasan padat dan dekat dengan pemukiman, sehingga cocok untuk pemain futsal lokal yang tinggal di sekitar area tersebut.','\nTempat parkir khusus pengguna kursi roda','default.jpg','085274116408','08.00 - 00.00','2025-11-26 05:48:07','2025-11-26 05:48:25'),(16,'Aya Futsal','Air Tawar Timur, Padang, Sumatera Barat, Sumatra, 25143, Indonesia',-0.88989200,100.36258700,100000,'Terletak di kawasan pemukiman/urban di Nanggalo — akses relatif mudah dari jalan utama, dan kemungkinan terdapat fasilitas lingkungan seperti perumahan dan toko-toko lokal di sekitarnya.','Toilet netral gender','default.jpg','081267443517','08.00 - 01.00','2025-11-26 05:56:23','2025-11-26 05:56:23'),(17,'Footy Futsal','Jl. Karang Indah No.24, Ulak Karang Sel., Kec. Padang Utara, Kota Padang, Sumatera Barat',-0.91149800,100.35154900,100000,'Footy Futsal di Padang buka setiap hari mulai pukul 08.00 hingga 00.00, dan bisa dihubungi lewat +62 812-7737-2131. Jam buka konsisten dari pagi sampai tengah malam membuatnya cocok untuk yang ingin main di luar jam kerja konvensional — tapi jangan berharap lapangannya kosong jika nge-drop tanpa reservasi, apalagi di akhir pekan.','parkir toilet ','default.jpg','081277372131','08.00 - 00.00','2025-11-26 06:03:58','2025-11-26 06:03:58'),(18,'GP Futsal','Jl. Gn. Pangilun No.Kelurahan No.27, Gn. Pangilun, Kec. Padang Utara, Kota Padang, Sumatera Barat 25173',-0.90926300,100.36595700,120000,'GP Futsal terletak di Jl. Gunung Pangilun, Kecamatan Padang Utara, Kota Padang (kode pos 25173). \n Lapangan ini buka dari pukul 09.00 sampai 23.00 pada Senin hingga Sabtu, dan Minggu mulai 08.00 sampai sekitar 21.00. \n Kamu bisa hubungi lewat nomor 0851-0006-4424 untuk reservasi atau info lapangan.','parkir toilet ','default.jpg','085100064424','08.00 - 23.00','2025-11-26 06:11:26','2025-11-26 06:12:33'),(19,'Futsal G Sports','Jl. Gajah Mada Kelurahan No.105 B, Gn. Pangilun, Kec. Padang Utara, Kota Padang, Sumatera Barat 25173',-0.91124300,100.36356300,200000,'','parkir toillet cafe','default.jpg','075141888','06.20 -  00.00','2025-11-26 06:21:04','2025-11-26 06:21:04'),(21,'Futstar Sport','Jl. Linggarjati IV No.Kelurahan, Parupuk Tabing, Kec. Koto Tangah, Kota Padang, Sumatera Barat 25586',-0.86666700,100.34600400,130000,'','parkir toilet','default.jpg','089509379457','08.00 - 00.00','2025-11-26 06:29:20','2025-11-26 06:29:20'),(22,'Glory Futsal Padang','Jalan Sei Sirah, Rimbo Kaluang, Padang, Sumatera Barat, Sumatra, 25116, Indonesia',-0.92989200,100.35643500,150000,'','parkir toilet','default.jpg','07517053275','08.00 - 00.00','2025-11-26 06:32:02','2025-11-26 06:32:02'),(23,'Salingka Futsal','Jl. Bungo Pasang No.Kelurahan, Bungo Pasang, Kec. Koto Tangah, Kota Padang, Sumatera Barat 25586',-0.86331600,100.34711500,125000,'Lokasinya berada di area permukiman/perkotaan di Koto Tangah dan berdasarkan info publik lapangan ini buka setiap hari dari sekitar pukul 08.00 sampai 01.00 — cocok kalau kamu ingin main sampai larut malam','parkir toilet cafe','default.jpg','085355309062','08.00 - 00.00','2025-11-26 06:37:50','2025-11-26 06:37:50'),(24,'All Star Futsal','39GC+983, Alai Parak Kopi, Kec. Padang Utara, Kota Padang, Sumatera Barat 25171',-0.92407500,100.37088200,135000,'Informasi publik menyebut nomor telepon ‎0813‑6538‑3459 sebagai kontak utama.\n Beberapa sumber menyatakan bahwa All Star Futsal buka 24 jam — artinya kamu bisa main kapan saja, meskipun untuk jam pasti kamu perlu konfirmasi dulu','parkir toilet','default.jpg','0813‑6538‑3459','00.00 - 00.00','2025-11-26 06:43:16','2025-11-26 06:43:16'),(25,'Family futsal Padang','Jati Baru, Padang, Sumatera Barat, Sumatra, 25139, Indonesia',-0.93199300,100.36973300,120000,'\n Lokasi ini tercatat dalam database lapangan futsal di Sumatera Barat, menunjukkan berada di dalam area kota cocok sebagai akses mudah dari pemukiman. \n','parkir toilet','default.jpg','081270510471','08.00 - 00.00','2025-11-26 06:48:48','2025-11-26 06:48:48'),(26,'Kenzie Futsal','397F+M3C, Jati, Kec. Padang Tim., Kota Padang, Sumatera Barat 25129',-0.93598300,100.37271800,120000,'\n Sistem pemesanan di sana sampai sekarang dilaporkan masih manual artinya kamu perlu datang langsung jika ingin booking di lapangan tersebut.','parkir toilet','default.jpg','081363399620','08.00 - 00.00','2025-11-26 06:54:29','2025-11-26 06:54:29'),(27,'Premier Futsal','Jl. Kp. Kelawi Timur no.99 RT.003, RW.006 Kel. Lubuk Lintah Kec. Kuranji, Ps. Ambacang, Kec. Kuranji, Kota Padang, Sumatera Barat 25153',-0.92413700,100.39547800,110000,'Premier Futsal berada di Jl. Kelawi Timur no. 99, Kelurahan Lubuk Lintah, Kecamatan Kuranji, Kota Padang, dan buka sampai sekitar pukul 00.00. \n Kontak yang tercatat untuk reservasi adalah 0895‑6037‑55363.','parkir toilet','default.jpg','0895603755363','08.00 - 00.00','2025-11-26 06:57:58','2025-11-26 06:57:58'),(28,'Rafhely Futsal Bypass','Sungai Sapih, Kec. Kuranji, Kota Padang, Sumatera Barat 25173',-0.89817400,100.39504200,150000,'Rafhely Futsal Bypass berlokasi di Jl. By‑Pass Km 11, Kelurahan Sungai Sapih (Kuranji), Kota Padang. \n Lapangan ini buka setiap hari dari sekitar pukul 08.00 hingga 00.00. \n Futsal ini dikenal sebagai venue turnamen, dan sering digunakan oleh tim Rafhely FC untuk latihan atau laga resmi.','parkir toilet kantin','default.jpg','082392689867','08.00 - 00.00','2025-11-26 07:00:46','2025-11-26 07:04:21'),(29,'Dallas futsal','Jl. Andalas No.79, Andalas, Kec. Padang Tim., Kota Padang, Sumatera Barat 25171',-0.93971300,100.38597800,100000,'Dallas Futsal terletak di Jl. Andalas No. 79, Kecamatan Padang Timur, Kota Padang, kode pos 25171. \n Lapangan ini bisa dijangkau dengan angkutan umum — beberapa rute bis berhenti dekat lokasi, membuat akses dari berbagai area kota relatif mudah. \nMoovit\n Informasi kontak di publik menyebut nomor +62‑823‑8797‑9889 sebagai jalur reservasi','parkir toilet','default.jpg','082387979889','08.00 - 00.00','2025-11-26 07:05:59','2025-11-26 07:07:02'),(30,'Rigafara Futsal Center','39PW+7XW, Jl. By Pass, Kalumbuk, Kec. Kuranji, Kota Padang, Sumatera Barat 25171',-0.91423100,100.39749600,90000,'Rigafara Futsal Centre di Padang terletak di Jl. By Pass (Kapuk/Kalumbuk), tepat di depan simpang Perumahan Taruko 1, Kecamatan Kuranji — ini menunjukkan lokasinya cukup strategis di tepi jalan utama dengan akses mudah. \n Waktu operasional tidak tertulis secara konsisten di semua sumber, tetapi ada nomor kontak +62‑811‑664‑888 yang tercatat sebagai jalur reservasi/info lapangan. \n Lapangan ini adalah salah satu futsal centre yang dikenal di kota Padang, dengan sejarah sejak peresmian pada 5 April 2010','parkir toilet','default.jpg','0811664888','08.00 - 00.00','2025-11-26 07:10:29','2025-11-26 07:11:47'),(31,'Prima Futsal Seberang Padang','29WC+4MW, Jl. Seberang Padang Utara II, Seberang Padang, Kec. Padang Sel., Kota Padang, Sumatera Barat 25132',-0.95470000,100.37175000,90000,'Prima Futsal Seberang Padang adalah lapangan futsal yang beralamat di Jl. Seberang Padang Utara, Kelurahan Seberang Padang, Kecamatan Padang Selatan, Kota Padang. \n Untuk reservasi atau informasi bisa hubungi nomor (0751) 8280066','parkir toilet','default.jpg','07518280066','08.00 - 00.00','2025-11-26 07:14:19','2025-11-26 07:14:19'),(32,'Crassus Futsal','Jl. Adinegoro No.14, Pasie Nan Tigo, Kec. Koto Tangah, Kota Padang, Sumatera Barat 25586',-0.85993600,100.33995100,100000,'Crassus Futsal berada di Jl. Adinegoro No. 14, Kelurahan Pasie Nan Tigo, Kecamatan Koto Tangah, Kota Padang. \n Kontak reservasinya tercatat di nomor 0852‑6484‑5564. \n Crassus Futsal umumnya buka sekitar pukul 10.00 hingga 00.00 setiap hari, sehingga bisa dijadikan pilihan kalau kamu ingin main futsal di sore hingga malam hari. ','parkir toilet','default.jpg','082284952641','08.00 - 00.00','2025-11-26 07:18:22','2025-11-26 07:18:22'),(33,'KingFutsal MMSA','Gg. Sariak 1 No.23, Lubuk Buaya, Kec. Koto Tangah, Kota Padang, Sumatera Barat 25586',-0.91309500,100.37463000,130000,'KingFutsal MMSA di Padang beralamat di Lubuk Buaya, di Gang Sariak 1 No. 23. \n Lapangan ini dikenal sebagai KingFutsal MMSA — tempatnya cukup strategis, bisa dijangkau lewat angkutan umum (bis jalur 419 atau KOR 1 — turun di halte “Anak Air 1”, lalu jalan kaki sekitar 3 menit). \n Kontak untuk reservasi tercatat +62 821‑6966‑9395.','parkir toilet','default.jpg','082169669395','08.00 - 00.00','2025-11-26 07:21:20','2025-11-26 07:21:20'),(34,'TATA FUTSAL Mata Air','29CP+25M, Rawang, Kec. Padang Sel., Kota Padang, Sumatera Barat 25123',-0.97984900,100.38569000,120000,'TATA Futsal Mata Air di Padang beralamat di kawasan Rawang / Kelurahan Mata Air, Padang Selatan.\n Tempat ini terkenal sebagai futsal centre yang buka 24 jam — artinya kamu bisa akses lapangan kapan saja','parkir toilet','default.jpg','081372740329','08.00 - 00.00','2025-11-26 07:24:39','2025-11-26 07:25:21'),(35,'KM Futsal','Jl. Durian Tarung, Ps. Ambacang, Kec. Kuranji, Kota Padang, Sumatera Barat 25158',-0.92778700,100.41255800,100000,'KM Futsal di Padang beralamat di Jl. Durian Tarung, Pasar Ambacang, Kecamatan Kuranji, Kota Padang (kode pos 25158) dan bisa dihubungi lewat nomor 0813‑7464‑9880. \n Lapangan ini terbuka setiap hari dari sekitar pukul 08.00 sampai 00.00 — cocok untuk main pagi sampai malam. ','parkir toilet','default.jpg','081374649880','08.00 - 00.00','2025-11-26 07:27:34','2025-11-26 07:27:34'),(36,'Piai Futsal Center','3C5G+MW4, Jl. Piai Atas, Cupak Tangah, Kec. Pauh, Kota Padang, Sumatera Barat 25158',-0.94068800,100.42767000,150000,'Piai Futsal Center terletak di Jl. Piai Atas, Cupak Tangah, Kecamatan Pauh, Kota Padang — dengan kode lokasi +62 852‑6323‑5934 sebagai kontak utama. \n Operasional biasanya dari pagi sekitar 07.00–08.00 sampai malam sekitar 23.00. \n Lokasinya di wilayah Pauh memungkinkan akses cukup mudah dari beberapa area perumahan sekitar serta cocok bagi pemain yang tinggal di bagian barat atau pusat kota.','parkir toilet','default.jpg','085263235934','08.00 - 00.00','2025-11-26 07:30:18','2025-11-26 07:30:18'),(37,'Futsal PH','Jl. Maransi No.50, Aie Pacah, Kec. Koto Tangah, Kota Padang, Sumatera Barat 25586',-0.87673000,100.38213600,80000,'Futsal PH merupakan lapangan futsal yang berada di kawasan permukiman dengan suasana sederhana dan nyaman, memiliki lantai sintetis yang cukup terawat dan pencahayaan memadai untuk bermain di siang maupun malam hari. Area sekitarnya cukup tenang, membuatnya cocok untuk latihan santai atau pertandingan kecil bersama teman.','parkir toilet','default.jpg','087895242861','08.00 - 00.00','2025-11-26 07:35:25','2025-11-26 07:37:25'),(38,'Lapangan Futsal Extreme','3CC3+8HM, Ps. Ambacang, Kec. Kuranji, Kota Padang, Sumatera Barat 25176',-0.92892300,100.40390100,80000,'Lapangan Futsal Extreme adalah lapangan futsal dengan suasana yang cukup energik, memiliki lantai  yang bersih dan licin sehingga cocok untuk permainan cepat. Pencahayaan di dalamnya terang dan merata, sementara area sekitarnya terasa ramai karena berada dekat pusat aktivitas warga, membuatnya sering jadi pilihan untuk latihan tim maupun pertandingan antar komunitas.','parkir toilet','default.jpg','0813770342','08.00 - 00.00','2025-11-26 07:39:55','2025-11-26 07:39:55'),(39,'777 FUTSAL','Jl. Dr. Moh. Hatta No.9, Ps. Ambacang, Kec. Kuranji, Kota Padang, Sumatera Barat 25176',-0.93081600,100.40959000,125000,'777 Futsal merupakan lapangan futsal dengan suasana yang cukup nyaman dan rapi, memiliki permukaan lantai sintetis yang terawat sehingga permainan terasa stabil. Pencahayaan di dalam lapangan terang dan merata, sementara area sekelilingnya berada di lingkungan yang aktif namun tidak terlalu ramai, menjadikannya tempat yang pas untuk latihan rutin maupun pertandingan santai bersama tim.','parkir toilet','default.jpg','082387257775','08.00 - 00.00','2025-11-26 07:42:40','2025-11-26 07:42:40'),(40,'DNA Futsal','komplek, Jl. PGRI II Jl. Raya Belimbing No.10, Kuranji, Kec. Kuranji, Kota Padang, Sumatera Barat 25157',-0.90333800,100.41990800,100000,'DNA Futsal merupakan lapangan futsal dengan suasana yang cukup modern dan tertata rapi, memiliki lantai yang nyaman untuk permainan cepat. Pencahayaannya terang dan merata, sementara area sekitarnya berada di lingkungan yang tenang sehingga cocok untuk latihan tim, permainan santai, maupun pertandingan kecil antar komunitas.','parkir toilet','default.jpg','082381430082','08.00 - 00.00','2025-11-26 07:46:16','2025-11-26 07:46:16'),(41,'ARENA FUTSAL','Koto Baru Nan XX, Kec. Lubuk Begalung, Kota Padang, Sumatera Barat',-0.96699200,100.38271800,120000,'Arena Futsal merupakan lapangan futsal dengan suasana yang cukup luas dan tertata rapi, memiliki lantai  yang nyaman untuk permainan cepat serta pencahayaan terang yang membuat pertandingan tetap jelas di berbagai waktu. Lingkungannya berada di area yang cukup aktif namun tetap terasa aman, menjadikannya pilihan yang cocok untuk latihan rutin, sparing, maupun event kecil antar tim.','parkir toilet','default.jpg','082384179717','08.00 - 00.00','2025-11-26 07:49:02','2025-11-26 07:49:02'),(42,'BB Futsal','39VX+QM8, Jl. Raya Balai Baru, Gn. Sarik, Kec. Kuranji, Kota Padang, Sumatera Barat 25173',-0.90535000,100.39938600,70000,'BB Futsal merupakan lapangan futsal dengan suasana sederhana namun tertata rapi, memiliki lantai  yang cukup nyaman untuk permainan cepat. Pencahayaannya terang dan stabil, membuat pertandingan tetap jelas sepanjang permainan. Lokasinya berada di area yang mudah diakses dan cukup hidup, sehingga sering menjadi pilihan untuk latihan rutin maupun sparing antar tim lokal','parkir toilet','default.jpg','0751213453','08.00 - 00.00','2025-11-26 07:51:24','2025-11-26 07:51:24'),(43,'Gedung Futsal UNAND','3FR6+W7P, Limau Manis, Kec. Pauh, Kota Padang, Sumatera Barat 25176',-0.90790000,100.46115200,150000,'Gedung Futsal UNAND merupakan lapangan futsal yang berada di lingkungan kampus Universitas Andalas, memiliki suasana yang tertutup dan rapi dengan lantai sintetis yang cukup terawat. Pencahayaannya terang dan stabil, sementara area sekitarnya terasa tenang khas kawasan akademik, menjadikannya tempat yang nyaman untuk latihan mahasiswa, sparing antarfakultas, maupun kegiatan olahraga kampus.','parkir toilet','default.jpg','075171389','08.00 - 18.00','2025-11-26 07:56:37','2025-11-26 07:56:37'),(44,'MHS FUTSAL','3CW8+6R6, Jl. Tui Kuranji, Kuranji, Kec. Kuranji, Kota Padang, Sumatera Barat 25171',-0.90440700,100.41747700,110000,'MHS Futsal Padang merupakan lapangan futsal dengan suasana yang rapi dan cukup modern, memiliki lantai sintetis yang nyaman untuk permainan cepat serta pencahayaan terang yang membuat pertandingan terlihat jelas. Lingkungannya berada di area yang mudah diakses dan cukup hidup, sehingga sering menjadi pilihan untuk latihan tim, sparing komunitas, maupun pertandingan santai bersama teman','parkir toilet','default.jpg','081363075050','08.00 - 00.00','2025-11-26 08:01:12','2025-11-26 08:01:12'),(45,'Pandawa Futsal Center And Cafe','3C4P+245, Jl. Sungai Balang, Cupak Tangah, Kec. Pauh, Kota Padang, Sumatera Barat 25158',-0.94475200,100.43572300,100000,'Pandawa Futsal Center and Cafe Padang merupakan lapangan futsal yang menggabungkan area bermain dengan suasana santai khas kafe, menghadirkan pengalaman yang nyaman bagi pemain maupun penonton. Lapangannya menggunakan lantai sintetis yang rapi dengan pencahayaan terang, sementara area kafenya memberikan tempat istirahat yang cozy sebelum atau setelah bermain. Lokasinya berada di area yang cukup ramai namun tetap terasa nyaman, membuatnya cocok untuk latihan, sparing, maupun nongkrong bersama tim.','cafe parkir toilet','default.jpg','0813720209','08.00 - 00.00','2025-11-26 08:14:48','2025-11-26 08:15:12'),(46,'Garuda Futsal','Komp. Kodam, Jl No.G5, Surau Gadang, Kec. Nanggalo, Kota Padang, Sumatera Barat 25173',-0.89913800,100.36804400,80000,'Garuda Futsal Padang merupakan lapangan futsal dengan suasana yang cukup aktif dan energik, memiliki lantai yang rapi sehingga nyaman untuk permainan cepat. Pencahayaan di dalamnya terang dan stabil, sementara lingkungannya berada di area yang mudah dijangkau dan sering dikunjungi pemain dari berbagai komunitas. Tempat ini cocok untuk latihan rutin, sparing, maupun pertandingan santai bersama tim.','parkir toilet','default.jpg','08126623381','08.00 - 23.00','2025-11-26 08:20:03','2025-11-26 08:20:03'),(47,'Radja futsal','398J+GJ, Anduring, Kec. Kuranji, Kota Padang, Sumatera Barat 25171',-0.93379400,100.38176500,100000,'Radja Futsal Padang merupakan lapangan futsal dengan suasana yang cukup hidup dan tertata rapi, menggunakan lantai  yang nyaman untuk permainan cepat. Pencahayaannya terang dan merata, sementara area sekitarnya berada di lingkungan yang mudah dijangkau dan cukup ramai. Tempat ini sering dipilih untuk latihan rutin, sparing antartim, maupun pertandingan santai bersama komunitas lokal.','parkir toilet','default.jpg','08135230533','08.00 - 00.00','2025-11-26 08:23:06','2025-11-26 08:23:06'),(48,'Duta Futsal','497J+5CX, Kurao Pagang, Kec. Nanggalo, Kota Padang, Sumatera Barat 25176',-0.88656800,100.38157700,80000,'Duta Futsal merupakan lapangan futsal dengan suasana yang tertata rapi dan nyaman, menggunakan lantai  yang cukup terawat sehingga enak untuk permainan cepat. Pencahayaannya terang dan merata, sementara lokasinya berada di area yang mudah diakses dan cukup ramai. Tempat ini cocok untuk latihan tim, sparing antarkomunitas, maupun pertandingan santai bersama teman.','parkir toilet','default.jpg','0752131437','08.00 - 00.00','2025-11-26 08:28:07','2025-11-26 08:30:07'),(49,'Green Futsal','3CX2+PGM, Jl. Raya Balai Baru, Gn. Sarik, Kec. Kuranji, Kota Padang, Sumatera Barat 25173',-0.90064400,100.40152800,100000,'Green Futsal di Padang beralamat di Jl. Raya Balai Baru, Gunung Sarik, Kecamatan Kuranji — kamu bisa hubungi lewat nomor 0853‑7471‑4199 untuk reservasi. Lapangan ini berada di area permukiman/perkotaan, jadi akses cukup mudah dari wilayah Kuranji. Jam operasional umum tidak dipastikan secara konsisten di publik, jadi sebaiknya kontak dulu sebelum datang.','parkir kantin','default.jpg','085374714199','08.00 - 00.00','2025-11-26 08:34:54','2025-11-26 08:34:54'),(50,'One Futsal & Badminton','Jl. Raya Gadut No.8, Padang Besi, Kec. Lubuk Kilangan, Kota Padang, Sumatera Barat 25157',-0.94757700,100.45328600,120000,'One Futsal & Badminton di Padang berlokasi di Jl. Raya Gadut No. 8, Padang Besi, Kecamatan Lubuk Kilangan.  Lapangan dan fasilitasnya dibuka tiap hari dari pukul 08.00 sampai 00.00, dan bisa dihubungi lewat nomor 0822‑5469‑0080.','parkir kantin toilet','default.jpg','082254690080','08.00 - 00.00','2025-11-26 08:39:36','2025-11-26 08:40:27'),(51,'Queen Sport Hall','3CHX+MWW, Limau Manis, Kec. Pauh, Kota Padang, Sumatera Barat 25176',-0.92075800,100.45018500,120000,' Queen Sport Hall berada di kawasan Limau Manis, Pauh, menyediakan lapangan futsal dengan rumput sintetis standar, cocok untuk permainan futsal/per pertandingan kecil atau latihan, dan biasanya diakses oleh mahasiswa atau warga sekitar kampus','parkir toilet','default.jpg','0751243257','08.00 - 00.00','2025-11-26 08:42:58','2025-11-26 08:43:45');
/*!40000 ALTER TABLE `lapangan_futsal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lapangan_photos`
--

DROP TABLE IF EXISTS `lapangan_photos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lapangan_photos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lapangan_id` int NOT NULL,
  `photo_url` varchar(255) NOT NULL,
  `is_primary` tinyint(1) DEFAULT '0',
  `caption` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_lapangan_id` (`lapangan_id`),
  CONSTRAINT `lapangan_photos_ibfk_1` FOREIGN KEY (`lapangan_id`) REFERENCES `lapangan_futsal` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lapangan_photos`
--

LOCK TABLES `lapangan_photos` WRITE;
/*!40000 ALTER TABLE `lapangan_photos` DISABLE KEYS */;
INSERT INTO `lapangan_photos` VALUES (10,14,'/uploads/lapangan-1764135525972-46802694.jpg',1,'lapangan kanda ','2025-11-26 05:38:45'),(11,15,'/uploads/lapangan-1764136225282-549968610.jpg',1,'lapang futsal rafhely ulak karang','2025-11-26 05:50:25'),(12,16,'/uploads/lapangan-1764136650902-472423553.jpg',1,'kanda futsal','2025-11-26 05:57:30'),(13,17,'/uploads/lapangan-1764137133457-775058055.jpg',1,'footy futsal','2025-11-26 06:05:33'),(14,18,'/uploads/lapangan-1764137539402-925226488.jpg',1,'gp','2025-11-26 06:12:19'),(15,19,'/uploads/lapangan-1764138103167-202532184.jpg',1,'gsport','2025-11-26 06:21:43'),(16,21,'/uploads/lapangan-1764138582855-634794055.jpg',1,'Foto 1','2025-11-26 06:29:42'),(17,22,'/uploads/lapangan-1764138748079-895878369.jpg',1,'glory','2025-11-26 06:32:28'),(18,23,'/uploads/lapangan-1764139127119-350296273.jpg',1,'SALINGKA FUTSAL','2025-11-26 06:38:47'),(19,24,'/uploads/lapangan-1764139426679-53853356.jpg',1,'Foto 1','2025-11-26 06:43:46'),(20,25,'/uploads/lapangan-1764139874795-368732338.png',1,'Foto 1','2025-11-26 06:51:14'),(21,26,'/uploads/lapangan-1764140109556-256226190.jpg',1,'kenzie futsal','2025-11-26 06:55:09'),(22,27,'/uploads/lapangan-1764140313441-456886341.jpg',1,'priemer','2025-11-26 06:58:33'),(23,28,'/uploads/lapangan-1764140490969-846948973.jpg',1,'Foto 1','2025-11-26 07:01:30'),(24,29,'/uploads/lapangan-1764140853879-236442752.jpg',1,'dallas futsal','2025-11-26 07:07:33'),(25,30,'/uploads/lapangan-1764141132402-729253217.jpg',1,'r','2025-11-26 07:12:12'),(26,31,'/uploads/lapangan-1764141281763-692932393.jpg',1,'prima','2025-11-26 07:14:41'),(27,32,'/uploads/lapangan-1764141530064-214313655.jpg',1,'Foto 1','2025-11-26 07:18:50'),(28,33,'/uploads/lapangan-1764141709924-152051643.jpg',1,'king','2025-11-26 07:21:49'),(29,34,'/uploads/lapangan-1764141903362-990856877.jpg',1,'Foto 1','2025-11-26 07:25:03'),(30,35,'/uploads/lapangan-1764142085388-280508114.jpg',1,'km','2025-11-26 07:28:05'),(31,36,'/uploads/lapangan-1764142244250-171507665.jpg',1,'Foto 1','2025-11-26 07:30:44'),(32,37,'/uploads/lapangan-1764142534159-271068592.jpg',1,'Foto 1','2025-11-26 07:35:34'),(33,38,'/uploads/lapangan-1764142817056-31550098.jpg',1,'Foto 1','2025-11-26 07:40:17'),(34,39,'/uploads/lapangan-1764142985546-425395624.jpg',1,'777 futsal','2025-11-26 07:43:05'),(35,40,'/uploads/lapangan-1764143195692-27130649.jpg',1,'Foto 1','2025-11-26 07:46:35'),(36,41,'/uploads/lapangan-1764143364583-613967534.jpg',1,'Foto 1','2025-11-26 07:49:24'),(37,42,'/uploads/lapangan-1764143501241-116997662.jpg',1,'Foto 1','2025-11-26 07:51:41'),(38,44,'/uploads/lapangan-1764144090826-666296502.png',1,'mhs','2025-11-26 08:01:30'),(39,45,'/uploads/lapangan-1764144936163-609408160.jpg',1,'Foto 1','2025-11-26 08:15:36'),(40,46,'/uploads/lapangan-1764145223629-804749485.jpg',1,'Foto 1','2025-11-26 08:20:23'),(41,47,'/uploads/lapangan-1764145403796-61705514.jpg',1,'Foto 1','2025-11-26 08:23:23'),(42,48,'/uploads/lapangan-1764145750663-458177770.png',1,'Foto 1','2025-11-26 08:29:11'),(43,50,'/uploads/lapangan-1764146392988-536868209.png',1,'Foto 1','2025-11-26 08:39:53'),(44,51,'/uploads/lapangan-1764146661166-302713715.jpg',1,'Foto 1','2025-11-26 08:44:21');
/*!40000 ALTER TABLE `lapangan_photos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `lapangan_with_rating`
--

DROP TABLE IF EXISTS `lapangan_with_rating`;
/*!50001 DROP VIEW IF EXISTS `lapangan_with_rating`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `lapangan_with_rating` AS SELECT 
 1 AS `id`,
 1 AS `nama_lapangan`,
 1 AS `alamat`,
 1 AS `latitude`,
 1 AS `longitude`,
 1 AS `harga_sewa`,
 1 AS `deskripsi`,
 1 AS `fasilitas`,
 1 AS `foto`,
 1 AS `telepon`,
 1 AS `jam_operasional`,
 1 AS `created_at`,
 1 AS `updated_at`,
 1 AS `avg_rating`,
 1 AS `total_reviews`,
 1 AS `total_photos`,
 1 AS `primary_photo`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `rating`
--

DROP TABLE IF EXISTS `rating`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rating` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `lapangan_id` int NOT NULL,
  `rating` int NOT NULL,
  `ulasan` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_lapangan` (`user_id`,`lapangan_id`),
  KEY `lapangan_id` (`lapangan_id`),
  CONSTRAINT `rating_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `rating_ibfk_2` FOREIGN KEY (`lapangan_id`) REFERENCES `lapangan_futsal` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rating`
--

LOCK TABLES `rating` WRITE;
/*!40000 ALTER TABLE `rating` DISABLE KEYS */;
/*!40000 ALTER TABLE `rating` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (3,'admin','admin@futsal.com','$2b$10$fGJYlBEgIC3lE273.XjltepZ.pTEalilTjhQibhGWXbjxyAeIuhAm','admin','2025-11-06 06:25:23','2025-11-06 06:52:26'),(4,'user1','user1@example.com','$2a$10$YourHashedPasswordHere','user','2025-11-06 06:25:23','2025-11-06 06:25:23'),(5,'user','user@gmail.com','$2b$10$olRxQDczbghe2UwGPr1RluyFh8v8VE1F768EtO5QVow./I3XJ/QYG','user','2025-11-06 06:55:27','2025-11-06 06:55:27');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'futsal_db'
--

--
-- Dumping routines for database 'futsal_db'
--

--
-- Final view structure for view `lapangan_with_rating`
--

/*!50001 DROP VIEW IF EXISTS `lapangan_with_rating`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50001 VIEW `lapangan_with_rating` AS select `l`.`id` AS `id`,`l`.`nama_lapangan` AS `nama_lapangan`,`l`.`alamat` AS `alamat`,`l`.`latitude` AS `latitude`,`l`.`longitude` AS `longitude`,`l`.`harga_sewa` AS `harga_sewa`,`l`.`deskripsi` AS `deskripsi`,`l`.`fasilitas` AS `fasilitas`,`l`.`foto` AS `foto`,`l`.`telepon` AS `telepon`,`l`.`jam_operasional` AS `jam_operasional`,`l`.`created_at` AS `created_at`,`l`.`updated_at` AS `updated_at`,coalesce(avg(`r`.`rating`),0) AS `avg_rating`,count(distinct `r`.`id`) AS `total_reviews`,count(distinct `p`.`id`) AS `total_photos`,(select `lapangan_photos`.`photo_url` from `lapangan_photos` where ((`lapangan_photos`.`lapangan_id` = `l`.`id`) and (`lapangan_photos`.`is_primary` = true)) limit 1) AS `primary_photo` from ((`lapangan_futsal` `l` left join `rating` `r` on((`l`.`id` = `r`.`lapangan_id`))) left join `lapangan_photos` `p` on((`l`.`id` = `p`.`lapangan_id`))) group by `l`.`id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- ================================================================
-- VERIFIKASI DATABASE
-- ================================================================
-- Uncomment untuk cek hasil import

-- SELECT 'Database Import Summary' as info;
-- SELECT 'Users' as tabel, COUNT(*) as total FROM users;
-- SELECT 'Lapangan' as tabel, COUNT(*) as total FROM lapangan_futsal;
-- SELECT 'Photos' as tabel, COUNT(*) as total FROM lapangan_photos;
-- SELECT 'Rating' as tabel, COUNT(*) as total FROM rating;

-- ================================================================
-- IMPORT BERHASIL!
-- ================================================================
-- Database futsal_db telah berhasil dibuat
-- 
-- Isi Database:
-- - 38 Lapangan Futsal di Kota Padang
-- - 34 Foto Lapangan
-- - 3 User (1 Admin + 2 User)
-- - 1 View untuk lapangan dengan rating
--
-- Langkah Selanjutnya:
-- 1. Update file .env dengan kredensial database
-- 2. Test koneksi: node test-db.js
-- 3. Jalankan aplikasi: npm start
-- 4. Login dengan admin@futsal.com / admin123
-- 5. GANTI PASSWORD ADMIN segera!
--
-- Untuk bantuan lebih lanjut, lihat:
-- - README.md
-- - EXPORT_IMPORT_GUIDE.md
-- ================================================================

-- Dump completed on 2025-11-26 16:34:41
