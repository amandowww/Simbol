-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2024 at 01:32 PM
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
-- Database: `bimbingan`
--

-- --------------------------------------------------------

--
-- Table structure for table `pembing`
--

CREATE TABLE `pembing` (
  `pembing_id` int(11) NOT NULL,
  `periode` int(11) NOT NULL,
  `id_mhs` int(11) NOT NULL,
  `pengajuan_id` int(11) NOT NULL,
  `create_at` datetime NOT NULL,
  `dosen` int(11) NOT NULL,
  `tanggapan` text DEFAULT NULL,
  `kesediaan` varchar(30) NOT NULL DEFAULT 'new',
  `jenis` int(11) NOT NULL,
  `status_bimbingan` enum('selesai','proses','new') NOT NULL DEFAULT 'new'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan`
--

CREATE TABLE `pengajuan` (
  `pengajuan_id` int(11) NOT NULL,
  `periode_id` int(11) NOT NULL,
  `id_mhs` int(11) NOT NULL,
  `tgl_pengajuan` datetime NOT NULL,
  `judul` varchar(255) NOT NULL,
  `jenis` varchar(255) NOT NULL,
  `revisi_judul` varchar(255) DEFAULT NULL,
  `stt_revisi` varchar(30) DEFAULT NULL,
  `masalah` text NOT NULL,
  `rekomendasi_pa` varchar(30) DEFAULT 'new',
  `tgl_rekomendasi` datetime DEFAULT NULL,
  `disetujui_kajur` varchar(30) DEFAULT 'new',
  `tgl_acc` datetime DEFAULT NULL,
  `tgl_pengajuan_sk` date DEFAULT NULL,
  `alasan_perpanjangan_sk` text DEFAULT NULL,
  `status_bimbingan` varchar(60) DEFAULT NULL,
  `status_perpanjangan_sk` varchar(30) DEFAULT NULL,
  `status_sk` varchar(30) DEFAULT 'old'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reply`
--

CREATE TABLE `reply` (
  `reply_id` int(11) NOT NULL,
  `id_pesan` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `user_tipe` enum('mhs','dsn') DEFAULT NULL,
  `tipe_pesan` enum('R','S') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_admin`
--

CREATE TABLE `tb_admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `nama_admin` varchar(40) NOT NULL,
  `img` varchar(255) NOT NULL,
  `status` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tb_admin`
--

INSERT INTO `tb_admin` (`id`, `username`, `password`, `nama_admin`, `img`, `status`) VALUES
(1, 'admin', 'd033e22ae348aeb5660fc2140aec35850c4da997', 'Admin', 'user.png', 'Y');

-- --------------------------------------------------------

--
-- Table structure for table `tb_dsn`
--

CREATE TABLE `tb_dsn` (
  `id_dsn` int(11) NOT NULL,
  `nip` varchar(21) NOT NULL,
  `nama_dosen` varchar(50) NOT NULL,
  `jabatan` varchar(30) NOT NULL,
  `password` varchar(60) NOT NULL,
  `foto` varchar(225) NOT NULL DEFAULT 'user.png',
  `stt_akun` varchar(12) NOT NULL DEFAULT 'Y'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tb_dsn`
--

INSERT INTO `tb_dsn` (`id_dsn`, `nip`, `nama_dosen`, `jabatan`, `password`, `foto`, `stt_akun`) VALUES
(1, '123', 'Iski Zaliman, S.Kom., M.Kom', 'Dosen', '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 'user.png', 'Y'),
(2, '456', 'Fransiskus P. J., S.Kom., M.Kom', 'Dosen', '51eac6b471a284d3341d8c0c63d0f1a286262a18', '456_1732973545.png', 'Y');

-- --------------------------------------------------------

--
-- Table structure for table `tb_fileskripsi`
--

CREATE TABLE `tb_fileskripsi` (
  `id_file` int(11) NOT NULL,
  `id_mhs` int(11) NOT NULL,
  `pengajuan_id` int(11) NOT NULL,
  `nama_file` varchar(225) NOT NULL,
  `tgl_upload` datetime NOT NULL,
  `tipe_file` varchar(10) NOT NULL,
  `ukuran_file` varchar(20) NOT NULL,
  `file` varchar(255) NOT NULL,
  `doc` longtext DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_forum`
--

CREATE TABLE `tb_forum` (
  `id` int(11) NOT NULL,
  `kode` varchar(255) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `user_id_to` int(11) DEFAULT NULL,
  `user_type` varchar(30) DEFAULT NULL COMMENT 'mhs,dsn',
  `pesan` longtext DEFAULT NULL,
  `reply_to` varchar(11) DEFAULT NULL,
  `document` varchar(255) DEFAULT NULL,
  `wkt` datetime DEFAULT current_timestamp(),
  `pesan_status` varchar(30) DEFAULT 'new'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_info`
--

CREATE TABLE `tb_info` (
  `info_id` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `isi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tb_info`
--

INSERT INTO `tb_info` (`info_id`, `judul`, `isi`) VALUES
(1, 'Jumlah SKS', 'Minimal 140 SKS'),
(4, 'Minimal Semester', 'Semester 7');

-- --------------------------------------------------------

--
-- Table structure for table `tb_mhs`
--

CREATE TABLE `tb_mhs` (
  `id_mhs` int(11) NOT NULL,
  `nim` varchar(12) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `tmp_lahir` varchar(60) DEFAULT NULL,
  `tg_lahir` date DEFAULT NULL,
  `password` varchar(60) NOT NULL,
  `fotomhs` varchar(225) NOT NULL DEFAULT 'user.png',
  `tahun_angkatan` int(30) NOT NULL,
  `prodi_id` int(11) NOT NULL,
  `dosen_pa` int(11) NOT NULL DEFAULT 0,
  `status_akun` varchar(12) NOT NULL DEFAULT 'new',
  `status_skripsi` varchar(30) NOT NULL DEFAULT 'N',
  `create_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tb_mhs`
--

INSERT INTO `tb_mhs` (`id_mhs`, `nim`, `nama`, `tmp_lahir`, `tg_lahir`, `password`, `fotomhs`, `tahun_angkatan`, `prodi_id`, `dosen_pa`, `status_akun`, `status_skripsi`, `create_at`) VALUES
(6, '123123', 'Defka', '', '2003-03-23', '601f1889667efaebb33b8c12572835da3f027f78', 'user.png', 2022, 1, 1, 'Y', 'N', '2024-11-23 02:30:23');

-- --------------------------------------------------------

--
-- Table structure for table `tb_pesan`
--

CREATE TABLE `tb_pesan` (
  `id_pesan` int(11) NOT NULL,
  `pengajuan_id` int(11) NOT NULL,
  `pengirim_id` int(11) NOT NULL,
  `user_pengirim` enum('mhs','dsn') NOT NULL,
  `penerima_id` int(11) NOT NULL,
  `user_penerima` enum('mhs','dsn') NOT NULL,
  `topik` varchar(255) NOT NULL,
  `subyek` text NOT NULL,
  `isi_pesan` longtext DEFAULT NULL,
  `document` varchar(255) NOT NULL DEFAULT 'nofile',
  `pembing_id` int(11) DEFAULT NULL,
  `jenis_pemb` int(11) DEFAULT NULL,
  `wkt` datetime DEFAULT NULL,
  `status_pesan` varchar(15) NOT NULL DEFAULT 'new',
  `reply_to` int(11) DEFAULT NULL COMMENT 'Untuk menampung id pesan yg dibalas, jika ada',
  `tahun_bimbingan` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tm_doc`
--

CREATE TABLE `tm_doc` (
  `id` int(11) NOT NULL,
  `file_name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tm_doc`
--

INSERT INTO `tm_doc` (`id`, `file_name`) VALUES
(1, 'Skripsi');

-- --------------------------------------------------------

--
-- Table structure for table `tm_fakultas`
--

CREATE TABLE `tm_fakultas` (
  `fakultas_id` int(11) NOT NULL,
  `fakultas` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tm_fakultas`
--

INSERT INTO `tm_fakultas` (`fakultas_id`, `fakultas`) VALUES
(1, 'Sains dan Teknik');

-- --------------------------------------------------------

--
-- Table structure for table `tm_jenis`
--

CREATE TABLE `tm_jenis` (
  `id` int(11) NOT NULL,
  `jenis` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tm_jenis`
--

INSERT INTO `tm_jenis` (`id`, `jenis`) VALUES
(1, 'Hardware/ dan Software'),
(2, 'Studi Literatur/ Pengkajian / Analisa');

-- --------------------------------------------------------

--
-- Table structure for table `tm_periode`
--

CREATE TABLE `tm_periode` (
  `periode_id` int(11) NOT NULL,
  `th_periode` varchar(20) DEFAULT NULL,
  `stt_periode` varchar(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tm_periode`
--

INSERT INTO `tm_periode` (`periode_id`, `th_periode`, `stt_periode`) VALUES
(4, '2024/2025', 'on');

-- --------------------------------------------------------

--
-- Table structure for table `tm_prodi`
--

CREATE TABLE `tm_prodi` (
  `prodi_id` int(11) NOT NULL,
  `fakultas_id` int(11) NOT NULL,
  `prodi` varchar(255) NOT NULL,
  `konsen` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tm_prodi`
--

INSERT INTO `tm_prodi` (`prodi_id`, `fakultas_id`, `prodi`, `konsen`) VALUES
(1, 1, 'Teknologi Informasi', 'Algoritma Kompleksitas'),
(2, 1, 'Teknologi Informasi', 'Teknologi Platform');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pembing`
--
ALTER TABLE `pembing`
  ADD PRIMARY KEY (`pembing_id`);

--
-- Indexes for table `pengajuan`
--
ALTER TABLE `pengajuan`
  ADD PRIMARY KEY (`pengajuan_id`);

--
-- Indexes for table `reply`
--
ALTER TABLE `reply`
  ADD PRIMARY KEY (`reply_id`);

--
-- Indexes for table `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_dsn`
--
ALTER TABLE `tb_dsn`
  ADD PRIMARY KEY (`id_dsn`);

--
-- Indexes for table `tb_fileskripsi`
--
ALTER TABLE `tb_fileskripsi`
  ADD PRIMARY KEY (`id_file`);

--
-- Indexes for table `tb_forum`
--
ALTER TABLE `tb_forum`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_info`
--
ALTER TABLE `tb_info`
  ADD PRIMARY KEY (`info_id`);

--
-- Indexes for table `tb_mhs`
--
ALTER TABLE `tb_mhs`
  ADD PRIMARY KEY (`id_mhs`);

--
-- Indexes for table `tb_pesan`
--
ALTER TABLE `tb_pesan`
  ADD PRIMARY KEY (`id_pesan`);

--
-- Indexes for table `tm_doc`
--
ALTER TABLE `tm_doc`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tm_fakultas`
--
ALTER TABLE `tm_fakultas`
  ADD PRIMARY KEY (`fakultas_id`);

--
-- Indexes for table `tm_jenis`
--
ALTER TABLE `tm_jenis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tm_periode`
--
ALTER TABLE `tm_periode`
  ADD PRIMARY KEY (`periode_id`);

--
-- Indexes for table `tm_prodi`
--
ALTER TABLE `tm_prodi`
  ADD PRIMARY KEY (`prodi_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pembing`
--
ALTER TABLE `pembing`
  MODIFY `pembing_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `pengajuan`
--
ALTER TABLE `pengajuan`
  MODIFY `pengajuan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `reply`
--
ALTER TABLE `reply`
  MODIFY `reply_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tb_dsn`
--
ALTER TABLE `tb_dsn`
  MODIFY `id_dsn` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tb_fileskripsi`
--
ALTER TABLE `tb_fileskripsi`
  MODIFY `id_file` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tb_forum`
--
ALTER TABLE `tb_forum`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `tb_info`
--
ALTER TABLE `tb_info`
  MODIFY `info_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tb_mhs`
--
ALTER TABLE `tb_mhs`
  MODIFY `id_mhs` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tb_pesan`
--
ALTER TABLE `tb_pesan`
  MODIFY `id_pesan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `tm_doc`
--
ALTER TABLE `tm_doc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tm_fakultas`
--
ALTER TABLE `tm_fakultas`
  MODIFY `fakultas_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tm_jenis`
--
ALTER TABLE `tm_jenis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tm_periode`
--
ALTER TABLE `tm_periode`
  MODIFY `periode_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tm_prodi`
--
ALTER TABLE `tm_prodi`
  MODIFY `prodi_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
