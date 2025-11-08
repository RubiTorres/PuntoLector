<?php
session_start();
require_once 'config.php';

// --- Lógica para añadir al carrito (COPIADA DE INDEX.PHP) ---
// Es necesaria aquí para que se pueda añadir desde la página de búsqueda
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['add_to_cart'])) {
    if (!isset($_SESSION['loggedin']) || !$_SESSION['loggedin']) {
        header("Location: login.php");
        exit;
    }
    $book_id = (int)$_POST['book_id'];
    if (!isset($_SESSION['cart'])) {
        $_SESSION['cart'] = [];
    }
    $found = false;
    foreach ($_SESSION['cart'] as &$item) {
        if ($item['id'] == $book_id) {
            $item['qty']++;
            $found = true;
            break;
        }
    }
    if (!$found) {
        $_SESSION['cart'][] = ['id' => $book_id, 'qty' => 1];
    }
    
    // Redirigir de vuelta a la búsqueda CON el término
    $redirect_url = 'search.php?query=' . urlencode($_GET['query'] ?? '');
    header("Location: " . $redirect_url);
    exit;
}

// --- LÓGICA WISHLIST (COPIADA DE INDEX.PHP) ---
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['add_to_wishlist'])) {
    if (!isset($_SESSION['loggedin']) || !$_SESSION['loggedin']) {
        header("Location: login.php");
        exit;
    }
    $book_id = (int)$_POST['book_id'];
    $customer_id = (int)$_SESSION['user_id']; 

    $stmt_check = $pdo->prepare("SELECT COUNT(*) FROM wishlist WHERE id = ? AND IDBook = ?");
    $stmt_check->execute([$customer_id, $book_id]);
    $count = $stmt_check->fetchColumn();

    if ($count == 0) {
        $stmt_add = $pdo->prepare("INSERT INTO wishlist (id, IDBook) VALUES (?, ?)");
        $stmt_add->execute([$customer_id, $book_id]);
    }
    
    // Redirigir de vuelta a la búsqueda CON el término
    $redirect_url = 'search.php?query=' . urlencode($_GET['query'] ?? '');
    header("Location: " . $redirect_url);
    exit;
}
// --- Fin de lógicas POST ---


// --- Lógica de Búsqueda ---
$search_query = '';
$books = [];
$search_performed = false;

if (isset($_GET['query']) && !empty(trim($_GET['query']))) {
    $search_performed = true;
    $search_query = trim($_GET['query']);
    
    // Preparamos el término de búsqueda para LIKE
    $search_term = '%' . $search_query . '%';

    // Usamos la misma consulta base de index.php pero con una cláusula WHERE
    // Buscamos en Título, Nombre del Autor y Apellido del Autor
    $sql = "
        SELECT
            b.IDBooks, b.Title, b.Price, b.CoverURL, b.Stock,
            GROUP_CONCAT(DISTINCT CONCAT(a.FirstName, ' ', a.LastName)) AS Authors,
            GROUP_CONCAT(DISTINCT c.Name) AS categories
        FROM books b
        LEFT JOIN bookauthors ba ON b.IDBooks = ba.IDBooks
        LEFT JOIN authors a ON ba.IDAuthors = a.IDAuthors
        LEFT JOIN bookcategories bc ON b.IDBooks = bc.IDBooks
        LEFT JOIN categories c ON bc.IDCategories = c.IDCategories
        WHERE 
            (b.Title LIKE :search_term OR 
             a.FirstName LIKE :search_term OR 
             a.LastName LIKE :search_term OR
             CONCAT(a.FirstName, ' ', a.LastName) LIKE :search_term)
        GROUP BY b.IDBooks
        ORDER BY b.PublicationDate DESC
    ";

    $stmt = $pdo->prepare($sql);
    $stmt->bindValue(':search_term', $search_term, PDO::PARAM_STR);
    $stmt->execute();
    $books = $stmt->fetchAll();
}

include 'header.php';
?>

<div class="search-filter-bar" style="margin-top: 20px;">
    <form action="search.php" method="GET" class="search-form">
        <input type="text" name="query" placeholder="Buscar libros por título, autor..." class="search-input" value="<?php echo htmlspecialchars($search_query); ?>">
        <button type="submit" class="search-submit-btn" title="Buscar">
            &#128269; 
        </button> 
    </form>
    </div>

<div class="main-container content-area"> 

    <?php if ($search_performed): ?>
        <h2 class="section-title">Resultados para: "<?php echo htmlspecialchars($search_query); ?>"</h2>
        
        <?php if (count($books) > 0): ?>
            <div class="book-grid">
                <?php foreach ($books as $book): ?>
                    <div class="book-card">
                        <a href="book_detail.php?id=<?php echo $book['IDBooks']; ?>" class="book-link-wrapper">
                            <img src="<?php echo htmlspecialchars($book['CoverURL']); ?>" alt="<?php echo htmlspecialchars($book['Title']); ?>" class="book-cover">
                            <div class="book-info">
                                <h3 class="book-title"><?php echo htmlspecialchars($book['Title']); ?></h3>
                                <p class="book-author">Por: <?php echo htmlspecialchars($book['Authors'] ?: 'Desconocido'); ?></p>
                                <p class="book-category">Categoría: <?php echo htmlspecialchars($book['categories'] ?: 'General'); ?></p>
                                <p class="book-price">$<?php echo number_format($book['Price'], 2); ?></p>
                            </div>
                        </a>
                        
                        <?php if (isset($_SESSION['loggedin']) && $_SESSION['loggedin'] === true): ?>
                            <div class="book-card-actions">
                                
                                <?php if ($book['Stock'] > 0): // <-- ¡Sugerencia de stock implementada! ?>
                                    <form action="search.php?query=<?php echo urlencode($search_query); ?>" method="POST" class="form-add-cart">
                                        <input type="hidden" name="book_id" value="<?php echo $book['IDBooks']; ?>">
                                        <button type="submit" name="add_to_cart" class="btn-add-cart">Añadir al Carrito</button>
                                    </form>
                                <?php else: ?>
                                    <span class="btn-out-of-stock">Agotado</span>
                                <?php endif; ?>

                                <form action="search.php?query=<?php echo urlencode($search_query); ?>" method="POST" class="form-add-wishlist">
                                    <input type="hidden" name="book_id" value="<?php echo $book['IDBooks']; ?>">
                                    <button type="submit" name="add_to_wishlist" class="btn-add-wishlist" title="Añadir a Wishlist">
                                        &#10084; 
                                    </button>
                                </form>
                            </div>
                        <?php else: ?>
                            <a href="login.php" class="btn-add-cart btn-login-prompt">Iniciar Sesión para comprar</a>
                        <?php endif; ?>
                    </div>
                <?php endforeach; ?>
            </div>
        <?php else: ?>
            <p>No se encontraron libros que coincidan con tu búsqueda.</p>
        <?php endif; ?>

    <?php else: ?>
         <p>Por favor, introduce un término de búsqueda.</p>
    <?php endif; ?>

</div>

<?php 
include 'footer.php'; 
?>