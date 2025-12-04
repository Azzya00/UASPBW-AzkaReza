<?php
include "koneksi.php";
$id = $_GET['id'] ?? '';
if(!$id){ echo json_encode([]); exit; }
$res = mysqli_query($conn, "SELECT * FROM rooms WHERE id='$id'");
$row = mysqli_fetch_assoc($res);
echo json_encode($row);
?>