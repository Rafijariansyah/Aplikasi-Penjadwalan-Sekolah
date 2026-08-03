<?php
$server = "localhost";
$user = "root";
$password = "";
$nama_database = "db_sekolah";

$koneksi = new mysqli($server, $user, $password, $nama_database);

if ($koneksi->connect_error) {
    die("Gagal terhubung dengan database: " . $koneksi->connect_error);
}
?>
