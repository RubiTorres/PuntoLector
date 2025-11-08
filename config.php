<?php
$host = 'localhost'; // o 'localhost'
$db   = 'PuntoLector';
$user = 'root'; // El usuario por defecto de XAMPP
$pass = '';     // La contraseña por defecto de XAMPP es vacía

$dsn = "mysql:host=$host;dbname=$db;charset=utf8mb4";

$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
];

try {
     $pdo = new PDO($dsn, $user, $pass, $options);
} catch (\PDOException $e) {
     echo "Error de conexión: " . $e->getMessage();
     throw new \PDOException($e->getMessage(), (int)$e->getCode());
}
?>