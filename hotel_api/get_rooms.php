<?php

header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: *");

include "koneksi.php";

$res = mysqli_query($conn, "SELECT * FROM rooms");
$data = [];
while($row = mysqli_fetch_assoc($res)){
    $data[] = $row;
}
echo json_encode($data);
?>