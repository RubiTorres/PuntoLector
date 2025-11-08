<?php
session_start();
require_once 'config.php';

// Redirigir si no está logueado
if (!isset($_SESSION['loggedin']) || !$_SESSION['loggedin']) {
    header("Location: login.php");
    exit;
}

$customer_id = (int)$_SESSION['user_id'];
$wishlist_books = [];

// Lógica para eliminar un libro de la wishlist
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['remove_from_wishlist'])) {
    $book_id_to_remove = (int)$_POST['book_id'];
    $stmt_delete = $pdo->prepare("DELETE FROM wishlist WHERE id = ? AND IDBook = ?");
    $stmt_delete->execute([$customer_id, $book_id_to_remove]);
    // Redirigir para limpiar el POST y ver la wishlist actualizada
    header("Location: wishlist.php");
    exit;
}

try {
    // Obtener los libros de la wishlist del usuario, con detalles
    $stmt = $pdo->prepare("
        SELECT 
            b.IDBooks, b.Title, b.Price, b.CoverURL,
            GROUP_CONCAT(DISTINCT CONCAT(a.FirstName, ' ', a.LastName)) AS Authors
        FROM wishlist wl
        JOIN books b ON wl.IDBook = b.IDBooks
        LEFT JOIN bookauthors ba ON b.IDBooks = ba.IDBooks
        LEFT JOIN authors a ON ba.IDAuthors = a.IDAuthors
        WHERE wl.id = ?
        GROUP BY b.IDBooks
    ");
    $stmt->execute([$customer_id]);
    $wishlist_books = $stmt->fetchAll();

} catch (PDOException $e) {
    echo "Error al cargar la wishlist: " . $e->getMessage();
}

include 'header.php';
?>

<div class="main-container content-area">
    <h2 class="section-title">Mi Lista de Deseos</h2>

    <?php if (empty($wishlist_books)): ?>
        <p style="text-align: center; font-size: 1.2rem; color: #aaa;">Tu lista de deseos está vacía. ¡Explora nuestros libros!</p>
    <?php else: ?>
        <div class="book-grid"> <?php foreach ($wishlist_books as $book): ?>
                <div class="book-card">
                    <a href="book_detail.php?id=<?php echo $book['IDBooks']; ?>" class="book-link-wrapper">
                        <img src="<?php echo htmlspecialchars($book['CoverURL']); ?>" alt="<?php echo htmlspecialchars($book['Title']); ?>" class="book-cover">
                        <div class="book-info">
                            <h3 class="book-title"><?php echo htmlspecialchars($book['Title']); ?></h3>
                            <p class="book-author">Por: <?php echo htmlspecialchars($book['Authors'] ?: 'Desconocido'); ?></p>
                            <p class="book-price">$<?php echo number_format($book['Price'], 2); ?></p>
                        </div>
                    </a>
                    <div class="book-card-actions">
                        <form action="cart.php" method="POST" class="form-add-cart">
                            <input type="hidden" name="book_id" value="<?php echo $book['IDBooks']; ?>">
                            <button type="submit" name="add_to_cart" class="btn-add-cart">Añadir al Carrito</button>
                        </form>
                        <form action="wishlist.php" method="POST" class="form-remove-wishlist">
                            <input type="hidden" name="book_id" value="<?php echo $book['IDBooks']; ?>">
                            <button type="submit" name="remove_from_wishlist" class="btn-remove-wishlist" title="Quitar de Wishlist">
                                &#10060; </button>
                        </form>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>
</div>

<?php include 'footer.php'; ?>