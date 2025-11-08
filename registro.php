<?php
session_start();
require_once "config.php";

$firstname = $lastname = $email = $password = $confirm_password = "";
$firstname_err = $lastname_err = $email_err = $password_err = $confirm_password_err = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    // Validar nombre
    if (empty(trim($_POST["firstname"]))) {
        $firstname_err = "Por favor ingrese su nombre.";
    } else {
        $firstname = trim($_POST["firstname"]);
    }

    // Validar apellido
    if (empty(trim($_POST["lastname"]))) {
        $lastname_err = "Por favor ingrese su apellido.";
    } else {
        $lastname = trim($_POST["lastname"]);
    }

    // Validar email
    if (empty(trim($_POST["email"]))) {
        $email_err = "Por favor ingrese un correo electrónico.";
    } else {
        $email = trim($_POST["email"]);
        $sql = "SELECT IDCustomers FROM Customers WHERE Email = ?";
        $stmt = $pdo->prepare($sql);
        $stmt->execute([$email]);
        if ($stmt->fetch()) {
            $email_err = "Este correo electrónico ya está registrado.";
        }
    }
    
    // Validar contraseña
    if (empty(trim($_POST["password"]))) {
        $password_err = "Por favor ingrese una contraseña.";
    } elseif (strlen(trim($_POST["password"])) < 6) {
        $password_err = "La contraseña debe tener al menos 6 caracteres.";
    } else {
        $password = trim($_POST["password"]);
    }
    
    // Validar confirmación de contraseña
    if (empty(trim($_POST["confirm_password"]))) {
        $confirm_password_err = "Por favor confirme la contraseña.";
    } else {
        $confirm_password = trim($_POST["confirm_password"]);
        if (empty($password_err) && ($password != $confirm_password)) {
            $confirm_password_err = "Las contraseñas no coinciden.";
        }
    }
    
    // Si no hay errores, insertar en la base de datos
    if (empty($firstname_err) && empty($lastname_err) && empty($email_err) && empty($password_err) && empty($confirm_password_err)) {
        
        $sql = "INSERT INTO Customers (FirstName, LastName, Email, PasswordHash) VALUES (?, ?, ?, ?)";
         
        if ($stmt = $pdo->prepare($sql)) {
            $param_password = password_hash($password, PASSWORD_DEFAULT);
            
            if ($stmt->execute([$firstname, $lastname, $email, $param_password])) {
                header("location: login.php");
                exit;
            } else {
                echo "Oops! Algo salió mal. Por favor intente más tarde.";
            }
        }
    }
}

// Incluir el encabezado principal
include 'header.php';
?>

<div class="form-container">
    <div class="form-box">
        <h2>Crear Cuenta</h2>
        
        <form action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>" method="post">
            <div class="form-group">
                <label>Nombre</label>
                <input type="text" name="firstname" value="<?php echo htmlspecialchars($firstname); ?>">
                <span class="error"><?php echo $firstname_err; ?></span>
            </div>    
            <div class="form-group">
                <label>Apellido</label>
                <input type="text" name="lastname" value="<?php echo htmlspecialchars($lastname); ?>">
                <span class="error"><?php echo $lastname_err; ?></span>
            </div>
            <div class="form-group">
                <label>Correo Electrónico</label>
                <input type="email" name="email" value="<?php echo htmlspecialchars($email); ?>">
                <span class="error"><?php echo $email_err; ?></span>
            </div>    
            <div class="form-group">
                <label>Contraseña</label>
                <input type="password" name="password">
                <span class="error"><?php echo $password_err; ?></span>
            </div>
            <div class="form-group">
                <label>Confirmar Contraseña</label>
                <input type="password" name="confirm_password">
                <span class="error"><?php echo $confirm_password_err; ?></span>
            </div>
            <div class="form-group">
                <button type="submit" class="btn-submit">Registrarse</button>
            </div>
            <p class="form-link">¿Ya tienes una cuenta? <a href="login.php">Inicia sesión aquí</a>.</p>
        </form>
    </div>
</div>
<?php
// Incluir el pie de página principal
include 'footer.php';
?>