<?php
session_start();

// Si el usuario ya está logueado, redirigirlo a index.php
if (isset($_SESSION['loggedin']) && $_SESSION['loggedin'] === true) {
    header('Location: index.php');
    exit;
}

require 'config.php';
$message = '';
$message_type = 'error';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $email = trim($_POST['email']);
    $password = $_POST['password'];

    if (empty($email) || empty($password)) {
        $message = 'Por favor, ingrese su correo y contraseña.';
    } else {
        try {
            $sql = "SELECT IDCustomers, FirstName, PasswordHash FROM Customers WHERE Email = ?";
            $stmt = $pdo->prepare($sql);
            $stmt->execute([$email]);
            $user = $stmt->fetch();

            if ($user && password_verify($password, $user['PasswordHash'])) {
                // Contraseña correcta y establecer sesiones
                $_SESSION['loggedin'] = true;
                $_SESSION['user_id'] = $user['IDCustomers'];
                $_SESSION['username'] = $user['FirstName'];

                header("Location: index.php");
                exit;
            } else {
                $message = 'El correo electrónico o la contraseña son incorrectos.';
            }
        } catch (PDOException $e) {
            $message = 'Error al intentar iniciar sesión: ' . $e->getMessage();
        }
    }
}

// Incluir el encabezado principal
include 'header.php';
?>

<div class="form-container">
    <div class="form-box">
        <h1>Iniciar Sesión</h1>

        <?php if ($message): ?>
            <div class="message <?php echo htmlspecialchars($message_type); ?>">
                <?php echo htmlspecialchars($message); ?>
            </div>
        <?php endif; ?>

        <form action="login.php" method="POST">
            <div class="form-group">
                <label for="email">Correo Electrónico:</label>
                <input type="email" id="email" name="email" required>
            </div>
            <div class="form-group">
                <label for="password">Contraseña:</label>
                <input type="password" id="password" name="password" required>
            </div>
            <button type="submit" class="btn-submit">Entrar</button>
        </form>

        <div class="form-link">
            <p>¿No tienes cuenta? <a href="registro.php">Regístrate aquí</a></p>
        </div>
    </div>
</div>
<?php
// Incluir el pie de página principal
include 'footer.php'; 
?>