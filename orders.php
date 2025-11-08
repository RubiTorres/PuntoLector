<?php
include 'header.php';
require_once 'config.php';

if (!isset($_SESSION['loggedin']) || !$_SESSION['loggedin']) {
    header("Location: login.php");
    exit;
}

// --- MODIFICACIÓN AQUÍ ---
// Usamos 'user_id' como definimos en login.php
$customer_id = $_SESSION['user_id'];
// --- FIN DE LA MODIFICACIÓN ---

$stmt = $pdo->prepare("
    SELECT o.*, a.Street, a.City 
    FROM orders o
    LEFT JOIN addresses a ON o.ShippingAddressID = a.IDAddress
    WHERE o.IDCustomers = ?
    ORDER BY o.OrderDate DESC
");
$stmt->execute([$customer_id]);
$orders = $stmt->fetchAll();
?>

<div class="main-container">
    <h2 class="section-title">Mis Pedidos</h2>

    <?php if (empty($orders)): ?>
        <p>No tienes pedidos aún.</p>
    <?php else: ?>
        <div class="orders-list">
            <?php foreach ($orders as $order): ?>
                <div class="order-card">
                    <p><strong>Pedido #<?php echo $order['IDOrders']; ?></strong> - <?php echo $order['OrderDate']; ?></p>
                    <p>Estado: <span class="status <?php echo strtolower($order['Status']); ?>"><?php echo $order['Status']; ?></span></p>
                    <p>Envío: <?php echo htmlspecialchars($order['Street'] . ', ' . $order['City']); ?></p>
                    <p>Total: $<?php echo number_format($order['TotalAmount'], 2); ?></p>
                </div>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
</div>

<?php include 'footer.php'; ?>