<?php
include "koneksi.php";

$email = $_POST['email'] ?? '';
$password = $_POST['password'] ?? '';

if(!$email || !$password){
    echo json_encode(["status"=>"error","message"=>"Field tidak lengkap"]);
    exit;
}

$res = mysqli_query($conn, "SELECT * FROM users WHERE email='$email'");
if(mysqli_num_rows($res) == 1){
    $row = mysqli_fetch_assoc($res);
    if(password_verify($password, $row['password'])){
        // return user data
        echo json_encode(["status"=>"success", "user"=>["id"=>$row['id'],"name"=>$row['name'],"email"=>$row['email']]]);
    } else {
        echo json_encode(["status"=>"error","message"=>"Password salah"]);
    }
} else {
    echo json_encode(["status"=>"error","message"=>"User tidak ditemukan"]);
}
?>