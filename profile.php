<?php
session_start();
require_once 'config.php';

// Redirigir si no está logueado
if (!isset($_SESSION['loggedin']) || !$_SESSION['loggedin']) {
    header("Location: login.php");
    exit;
}

$customer_id = (int)$_SESSION['user_id'];
$customer = null;
$message = "";
$error = "";

// Cargar datos del cliente
try {
    $stmt = $pdo->prepare("SELECT IDCustomers, FirstName, LastName, Email, ProfilePictureURL FROM Customers WHERE IDCustomers = ?");
    $stmt->execute([$customer_id]);
    $customer = $stmt->fetch();

    if (!$customer) {
        $error = "No se encontraron los datos del perfil.";
    }
} catch (PDOException $e) {
    $error = "Error al cargar los datos: " . $e->getMessage();
}

// Lógica para actualizar perfil
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['update_profile'])) {
    $new_firstname = trim($_POST['firstname']);
    $new_lastname = trim($_POST['lastname']);
    $new_email = trim($_POST['email']);

    // Validaciones básicas
    if (empty($new_firstname) || empty($new_lastname) || empty($new_email)) {
        $error = "Todos los campos son obligatorios.";
    } elseif (!filter_var($new_email, FILTER_VALIDATE_EMAIL)) {
        $error = "Formato de email inválido.";
    } else {
        // Verificar si el nuevo email ya existe para otro usuario
        $stmt_check_email = $pdo->prepare("SELECT IDCustomers FROM Customers WHERE Email = ? AND IDCustomers != ?");
        $stmt_check_email->execute([$new_email, $customer_id]);
        if ($stmt_check_email->fetch()) {
            $error = "Este correo electrónico ya está registrado por otro usuario.";
        } else {
            // Actualizar datos de texto
            $stmt_update = $pdo->prepare("UPDATE Customers SET FirstName = ?, LastName = ?, Email = ? WHERE IDCustomers = ?");
            if ($stmt_update->execute([$new_firstname, $new_lastname, $new_email, $customer_id])) {
                $message = "Perfil actualizado con éxito.";
                // Actualizar la sesión si es necesario (ej. nombre)
                $_SESSION['user_name'] = $new_firstname . ' ' . $new_lastname;
                // Volver a cargar los datos para reflejar los cambios
                $stmt = $pdo->prepare("SELECT IDCustomers, FirstName, LastName, Email, ProfilePictureURL FROM Customers WHERE IDCustomers = ?");
                $stmt->execute([$customer_id]);
                $customer = $stmt->fetch();
            } else {
                $error = "Error al actualizar el perfil.";
            }
        }
    }
}

// Lógica para subir foto de perfil
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['upload_photo'])) {
    if (isset($_FILES['profile_picture']) && $_FILES['profile_picture']['error'] == 0) {
        $target_dir = "uploads/profile_pictures/"; // Asegúrate de que esta carpeta exista y tenga permisos de escritura
        if (!is_dir($target_dir)) {
            mkdir($target_dir, 0777, true);
        }

        $file_extension = pathinfo($_FILES["profile_picture"]["name"], PATHINFO_EXTENSION);
        $new_file_name = "profile_" . $customer_id . "." . $file_extension;
        $target_file = $target_dir . $new_file_name;
        $uploadOk = 1;
        $imageFileType = strtolower(pathinfo($target_file,PATHINFO_EXTENSION));

        // Verificar si es una imagen real
        $check = getimagesize($_FILES["profile_picture"]["tmp_name"]);
        if($check !== false) {
            $uploadOk = 1;
        } else {
            $error = "El archivo no es una imagen.";
            $uploadOk = 0;
        }

        // Permitir ciertos formatos de archivo
        if($imageFileType != "jpg" && $imageFileType != "png" && $imageFileType != "jpeg" && $imageFileType != "gif" ) {
            $error = "Solo se permiten archivos JPG, JPEG, PNG y GIF.";
            $uploadOk = 0;
        }

        // Mover el archivo subido
        if ($uploadOk == 0) {
            // Error ya establecido
        } else {
            if (move_uploaded_file($_FILES["profile_picture"]["tmp_name"], $target_file)) {
                // Actualizar la URL de la foto en la base de datos
                $stmt_update_photo = $pdo->prepare("UPDATE Customers SET ProfilePictureURL = ? WHERE IDCustomers = ?");
                if ($stmt_update_photo->execute([$target_file, $customer_id])) {
                    $message = "Foto de perfil actualizada con éxito.";
                    $customer['ProfilePictureURL'] = $target_file; // Actualizar localmente
                } else {
                    $error = "Error al guardar la URL de la foto en la base de datos.";
                }
            } else {
                $error = "Error al subir la imagen.";
            }
        }
    } else if (isset($_FILES['profile_picture']) && $_FILES['profile_picture']['error'] == UPLOAD_ERR_NO_FILE) {
        $error = "No se ha seleccionado ningún archivo para subir.";
    } else {
        $error = "Error al subir la imagen: Código de error " . $_FILES['profile_picture']['error'];
    }
}


