-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 03 Des 2026 pada 07.28
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `evoting_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`) VALUES
(1, 'admin', '$2y$10$ZxAoPz5zVO/4zTf0BPCkauVIpXRzLJf9jMk0Ux7FSIp3E0DWGeT1W'),
(3, 'adminbaru', '$2y$10$s3D94FDnpCVxnfgUzk2AR.Dqeo2NivRqkPdEnjq1MRKlE6CIlbBVC');

-- --------------------------------------------------------

--
-- Struktur dari tabel `candidates`
--

CREATE TABLE `candidates` (
  `id` int(11) NOT NULL,
  `nomor_urut` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `wakil_nama` varchar(100) DEFAULT NULL,
  `wakil_kelas` varchar(30) DEFAULT NULL,
  `kelas` varchar(30) NOT NULL,
  `foto` varchar(500) DEFAULT NULL,
  `wakil_foto` varchar(500) DEFAULT NULL,
  `foto_pasangan` varchar(500) DEFAULT NULL,
  `poster_url` varchar(500) DEFAULT NULL,
  `slogan` varchar(255) DEFAULT NULL,
  `audio_url` varchar(500) DEFAULT NULL,
  `visi` text NOT NULL,
  `misi` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `candidates`
--

INSERT INTO `candidates` (`id`, `nomor_urut`, `nama`, `wakil_nama`, `wakil_kelas`, `kelas`, `foto`, `wakil_foto`, `foto_pasangan`, `poster_url`, `slogan`, `audio_url`, `visi`, `misi`) VALUES
(1, 3, 'Susilo', 'Dewi', 'XII TKS', 'XII RPL 1', NULL, NULL, NULL, '/e_voting/project/backend-php/evoting/uploads/photos/8c9a5fafbf8e582c6487caa975bcffdb.jpg', 'hidup aman tentram tanpa lawan', '/e_voting/project/backend-php/evoting/uploads/audio/962bfae816841b487c54eb45ccceeb3f.mp3', 'semua teman', 'sekolah tanpa bullying'),
(2, 2, 'Kafka', 'Nafisa', 'XI ABC 2', 'XII ABC 3', NULL, NULL, NULL, '/e_voting/project/backend-php/evoting/uploads/photos/012203852ff304a64daff160eda861a2.jpg', 'Sedikit Bicara, Banyak Karya, Nyata Hasilnya!', '/e_voting/project/backend-php/evoting/uploads/audio/56a8f55e4783c7b2f4a2c7a57b7184c4.mp3', 'Menghadirkan OSIS sebagai penggerak solusi nyata yang cepat tanggap, terarah, dan berdampak langsung bagi kebutuhan keseharian siswa di sekolah.', 'Memetakan masalah serta kebutuhan siswa secara rutin dan menindaklanjutinya dengan langkah kerja yang terukur.\n\nMenata jadwal serta pelaksanaan kegiatan sekolah agar tertib, efisien, dan tidak mengganggu fokus belajar.\n\nMenghidupkan ruang kolaborasi antar-ketua kelas dan ekstrakurikuler untuk mempercepat eksekusi program kerja.\n\nMenjaga keterbukaan informasi terkait agenda, aturan, dan laporan kegiatan OSIS kepada seluruh warga sekolah.'),
(3, 1, 'Kevin', 'Ryan', 'XII KPK 1', 'XII RPL 1', '/e_voting/project/backend-php/evoting/uploads/photos/a94cde376355c7741957d8bd617e2fe2.jpg', '/e_voting/project/backend-php/evoting/uploads/photos/b187a21a7ab678c191086a77eb81618e.jpg', '/e_voting/project/backend-php/evoting/uploads/photos/839d53505a22164bd38cdba588920e16.jpg', '/e_voting/project/backend-php/evoting/uploads/photos/f19ec821909b7d0b14dc9b460e9120c5.jpg', 'Kolaborasi Nyata, Suara Kita, OSIS Berjaya!', '/e_voting/project/backend-php/evoting/uploads/audio/7998bd3fd6cdea9d48f9b80e35f02173.mp3', 'Mewujudkan OSIS yang responsif, inovatif, dan adaptif sebagai wadah aspirasi siswa yang berakhlak mulia, berprestasi, serta berdaya saing di era digital.', 'Menampung dan merealisasikan aspirasi serta ide kreatif seluruh siswa secara transparan dan akuntabel.\n\nMengembangkan kegiatan ekstrakurikuler berbasis minat, bakat, dan teknologi modern.\n\nMeningkatkan rasa kedisiplinan dan kepedulian sosial siswa melalui program kerja yang menyenangkan dan bermanfaat.\n\nMempererat hubungan kekeluargaan antar-siswa, guru, dan pihak sekolah demi lingkungan belajar yang harmonis.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `status_pemilihan` enum('dibuka','ditutup') NOT NULL DEFAULT 'ditutup',
  `hasil_publikasi` enum('langsung','setelah_ditutup') NOT NULL DEFAULT 'setelah_ditutup'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `settings`
--

INSERT INTO `settings` (`id`, `status_pemilihan`, `hasil_publikasi`) VALUES
(1, 'ditutup', 'setelah_ditutup');

-- --------------------------------------------------------

--
-- Struktur dari tabel `voters`
--

CREATE TABLE `voters` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `kelas` varchar(30) NOT NULL,
  `token` varchar(50) NOT NULL,
  `rfid_uid` varchar(100) DEFAULT NULL,
  `status_memilih` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `voters`
--

INSERT INTO `voters` (`id`, `nama`, `kelas`, `token`, `rfid_uid`, `status_memilih`) VALUES
(1, 'Dewi Santika', 'X IPA 1', 'EVT-4F2A81K9', '04:A2:1B:3C', 1),
(2, 'Raka Pratama', 'X IPA 2', 'EVT-8D31LQ07', '0009331464', 1),
(3, 'Nadia Putri M.', 'XII IPS 1', 'EVT-Q92ZX55M', '04:FE:09:77', 1),
(4, 'Bayu Setiawan', 'XI IPA 3', 'EVT-T61BN83R', NULL, 1),
(6, 'Agus Salim', 'XII RPL 1', 'EVT-LT9XK128', NULL, 1),
(7, 'Aditya Pratama', 'X IPA 1', 'EVT-A1B2C345', 'A1:B2:C3:D4', 1),
(8, 'Anisa Rahmawati', 'X IPA 1', 'EVT-B2C3D456', 'B2:C3:D4:E5', 1),
(9, 'Bagas Saputra', 'X IPA 2', 'EVT-C3D4E567', 'C3:D4:E5:F6', 1),
(10, 'Bella Novita', 'X IPA 2', 'EVT-D4E5F678', NULL, 1),
(11, 'Candra Kusuma', 'X IPS 1', 'EVT-E5F6G789', 'D4:E5:F6:A1', 1),
(12, 'Deni Kurniawan', 'X IPS 1', 'EVT-F6G7H890', NULL, 1),
(13, 'Dian Lestari', 'X IPS 2', 'EVT-G7H8I901', 'E5:F6:A1:B2', 1),
(14, 'Eka Wahyuni', 'X IPS 2', 'EVT-H8I9J012', 'F6:A1:B2:C3', 1),
(15, 'Fajar Hidayat', 'X RPL 1', 'EVT-I9J0K123', 'A2:B3:C4:D5', 1),
(16, 'Fitri Ani', 'X RPL 1', 'EVT-J0K1L234', NULL, 1),
(17, 'Gilang Ramadhan', 'X RPL 2', 'EVT-K1L2M345', 'B3:C4:D5:E6', 1),
(18, 'Hendra Wijaya', 'X RPL 2', 'EVT-L2M3N456', NULL, 1),
(19, 'Indah Permata', 'XI IPA 1', 'EVT-M3N4O567', 'C4:D5:E6:F7', 1),
(20, 'Irwan Setiawan', 'XI IPA 1', 'EVT-N4O5P678', 'D5:E6:F7:A2', 0),
(21, 'Joko Susilo', 'XI IPA 2', 'EVT-O5P6Q789', NULL, 0),
(22, 'Kartika Sari', 'XI IPA 2', 'EVT-P6Q7R890', 'E6:F7:A2:B3', 0),
(23, 'Lestari Putri', 'XI IPS 1', 'EVT-Q7R8S901', NULL, 0),
(24, 'Muhammad Rizky', 'XI IPS 1', 'EVT-R8S9T012', 'F7:A2:B3:C4', 0),
(25, 'Nanda Akbar', 'XI IPS 2', 'EVT-S9T0U123', 'A3:B4:C5:D6', 0),
(26, 'Nita Nuraini', 'XI IPS 2', 'EVT-T0U1V234', NULL, 0),
(27, 'Okta Viani', 'XI RPL 1', 'EVT-U1V2W345', 'B4:C5:D6:E7', 0),
(28, 'Panji Lesmana', 'XI RPL 1', 'EVT-V2W3X456', NULL, 0),
(29, 'Qori Hafizah', 'XI RPL 2', 'EVT-W3X4Y567', 'C5:D6:E7:F8', 1),
(30, 'Rian Ardiansyah', 'XI RPL 2', 'EVT-X4Y5Z678', 'D6:E7:F8:A3', 0),
(31, 'Siti Aisyah', 'XII IPA 1', 'EVT-Y5Z6A789', NULL, 0),
(32, 'Taufik Hidayat', 'XII IPA 1', 'EVT-Z6A7B890', 'E7:F8:A3:B4', 0),
(33, 'Utami Dewi', 'XII IPA 2', 'EVT-A7B8C901', NULL, 0),
(34, 'Vino G. Bastian', 'XII IPA 2', 'EVT-B8C9D012', 'F8:A3:B4:C5', 0),
(35, 'Wahyu Nugroho', 'XII IPS 1', 'EVT-C9D0E123', 'A4:B5:C6:D7', 0),
(36, 'Winda Utami', 'XII IPS 1', 'EVT-D0E1F234', NULL, 0),
(37, 'Xavier Cole', 'XII IPS 2', 'EVT-E1F2G345', 'B5:C6:D7:E8', 0),
(38, 'Yulia Anggraini', 'XII IPS 2', 'EVT-F2G3H456', NULL, 0),
(39, 'Zacky Ahmad', 'XII RPL 1', 'EVT-G3H4I567', '0008996055', 1),
(40, 'Zahra Amalia', 'XII RPL 1', 'EVT-H4I5J678', '0009076927', 1),
(41, 'Ahmad Fauzi', 'XII RPL 2', 'EVT-I5J6K789', NULL, 0),
(42, 'Budi Santoso', 'XII RPL 2', 'EVT-J6K7L890', 'E8:F9:A4:B5', 0),
(43, 'Citra Kirana', 'X IPA 1', 'EVT-K7L8M901', NULL, 0),
(44, 'Doni Damara', 'X IPA 2', 'EVT-L8M9N012', 'F9:A4:B5:C6', 0),
(45, 'Erna Lisa', 'X IPS 1', 'EVT-M9N0O123', 'A5:B6:C7:D8', 0),
(46, 'Farhan Ali', 'X RPL 1', 'EVT-N0O1P234', NULL, 0),
(47, 'Gita Gutawa', 'XI IPA 1', 'EVT-O1P2Q345', 'B6:C7:D8:E9', 0),
(48, 'Hafiz Syahrin', 'XI IPA 2', 'EVT-P2Q3R456', NULL, 0),
(49, 'Ira Maya', 'XI IPS 1', 'EVT-Q3R4S567', 'C7:D8:E9:F0', 0),
(50, 'Jamal Mirdad', 'XI RPL 1', 'EVT-R4S5T678', 'D8:E9:F0:A5', 0),
(51, 'Kiki Amalia', 'XII IPA 1', 'EVT-S5T6U789', NULL, 0),
(52, 'Lukman Sardi', 'XII IPA 2', 'EVT-T6U7V890', 'E9:F0:A5:B6', 0),
(53, 'Maya Ahmad', 'XII IPS 1', 'EVT-U7V8W901', NULL, 0),
(54, 'Nico Surya', 'XII RPL 1', 'EVT-V8W9X012', 'F0:A5:B6:C7', 0),
(55, 'Olga Syahputra', 'XII RPL 2', 'EVT-W9X0Y123', 'A6:B7:C8:D9', 0),
(56, 'Prilly Latu', 'XII RPL 2', 'EVT-X0Y1Z234', NULL, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `votes`
--

CREATE TABLE `votes` (
  `id` int(11) NOT NULL,
  `voter_id` int(11) NOT NULL,
  `candidate_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `votes`
--

INSERT INTO `votes` (`id`, `voter_id`, `candidate_id`, `created_at`) VALUES
(1, 1, 2, '2026-12-03 08:43:41'),
(2, 2, 1, '2026-12-03 08:44:43'),
(3, 3, 1, '2026-12-03 08:49:42'),
(4, 4, 2, '2026-12-03 08:54:00'),
(5, 6, 1, '2026-12-03 08:56:00'),
(6, 7, 2, '2026-12-03 08:57:00'),
(7, 8, 3, '2026-12-03 08:58:00'),
(8, 9, 1, '2026-12-03 08:59:00'),
(9, 10, 2, '2026-12-03 09:00:00'),
(10, 11, 3, '2026-12-03 09:01:00'),
(11, 12, 1, '2026-12-03 09:02:00'),
(12, 13, 2, '2026-12-03 09:03:00'),
(13, 14, 3, '2026-12-03 09:04:00'),
(14, 15, 1, '2026-12-03 09:05:00'),
(15, 16, 2, '2026-12-03 09:06:00'),
(16, 17, 3, '2026-12-03 09:07:00'),
(17, 18, 1, '2026-12-03 09:08:00'),
(18, 19, 2, '2026-12-03 09:09:00'),
(19, 39, 3, '2026-12-03 11:09:01'),
(20, 40, 1, '2026-12-03 11:12:01'),
(21, 29, 1, '2026-12-03 13:12:34');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `candidates`
--
ALTER TABLE `candidates`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `voters`
--
ALTER TABLE `voters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD UNIQUE KEY `rfid_uid` (`rfid_uid`);

--
-- Indeks untuk tabel `votes`
--
ALTER TABLE `votes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `voter_id` (`voter_id`),
  ADD KEY `fk_votes_candidate` (`candidate_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `candidates`
--
ALTER TABLE `candidates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `voters`
--
ALTER TABLE `voters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT untuk tabel `votes`
--
ALTER TABLE `votes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `votes`
--
ALTER TABLE `votes`
  ADD CONSTRAINT `fk_votes_candidate` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`),
  ADD CONSTRAINT `fk_votes_voter` FOREIGN KEY (`voter_id`) REFERENCES `voters` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
