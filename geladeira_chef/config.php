<?php
declare(strict_types=1);
$host = getenv('FRIGGO_DB_HOST') ?: '127.0.0.1';
$dbname = getenv('FRIGGO_DB_NAME') ?: 'friggo';
$dbuser = getenv('FRIGGO_DB_USER') ?: 'root';
$dbpass = getenv('FRIGGO_DB_PASS') ?: '';
try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $dbuser, $dbpass, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
} catch (PDOException $e) {
    http_response_code(500);
    exit('Não foi possível conectar ao MySQL. Confira config.php e importe database/friggo.sql.');
}
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_set_cookie_params(['httponly' => true, 'samesite' => 'Lax', 'secure' => !empty($_SERVER['HTTPS'])]);
    session_start();
}
