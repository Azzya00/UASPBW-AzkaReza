<?php
include "koneksi.php";
$user_id = $_GET['user_id'] ?? '';
if(!$user_id){ echo json_encode([]); exit; }

$sql = "SELECT r.*, rm.name as room_name, rm.image as room_image
        FROM reservations r
        JOIN rooms rm ON r.room_id = rm.id
        WHERE r.user_id = '$user_id'
        ORDER BY r.created_at DESC";
$res = mysqli_query($conn, $sql);
$data = [];
while($row = mysqli_fetch_assoc($res)){
    $data[] = $row;
}
echo json_encode($data);
?>