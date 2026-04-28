-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jul 08, 2024 at 09:06 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `wisuda45`
--

-- --------------------------------------------------------

--
-- Table structure for table `jurusan`
--

CREATE TABLE `jurusan` (
  `id` int NOT NULL,
  `jurusan` varchar(40) DEFAULT NULL,
  `singkatan` varchar(5) DEFAULT NULL,
  `code` varchar(1) DEFAULT NULL,
  `chief` varchar(100) DEFAULT NULL,
  `session` int NOT NULL DEFAULT '1'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `jurusan`
--

INSERT INTO `jurusan` (`id`, `jurusan`, `singkatan`, `code`, `chief`, `session`) VALUES
(1, 'PRODUKSI PERTANIAN', 'PP', 'A', 'Dwi Rahmawati, SP. MP', 1),
(2, 'TEKNOLOGI PERTANIAN', 'TP', 'B', 'Dr. Yossi Wibisono, S.Tp. MP.', 1),
(3, 'PETERNAKAN', 'TNK', 'C', 'Dr. Ir. Hariadi Subagja, S.Pt. MP, IPM', 1),
(4, 'MANAJEMEN AGRIBISNIS', 'MNA', 'D', 'Taufik Hidayat, SE. M.Si', 1),
(5, 'TEKNOLOGI INFORMASI', 'TI', 'E', 'Hendra Yufit Riskiawan, S.Kom. M.Cs.', 1),
(6, 'BAHASA, KOMUNIKASI DAN PARIWISATA', 'BKP', 'F', 'Enik Rukiati, S.Pd. M.Pd.', 1),
(7, 'KESEHATAN', 'KES', 'G', 'Sustin Farlinda, S.Kom. MT.', 1),
(8, 'TEKNIK', 'TEK', 'H', 'Mochammad Nuruddin, ST. M.Si.', 1),
(9, 'BISNIS', 'BSN', 'I', 'Dessy Putri Andini, S.E., M.M.', 1);

-- --------------------------------------------------------

--
-- Table structure for table `prodi`
--

CREATE TABLE `prodi` (
  `id` int UNSIGNED NOT NULL,
  `prodi` varchar(100) DEFAULT NULL,
  `singkatan` varchar(10) DEFAULT NULL,
  `jurusan` int DEFAULT NULL,
  `active` int DEFAULT NULL,
  `urut` int DEFAULT '1'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `prodi`
--

INSERT INTO `prodi` (`id`, `prodi`, `singkatan`, `jurusan`, `active`, `urut`) VALUES
(1, 'Produksi Tanaman Holtikultura', 'PTH', 1, 1, 5),
(2, 'Produksi Tanaman Perkebunan', 'PTP', 1, 1, 6),
(3, 'Teknik Produksi Benih', 'TPB', 1, 1, 1),
(4, 'Teknologi Produksi Tanaman Pangan', 'TPP', 1, 1, 2),
(5, 'Budidaya Tanaman Perkebunan', 'BTP', 1, 1, 3),
(6, 'Pengelolaan Perkebunan Kopi', 'PPK', 1, 0, 4),
(7, 'Keteknikan Pertanian', 'TEP', 2, 1, 2),
(8, 'Teknologi Industri Pangan', 'TIP', 2, 1, 3),
(9, 'Teknologi Rekayasa Pangan', 'TRP', 2, 1, 1),
(10, 'Produksi Ternak', 'PTNK', 3, 1, 2),
(11, 'Manajemen Bisnis Unggas', 'MBU', 3, 1, 1),
(12, 'Manajemen Agribisnis', 'MNAG', 4, 1, 3),
(13, 'Manajemen Agroindustri', 'MID', 4, 1, 2),
(14, 'Akuntansi Sektor Publik', 'AKP', 9, 1, 5),
(15, 'Manajemen Informatika', 'MIF', 5, 1, 2),
(16, 'Teknik Komputer', 'TKK', 5, 1, 3),
(17, 'Teknik Informatika', 'TIF', 5, 1, 1),
(18, 'Bahasa Inggris', 'BIG', 6, 1, 1),
(19, 'Destinasi Pariwisata', 'DPW', 6, 0, 2),
(20, 'Manajemen Informasi Kesehatan', 'MIK', 7, 1, 1),
(21, 'Gizi Klinik', 'GKL', 7, 1, 3),
(22, 'Teknik Energi Terbarukan', 'TET', 8, 1, 1),
(23, 'Mesin Otomotif', 'MOT', 8, 1, 2),
(24, 'Teknologi Rekayasa Mekatronika', 'TRM', 8, 0, 3),
(25, 'Agribisnis (S2)', 'S2', 4, 1, 1),
(26, 'Teknik Produksi Benih - Program Alih Jenjang', 'TPB-PAJ', 1, 0, 4),
(27, 'Budidaya Tanaman Perkebunan - Program Alih Jenjang', 'BTP-PAJ', 1, 0, 7),
(28, 'Manajemen Bisnis Unggas - Program Alih Jenjang', 'MBU-PAJ', 3, 0, 3),
(29, 'Manajemen Informasi Kesehatan - Program Alih Jenjang', 'MIK-PAJ', 7, 0, 2),
(30, 'Manajemen Agroindustri - Internasional', 'MID-INT', 4, 0, 4),
(31, 'Manajemen Agroindustri - Program Alih Jenjang', 'MID-PAJ', 4, 0, 5),
(32, 'Manajemen Informatika - Internasional', 'MIF-INT', 5, 0, 2),
(33, 'Teknik Informatika - Internasional', 'TIF-INT', 5, 0, 5),
(34, 'Teknik Informatika - Program Alih Jenjang', 'TIF-PAJ', 5, 0, 6);

-- --------------------------------------------------------

--
-- Table structure for table `terbaik`
--

CREATE TABLE `terbaik` (
  `id` int UNSIGNED NOT NULL,
  `nim` varchar(15) NOT NULL,
  `name` varchar(100) NOT NULL,
  `program` varchar(50) DEFAULT NULL,
  `jenjang` varchar(100) DEFAULT NULL,
  `prodi` int NOT NULL,
  `place_birth` varchar(50) DEFAULT NULL,
  `date_birth` date DEFAULT NULL,
  `ipk` varchar(4) DEFAULT NULL,
  `predikat` varchar(100) DEFAULT NULL,
  `session` int DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `terbaik`
--

INSERT INTO `terbaik` (`id`, `nim`, `name`, `program`, `jenjang`, `prodi`, `place_birth`, `date_birth`, `ipk`, `predikat`, `session`) VALUES
(1, 'F31202051', 'ADINDA WULANDARI LAILIYAH', 'Ahli Madya', 'D3', 18, 'PASURUAN', '2002-07-22', '3.63', 'DENGAN PUJIAN (CUM LAUDE)', 1),
(2, 'G42191297', 'DAFFA HANANTA', 'Sarjana Terapan', 'D4', 21, 'SIDOARJO', '2001-04-11', '3.96', 'DENGAN PUJIAN (CUM LAUDE)', 1),
(3, 'P601212385', 'M. CHAIS HABIBULLOH', 'Magister Terapan', 'S2', 25, 'JEMBER', '1994-06-10', '3.97', 'DENGAN PUJIAN (CUM LAUDE)', 1);

-- --------------------------------------------------------

--
-- Table structure for table `wisudawan`
--

CREATE TABLE `wisudawan` (
  `id` int UNSIGNED NOT NULL,
  `nama` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `nim` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `tempat` varchar(37) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `prodi` varchar(4) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `active` int NOT NULL DEFAULT '1'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `wisudawan`
--

INSERT INTO `wisudawan` (`id`, `nama`, `nim`, `tempat`, `tanggal`, `prodi`, `active`) VALUES
(1, 'Alifah Agus Putri', 'A41182017', 'BLITAR', '2000-04-03', '3', 1),
(2, 'Arnetta Arthamevia Hermawan', 'A41190314', 'BANYUWANGI', '2000-11-24', '3', 1),
(3, 'Bunga Assyifa Berliana', 'A41171077', 'JEMBER', '1999-07-31', '3', 1),
(4, 'Diska Olivia Putri', 'A41192452', 'KEDIRI', '2000-12-16', '3', 1),
(5, 'Dwi Satria Nugraha', 'A41190173', 'JEMBER', '2000-12-30', '3', 1),
(6, 'Firdaus Dewi Anggraini Setiawan', 'A41181636', 'TULUNGAGUNG', '1999-09-26', '3', 1),
(7, 'Fitriatus Sa\'Diyah', 'A41190828', 'PROBOLINGGO', '2000-12-22', '3', 1),
(8, 'Imam Fakhrudin', 'A41171451', 'LUMAJANG', '1999-02-10', '3', 1),
(9, 'Khoirunisa Rahmadia', 'A41190267', 'MADIUN', '2001-05-17', '3', 1),
(10, 'M. Zaki Ubaidillah Kholili', 'A41191839', 'BANYUWANGI', '2001-11-03', '3', 1),
(11, 'Mochamad Dardiri', 'A41200933', 'NGANJUK', '1998-10-06', '3', 1),
(12, 'Muchammad Dzulkifli', 'A41170375', 'PASURUAN', '2000-04-23', '3', 1),
(13, 'Muhamad Irfan', 'A41191140', 'KAB. SEMARANG', '2001-04-07', '3', 1),
(14, 'Novaria Rheina Alvioneta', 'A41181946', 'PROBOLINGGO', '1999-11-28', '3', 1),
(15, 'Novita Adi Putri', 'A41190254', 'JEMBER', '2000-09-27', '3', 1),
(16, 'Nur Hidayat Putra', 'A41160307', 'SITUBONDO', '1998-04-17', '3', 1),
(17, 'Prisilia Dwi Yuliartike', 'A41190193', 'JEMBER', '2000-07-09', '3', 1),
(18, 'Rizal Bayu E.', 'A41160734', 'BANYUWANGI', '1998-04-10', '3', 1),
(19, 'Siti Zahra', 'A41170188', 'SITUBONDO', '1999-03-25', '3', 1),
(20, 'Agung Setya Budi', 'A42190288', 'JEMBER', '2001-08-25', '4', 1),
(21, 'Dihanada Maulana', 'A42180921', 'MOJOKERTO', '2000-02-16', '4', 1),
(22, 'Dwi Sanjaya Rahayu Ohee', 'A42192467', 'WAENA', '2000-12-30', '4', 1),
(23, 'Joy Hardlan Saputra', 'A42180090', 'SURABAYA', '2000-02-24', '4', 1),
(24, 'Mochammad Rean Siswanto', 'A42191308', 'BONDOWOSO', '2000-08-14', '4', 1),
(25, 'Nur Rohmatul Faizzah', 'A42181141', 'PONOROGO', '2000-04-06', '4', 1),
(26, 'Zerlinda Kumala Diva', 'A42181166', 'JEPARA', '2000-10-19', '4', 1),
(27, 'Agil Waskita Adi Putra Pamungkas', 'A43190589', 'MADIUN', '2000-10-27', '5', 1),
(28, 'Agus Fatah Mustafa', 'A43170302', 'JEMBER', '1999-08-03', '5', 1),
(29, 'Azizy Zaky Zamzamy', 'A43170490', 'JEMBER', '1999-04-17', '5', 1),
(30, 'Febrianka Tossy Syah Putra', 'A43190699', 'JEMBER', '2001-02-09', '5', 1),
(31, 'Hasan Basri', 'A43171453', 'JEMBER', '1996-09-03', '5', 1),
(32, 'Hilmi Hidayatullah', 'A43171259', 'JEMBER', '1997-09-15', '5', 1),
(33, 'Inesiana Dewi Nawangsari', 'A43190783', 'JEMBER', '2000-11-18', '5', 1),
(34, 'M. Faisal Risky Maulana', 'A43181900', 'JEMBER', '1999-03-03', '5', 1),
(35, 'Naufal Dzaky Tamami Al Azami', 'A43180660', 'JEMBER', '2000-04-02', '5', 1),
(36, 'Noval Deni Fathur Rizal', 'A43171502', 'JEMBER', '1996-06-15', '5', 1),
(37, 'Prinsa Ariestina', 'A43190764', 'BANYUWANGI', '2001-04-07', '5', 1),
(38, 'Rizal Lazuardi', 'A43170506', 'JEMBER', '1998-10-26', '5', 1),
(39, 'Saddam', 'A43171001', 'PROBOLINGGO', '1997-04-06', '5', 1),
(40, 'Sandi Widiyanto', 'A43190551', 'JEMBER', '2000-08-18', '5', 1),
(41, 'Sony Setiawan', 'A43190536', 'JEMBER', '2000-11-04', '5', 1),
(42, 'Suprayogi', 'A43172020', 'SUKOHARJO', '1997-04-06', '5', 1),
(43, 'Arinda Khumairoh', 'A31180065', 'PASURUAN', '2000-08-19', '1', 1),
(44, 'Demoniq Dwi Febrianti', 'A31191474', 'RIAU', '2001-02-01', '1', 1),
(45, 'Ike Wahyu Septiana Dewi', 'A31201450', 'BLITAR', '2001-09-16', '1', 1),
(46, 'Moch.Sahrul Sodikin', 'A32181219', 'PROBOLINGGO', '2000-05-30', '2', 1),
(47, 'Muhammad Fahmi Fairuz Hafiz', 'A32181964', 'JEMBER', '2000-04-06', '2', 1),
(48, 'Muhammad Fathur Romi Alfandi', 'A32191939', 'JEMBER', '2000-12-13', '2', 1),
(49, 'Anis Agustina', 'B41191256', 'LUMAJANG', '2000-08-12', '9', 1),
(50, 'Anisa Berliana Dwi Cahyani', 'B41190977', 'PROBOLINGGO', '2000-11-08', '9', 1),
(51, 'Devina Aulia Putri', 'B41191010', 'BANYUWANGI', '2000-06-27', '9', 1),
(52, 'Deviza Filbadini', 'B41191880', 'PROBOLINGGO', '2001-03-30', '9', 1),
(53, 'Dwi Era Eka Priswana', 'B41190175', 'LAMONGAN', '2001-04-06', '9', 1),
(54, 'Faridatul Jannah', 'B41190685', 'SITUBONDO', '2001-05-24', '9', 1),
(55, 'Ismi Kurnia Alifya', 'B41192161', 'BANYUWANGI', '2000-08-30', '9', 1),
(56, 'Jihan Tania', 'B41190686', 'SITUBONDO', '2001-09-12', '9', 1),
(57, 'Karina Febryastanti', 'B41190403', 'NGANJUK', '2001-02-13', '9', 1),
(58, 'Luthfiya Kinanti Putri Prabowo', 'B41192438', 'BANYUWANGI', '2001-05-03', '9', 1),
(59, 'Meilya Indrawati', 'B41191456', 'MAGETAN', '2001-05-13', '9', 1),
(60, 'Noer Tias Kholifah', 'B41191494', 'SITUBONDO', '2000-12-17', '9', 1),
(61, 'Novia Kusuma Wardani', 'B41191576', 'LUMAJANG', '2000-11-10', '9', 1),
(62, 'Putri Fajar Sari', 'B41190732', 'JEMBER', '2001-06-10', '9', 1),
(63, 'Septelia Dwijayanti', 'B41190575', 'PASURUAN', '2001-09-13', '9', 1),
(64, 'Septi Konita Sari', 'B41191963', 'JEMBER', '2000-09-24', '9', 1),
(65, 'Setyorini Silvia Damayanti', 'B41191072', 'JEMBER', '2000-05-13', '9', 1),
(66, 'Siti Lestari', 'B41190992', 'GRESIK', '2001-04-13', '9', 1),
(67, 'Dimas Bagus Bawono Aji', 'B31202554', 'BANYUWANGI', '2001-05-16', '7', 1),
(68, 'Fachrul Riza', 'B31201725', 'JEMBER', '2001-07-06', '7', 1),
(69, 'M. Darul Fadly', 'B31201382', 'JOMBANG', '2002-03-27', '7', 1),
(70, 'Mabet Nuril Hadi Kusuma', 'B31201720', 'JEMBER', '2001-03-15', '7', 1),
(71, 'Mohammad Susianto', 'B31200534', 'JEMBER', '2002-02-27', '7', 1),
(72, 'Muhammad Hoirul Anam', 'B31201029', 'JEMBER', '2001-09-21', '7', 1),
(73, 'Ramdan Huzein', 'B31202480', 'JEMBER', '2001-10-23', '7', 1),
(74, 'Dhimas Tony Hirmawan Firdausi', 'B32202346', 'JEMBER', '2002-01-13', '8', 1),
(75, 'Muhammad Farhan Fahreza', 'B32200042', 'TUBAN', '2001-06-23', '8', 1),
(76, 'Muhammad Gofur', 'B32200275', 'LUMAJANG', '2000-08-23', '8', 1),
(77, 'Mukhammadsyahrulansori', 'B32200825', 'MOJOKERTO', '2001-06-04', '8', 1),
(78, 'Agustinus Gede Nyoman Mariyanto', 'C41222857', 'AMBUAU', '2000-05-23', '11', 1),
(79, 'Ahmad Ferdiyansah', 'C41191180', 'BANYUWANGI', '2001-01-21', '11', 1),
(80, 'Ahmad Rizal Azizi', 'C41182214', 'JEMBER', '1999-09-23', '11', 1),
(81, 'Andika Maulana Akbar', 'C41190540', 'SITUBONDO', '2000-06-22', '11', 1),
(82, 'Artha Kurniawan', 'C41191859', 'LUMAJANG', '2001-06-08', '11', 1),
(83, 'Delinda Tia Iskandar', 'C41190761', 'SIDOARJO', '2001-01-19', '11', 1),
(84, 'Dinda Wahyu Amalia', 'C41222817', 'PROBOLINGGO', '2000-09-01', '11', 1),
(85, 'Eka Kurniawan', 'C41181072', 'SITUBONDO', '1999-09-23', '11', 1),
(86, 'Faris Muizzul Haqqi', 'C41192424', 'JEMBER', '2000-06-29', '11', 1),
(87, 'Gema Ramadhika Mardian', 'C41171948', 'JEMBER', '1999-12-17', '11', 1),
(88, 'Idham Ardiansyah', 'C41190595', 'LUMAJANG', '2001-02-22', '11', 1),
(89, 'Ikhlasul Qori Al Faridzi', 'C41170967', 'LUMAJANG', '1998-10-12', '11', 1),
(90, 'Ira Octavia Sari', 'C41190224', 'BANYUWANGI', '2001-10-17', '11', 1),
(91, 'Irfan Junaidi', 'C41171708', 'SUMENEP', '1998-02-15', '11', 1),
(92, 'Mochamad Pancakti Ayubi', 'C41191296', 'JEMBER', '2000-10-01', '11', 1),
(93, 'Mohammad Anom Suroto', 'C41190352', 'JEMBER', '2000-02-22', '11', 1),
(94, 'Muhammad Nasihul Ibad', 'C41171580', 'JEMBER', '1998-08-14', '11', 1),
(95, 'Muhammad Sidiq Fitriyanto', 'C41191137', 'KAB. SEMARANG', '2000-12-30', '11', 1),
(96, 'Nur Kolis', 'C41191424', 'MADIUN', '2000-08-07', '11', 1),
(97, 'Putri Fitria Yuniarto', 'C41190684', 'SITUBONDO', '2001-06-18', '11', 1),
(98, 'Wahib Moh. Ridho Rojabi', 'C41191940', 'SITUBONDO', '2000-10-21', '11', 1),
(99, 'Ahmad Gufron Utomo', 'C31201294', 'JEMBER', '2000-05-02', '10', 1),
(100, 'Aulyan Yova Hidayat', 'C31192086', 'JEMBER', '2001-07-24', '10', 1),
(101, 'Rico M Putra Lestari', 'C31192151', 'JEMBER', '2000-04-14', '10', 1),
(102, 'Diar Fidi Astutik,Sp.', 'P601212392', 'JEMBER', '1982-08-13', '25', 1),
(103, 'M. Chais Habibulloh', 'P601212385', 'JEMBER', '1994-06-10', '25', 1),
(104, 'Rihan Firdaus', 'P601200939', 'BANGKALAN', '1992-10-01', '25', 1),
(105, 'Yopi Hendrawan', 'P601212394', 'JEMBER', '1982-11-22', '25', 1),
(106, 'Abda Farqi Baina', 'D41202505', 'LABUHAN RATU', '2000-09-09', '13', 1),
(107, 'Achmad Faisyal Lutfi Efendi', 'D41190414', 'JEMBER', '2000-10-28', '13', 1),
(108, 'Anatasya Litisya Puttileihalat', 'D41202563', 'SORONG', '2002-08-16', '13', 1),
(109, 'Annisa Firdausy Nuzullah', 'D41221757', 'LAMONGAN', '2000-12-23', '13', 1),
(110, 'Candra Dwi Prayogo', 'D41222230', 'JEMBER', '2000-03-31', '13', 1),
(111, 'Catharina Santa Disiulina Novelina Sitanggang', 'D41201696', 'SITUBONDO', '2001-11-14', '13', 1),
(112, 'Denaros Dwidara Yulia', 'D41201283', 'JEMBER', '2001-07-28', '13', 1),
(113, 'Dhella Izzah Afqorinah', 'D41221947', 'BANYUWANGI', '1999-11-04', '13', 1),
(114, 'Dian Septi Kamaratih', 'D41192343', 'BANYUWANGI', '1999-09-12', '13', 1),
(115, 'Dini Ayu Pratiwi', 'D41201301', 'PROBOLINGGO', '2001-11-01', '13', 1),
(116, 'Emiya Dwi Puri Br Sembiring', 'D41200972', 'SUKANDEBI', '2002-02-25', '13', 1),
(117, 'Fauzan Nugroho', 'D41190646', 'JEMBER', '2001-02-04', '13', 1),
(118, 'Fenti Nur Ahada', 'D41192193', 'MOJOKERTO', '2001-01-07', '13', 1),
(119, 'Fidhotul Khafiyah', 'D41190502', 'JEMBER', '2001-03-27', '13', 1),
(120, 'Fiona Yudianti Putri', 'D41171860', 'JEMBER', '1998-06-30', '13', 1),
(121, 'Fira Wahyuni', 'D41201164', 'BONDOWOSO', '2002-01-04', '13', 1),
(122, 'Fitroh Balqish Maharani', 'D41200070', 'LUMAJANG', '2002-01-01', '13', 1),
(123, 'Galang Brilliant Asadullah', 'D41190365', 'PROBOLINGGO', '2000-03-18', '13', 1),
(124, 'Gracia Fiorina', 'D41202474', 'TAMIANG LAYANG', '2002-06-03', '13', 1),
(125, 'Irma Yunita Intan Pratiwi', 'D41200609', 'SITUBONDO', '2001-08-19', '13', 1),
(126, 'Ishmatun Nashihah', 'D41201274', 'PONOROGO', '2002-09-06', '13', 1),
(127, 'Jasmine Nur Azizah Febriantika', 'D41201383', 'SITUBONDO', '2002-02-07', '13', 1),
(128, 'Lina Aulia Priani', 'D41191156', 'SITUBONDO', '2000-09-02', '13', 1),
(129, 'Luluk Saida', 'D41201650', 'PROBOLINGGO', '2002-07-06', '13', 1),
(130, 'Melati Kusuma Wardani', 'D41171149', 'JEMBER', '1998-08-29', '13', 1),
(131, 'Misbahul Munir', 'D41222242', 'JEMBER', '2000-03-15', '13', 1),
(132, 'Muhammad Zulfikar Kun Cahyadi', 'D41222145', 'JEMBER', '1999-11-05', '13', 1),
(133, 'Musaiyaroh Kamaliatun Karima', 'D41181889', 'LUMAJANG', '2000-04-24', '13', 1),
(134, 'Naila Maghfiroh', 'D41200662', 'PAMEKASAN', '2002-04-11', '13', 1),
(135, 'Nia Siti Maryam', 'D41201060', 'CIREBON', '2002-07-03', '13', 1),
(136, 'Novi Azizah', 'D41201117', 'TUBAN', '2002-04-30', '13', 1),
(137, 'Nufichana Rochma Harlita', 'D41200260', 'PASURUAN', '2002-02-21', '13', 1),
(138, 'Nur Fadhilah', 'D41202369', 'SITUBONDO', '2001-05-25', '13', 1),
(139, 'Nur Khilmiatus Sa\'Adah', 'D41222046', 'MOJOKERTO', '2000-02-15', '13', 1),
(140, 'Nurul Huda', 'D41222287', 'SUMENEP', '2000-04-01', '13', 1),
(141, 'Olivia Septa Millenia', 'D41190660', 'JEMBER', '2000-07-28', '13', 1),
(142, 'Omar Luthfi Marella', 'D41222295', 'NGANJUK', '1999-09-22', '13', 1),
(143, 'Putri Aprilia Puspita Sari', 'D41190667', 'JEMBER', '2000-04-12', '13', 1),
(144, 'Putri Resti Haniati', 'D41222297', 'KEDIRI', '2000-03-27', '13', 1),
(145, 'Rahma Sarita', 'D41222212', 'TRENGGALEK', '2000-02-24', '13', 1),
(146, 'Risma Indriani', 'D41221716', 'JEMBER', '2000-09-26', '13', 1),
(147, 'Rosalina Qorinal Husna', 'D41201677', 'JEMBER', '2002-05-02', '13', 1),
(148, 'Rosidatul Maskuron', 'D41222098', 'JEMBER', '1999-10-31', '13', 1),
(149, 'Rozqi Firza Alif Firdauzi', 'D41221810', 'JEMBER', '1995-05-22', '13', 1),
(150, 'Sabilla Jasmine Belinda', 'D41222291', 'MADIUN', '2000-08-23', '13', 1),
(151, 'Safira Amidya', 'D41222267', 'JEMBER', '1998-04-24', '13', 1),
(152, 'Salma Frida Valentina', 'D41181124', 'BLITAR', '1999-12-17', '13', 1),
(153, 'Silvia Safitri', 'D41222279', 'JEMBER', '1999-12-09', '13', 1),
(154, 'Siska Anjar Sari', 'D41201413', 'MOJOKERTO', '2002-04-17', '13', 1),
(155, 'Syamrotul Fiqriya', 'D41200136', 'JEMBER', '2002-11-01', '13', 1),
(156, 'Tri Yoga Kriyatsa', 'D41161585', 'JEMBER', '1997-09-21', '13', 1),
(157, 'Trysna Puji Alfarisky', 'D41222271', 'BANYUWANGI', '2000-01-27', '13', 1),
(158, 'Veronika Siwana', 'D41172265', 'BINTUNI', '1997-04-11', '13', 1),
(159, 'Vicky Firmansyah', 'D41222070', 'BANYUWANGI', '1998-01-07', '13', 1),
(160, 'Viola Dwi Andita', 'D41190960', 'JEMBER', '2001-07-25', '13', 1),
(161, 'Yanistia Fara Anggista', 'D41202360', 'LUMAJANG', '2002-05-29', '13', 1),
(162, 'Yutsyak Maulana Arief', 'D41221758', 'SITUBONDO', '2000-01-17', '13', 1),
(163, 'Aufara Fahreza', 'D31192476', 'PROBOLINGGO', '1999-09-04', '12', 1),
(164, 'Rizal Mukarram', 'D31191624', 'LHOKSEUMAWE', '2001-07-24', '12', 1),
(165, 'Achmad Ali Faishol', 'E41212488', 'BOJONEGORO', '1999-11-12', '17', 1),
(166, 'Achmad Faliqul Isbah', 'E41202121', 'BONDOWOSO', '1987-01-26', '17', 1),
(167, 'Ajeng Tias Wulandari', 'E41201015', 'BONDOWOSO', '2002-06-16', '17', 1),
(168, 'Alief Pasha Ibrahim', 'E41222294', 'PROBOLINGGO', '1999-12-18', '17', 1),
(169, 'Ardian Hilmi Pramulintang', 'E41202334', 'JEMBER', '2001-12-09', '17', 1),
(170, 'Azizatul Mashwafah', 'E41201583', 'PROBOLINGGO', '2001-10-26', '17', 1),
(171, 'Baharudin Hasan', 'E41221604', 'LUMAJANG', '1999-07-25', '17', 1),
(172, 'Devandra Lukito Wibisono', 'E41191862', 'KEDIRI', '2000-11-16', '17', 1),
(173, 'Erina Sudrajad', 'E41222266', 'JEMBER', '2000-03-02', '17', 1),
(174, 'Farid Wahyudiono', 'E41221693', 'JEMBER', '1988-05-08', '17', 1),
(175, 'Fauzan Abdillah', 'E41201367', 'JEMBER', '2001-05-27', '17', 1),
(176, 'Fikri Haikal', 'E41222288', 'JEMBER', '1999-05-11', '17', 1),
(177, 'Hani\'Atul Khoiriyah', 'E41201173', 'NGANJUK', '2002-02-10', '17', 1),
(178, 'Hofidatul Afiyah', 'E41221795', 'PROBOLINGGO', '2000-11-20', '17', 1),
(179, 'Hyuan Ind Shee Svadiva Bastyane Firmansyah', 'E41200352', 'LAMONGAN', '2002-07-08', '17', 1),
(180, 'Indah Nur Mahmuda', 'E41201220', 'JEMBER', '2001-07-11', '17', 1),
(181, 'Inggrid Amalia Sabrina', 'E41200642', 'JEMBER', '2002-05-27', '17', 1),
(182, 'Komariah', 'E41222146', 'BONDOWOSO', '2000-04-23', '17', 1),
(183, 'M. Pandu Gautama Wiranagara', 'E41222063', 'JEMBER', '2000-04-24', '17', 1),
(184, 'Muchammad Devan Ferdiansyah', 'E41191971', 'JEMBER', '2000-10-22', '17', 1),
(185, 'Muhammad Aditya Martono', 'E41221847', 'JEMBER', '1998-11-03', '17', 1),
(186, 'Muhammad Iqbal Baihaqi', 'E41222293', 'BANYUWANGI', '2000-09-30', '17', 1),
(187, 'Muhammad Jamalludin', 'E41180658', 'PROBOLINGGO', '1999-05-17', '17', 1),
(188, 'Muhammad Khairu Raziki', 'E41180869', 'BONDOWOSO', '2000-06-20', '17', 1),
(189, 'Muhammad Khoirul Rosikin', 'E41200320', 'JEMBER', '2002-07-09', '17', 1),
(190, 'Muhammad Rafi', 'E41222286', 'SITUBONDO', '1999-11-06', '17', 1),
(191, 'Muhammad Wildan Ilham Mubaroq', 'E41222014', 'JEMBER', '2000-08-16', '17', 1),
(192, 'Nada Hasni Muhammad', 'E41221576', 'JEMBER', '1999-12-14', '17', 1),
(193, 'Nila Amalia', 'E41200368', 'BANYUWANGI', '2002-12-16', '17', 1),
(194, 'Nur Ardiansyah', 'E41222268', 'SUMENEP', '2001-01-31', '17', 1),
(195, 'Nur Muhammad Syahbana R', 'E41191868', 'JEMBER', '2000-11-19', '17', 1),
(196, 'Qori Nur Dianali', 'E41200122', 'KEDIRI', '2002-03-07', '17', 1),
(197, 'Ridho Trifianto', 'E41222224', 'BOJONEGORO', '1995-06-06', '17', 1),
(198, 'Rifqi Febri Vandhika', 'E41200064', 'BANYUWANGI', '2002-02-23', '17', 1),
(199, 'Ruary Vina Muqorobin', 'E41200594', 'SIDOARJO', '2002-02-06', '17', 1),
(200, 'Sandistya Diski Aprilian', 'E41172079', 'JEMBER', '1999-04-01', '17', 1),
(201, 'Savina Zahro', 'E41202535', 'PRINGSEWU', '2001-07-23', '17', 1),
(202, 'Selviatun Hasanah', 'E41201115', 'BONDOWOSO', '2002-05-07', '17', 1),
(203, 'Shihab Alfaris Sitorus', 'E41180888', 'LUMAJANG', '2000-01-28', '17', 1),
(204, 'Siti Ingefatul Komariah', 'E41200638', 'JEMBER', '2002-08-18', '17', 1),
(205, 'Sofia Adawiyah', 'E41202327', 'SITUBONDO', '2001-05-01', '17', 1),
(206, 'Tanti Wulansari', 'E41202195', 'LUMAJANG', '2001-03-26', '17', 1),
(207, 'Tharixs Akbar Ibnu Azis', 'E41200058', 'JEMBER', '2002-04-18', '17', 1),
(208, 'Yuni Indah Sari', 'E41222296', 'BANYUWANGI', '2000-06-30', '17', 1),
(209, 'Iftitah Aprillia Afiandra', 'E31181377', 'PROBOLINGGO', '0000-00-00', '15', 1),
(210, 'Kevin Rahandika Wibawa', 'E31181492', 'JEMBER', '0000-00-00', '15', 1),
(211, 'Ahmad Aleif Wahid', 'E32200460', 'JEMBER', '2002-09-07', '16', 1),
(212, 'Andiko Riski Samputra', 'E32192036', 'JEMBER', '2000-06-05', '16', 1),
(213, 'Firdan Ali Azzami', 'E32190640', 'SUMENEP', '2002-03-18', '16', 1),
(214, 'Rifki Purwa Prayoga', 'E32190807', 'MERAUKE', '2000-08-12', '16', 1),
(215, 'Adinda Wulandari Lailiyah', 'F31202051', 'PASURUAN', '2002-07-22', '18', 1),
(216, 'Anisa Casey Nabila', 'F31202282', 'LAMPUNG', '2001-09-14', '18', 1),
(217, 'Agustin Melinia Dwi Rahmawati', 'G41190338', 'BONDOWOSO', '2000-08-04', '20', 1),
(218, 'Alvia Irin Angelina', 'G41192470', 'MEDAN', '2001-01-09', '20', 1),
(219, 'Alviyan Mahendra', 'G41190428', 'LUMAJANG', '2001-01-28', '20', 1),
(220, 'Alya Arika', 'G41212474', 'MAKASSAR', '2000-03-23', '20', 1),
(221, 'Annisa Nur Islami', 'G41192363', 'BANYUWANGI', '2001-04-04', '20', 1),
(222, 'Aprillia Maya Puspitasari', 'G41192168', 'JEMBER', '2000-04-15', '20', 1),
(223, 'Arga Kanya Dhanastra', 'G41192240', 'PROBOLINGGO', '2000-09-06', '20', 1),
(224, 'Ari Dwi Diar Pariswara', 'G41192431', 'MOJOKERTO', '2001-05-01', '20', 1),
(225, 'Arrizka Tanthifah', 'G41192046', 'LUMAJANG', '2000-04-11', '20', 1),
(226, 'Arya Yuniar Putra Pratama', 'G41190261', 'NGANJUK', '2001-06-06', '20', 1),
(227, 'Auliannisa Fadila', 'G41180501', 'SUMENEP', '1999-12-02', '20', 1),
(228, 'Awiera Shalshabila Alifa Putri', 'G41192169', 'JEMBER', '2000-10-10', '20', 1),
(229, 'Ayu Dea Saputri Insyra', 'G41191788', 'LUBUK LINGGAU', '2001-03-27', '20', 1),
(230, 'Calista Widya Adrianti', 'G41190495', 'MAGETAN', '2000-08-23', '20', 1),
(231, 'Choiriyah Az Zahro', 'G41191699', 'AIR PUTIH ULU', '2001-01-26', '20', 1),
(232, 'Deanissa Aulia', 'G41190578', 'BANYUWANGI', '2001-06-20', '20', 1),
(233, 'Devanda Fharelya', 'G41190945', 'TRENGGALEK', '2001-07-10', '20', 1),
(234, 'Devi Armadani', 'G41181765', 'SURABAYA', '1999-12-06', '20', 1),
(235, 'Dewi Risdayanti', 'G41212460', 'PUNNIA', '1999-09-01', '20', 1),
(236, 'Dhela Kalis Moordhaya', 'G41182136', 'LUMAJANG', '2000-02-29', '20', 1),
(237, 'Dhevi Maulida Alvianti', 'G41192118', 'PROBOLINGGO', '2000-10-08', '20', 1),
(238, 'Dita Destya Pitaloka', 'G41190195', 'MOJOKERTO', '2000-12-12', '20', 1),
(239, 'Dita Tinsi Riani', 'G41191535', 'TUGUMULYO', '2000-12-12', '20', 1),
(240, 'Dwi Juli Ariyanti', 'G41190251', 'SAMPIT', '2001-07-26', '20', 1),
(241, 'Dyah Palupi Budiningsih', 'G41212457', 'YOGYAKARTA', '1983-09-04', '20', 1),
(242, 'Dzanuarisma Hernada Syafira', 'G41192059', 'KEDIRI', '2001-01-12', '20', 1),
(243, 'Ellyta Indah Dian Puspitasari', 'G41170228', 'JEMBER', '1998-05-07', '20', 1),
(244, 'Elza Arvanissa Jannah', 'G41190820', 'JOMBANG', '2001-04-05', '20', 1),
(245, 'Evira Afrida', 'G41212430', 'PASURUAN', '1988-03-11', '20', 1),
(246, 'Evy Setyowati', 'G41212467', 'BANYUWANGI', '1998-07-08', '20', 1),
(247, 'Fahrezi Ahmad Dewanto', 'G41190580', 'TUBAN', '2000-07-02', '20', 1),
(248, 'Farah Dilla Wulandari', 'G41192364', 'BANGKALAN', '2000-10-09', '20', 1),
(249, 'Fatimatus Zahro', 'G41192102', 'LUMAJANG', '2000-12-26', '20', 1),
(250, 'Hani Dania Zata Lini', 'G41192397', 'JEMBER', '2000-10-09', '20', 1),
(251, 'Hasna Wildan Mahfudhoh', 'G41212397', 'CILACAP', '2000-10-19', '20', 1),
(252, 'Ida Ayu Kurnia Dewi', 'G41190963', 'KARANGASEM', '2000-09-20', '20', 1),
(253, 'Ihab Majdi', 'G41191169', 'SUMENEP', '2001-03-24', '20', 1),
(254, 'Ika Hestiana Edy', 'G41190235', 'SITUBONDO', '2001-01-04', '20', 1),
(255, 'Jihannah Nur Laila', 'G41191001', 'JEMBER', '2001-06-14', '20', 1),
(256, 'Kavin Akmaliah Rizky Shamila', 'G41192400', 'GEROKGAK', '2000-10-22', '20', 1),
(257, 'Khofifah Nur\'Aini', 'G41192315', 'JEMBER', '2001-10-04', '20', 1),
(258, 'Kuni Adilata', 'G41190498', 'PASURUAN', '2001-02-13', '20', 1),
(259, 'Lusiana Savira Wijaya', 'G41170370', 'SITUBONDO', '1999-02-10', '20', 1),
(260, 'Lutfi Anindhitya', 'G41190543', 'LUMAJANG', '2001-06-24', '20', 1),
(261, 'Maria Balqis', 'G41191941', 'JEMBER', '2000-08-23', '20', 1),
(262, 'Maria Emilia Ally', 'G41192130', 'BANJARBARU', '2001-08-23', '20', 1),
(263, 'Maulina Alfi Rahmawati', 'G41212480', 'GROBOGAN', '2000-08-28', '20', 1),
(264, 'Misbakhul Munir', 'G41171331', 'LUMAJANG', '1998-08-31', '20', 1),
(265, 'Nur Faiza Hardiyanti', 'G41192313', 'JEMBER', '2001-01-11', '20', 1),
(266, 'Nurul Fadillah Azizah', 'G41192266', 'JEMBER', '2000-05-13', '20', 1),
(267, 'Prilia Nabilah Ramantika', 'G41181495', 'JEMBER', '1999-04-30', '20', 1),
(268, 'Riana Fitria Anggraeni', 'G41190260', 'LUMAJANG', '2001-12-15', '20', 1),
(269, 'Riska Isyraq Ramadhani', 'G41191073', 'PROBOLINGGO', '2000-12-03', '20', 1),
(270, 'Sandi Nur Azizah', 'G41191914', 'JEMBER', '2001-02-23', '20', 1),
(271, 'Sanuri Istiqamah', 'G41190950', 'SUMENEP', '2001-11-29', '20', 1),
(272, 'Savira Puteri Wulandari', 'G41190481', 'JEMBER', '2000-05-20', '20', 1),
(273, 'Selfi Amalia', 'G41190412', 'JEMBER', '2001-07-13', '20', 1),
(274, 'Shindy Putri Nandasari', 'G41192429', 'LUMAJANG', '2001-02-09', '20', 1),
(275, 'Siska Ainul Kiromah', 'G41191989', 'BONDOWOSO', '2000-08-24', '20', 1),
(276, 'Sonia Putri Haris Fadilah', 'G41192270', 'LUMAJANG', '2000-09-18', '20', 1),
(277, 'Suhartanty Afifah Rahmatillah', 'G41182246', 'BONDOWOSO', '1999-10-23', '20', 1),
(278, 'Sysilia Mahendra Ainunnisa', 'G41192375', 'MOJOKERTO', '2000-09-03', '20', 1),
(279, 'Takbirotul Fitri Suryanti', 'G41181849', 'LUMAJANG', '2000-01-08', '20', 1),
(280, 'Titania Mila Putri', 'G41192058', 'BONDOWOSO', '2000-05-24', '20', 1),
(281, 'Tyas Errica Dewi Maharani', 'G41191856', 'JOMBANG', '2000-03-28', '20', 1),
(282, 'Vina Fitria Rahayu', 'G41171562', 'PROBOLINGGO', '1999-01-12', '20', 1),
(283, 'Vita Madani', 'G41190392', 'BONDOWOSO', '2000-12-09', '20', 1),
(284, 'Wiqoyati Maryam', 'G41212476', 'MEDAN', '1999-07-09', '20', 1),
(285, 'Yemima Septa Claudia Simamora', 'G41191164', 'RANTAUPRAPAT', '2001-09-10', '20', 1),
(286, 'Zahwa Naning Amellya', 'G41191398', 'BANGKALAN', '2001-02-18', '20', 1),
(287, 'Adwilia Khusnul Khotimah', 'G42192288', 'PROBOLINGGO', '2001-04-13', '21', 1),
(288, 'Aflah Maulana Fikriatullah', 'G42190821', 'SITUBONDO', '2001-01-09', '21', 1),
(289, 'Ainur Rahmatillah', 'G42170065', 'BONDOWOSO', '2000-06-07', '21', 1),
(290, 'Alisa Zam Zam Firdaus', 'G42190454', 'JEMBER', '2000-05-04', '21', 1),
(291, 'Alviranda Nur Trimulia Dewi', 'G42192367', 'BANYUWANGI', '2000-07-18', '21', 1),
(292, 'Asri Mulyaningrum', 'G42201646', 'PONOROGO', '2001-10-16', '21', 1),
(293, 'Astri Yustyasrini', 'G42191979', 'LUMAJANG', '2000-08-18', '21', 1),
(294, 'Athaillah Desdelasari', 'G42190989', 'SIDOARJO', '2000-12-08', '21', 1),
(295, 'Atik Septi Rahayu', 'G42191122', 'JOMBANG', '2000-09-15', '21', 1),
(296, 'Azizah Nurlaili Wijayanti', 'G42181657', 'NGANJUK', '2000-05-09', '21', 1),
(297, 'Caecilia Virgita Defa Tedjasurja', 'G42190418', 'JEMBER', '2000-09-15', '21', 1),
(298, 'Daffa Hananta', 'G42191297', 'SIDOARJO', '2001-04-11', '21', 1),
(299, 'Dewi Handisca Raudatul Jannah', 'G42192323', 'KEDIRI', '2000-05-15', '21', 1),
(300, 'Dian Puji Diarti', 'G42192257', 'BANYUWANGI', '2000-12-30', '21', 1),
(301, 'Diana Nur Azizah', 'G42190671', 'MOJOKERTO', '2001-05-12', '21', 1),
(302, 'Dika Samudera Azranofrizal', 'G42192345', 'SITUBONDO', '2001-07-07', '21', 1),
(303, 'Dinda Aulia Permata Putri', 'G42192434', 'JEMBER', '2000-05-02', '21', 1),
(304, 'Ditya Eryanti', 'G42190775', 'BANYUWANGI', '2001-02-06', '21', 1),
(305, 'Eka Citra Lelisia', 'G42192026', 'NGANJUK', '2000-10-15', '21', 1),
(306, 'Eni Nadiatul Azizah', 'G42191706', 'BONDOWOSO', '2000-05-21', '21', 1),
(307, 'Fanesha Dian', 'G42160994', 'SURABAYA', '1998-01-15', '21', 1),
(308, 'Fatimah Az - Zahra', 'G42171734', 'MALANG', '1999-09-27', '21', 1),
(309, 'Febri Styawati', 'G42190713', 'MADIUN', '2000-02-09', '21', 1),
(310, 'Iftitah Hidayati', 'G42190439', 'LUMAJANG', '2001-06-14', '21', 1),
(311, 'Ima Nissaul Aulia', 'G42190273', 'KEDIRI', '2001-03-03', '21', 1),
(312, 'Indah Safitri', 'G42191329', 'GRESIK', '2001-02-03', '21', 1),
(313, 'Irine Ivia Pramesti', 'G42190571', 'BANYUWANGI', '2001-06-16', '21', 1),
(314, 'Khimatun Ni\'mah', 'G42190737', 'BANGKALAN', '2001-11-22', '21', 1),
(315, 'Miftahul Ma\'rifah', 'G42190579', 'JOMBANG', '2001-04-18', '21', 1),
(316, 'Mitha Andriani', 'G42192422', 'PASURUAN', '2001-01-27', '21', 1),
(317, 'Muhammad Mushlih Al \'Aadil', 'G42182070', 'JEMBER', '1999-01-29', '21', 1),
(318, 'Nabila Yusrina Firdaus Sofie', 'G42191810', 'BANYUWANGI', '2000-08-02', '21', 1),
(319, 'Nadia Salsabil Laila', 'G42190457', 'JEMBER', '2000-06-17', '21', 1),
(320, 'Nailul Amalia', 'G42190533', 'SRONO', '2000-03-11', '21', 1),
(321, 'Nathania Elsatya Fernandya', 'G42190438', 'PROBOLINGGO', '2001-02-28', '21', 1),
(322, 'Novita Sari', 'G42192369', 'BONDOWOSO', '2000-10-16', '21', 1),
(323, 'Nur Azizah Thorikhur Rohmah', 'G42192108', 'JEMBER', '2001-07-02', '21', 1),
(324, 'Nur Faiqah', 'G42192085', 'SUMENEP', '2000-11-30', '21', 1),
(325, 'Nurul Aini', 'G42160082', 'BANYUWANGI', '1997-09-18', '21', 1),
(326, 'Olivia Tarrega', 'G42192069', 'JEMBER', '2000-09-24', '21', 1),
(327, 'Putri Andrea Febrianti', 'G42192049', 'BONDOWOSO', '2001-02-26', '21', 1),
(328, 'Qori Ningtias', 'G42190641', 'SUMENEP', '2000-09-21', '21', 1),
(329, 'Rafidah Wulantika', 'G42191876', 'BANYUWANGI', '2000-11-05', '21', 1),
(330, 'Rahma Aisyah Ardiyani', 'G42190813', 'JEMBER', '2001-07-03', '21', 1),
(331, 'Rhegita Devi Safitri', 'G42190770', 'LAMONGAN', '2000-12-25', '21', 1),
(332, 'Rika Esty Julita Eda Pratiwi', 'G42190516', 'JEMBER', '2000-07-07', '21', 1),
(333, 'Risa Kusumawati', 'G42191995', 'BANYUWANGI', '2001-05-11', '21', 1),
(334, 'Rita Indri Tricahya', 'G42190970', 'BANGKALAN', '2000-05-09', '21', 1),
(335, 'Rizky Mely Andhini', 'G42191590', 'BONDOWOSO', '2000-05-16', '21', 1),
(336, 'Safina Balqis', 'G42171384', 'SITUBONDO', '1998-12-02', '21', 1),
(337, 'Sarah Likhita Vidya Dewi', 'G42182230', 'JEMBER', '2000-03-07', '21', 1),
(338, 'Sathiyratul Mukarromah', 'G42191353', 'PROBOLINGGO', '2001-02-17', '21', 1),
(339, 'Selvi Yuanita Shilhah', 'G42170776', 'GRESIK', '2000-01-22', '21', 1),
(340, 'Shine Himayatus Shorofil', 'G42192365', 'JEMBER', '2000-09-28', '21', 1),
(341, 'Siti Juwairiyah Dwi Lestari', 'G42182090', 'SITUBONDO', '2000-08-04', '21', 1),
(342, 'Siti Nurhalisa', 'G42192370', 'BONDOWOSO', '2001-05-25', '21', 1),
(343, 'SITI UNAIZAH', 'G42150734', 'JEMBER', '1997-10-31', '21', 1),
(344, 'Siwi Indriyanti Ernanda', 'G42201582', 'MAGETAN', '2002-05-25', '21', 1),
(345, 'Sovita Aidah Bahri', 'G42190763', 'SUMENEP', '2001-12-31', '21', 1),
(346, 'Sri Widya Kiki Listanti Partomo', 'G42181593', 'BANDUNG', '1999-05-19', '21', 1),
(347, 'Syaifa Dzulhij Erviorizka', 'G42190144', 'BONDOWOSO', '2001-03-10', '21', 1),
(348, 'Tentya Khoirunnisa', 'G42191487', 'TUBAN', '2001-04-30', '21', 1),
(349, 'Tiara Jaqquelien', 'G42190366', 'PONOROGO', '2001-03-07', '21', 1),
(350, 'Triksy Tiara Amanda', 'G42192312', 'JEMBER', '2001-03-01', '21', 1),
(351, 'Ulfia Madinah', 'G42170296', 'JEMBER', '1998-03-04', '21', 1),
(352, 'Unsilatur Rohmah H', 'G42191516', 'SAMPANG', '2000-11-08', '21', 1),
(353, 'Vevita Anggelyna', 'G42192352', 'JEMBER', '2000-08-29', '21', 1),
(354, 'Vida Austika Firlia Sekarsari', 'G42190186', 'JEMBER', '2001-04-10', '21', 1),
(355, 'Wardah Kurnia Syukri Hamidah', 'G42190319', 'PROBOLINGGO', '2001-10-13', '21', 1),
(356, 'Yumna Wansa', 'G42171735', 'MUSI RAWAS', '1999-10-31', '21', 1),
(357, 'Yustina Kotouki', 'G42182285', 'TIMEPA', '2001-04-14', '21', 1),
(358, 'Zahwa Annisa Meyda', 'G42191173', 'MOJOKERTO', '2001-05-24', '21', 1),
(359, 'Achmad Archam Sya\'Bana', 'H41201078', 'SIDOARJO', '2001-11-14', '22', 1),
(360, 'Adel Yahzunka', 'H41201547', 'SUMENEP', '2002-09-14', '22', 1),
(361, 'Ahmad Afif Setyawan H', 'H41192301', 'PROBOLINGGO', '2000-04-29', '22', 1),
(362, 'Aldi Ermadi Jaya', 'H41201362', 'JEMBER', '2003-04-01', '22', 1),
(363, 'Anisa Nuraini', 'H41201995', 'JEMBER', '2002-09-01', '22', 1),
(364, 'Balqis Rayhana Sinatria', 'H41201601', 'SITUBONDO', '2001-06-09', '22', 1),
(365, 'Damar Canggih Wicaksono', 'H41200043', 'SUKOHARJO', '2002-02-10', '22', 1),
(366, 'Dandi Aulia Rahman', 'H41200582', 'BANYUWANGI', '2001-07-24', '22', 1),
(367, 'Dimas Kharisma Rezkie Pamungkas', 'H41201465', 'BANYUWANGI', '2001-11-11', '22', 1),
(368, 'Fani Fathuliah', 'H41190669', 'WONOSOBO', '2001-02-02', '22', 1),
(369, 'Fila Ramadhan', 'H41202020', 'PROBOLINGGO', '2001-11-29', '22', 1),
(370, 'Fira Rohmadini', 'H41200348', 'SITUBONDO', '2002-04-19', '22', 1),
(371, 'Galang Pamungkas', 'H41201086', 'MALANG', '2002-07-30', '22', 1),
(372, 'Handi Andriyanto', 'H41190205', 'LUMAJANG', '2000-03-11', '22', 1),
(373, 'Hilmy Tri Saputra', 'H41200435', 'PONOROGO', '2001-10-25', '22', 1),
(374, 'Ihsan Hendrawan Baihaqi', 'H41202274', 'TULUNGAGUNG', '2002-04-30', '22', 1),
(375, 'Ikhwanul Fajri Al Akbar', 'H41200022', 'GRESIK', '2002-01-03', '22', 1),
(376, 'Jadi Sanjaya', 'H41200005', 'TUBAN', '2001-10-02', '22', 1),
(377, 'Jihan Rahfida Haryati', 'H41201106', 'SURABAYA', '2000-10-04', '22', 1),
(378, 'Listina Milien', 'H41181206', 'KUALA LUMPUR', '2000-01-01', '22', 1),
(379, 'Mesbahul Syarif', 'H41202527', 'SUMENEP', '2001-09-13', '22', 1),
(380, 'Moch Roghib Kasful Nghoman Aditya', 'H41200158', 'PROBOLINGGO', '2002-05-16', '22', 1),
(381, 'Moch. Yusuf Putra Pratama', 'H41200078', 'NGANJUK', '2002-08-27', '22', 1),
(382, 'Mochammad Rafi Al Rozzaq', 'H41201440', 'NGANJUK', '2001-04-06', '22', 1),
(383, 'Mohammad Febriyanto', 'H41180430', 'PROBOLINGGO', '1999-02-25', '22', 1),
(384, 'Muhammad Aminullah', 'H41200558', 'SITUBONDO', '2002-11-22', '22', 1),
(385, 'Muhammad Rifki Afdillah', 'H41201475', 'JEMBER', '2002-04-28', '22', 1),
(386, 'Nadia Fissa\'Adah', 'H41202027', 'SITUBONDO', '2002-07-05', '22', 1),
(387, 'Pesona Elcece', 'H41192398', 'JEMBER', '2001-08-15', '22', 1),
(388, 'Putri Muzdalifah', 'H41201628', 'JEMBER', '2001-11-06', '22', 1),
(389, 'Reihan Abdilana Saputro', 'H41201016', 'BONDOWOSO', '2001-04-12', '22', 1),
(390, 'Rika Dwi Rahayu', 'H41190742', 'KEDIRI', '2001-03-06', '22', 1),
(391, 'Rossa Kencana Dewi', 'H41200676', 'GRESIK', '2001-12-28', '22', 1),
(392, 'Syarif Hidayatullah', 'H41201842', 'DEMAK', '2000-11-23', '22', 1),
(393, 'Tio Alfian Nirvanto', 'H41201142', 'MALANG', '2001-08-22', '22', 1),
(394, 'Abdul Malik', 'H42201415', 'KAB. PROBOLINGGO', '2002-06-24', '23', 1),
(395, 'Ahmad Qodri Azisy', 'H42191252', 'BANYUWANGI', '2000-05-28', '23', 1),
(396, 'Ahmad Rasyid Shiddiq', 'H42190120', 'JEMBER', '2000-12-29', '23', 1),
(397, 'Ahmad Tajnur Rohman Wakhid', 'H42200566', 'NGANJUK', '2001-06-10', '23', 1),
(398, 'Aji Firman Maolana', 'H42181497', 'JEMBER', '1999-04-01', '23', 1),
(399, 'Aksal Syah Nadani', 'H42190363', 'PROBOLINGGO', '2001-03-24', '23', 1),
(400, 'Aldi Pradana', 'H42190564', 'MADIUN', '1999-10-08', '23', 1),
(401, 'Alfian Ikhromul Arbi', 'H42191610', 'BANYUWANGI', '2000-10-07', '23', 1),
(402, 'Alfin Barkah Agustian', 'H42192007', 'BONDOWOSO', '2000-08-23', '23', 1),
(403, 'Ali Ibrahim Girindra Wardhana', 'H42191509', 'TUBAN', '2001-07-28', '23', 1),
(404, 'Alifian Fajar Muttaqin', 'H42170948', 'BANYUWANGI', '1998-09-07', '23', 1),
(405, 'Ardi Trisna', 'H42192444', 'BANYUWANGI', '2001-01-21', '23', 1),
(406, 'Arjoen Adnan', 'H42191292', 'MATARAM', '2000-04-07', '23', 1),
(407, 'Bagas Dwi Putra', 'H42191728', 'PASURUAN', '2001-12-07', '23', 1),
(408, 'Bagas Dwi Saputra', 'H42201096', 'BANYUWANGI', '2002-02-17', '23', 1),
(409, 'Bima Faruqi', 'H42200522', 'BANYUWANGI', '2002-02-24', '23', 1),
(410, 'Dadang Wahyu Pranata', 'H42190447', 'JEMBER', '2001-02-12', '23', 1),
(411, 'David Andre Pradana', 'H42201485', 'JEMBER', '2000-08-04', '23', 1),
(412, 'Davit Firmansyah', 'H42201476', 'JOMBANG', '2002-01-09', '23', 1),
(413, 'Dharma Adistya Habibi', 'H42201594', 'JEMBER', '2002-09-08', '23', 1),
(414, 'Dicky Istiawan', 'H42190248', 'BANYUWANGI', '2001-05-14', '23', 1),
(415, 'Dio Mahesa Putra Pratama', 'H42191306', 'PROBOLINGGO', '2000-12-08', '23', 1),
(416, 'Enno Nur Rizky', 'H42190554', 'JEMBER', '2001-07-14', '23', 1),
(417, 'Evan Arya Gilang Sugiarto', 'H42181953', 'BANYUWANGI', '1999-05-12', '23', 1),
(418, 'Fachrul Tri Andreansyah', 'H42200624', 'NGANJUK', '2002-02-13', '23', 1),
(419, 'Farid Afrizal', 'H42200548', 'LUMAJANG', '2002-06-18', '23', 1),
(420, 'Firas Khalid Fakhrezi', 'H42171449', 'JEMBER', '1999-04-21', '23', 1),
(421, 'Firdana Hendrianto', 'H42192022', 'BANYUWANGI', '2001-03-18', '23', 1),
(422, 'Frananda Rickoputra Afandi', 'H42190990', 'MOJOKERTO', '2000-10-08', '23', 1),
(423, 'Hisyam Syafaat Rudini Rohman', 'H42192378', 'JEMBER', '2000-01-25', '23', 1),
(424, 'Ichsan Hasbullah', 'H42201765', 'JAKARTA', '2002-07-17', '23', 1),
(425, 'Imam Wahyudi', 'H42190470', 'BONDOWOSO', '2000-10-06', '23', 1),
(426, 'Ivan Pradana', 'H42170919', 'BANYUWANGI', '1999-03-18', '23', 1),
(427, 'Jerry Andriansyah', 'H42170877', 'BONDOWOSO', '1999-06-05', '23', 1),
(428, 'Loisa Gelaro Sabil', 'H42202234', 'JEMBER', '2001-03-03', '23', 1),
(429, 'Mahfud Afini', 'H42200777', 'JEMBER', '2002-03-30', '23', 1),
(430, 'Mochammad Octa Risyal Syahputra', 'H42191523', 'SIDOARJO', '2001-10-16', '23', 1),
(431, 'Moh. Ainur Rizki', 'H42200051', 'BOJONEGORO', '2002-03-19', '23', 1),
(432, 'Moh. Kholil', 'H42200510', 'SURABAYA', '2002-01-28', '23', 1),
(433, 'Moh. Syahrullah Al Farizi', 'H42200018', 'PROBOLINGGO', '2001-09-19', '23', 1),
(434, 'Much Ilham Rizaldi', 'H42191389', 'PASURUAN', '2000-10-20', '23', 1),
(435, 'Muhammad Hikwan', 'H42200108', 'JEMBER', '2002-02-01', '23', 1),
(436, 'Muhammad Yusron Romadhoni', 'H42200133', 'PROBOLINGGO', '2001-11-26', '23', 1),
(437, 'Nanda Teguh Salamatul Ikhsan', 'H42200605', 'PROBOLINGGO', '2002-01-31', '23', 1),
(438, 'Nicko Dwi Prakoso', 'H42191251', 'BANYUWANGI', '2000-06-10', '23', 1),
(439, 'Nico Dwi Widiyanto', 'H42180388', 'JEMBER', '2000-01-26', '23', 1),
(440, 'Norman Dwi Febrio', 'H42201444', 'SITUBONDO', '2002-02-23', '23', 1),
(441, 'Nuril Akbar Abidin', 'H42200749', 'JEMBER', '2001-10-15', '23', 1),
(442, 'Purwadi Waskito', 'H42190132', 'MOJOKERTO', '2000-11-02', '23', 1),
(443, 'Raka Wahyu Prakoso', 'H42191208', 'BLITAR', '2000-08-01', '23', 1),
(444, 'Rizal Septian Dwi Kusuma Putra', 'H42190710', 'JEMBER', '2000-09-20', '23', 1),
(445, 'Syahrul Kurniawan', 'H42201303', 'BLITAR', '2002-03-27', '23', 1),
(446, 'Wafda Mukrom Qomarul F', 'H42192074', 'JEMBER', '2000-12-27', '23', 1),
(447, 'Yodik Ikbar Ziyadana', 'H42191503', 'LAMONGAN', '2001-08-18', '23', 1),
(448, 'Yonnanda Bagas Setya Utama', 'H42190515', 'JEMBER', '2000-08-04', '23', 1),
(449, 'Adi Kurniawan', 'D42202033', 'JEMBER', '2000-08-11', '14', 1),
(450, 'Ainun Amira', 'D42201466', 'CILACAP', '2002-10-14', '14', 1),
(451, 'Alfina Damayanti Efendi', 'D42202025', 'JEMBER', '2001-12-21', '14', 1),
(452, 'Angga Tri Cahyadi', 'D42202193', 'LUMAJANG', '2000-08-06', '14', 1),
(453, 'Avatra Lazuardin Rinangku', 'D42200451', 'KEDIRI', '2002-05-08', '14', 1),
(454, 'Destha Tsamarah Dzakiyah Putri', 'D42202202', 'JEMBER', '2000-04-05', '14', 1),
(455, 'Dwi Rahmatullaili', 'D42201353', 'SIDOARJO', '2002-01-15', '14', 1),
(456, 'Dyah Hayu Dhaniswara', 'D42202209', 'JEMBER', '2001-10-06', '14', 1),
(457, 'Edinda Reni Yanti', 'D42201837', 'JEMBER', '2001-07-03', '14', 1),
(458, 'Eka Wulan Wahyuning Tiyas', 'D42201627', 'TRENGGALEK', '2002-01-26', '14', 1),
(459, 'Ekkinanti Zahrani Diva Bella Pratiwi', 'D42201434', 'JEMBER', '2002-07-20', '14', 1),
(460, 'Elasari Juniana', 'D42200959', 'JEMBER', '2002-07-20', '14', 1),
(461, 'Elsa Anindya Hasna', 'D42200239', 'JEMBER', '2002-02-05', '14', 1),
(462, 'Erica Efif Lalinda', 'D42200132', 'JEMBER', '2002-04-04', '14', 1),
(463, 'Eva Faula Trisnawati', 'D42202509', 'JEMBER', '2002-07-22', '14', 1),
(464, 'Faizah Aidah Khairunnisa', 'D42202342', 'JAKARTA', '2002-04-04', '14', 1),
(465, 'Faridatul Khoiriyah', 'D42200426', 'JEMBER', '2002-03-10', '14', 1),
(466, 'Fatimatus Zahro', 'D42202208', 'JEMBER', '2000-09-05', '14', 1),
(467, 'Fitri Ayuaningrum', 'D42201722', 'MOJOKERTO', '2001-12-23', '14', 1),
(468, 'Halimatus Soleha', 'D42200118', 'JEMBER', '2002-04-18', '14', 1),
(469, 'Hammiya Iffatah Kolbiya', 'D42200602', 'NGANJUK', '2001-11-23', '14', 1),
(470, 'Heny Inayatul Maula', 'D42201123', 'GRESIK', '2001-12-24', '14', 1),
(471, 'Hidayah Atta Mimi', 'D42200951', 'BONDOWOSO', '2002-05-11', '14', 1),
(472, 'Himayatul Mardiyyah', 'D42191629', 'JEMBER', '2000-01-14', '14', 1),
(473, 'Iffah Hayyunah Az-Zahra', 'D42200365', 'SITUBONDO', '2002-08-29', '14', 1),
(474, 'Ika Sri Wahyuni', 'D42201230', 'JEMBER', '2002-07-03', '14', 1),
(475, 'Imellia Berlinda Ansori', 'D42201685', 'SIDOARJO', '2002-03-29', '14', 1),
(476, 'Intan Maulydia Taufany', 'D42201231', 'SUMENEP', '2002-05-15', '14', 1),
(477, 'Irfan Dwiyano', 'D42202356', 'JEMBER', '2001-08-18', '14', 1),
(478, 'Kamilatul Ulfa', 'D42200288', 'PROBOLINGGO', '2001-07-27', '14', 1),
(479, 'Kamilia Dika Purnama Sari', 'D42201130', 'PROBOLINGGO', '2001-01-01', '14', 1),
(480, 'Lailatul Istiqomah', 'D42200960', 'JEMBER', '2002-03-31', '14', 1),
(481, 'Linda Kurrotul Aizah', 'D42201215', 'JEMBER', '2002-02-27', '14', 1),
(482, 'Linda Novita Sari', 'D42200011', 'BONDOWOSO', '2001-11-24', '14', 1),
(483, 'M.Firaldi Qudri Nur Kalam', 'D42180078', 'SUMENEP', '1999-06-21', '14', 1),
(484, 'Maimuna', 'D42201279', 'SITUBONDO', '2001-11-22', '14', 1),
(485, 'Mi\'Rotin Ivanasari', 'D42200606', 'LUMAJANG', '2001-10-14', '14', 1),
(486, 'Muhammad Nuuranda Guntur Wahyu Permana', 'D42192247', 'JEMBER', '2000-11-11', '14', 1),
(487, 'Nafisa Banafsyah Syafah', 'D42200715', 'JEMBER', '2001-12-26', '14', 1),
(488, 'Nining Fitriyana Dewi', 'D42200084', 'PROBOLINGGO', '2001-12-16', '14', 1),
(489, 'Nisya Khoirun Umma', 'D42200085', 'JEMBER', '2002-07-03', '14', 1),
(490, 'Nona Sevanya Putri', 'D42201992', 'JEMBER', '2002-02-06', '14', 1),
(491, 'Novellia Maharani Putri', 'D42190652', 'JEMBER', '2000-11-06', '14', 1),
(492, 'Nur Hafifah', 'D42201679', 'LUMAJANG', '2001-10-14', '14', 1),
(493, 'Nurdiana Aprilia Firdausi', 'D42201229', 'JEMBER', '2002-04-03', '14', 1),
(494, 'Priscelia Bella Oktaliana', 'D42201701', 'JEMBER', '2001-10-24', '14', 1),
(495, 'Putri Lailana Rahmawati', 'D42200808', 'SIDOARJO', '2002-06-30', '14', 1),
(496, 'Putri Revi Mariska', 'D42200532', 'BONDOWOSO', '2002-05-14', '14', 1),
(497, 'Rahmawati', 'D42201120', 'SITUBONDO', '2002-04-25', '14', 1),
(498, 'Raihani Rusdiyanti', 'D42202315', 'SITUBONDO', '2002-04-17', '14', 1),
(499, 'Reka Reli Yuniar', 'D42192137', 'KEDIRI', '2000-06-14', '14', 1),
(500, 'Reka Rosida', 'D42200654', 'PROBOLINGGO', '2002-02-18', '14', 1),
(501, 'Revi Septia', 'D42201149', 'BANYUWANGI', '2002-09-01', '14', 1),
(502, 'Reviandra Nurcahyati', 'D42202392', 'MOJOKERTO', '2002-07-05', '14', 1),
(503, 'Reza Pahlevi', 'D42201217', 'BONDOWOSO', '2000-11-13', '14', 1),
(504, 'Rofi\'Atus Soleha', 'D42200828', 'JEMBER', '2001-10-03', '14', 1),
(505, 'Shevy Alif Fauzia', 'D42200318', 'SITUBONDO', '2001-09-20', '14', 1),
(506, 'Sindi Kurnia Wati', 'D42201041', 'PROBOLINGGO', '2002-05-04', '14', 1),
(507, 'Siti Nor Maisyah', 'D42201094', 'SITUBONDO', '2002-04-05', '14', 1),
(508, 'Sofiatur Rohmah', 'D42201227', 'JEMBER', '2002-01-24', '14', 1),
(509, 'Unsa Nurin Nafilah', 'D42201054', 'JEMBER', '2001-09-30', '14', 1),
(510, 'Winda Nurdiani Rahmadhani', 'D42181654', 'MALANG', '1999-12-30', '14', 1),
(511, 'Yovna Afni Darmayanti', 'D42200012', 'BONDOWOSO', '2001-09-29', '14', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jurusan`
--
ALTER TABLE `jurusan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `terbaik`
--
ALTER TABLE `terbaik`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wisudawan`
--
ALTER TABLE `wisudawan`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jurusan`
--
ALTER TABLE `jurusan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `prodi`
--
ALTER TABLE `prodi`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `terbaik`
--
ALTER TABLE `terbaik`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wisudawan`
--
ALTER TABLE `wisudawan`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=512;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
