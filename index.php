<?php
// =========================================
// 1. INICIALIZACIÓN Y CONFIGURACIÓN
// =========================================
session_start();
require_once 'config.php';

// =========================================
// 2. LÓGICA POST (Manejo de Formularios)
// =========================================

// --- Lógica para añadir al carrito ---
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
    
    // Redirigir de vuelta a la página actual con filtros
    $redirect_url = 'index.php?' . http_build_query($_GET);
    header("Location: " . $redirect_url);
    exit;
}

// --- Lógica para añadir/quitar de Wishlist ---
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['toggle_wishlist'])) {
    if (!isset($_SESSION['loggedin']) || !$_SESSION['loggedin']) {
        header("Location: login.php");
        exit;
    }

    $book_id = (int)$_POST['book_id'];
    $customer_id = (int)$_SESSION['user_id']; 

    // 1. Verificar si ya está en la wishlist (CORREGIDO: vuelto a 'id')
    $stmt_check = $pdo->prepare("SELECT COUNT(*) FROM wishlist WHERE id = ? AND IDBook = ?");
    $stmt_check->execute([$customer_id, $book_id]);
    $count = $stmt_check->fetchColumn();

    if ($count > 0) {
        // 2. Si está, REMOVERLO (CORREGIDO: vuelto a 'id')
        $stmt_remove = $pdo->prepare("DELETE FROM wishlist WHERE id = ? AND IDBook = ?");
        $stmt_remove->execute([$customer_id, $book_id]);
    } else {
        // 3. Si no está, AÑADIRLO (CORREGIDO: vuelto a 'id')
        $stmt_add = $pdo->prepare("INSERT INTO wishlist (id, IDBook) VALUES (?, ?)");
        $stmt_add->execute([$customer_id, $book_id]);
    }
    
    // Redirigir de vuelta a la página actual con filtros
    $redirect_url = 'index.php?' . http_build_query($_GET);
    header("Location: " . $redirect_url);
    exit;
}

// =========================================
// 3. LÓGICA GET (Consulta de Datos para la Página)
// =========================================

$limit = 12;
$page = isset($_GET['page']) ? max(1, (int)$_GET['page']) : 1;
$offset = ($page - 1) * $limit;
$customer_id = $_SESSION['user_id'] ?? 0; // Obtener ID de usuario o 0 si es invitado

// --- 3.1. Preparación de consulta base y filtros ---
$count_base_sql = "
    FROM books b
    LEFT JOIN bookauthors ba ON b.IDBooks = ba.IDBooks
    LEFT JOIN authors a ON ba.IDAuthors = a.IDAuthors
    LEFT JOIN bookcategories bc ON b.IDBooks = bc.IDBooks
    LEFT JOIN categories c ON bc.IDCategories = c.IDCategories
";

// (CORREGIDO: vuelto a 'w.id')
$select_base_sql = $count_base_sql . "
    LEFT JOIN wishlist w ON b.IDBooks = w.IDBook AND w.id = :customer_id
";

// PARÁMETROS SEPARADOS
$filter_params = []; // Solo para filtros (para el COUNT)
$select_params = [':customer_id' => $customer_id]; // Para el SELECT (filtros + customer_id)

$where_clauses = [];

// Filtro de Categoría
if (!empty($_GET['category_id'])) {
    $where_clauses[] = "c.IDCategories = :category_id";
    $filter_params[':category_id'] = (int)$_GET['category_id'];
    $select_params[':category_id'] = (int)$_GET['category_id'];
}
// Filtro de Autor
if (!empty($_GET['author_id'])) {
    $where_clauses[] = "a.IDAuthors = :author_id";
    $filter_params[':author_id'] = (int)$_GET['author_id'];
    $select_params[':author_id'] = (int)$_GET['author_id'];
}
// Filtro de Precio Mínimo
if (!empty($_GET['min_price'])) {
    $where_clauses[] = "b.Price >= :min_price";
    $filter_params[':min_price'] = (float)$_GET['min_price'];
    $select_params[':min_price'] = (float)$_GET['min_price'];
}
// Filtro de Precio Máximo
if (!empty($_GET['max_price'])) {
    $where_clauses[] = "b.Price <= :max_price";
    $filter_params[':max_price'] = (float)$_GET['max_price'];
    $select_params[':max_price'] = (float)$_GET['max_price'];
}
// Construir la cláusula WHERE
$where_sql = "";
if (count($where_clauses) > 0) {
    $where_sql = " WHERE " . implode(" AND ", $where_clauses);
}

// --- 3.2. Ordenamiento ---
$sort_order = $_GET['sort'] ?? 'newest';
$order_by_sql = " ORDER BY ";
switch ($sort_order) {
    case 'price_asc':  $order_by_sql .= "b.Price ASC"; break;
    case 'price_desc': $order_by_sql .= "b.Price DESC"; break;
    case 'title_asc':  $order_by_sql .= "b.Title ASC"; break;
    case 'newest':
    default:           $order_by_sql .= "b.PublicationDate DESC"; break;
}

