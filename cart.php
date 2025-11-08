<?php
include 'header.php';
require_once 'config.php';

if (!isset($_SESSION['loggedin']) || $_SESSION['loggedin'] !== true) {
    header("Location: login.php");
    exit;
}

$cart = $_SESSION['cart'] ?? [];
$total = 0;
?>

<div class="main-container">
    <h2 class="section-title">Tu Carrito</h2>

    <?php if (empty($cart)): ?>
        <p class="text-center">Tu carrito está vacío. <a href="index.php">Explora libros</a></p>
    <?php else: ?>
        <div class="cart-items">
            <?php foreach ($cart as $item): 
                $book_id = $item['id'];
                $stmt = $pdo->prepare("
                    SELECT b.IDBooks, b.Title, b.Price, b.CoverURL, 
                           GROUP_CONCAT(a.FirstName, ' ', a.LastName) AS Author
                    FROM books b
                    LEFT JOIN bookauthors ba ON b.IDBooks = ba.IDBooks
                    LEFT JOIN authors a ON ba.IDAuthors = a.IDAuthors
                    WHERE b.IDBooks = ?
                    GROUP BY b.IDBooks
                ");
                $stmt->execute([$book_id]);
                $book = $stmt->fetch();
                if (!$book) continue;

                $subtotal = $book['Price'] * $item['qty'];
                $total += $subtotal;
            ?>
                <div class="cart-item">
                    <img src="<?php echo htmlspecialchars($book['CoverURL']); ?>" alt="" class="cart-cover">
                    <div class="cart-info">
                        <h4><?php echo htmlspecialchars($book['Title']); ?></h4>
                        <p>Por: <?php echo htmlspecialchars($book['Author'] ?: 'Desconocido'); ?></p>
                        <p class="price">$<?php echo number_format($book['Price'], 2); ?> × <?php echo $item['qty']; ?></p>
                    </div>
                    <div class="cart-actions">
                        <form method="post" style="display:inline;">
                            <input type="hidden" name="remove_id" value="<?php echo $book_id; ?>">
                            <button type="submit" class="btn-remove">Eliminar</button>
                        </form>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>

        <div class="cart-summary">
            <p><strong>Total: $<?php echo number_format($total, 2); ?></strong></p>
            <a href="checkout.php" class="btn-checkout">Proceder al Pago</a>
        </div>
    <?php endif; ?>
</div>

<?php
// Eliminar del carrito
if ($_POST['remove_id'] ?? false) {
    $remove_id = (int)$_POST['remove_id'];
    foreach ($_SESSION['cart'] as $key => $item) {
        if ($item['id'] == $remove_id) {
            unset($_SESSION['cart'][$key]);
            break;
        }
    }
    $_SESSION['cart'] = array_values($_SESSION['cart']);
    header("Location: cart.php");
    exit;
}
?>

<?php include 'footer.php'; ?>