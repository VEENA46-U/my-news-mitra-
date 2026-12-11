<?php
session_start();
require_once "db.php";

echo "<h2>My News Mitra Session Check</h2>";

echo "User ID: ";
var_dump($_SESSION["user_id"] ?? "Not logged in");

echo "<br>Session Name: ";
var_dump($_SESSION["fullname"] ?? "Not available");

echo "<br>Session Role: ";
var_dump($_SESSION["role"] ?? "Not available");

if (isset($_SESSION["user_id"])) {
    $stmt = $pdo->prepare("SELECT * FROM users WHERE id = ?");
    $stmt->execute([$_SESSION["user_id"]]);

    echo "<h3>Database Account</h3>";
    echo "<pre>";
    print_r($stmt->fetch(PDO::FETCH_ASSOC));
    echo "</pre>";
}
?>
