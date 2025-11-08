<?php
include 'header.php';
require_once 'config.php';

if (!isset($_SESSION['loggedin']) || !$_SESSION['loggedin']) {
    header("Location: login.php");
    exit;
}

$cart = $_SESSION['cart'] ?? [];
if (empty($cart)) {
    header("Location: cart.php");
    exit;
}

$total = 0;
$items = [];
foreach ($cart as $item) {
    $stmt = $pdo->prepare("SELECT IDBooks, Title, Price FROM books WHERE IDBooks = ?");
    $stmt->execute([$item['id']]);
    $book = $stmt->fetch();
    if ($book) {
        $subtotal = $book['Price'] * $item['qty'];
        $total += $subtotal;
        $items[] = [
            'book' => $book,
            'qty' => $item['qty'],
            'subtotal' => $subtotal
        ];
    }
}
?>

<div class="main-container">
    <h2 class="section-title">Finalizar Compra</h2>

    <div class="checkout-grid">
        <div class="checkout-summary">
            <h1>Resumen del Pedido</h1>
            <?php foreach ($items as $item): ?>
                <div class="checkout-item">
                    <p><?php echo htmlspecialchars($item['book']['Title']); ?> × <?php echo $item['qty']; ?></p>
                    <p>$<?php echo number_format($item['subtotal'], 2); ?></p>
                </div>
            <?php endforeach; ?>
            <hr>
            <p class="total"><strong>Total: $<?php echo number_format($total, 2); ?></strong></p>
        </div>

        <div class="checkout-form">
            <h1>Datos de Envío</h1>
            <form method="post">
                <div class="form-group">
                    <label><h3>Dirección</h3></label>
                    <input type="text" name="street" required>
                </div>
                <div class="form-group">
                    <label><h3>Ciudad</h3></label>
                    <input type="text" name="city" required>
                </div>
                <div class="form-group">
                    <label><h3>Estado/Provincia</h3></label>
                    <input type="text" name="state" required>
                </div>
                <div class="form-group">
                    <label><h3>Código Postal</h3></label>
                    <input type="text" name="postal" required>
                </div>
                <div class="form-group">
                    <label><h3>País</h3></label>
                    <input type="text" name="country" value="México" required>
                </div>
                <button type="submit" name="place_order" class="btn-checkout">Confirmar Pedido</button>
            </form>
        </div>
    </div>
</div>

<?php
if (isset($_POST['place_order'])) {
    
    // --- MODIFICACIÓN AQUÍ ---
    // Usamos 'user_id' como definimos en login.php
    $customer_id = $_SESSION['user_id']; 
    // --- FIN DE LA MODIFICACIÓN ---

    // Crear dirección
    $stmt = $pdo->prepare("INSERT INTO addresses (IDCustomer, Street, City, State, PostalCode, Country, AddressType, IsDefault) VALUES (?, ?, ?, ?, ?, ?, 'Shipping', 1)");
    $stmt->execute([$customer_id, $_POST['street'], $_POST['city'], $_POST['state'], $_POST['postal'], $_POST['country']]);
    $address_id = $pdo->lastInsertId();

    // Crear pedido
    $stmt = $pdo->prepare("INSERT INTO orders (IDCustomers, ShippingAddressID, TotalAmount, Status) VALUES (?, ?, ?, 'Pending')");
    $stmt->execute([$customer_id, $address_id, $total]);
    $order_id = $pdo->lastInsertId();

    // Detalles del pedido
    foreach ($items as $item) {
        $stmt = $pdo->prepare("INSERT INTO orderdetails (IDOrders, IDBooks, Quantity, UnitPrice) VALUES (?, ?, ?, ?)");
        $stmt->execute([$order_id, $item['book']['IDBooks'], $item['qty'], $item['book']['Price']]);
    }

    // Vaciar carrito
    unset($_SESSION['cart']);

    echo "<script>alert('¡Pedido realizado con éxito!'); window.location='orders.php';</script>";
}
?>

<?php include 'footer.php'; ?>