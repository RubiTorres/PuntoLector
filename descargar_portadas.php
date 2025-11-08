<?php
// --- 1. CONFIGURACIÓN ---
// Configura esto con tus datos
$db_host = 'localhost';       // O 'localhost'
$db_name = 'puntolector';     // El nombre de tu base de datos
$db_user = 'root';            // Tu usuario de base de datos
$db_pass = '';                // Tu contraseña

// Configura la ruta donde guardarás las imágenes y la URL pública
$local_folder_path = __DIR__ . '/portadas/';               // Ruta en el servidor (ej. /xampp/htdocs/PuntoLector/portadas/)
$public_url_base = 'http://localhost/PuntoLector/portadas/';  // <-- ✅ CORRECCIÓN 1

// --- FIN DE LA CONFIGURACIÓN ---

// --- 2. CONEXIÓN A LA BASE DE DATOS (PDO) ---
try {
    $pdo = new PDO("mysql:host=$db_host;dbname=$db_name;charset=utf8mb4", $db_user, $db_pass);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    die("Error de conexión: " . $e->getMessage());
}

echo "<h1>Procesador de Portadas de Punto Lector (Versión 2)</h1>";

// --- 3. PROCESAMIENTO EN LOTES ---
$sql = "SELECT b.IDBooks, b.Title, b.ISBN, a.FirstName, a.LastName 
        FROM books b
        LEFT JOIN bookauthors ba ON b.IDBooks = ba.IDBooks
        LEFT JOIN authors a ON ba.IDAuthors = a.IDAuthors
        WHERE (b.CoverURL IS NULL OR NOT b.CoverURL LIKE :public_url_base)
        GROUP BY b.IDBooks
        LIMIT 100";
        
$stmt = $pdo->prepare($sql);
// Se enlaza el parámetro :public_url_base con la variable $public_url_base
$stmt->execute(['public_url_base' => $public_url_base . '%']); // <-- ✅ CORRECCIÓN 2 (aquí estaba el :public_url_base)

$books = $stmt->fetchAll(PDO::FETCH_ASSOC);

if (!$books) {
    echo "<p>¡Felicidades! Todos los libros han sido procesados.</p>";
    exit;
}

