-- phpMyAdmin SQL Dump
-- version 4.2.7.1
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: 07 Sep 2025 pada 12.27
-- Versi Server: 5.6.20
-- PHP Version: 5.5.15

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Database: `db_sekolah`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbguru`
--

CREATE TABLE IF NOT EXISTS `tbguru` (
  `Nip` varchar(30) NOT NULL,
  `Nama` varchar(50) NOT NULL,
  `Mata Pelajaran` varchar(30) NOT NULL,
  `Alamat` varchar(50) NOT NULL,
  `NO.Telepon` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tbguru`
--

INSERT INTO `tbguru` (`Nip`, `Nama`, `Mata Pelajaran`, `Alamat`, `NO.Telepon`) VALUES
('20010101', 'Rini Handayani', 'Jaringan Dasar', 'Jl. Melati 1', '081234500001'),
('20010202', 'Agus Saputra', 'Pemrograman Dasar', 'Jl. Melati 2', '081234500002'),
('20010303', 'Sari Putri', 'Akuntansi Dasar', 'Jl. Melati 3', '081234500003'),
('20010404', 'Bambang Sutrisno', 'Dasar Listrik', 'Jl. Melati 4', '081234500004'),
('20010505', 'Diana Paramitha', 'Matematika', 'Jl. Melati 5', '081234500005'),
('20010606', 'Fajar Hidayat', 'Bahasa Indonesia', 'Jl. Melati 6', '081234500006'),
('20010707', 'Yulia Sari', 'Bahasa Inggris', 'Jl. Melati 7', '081234500007'),
('20010808', 'Hendra Gunawan', 'Fisika', 'Jl. Melati 8', '081234500008'),
('20010909', 'Maya Dewi', 'Kimia', 'Jl. Melati 9', '081234500009'),
('20011010', 'Rizki Ramadhan', 'Biologi', 'Jl. Melati 10', '081234500010'),
('20011111', 'Tri Wulandari', 'Sejarah', 'Jl. Melati 11', '081234500011'),
('20011212', 'Bayu Prasetyo', 'Geografi', 'Jl. Melati 12', '081234500012'),
('20011313', 'Intan Maharani', 'Seni Budaya', 'Jl. Melati 13', '081234500013'),
('20011414', 'Eko Santoso', 'Pendidikan Jasmani', 'Jl. Melati 14', '081234500014'),
('20011515', 'Lina Fitriani', 'Prakarya', 'Jl. Melati 15', '081234500015');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbjurusan`
--

CREATE TABLE IF NOT EXISTS `tbjurusan` (
  `Jurusan` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tbjurusan`
--

INSERT INTO `tbjurusan` (`Jurusan`) VALUES
('Akuntansi'),
('Listrik'),
('Teknik Komputer dan Jaringan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbkelas`
--

CREATE TABLE IF NOT EXISTS `tbkelas` (
  `Nama Kelas` varchar(50) NOT NULL,
  `Tahun Masuk` year(4) NOT NULL,
  `Jenis` varchar(30) NOT NULL,
  `Jurusan` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `tbkelas`
--

INSERT INTO `tbkelas` (`Nama Kelas`, `Tahun Masuk`, `Jenis`, `Jurusan`) VALUES
('X AK 1', 2023, 'REGULER', 'Akuntansi'),
('X Listrik 1', 2023, 'NONREGULER', 'Listrik'),
('X TKJ 1', 2023, 'REGULER', 'Teknik Komputer dan Jaringan'),
('X TKJ 2', 2023, 'NONREGULER', 'Teknik Komputer dan Jaringan'),
('XI AK 1', 2022, 'NONREGULER', 'Akuntansi'),
('XI Listrik 1', 2022, 'REGULER', 'Listrik'),
('XI TKJ 1', 2022, 'REGULER', 'Teknik Komputer dan Jaringan'),
('XII AK 1', 2021, 'REGULER', 'Akuntansi'),
('XII Listrik 1', 2021, 'NONREGULER', 'Listrik'),
('XII TKJ 1', 2021, 'NONREGULER', 'Teknik Komputer dan Jaringan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbmapel`
--

CREATE TABLE IF NOT EXISTS `tbmapel` (
  `kode Mapel` varchar(10) NOT NULL,
  `Nama` varchar(50) NOT NULL,
  `Kredit` varchar(10) NOT NULL,
  `Semester Tetap` varchar(30) NOT NULL,
  `Jurusan` varchar(30) NOT NULL
    PRIMARY KEY (`Kode Mapel`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table db_sekolah.tbmapel: ~15 rows (approximately)
/*!40000 ALTER TABLE `tbmapel` DISABLE KEYS */;
--

INSERT INTO `tbmapel` (`kode Mapel`, `Nama`, `Kredit`, `Semester Tetap`, `Jurusan`) VALUES
('AK01', 'Siti Aminah', '3', '2', 'Akuntansi'),
('AK02', 'Dedi Pratama', '2', '1', 'Akuntansi'),
('AK03', 'Slamet Riyadi', '3', '2', 'Akuntansi'),
('AK04', 'Lina Marlina', '3', '2', 'Akuntansi'),
('AK05', 'Dewi Anggraeni', '2', '1', 'Akuntansi'),
('LST01', 'Rina Puspita', '3', '1', 'Listrik'),
('LST02', 'Joko Widodo', '2', '1', 'Listrik'),
('LST03', 'Dewi Sartika', '2', '2', 'Listrik'),
('LST04', 'Agus Pratama', '2', '1', 'Listrik'),
('TKJ01', 'Budi Santoso', '2', '1', 'TKJ'),
('TKJ02', 'Ahmad Hadi', '2', '2', 'TKJ'),
('TKJ03', 'Mira Lestari', '4', '2', 'TKJ'),
('TKJ04', 'Rizal Ramadhan', '4', '1', 'TKJ'),
('TKJ11', 'Fajar Nugroho', '2', '1', 'TKJ'),
('TKJ12', 'Rini Saputra', '3', '2', 'TKJ');
/*!40000 ALTER TABLE `tbmapel` ENABLE KEYS */;
--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbguru`
--
ALTER TABLE `tbguru`
 ADD PRIMARY KEY (`Nip`);

--
-- Indexes for table `tbjurusan`
--
ALTER TABLE `tbjurusan`
 ADD PRIMARY KEY (`Jurusan`);

--
-- Indexes for table `tbkelas`
--
ALTER TABLE `tbkelas`
 ADD PRIMARY KEY (`Nama Kelas`);

--
-- Indexes for table `tbmapel`
--
ALTER TABLE `tbmapel`
 ADD PRIMARY KEY (`kode Mapel`);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