// --- 3.3. Consulta de Conteo (para paginación) ---
$count_sql = "SELECT COUNT(DISTINCT b.IDBooks) " . $count_base_sql . $where_sql;
$count_stmt = $pdo->prepare($count_sql);
$count_stmt->execute($filter_params); // Pasa solo los parámetros de filtro
$total_books = $count_stmt->fetchColumn();
$total_pages = ceil($total_books / $limit);


// --- 3.4. Consulta Principal (para obtener los libros) ---
$sql = "
    SELECT
        b.IDBooks, b.Title, b.Price, b.CoverURL, b.Stock,
        GROUP_CONCAT(DISTINCT CONCAT(a.FirstName, ' ', a.LastName)) AS Authors,
        GROUP_CONCAT(DISTINCT c.Name) AS categories,
        MAX(w.IDBook IS NOT NULL) AS IsInWishlist 
    " . $select_base_sql . $where_sql . "
    GROUP BY b.IDBooks
    " . $order_by_sql . "
    LIMIT :limit OFFSET :offset
";

$stmt = $pdo->prepare($sql);

// Añadir parámetros de filtros (incluyendo :customer_id)
foreach ($select_params as $key => &$val) { 
    $type = is_int($val) ? PDO::PARAM_INT : (is_float($val) ? PDO::PARAM_STR : PDO::PARAM_STR);
    $stmt->bindValue($key, $val, $type);
}

// Añadir parámetros de paginación
$stmt->bindValue(':limit', $limit, PDO::PARAM_INT);
$stmt->bindValue(':offset', $offset, PDO::PARAM_INT);

// Esta era la línea 174 que daba el error. Ahora debería funcionar.
$stmt->execute();
$books = $stmt->fetchAll();

// --- 3.5. Consultas para poblar los filtros ---
$categories = $pdo->query("SELECT IDCategories, Name FROM categories ORDER BY Name ASC")->fetchAll();
$authors = $pdo->query("SELECT IDAuthors, CONCAT(FirstName, ' ', LastName) AS FullName FROM authors ORDER BY LastName ASC")->fetchAll();

// --- 3.6. Preparar variables para la vista ---
$query_params = $_GET; 
unset($query_params['page']); 
$pagination_query_string = http_build_query($query_params);

$current_category = $_GET['category_id'] ?? null;
$current_author = $_GET['author_id'] ?? null;
$current_min_price = $_GET['min_price'] ?? '';
$current_max_price = $_GET['max_price'] ?? '';
$current_sort = $_GET['sort'] ?? 'newest';


// =========================================
// 4. INICIO DE LA PÁGINA (Header)
// =========================================
include 'header.php';
?>

<div class="carousel-container">
    <div class="carousel-inner">
        <div class="carousel-item active">
            <a href="categories.php?category=romance"> 
                <img src=" imagenes\promo-romance-1.png" alt="Descubre el Amor en Cada Página">
            </a>
        </div>
        <div class="carousel-item">
            <a href="categories.php?category=romance">
                <img src=" imagenes\promo-romance-2.png" alt="Los Best-Sellers que Enamoran">
            </a>
        </div>
    </div>
    <button class="carousel-control prev">&#10094;</button>
    <button class="carousel-control next">&#10095;</button>
    <div class="carousel-dots"></div>
</div>

<div class="search-filter-bar">
    <form action="search.php" method="GET" class="search-form">
        <input type="text" name="query" placeholder="Buscar libros por título, autor..." class="search-input">
        <button type="submit" class="search-submit-btn" title="Buscar">
            &#128269; 
        </button> 
    </form>
</div>

<div class="filter-dropdown-bar">
    <form action="index.php" method="GET" id="filter-form">
        
        <div class="filter-group">
            <label for="filter-category">Categoría:</label>
            <select name="category_id" id="filter-category">
                <option value="">Todas</option>
                <?php foreach ($categories as $category): ?>
                    <option value="<?php echo $category['IDCategories']; ?>" <?php echo ($current_category == $category['IDCategories']) ? 'selected' : ''; ?>>
                        <?php echo htmlspecialchars($category['Name']); ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <div class="filter-group">
            <label for="filter-author">Autor:</label>
            <select name="author_id" id="filter-author">
                <option value="">Todos</option>
                <?php foreach ($authors as $author): ?>
                    <option value="<?php echo $author['IDAuthors']; ?>" <?php echo ($current_author == $author['IDAuthors']) ? 'selected' : ''; ?>>
                        <?php echo htmlspecialchars($author['FullName']); ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <div class="filter-group filter-price-range">
            <label for="filter-min-price">Precio:</label>
            <input type="number" id="filter-min-price" name="min_price" placeholder="Min" min="0" step="0.01" value="<?php echo htmlspecialchars($current_min_price); ?>">
            <span>-</span>
            <input type="number" name="max_price" placeholder="Max" min="0" step="0.01" value="<?php echo htmlspecialchars($current_max_price); ?>">
        </div>

        <div class="filter-group">
            <label for="filter-sort">Ordenar por:</label>
            <select name="sort" id="filter-sort">
                <option value="newest" <?php echo ($current_sort == 'newest') ? 'selected' : ''; ?>>Más nuevos</option>
                <option value="price_asc" <?php echo ($current_sort == 'price_asc') ? 'selected' : ''; ?>>Precio: Menor a Mayor</option>
                <option value="price_desc" <?php echo ($current_sort == 'price_desc') ? 'selected' : ''; ?>>Precio: Mayor a Menor</option>
                <option value="title_asc" <?php echo ($current_sort == 'title_asc') ? 'selected' : ''; ?>>Título: A-Z</option>
            </select>
        </div>

        <button type="submit" class="btn-apply-filters">Aplicar</button>
        <a href="index.php" class="btn-clear-filters">Limpiar</a>
    </form>