// --- 4. BUCLE PARA PROCESAR CADA LIBRO ---
foreach ($books as $book) {
    $id = $book['IDBooks'];
    $title = $book['Title'];
    $isbn = $book['ISBN'];
    $author_first = $book['FirstName']; // --- NUEVO ---
    $author_last = $book['LastName'];  // --- NUEVO ---
    
    $source_image_url = null; // URL de donde descargaremos
    
    $local_file_name = $id . '.jpg';
    $local_file_path = $local_folder_path . $local_file_name;
    // Esto ahora creará la URL correcta, ej: http://localhost/PuntoLector/portadas/1.jpg
    $public_file_url = $public_url_base . $local_file_name;

    echo "<hr><strong>Procesando Libro ID: $id ($title)</strong><br>";

    // --- 5. ENCONTRAR EL URL DE LA IMAGEN ---
    
    // MÉTODO 1: Por ISBN (Sigue siendo el más fiable)
    if (!empty($isbn)) {
        $source_image_url = "https://covers.openlibrary.org/b/isbn/" . $isbn . "-L.jpg";
        echo "Intentando con ISBN: $isbn...<br>";
    }
    
    // MÉTODO 2: Por Título y Autor (Si falla el ISBN)
    if (empty($isbn)) {
        echo "No hay ISBN. Intentando buscar por título y autor...<br>";
        
        $title_query = urlencode($title);
        $author_query_string = "";
        
        // Verificamos si la consulta trajo un autor
        if (!empty($author_first)) {
            $full_author_name = trim($author_first . " " . $author_last);
            $author_query_string = "&author=" . urlencode($full_author_name);
            echo "Autor detectado: $full_author_name<br>";
        }

        // Construimos la URL de búsqueda (ej. ...?title=Love+Hacked&author=Penny+Reid)
        $search_url = "http://openlibrary.org/search.json?title=" . $title_query . $author_query_string;
        
        echo "<i>URL de búsqueda: $search_url</i><br>";
        
        // Ignoramos errores si la API de búsqueda falla
        $json_data = @file_get_contents($search_url); 
        
        if ($json_data) {
            $data = json_decode($json_data, true);
            // Verificamos si hay un resultado y si tiene un ID de portada ('cover_i')
            if (isset($data['docs'][0]['cover_i'])) {
                $cover_id = $data['docs'][0]['cover_i'];
                $source_image_url = "https://covers.openlibrary.org/b/id/" . $cover_id . "-L.jpg";
                echo "Encontrado ID de portada por título/autor: $cover_id<br>";
            } else {
                echo "No se encontró portada por título/autor en OpenLibrary.<br>";
            }
        } else {
            echo "La API de búsqueda de OpenLibrary no respondió.<br>";
        }
    }

    // --- 6. DESCARGAR Y ACTUALIZAR ---
    // --- 6. DESCARGAR Y ACTUALIZAR ---
    if ($source_image_url) {
        
        // Usamos cURL para descargar la imagen de forma segura
        $ch = curl_init($source_image_url);
        
        if (!is_dir($local_folder_path)) {
            echo "Error: La carpeta de destino '$local_folder_path' no existe o no se puede escribir en ella.<br>";
            continue; // Saltar al siguiente libro
        }
        
        $fp = @fopen($local_file_path, 'wb'); // Usamos @ para suprimir warnings si falla
        
        if (!$fp) {
            echo "Error al abrir el archivo local para escritura: $local_file_path. Verifica los permisos de la carpeta.<br>";
            continue; // Saltar al siguiente libro
        }

        curl_setopt($ch, CURLOPT_FILE, $fp);
        curl_setopt($ch, CURLOPT_HEADER, 0);
        curl_setopt($ch, CURLOPT_FOLLOWLOCATION, true); 
        curl_setopt($ch, CURLOPT_TIMEOUT, 60);         
        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false); 
        curl_exec($ch);
        
        // --- MODIFICACIÓN: Obtenemos el código Y la URL final ---
        $http_code = curl_getinfo($ch, CURLINFO_HTTP_CODE); 
        $final_url = curl_getinfo($ch, CURLINFO_EFFECTIVE_URL); // URL final después de redirecciones
        
        curl_close($ch);
        fclose($fp);

        // --- MODIFICACIÓN: Revisamos el código Y que no sea la imagen genérica ---
        if ($http_code == 200 && !str_contains($final_url, 'avatar_book')) {
            echo "Descarga exitosa. Guardado en: $local_file_path<br>";
            
            // --- 7. ACTUALIZAR LA BASE DE DATOS ---
            try {
                $update_sql = "UPDATE books SET CoverURL = :new_url WHERE IDBooks = :id";
                $update_stmt = $pdo->prepare($update_sql);
                $update_stmt->execute(['new_url' => $public_file_url, 'id' => $id]);
                echo "<strong>¡Base de datos actualizada!</strong><br>";
            } catch (PDOException $e) {
                echo "Error al actualizar la BD: " . $e->getMessage() . "<br>";
            }
            
        } else {
            // --- MODIFICACIÓN: Damos un mensaje de error más claro ---
            if (str_contains($final_url, 'avatar_book')) {
                echo "Error: OpenLibrary no tiene portada para este libro (devolvió imagen genérica).<br>";
            } else {
                echo "Error al descargar la imagen (Código: $http_code). El enlace ($source_image_url) puede estar roto.<br>";
            }
            @unlink($local_file_path); // Borramos el archivo vacío o genérico
        }
        
    } else {
        echo "No se pudo encontrar un URL de origen para la portada.<br>";
    }
}
// El resto del script...

echo "<hr><h3>Proceso completado para este lote. Recarga la página para procesar los siguientes 10.</h3>";

?>