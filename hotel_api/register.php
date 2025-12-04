<?php
include "koneksi.php";

$name = $_POST['name'] ?? '';
$email = $_POST['email'] ?? '';
$password = $_POST['password'] ?? '';

if(!$name || !$email || !$password){
    echo json_encode(["status"=>"error","message"=>"Field tidak lengkap"]);
    exit;
}

$hash = password_hash($password, PASSWORD_DEFAULT);
$sql = "INSERT INTO users (name,email,password) VALUES ('$name','$email','$hash')";

if(mysqli_query($conn,$sql)){
    echo json_encode(["status"=>"success"]);
} else {
    echo json_encode(["status"=>"error","message"=>mysqli_error($conn)]);
}
?>