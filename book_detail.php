<?php
include 'header.php';
require_once 'config.php';

// 1. Verificar que se recibió un ID
if (!isset($_GET['id'])) {
    header("Location: index.php");
    exit;
}

$id = (int)$_GET['id'];

// 2. Consulta SQL para obtener toda la información del libro
// Se usan JOINs para traer autores, editorial y categorías
$stmt = $pdo->prepare("
    SELECT b.*, p.Name AS Publisher,
           GROUP_CONCAT(DISTINCT CONCAT(a.FirstName, ' ', a.LastName)) AS Authors,
           GROUP_CONCAT(DISTINCT c.Name) AS Categories
    FROM books b
    LEFT JOIN publishers p ON b.IDPublishers = p.IDPublishers
    LEFT JOIN bookauthors ba ON b.IDBooks = ba.IDBooks
    LEFT JOIN authors a ON ba.IDAuthors = a.IDAuthors
    LEFT JOIN bookcategories bc ON b.IDBooks = bc.IDBooks
    LEFT JOIN categories c ON bc.IDCategories = c.IDCategories
    WHERE b.IDBooks = ?
    GROUP BY b.IDBooks
");
$stmt->execute([$id]);
$book = $stmt->fetch();

// Si no se encuentra el libro, mostrar un mensaje
if (!$book) {
    echo "<p>Libro no encontrado.</p>";
    include 'footer.php';
    exit;
}
?>

<div class="main-container book-detail">
    <div class="book-detail-grid">
        <div class="book-cover-large">
            <img src="<?php echo htmlspecialchars($book['CoverURL']); ?>" alt="<?php echo htmlspecialchars($book['Title']); ?>">
        </div>

        <div class="book-detail-info">
            <h1><?php echo htmlspecialchars($book['Title']); ?></h1>
            <p class="author"><strong>Autor(es):</strong> <?php echo htmlspecialchars($book['Authors'] ?: 'Desconocido'); ?></p>
            <p><strong>Editorial:</strong> <?php echo htmlspecialchars($book['Publisher'] ?: 'No especificado'); ?></p>
            <p><strong>Categorías:</strong> <?php echo htmlspecialchars($book['Categories'] ?: 'General'); ?></p>
            <p><strong>ISBN:</strong> <?php echo htmlspecialchars($book['ISBN']); ?></p>
            <p><strong>Páginas:</strong> <?php echo $book['PageCount']; ?></p>
            <p><strong>Idioma:</strong> <?php echo $book['Language']; ?></p>
            <p><strong>Formato:</strong> <?php echo $book['Format']; ?></p>
            
            <p class="price-detail">$<?php echo number_format($book['Price'], 2); ?></p>

            <form method="post" class="add-to-cart-form">
                <input type="hidden" name="book_id" value="<?php echo $id; ?>">
                <button type="submit" class="btn-add-cart-large">Añadir al Carrito</button>
            </form>

            <div class="synopsis">
                <h3>Sinopsis</h3>
                <p><?php echo nl2br(htmlspecialchars($book['Synopsis'] ?: 'No hay sinopsis disponible.')); ?></p>
            </div>
        </div>
    </div>
</div>

<?php
// 4. Lógica PHP para procesar el "Añadir al Carrito"
if ($_POST['book_id'] ?? false) {
    // Verificar si el usuario está logueado
    if (!isset($_SESSION['loggedin']) || !$_SESSION['loggedin']) {
        header("Location: login.php");
        exit;
    }

    $book_id = (int)$_POST['book_id'];
    if (!isset($_SESSION['cart'])) {
        $_SESSION['cart'] = [];
    }

    // Buscar si el libro ya está en el carrito para aumentar la cantidad
    $found = false;
    foreach ($_SESSION['cart'] as &$item) {
        if ($item['id'] == $book_id) {
            $item['qty']++;
            $found = true;
            break;
        }
    }

    // Si no estaba en el carrito, añadirlo
    if (!$found) {
        $_SESSION['cart'][] = ['id' => $book_id, 'qty' => 1];
    }
    // Mostrar alerta y recargar la página para evitar reenvío del formulario
    echo "<script>alert('Libro añadido al carrito'); window.location='book_detail.php?id=$book_id';</script>";
}
?>

<?php include 'footer.php'; ?>