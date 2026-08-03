<?php
session_start();

// Jika belum login, redirect ke login.php
if(!isset($_SESSION['username'])){
    header("Location: login.php"); // login.php harus di root
    exit;
}
include 'koneksi.php';
$tgl = date('Y-m-d');
?>
<!doctype html>
<html>
<head>
	<title>Sistem Penjadwalan Sekolah</title>
	<link rel="stylesheet" type="text/css" href="style.css">
	<!-- Font Awesome -->
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
	<!-- Bootstrap CSS -->
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
	<!-- Bootstrap JS -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

	<!-- META VIEWPORT UNTUK RESPONSIVE -->
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
       <meta charset="UTF-8">

	<!-- CSS TAMBAHAN UNTUK FONT, TABLE, DAN TH CENTER -->
	<style>
		body {
			font-size: 14px; /* font normal agar tidak ngezoom */
			font-family: Arial, sans-serif;
		}
		table {
			border-collapse: collapse;
			width: 90%;
			margin: auto;
		}
		th, td {
			border: 1px solid #000;
			padding: 8px;
			text-align: center; /* th dan td rata tengah */
			vertical-align: middle;
			word-wrap: break-word;
		}
	</style>
</head>
<body>
	<div id="container">
		<div id="header">
			<div id="logo-sekolah-container">
				<img id="logo-sekolah" src="image/Logo_sekolah.png" style="border:0; text-decoration:none; outline:none">
			</div>
			<div id="nama-sekolah-container">
				<div class="nama-sekolah">
					<h1> SMK NEGRI 8 MEDAN </h1>
				</div>
				<div class="nama-alamat-sekolah">
					<h4>Jl. Lembah Abang No 11, Telp: (021)55555555</h4>
				</div>
			</div>
		</div>

		<div id="header2">
			<div id="nama-user">Hai <?php echo $_SESSION['nama']; ?>!</div>
		</div>

		<div id="sidebar">
			<a href="index.php?p=beranda">Beranda</a>
			<p class="label-navigasi">Data Master</p>
			<ul>
				<li><a href="index.php?p=guru">Guru</a></li>
				<li><a href="index.php?p=jurusan">Jurusan</a></li>
				<li><a href="index.php?p=kelas">Kelas</a></li>
				<li><a href="index.php?p=mapel">Mata Pelajaran</a></li>
				<li><a href="index.php?p=waktu">Waktu</a></li>
			</ul>
			<p class="label-navigasi">Generate</p>
			<ul>
				<li><a href="proses/generate-jadwal.php" onclick="return confirm('Yakin ingin generate jadwal?')">Generate Jadwal</a></li>
				<li><a href="index.php?p=jadwal">Jadwal</a></li>

<p class="label-navigasi">Rekapan Data</p>
<ul>
    <li><a href="index.php?p=keuangan">Data Keuangan</a></li>
</ul>

			<p class="label-navigasi">Akun</p>
			<ul>
				<li><a href="logout.php" onclick="return confirm('Yakin ingin logout?')">Logout</a></li>
			</ul>
		</div>

		<div id="content-container">
			<?php
				$pages_dir='pages';
				if(!empty($_GET['p'])){
					$pages=scandir($pages_dir,0);
					unset($pages[0],$pages[1]);
					$p=$_GET['p'];
					if(in_array($p.'.php',$pages)){
						include($pages_dir.'/'.$p.'.php');
					}else{
						echo 'Halaman Tidak Ditemukan';
					}
				}else{
					include($pages_dir.'/beranda.php');
				} 
			?>
		</div>

		<!-- FOOTER -->
		<div id="footer">
			<h3 style="margin:0; font-size:16px;"> © 2025 Aplikasi Penjadwalan Sekolah - SMK 8 Lubuk Pakam</h3>
		</div>
	</div>
</body>
</html>
