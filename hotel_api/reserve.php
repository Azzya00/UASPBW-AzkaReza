<?php
include "koneksi.php";

$user_id = $_POST['user_id'] ?? '';
$room_id = $_POST['room_id'] ?? '';
$check_in = $_POST['check_in'] ?? '';
$check_out = $_POST['check_out'] ?? '';
$total = $_POST['total_price'] ?? '';

if(!$user_id || !$room_id || !$check_in || !$check_out || !$total){
    echo json_encode(["status"=>"error","message"=>"Field tidak lengkap"]);
    exit;
}

$sql = "INSERT INTO reservations (user_id, room_id, check_in, check_out, total_price)
        VALUES ('$user_id','$room_id','$check_in','$check_out','$total')";

if(mysqli_query($conn, $sql)){
    echo json_encode(["status"=>"success"]);
} else {
    echo json_encode(["status"=>"error","message"=>mysqli_error($conn)]);
}
?>