include 'header.php';
?>

<div class="main-container content-area">
    <h2 class="section-title">Mi Perfil</h2>

    <?php if ($message): ?>
        <p class="success-message"><?php echo htmlspecialchars($message); ?></p>
    <?php endif; ?>
    <?php if ($error): ?>
        <p class="error-message"><?php echo htmlspecialchars($error); ?></p>
    <?php endif; ?>

    <?php if ($customer): ?>
        <div class="profile-card">
            <div class="profile-avatar-section">
                <img src="<?php echo htmlspecialchars($customer['ProfilePictureURL'] ?: ' imagenes\default_avatar.png'); ?>" alt="Foto de Perfil" class="profile-avatar">
                <h3><?php echo htmlspecialchars($customer['FirstName'] . ' ' . $customer['LastName']); ?></h3>
                
                <form action="profile.php" method="POST" enctype="multipart/form-data" class="upload-photo-form">
                    <input type="file" name="profile_picture" id="profile_picture_input" accept="image/*" style="display: none;">
                    <label for="profile_picture_input" class="btn-secondary">Cambiar Foto</label>
                    <button type="submit" name="upload_photo" class="btn-primary">Guardar Foto</button>
                </form>
            </div>

            <div class="profile-details-section">
                <form action="profile.php" method="POST">
                    <div class="form-group">
                        <label for="firstname">Nombre:</label>
                        <input type="text" id="firstname" name="firstname" value="<?php echo htmlspecialchars($customer['FirstName']); ?>" required>
                    </div>
                    <div class="form-group">
                        <label for="lastname">Apellido:</label>
                        <input type="text" id="lastname" name="lastname" value="<?php echo htmlspecialchars($customer['LastName']); ?>" required>
                    </div>
                    <div class="form-group">
                        <label for="email">Email:</label>
                        <input type="email" id="email" name="email" value="<?php echo htmlspecialchars($customer['Email']); ?>" required>
                    </div>
                    <button type="submit" name="update_profile" class="btn-primary">Actualizar Datos</button>
                </form>
            </div>
        </div>
        
        <h3 class="section-subtitle">Cambiar Contraseña</h3>
        <div class="profile-card">
            <form action="change_password.php" method="POST">
                 <div class="form-group">
                    <label for="current_password">Contraseña Actual:</label>
                    <input type="password" id="current_password" name="current_password" required>
                </div>
                <div class="form-group">
                    <label for="new_password">Nueva Contraseña:</label>
                    <input type="password" id="new_password" name="new_password" required>
                </div>
                <div class="form-group">
                    <label for="confirm_new_password">Confirmar Nueva Contraseña:</label>
                    <input type="password" id="confirm_new_password" name="confirm_new_password" required>
                </div>
                <button type="submit" name="change_password" class="btn-primary">Cambiar Contraseña</button>
            </form>
        </div>

    <?php endif; ?>
</div>

<?php include 'footer.php'; ?>