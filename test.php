<?php
require_once "db.php";

echo "<h1>My News Mitra Database Test</h1>";
echo "<p>Database connection successful!</p>";

$stmt = $pdo->query("SELECT COUNT(*) AS total FROM articles");
$result = $stmt->fetch(PDO::FETCH_ASSOC);

echo "<p>Total articles in database: " . $result["total"] . "</p>";
?>
