<?php
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}
require_once 'config.php'; 

$wishlist_count = 0;
if (isset($_SESSION['loggedin']) && $_SESSION['loggedin'] === true) {
    try {
        // --- CORREGIDO: "user_id" en lugar de "id" ---
        $stmt_count = $pdo->prepare("SELECT COUNT(*) FROM wishlist WHERE id = ?"); 
        $stmt_count->execute([$_SESSION['user_id']]);
        $wishlist_count = $stmt_count->fetchColumn();
    } catch (PDOException $e) {
        $wishlist_count = 0;
    }
}
$cart_count = count($_SESSION['cart'] ?? []);
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Punto Lector - Tu Librería Online</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Lato&display=swap" rel="stylesheet">
</head>
<body>
    <nav>
        <div class="brand-container">
            <a href="index.php" class="brand-link">
                <img src="imagenes/logo.png" alt="Punto Lector" class="logo">
                <span class="brand">Punto Lector</span>
            </a>
        </div>
        
        <div class="nav-links">           
            
            <?php if (isset($_SESSION['loggedin']) && $_SESSION['loggedin'] === true): ?>
                
                <span class="welcome-msg">Hola, <strong><?php echo htmlspecialchars($_SESSION['username']); ?></strong></span>
                
                <a href="cart.php" title="Carrito (<?php echo $cart_count; ?>)" class="nav-icon-link">
                    <i class="fa-solid fa-cart-shopping"></i> <?php if ($cart_count > 0) echo "($cart_count)"; ?>
                </a>
                <a href="wishlist.php" title="Wishlist (<?php echo $wishlist_count; ?>)" class="nav-icon-link">
                    <i class="fa-solid fa-heart"></i> <?php if ($wishlist_count > 0) echo "($wishlist_count)"; ?>
                </a>
                <a href="orders.php" title="Mis Pedidos" class="nav-icon-link">
                    <i class="fa-solid fa-file-invoice"></i>
                </a>
                <a href="profile.php" title="Mi Perfil" class="nav-icon-link">
                    <i class="fa-solid fa-user"></i>
                </a>
                <a href="logout.php" title="Cerrar Sesión" class="nav-icon-link">
                    <i class="fa-solid fa-right-from-bracket"></i>
                </a>

            <?php else: ?>
                
                <span class="welcome-msg">Explora nuestra librería</span>
                
                <a href="login.php" title="Iniciar Sesión" class="nav-icon-link">
                    <i class="fa-solid fa-key"></i>
                </a>
                <a href="registro.php" title="Registrarse" class="nav-icon-link">
                    <i class="fa-solid fa-user-plus"></i>
                </a>
                
            <?php endif; ?>
        </div>
    </nav>