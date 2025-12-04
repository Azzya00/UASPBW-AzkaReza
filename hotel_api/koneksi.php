<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Content-Type: application/json; charset=UTF-8");

$host = "localhost";
$user = "root";
$pass = "";
$db   = "hotel_db";

$conn = mysqli_connect($host, $user, $pass, $db);
if(!$conn){
    echo json_encode(["error"=>"Koneksi DB gagal"]);
    exit;
}
?>