</div>

<div class="main-container content-area"> 
    <h2 class="section-title">Novedades y Más</h2>
    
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
                            
                            <?php if ($book['Stock'] > 0): ?>
                                <form action="index.php?<?php echo $pagination_query_string; ?>&page=<?php echo $page; ?>" method="POST" class="form-add-cart">
                                    <input type="hidden" name="book_id" value="<?php echo $book['IDBooks']; ?>">
                                    <button type="submit" name="add_to_cart" class="btn-add-cart">Añadir al Carrito</button>
                                </form>
                            <?php else: ?>
                                <span class="btn-out-of-stock">Agotado</span>
                            <?php endif; ?>
                            
                            <form action="index.php?<?php echo $pagination_query_string; ?>&page=<?php echo $page; ?>" method="POST" class="form-add-wishlist">
                                <input type="hidden" name="book_id" value="<?php echo $book['IDBooks']; ?>">
                                <?php 
                                $wishlist_class = $book['IsInWishlist'] ? 'in-wishlist' : ''; 
                                ?>
                                <button type="submit" name="toggle_wishlist" class="btn-add-wishlist <?php echo $wishlist_class; ?>" title="Añadir a Wishlist">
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
        <p>No se encontraron libros que coincidan con los filtros aplicados.</p>
    <?php endif; ?>

    <div class="pagination">
        <?php if ($page > 1): ?>
            <a href="index.php?page=<?php echo $page - 1; ?>&<?php echo $pagination_query_string; ?>">&laquo; Anterior</a>
        <?php endif; ?>

        <?php for ($i = 1; $i <= $total_pages; $i++): ?>
            <a href="index.php?page=<?php echo $i; ?>&<?php echo $pagination_query_string; ?>" class="<?php echo ($i == $page) ? 'active' : ''; ?>"><?php echo $i; ?></a>
        <?php endfor; ?>

        <?php if ($page < $total_pages): ?>
            <a href="index.php?page=<?php echo $page + 1; ?>&<?php echo $pagination_query_string; ?>">Siguiente &raquo;</a>
        <?php endif; ?>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        
        // --- CÓDIGO DEL CARRUSEL (Sin cambios) ---
        const carouselContainer = document.querySelector('.carousel-container');
        const carouselInner = document.querySelector('.carousel-inner');
        const carouselItems = document.querySelectorAll('.carousel-item');
        const prevBtn = document.querySelector('.carousel-control.prev');
        const nextBtn = document.querySelector('.carousel-control.next');
        const dotsContainer = document.querySelector('.carousel-dots');
        const body = document.body;

        if (carouselContainer && carouselInner && carouselItems.length > 0 && prevBtn && nextBtn && dotsContainer) {
            let currentIndex = 0;
            const totalItems = carouselItems.length;
            const intervalTime = 5000;
            let autoSlideInterval;

            for (let i = 0; i < totalItems; i++) {
                const dot = document.createElement('span');
                dot.classList.add('dot');
                if (i === 0) dot.classList.add('active');
                dot.addEventListener('click', () => goToSlide(i));
                dotsContainer.appendChild(dot);
            }
            const dots = document.querySelectorAll('.dot');

            function updateCarousel() {
                carouselInner.style.transform = `translateX(${-currentIndex * 100}%)`;
                dots.forEach((dot, index) => {
                    dot.classList.toggle('active', index === currentIndex);
                });
            }

            function goToSlide(index) {
                currentIndex = (index + totalItems) % totalItems;
                updateCarousel();
                resetAutoSlide();
            }
            function nextSlide() { goToSlide(currentIndex + 1); }
            function prevSlide() { goToSlide(currentIndex - 1); }
            function startAutoSlide() { autoSlideInterval = setInterval(nextSlide, intervalTime); }
            function resetAutoSlide() { clearInterval(autoSlideInterval); startAutoSlide(); }

            nextBtn.addEventListener('click', nextSlide);
            prevBtn.addEventListener('click', prevSlide);
            startAutoSlide();

            window.addEventListener('scroll', function() {
                if (window.scrollY > 200) { 
                    carouselContainer.classList.add('scrolled');
                    body.classList.add('carousel-scrolled');
                } else {
                    carouselContainer.classList.remove('scrolled');
                    body.classList.remove('carousel-scrolled');
                }
            });
        }
        // --- FIN DEL CÓDIGO DEL CARRUSEL ---

    });
</script>

<?php 
include 'footer.php'; 
?>