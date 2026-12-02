<?php
include 'db.php';
$msg = isset($_GET['registered']) ? "Registration successful! Please login." : "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $email = $_POST['email'];
    $password = $_POST['password'];

    $stmt = $conn->prepare("SELECT Customer_ID, Full_Name, Password FROM customer WHERE Email = ?");
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($row = $result->fetch_assoc()) {
        if (password_verify($password, $row['Password'])) {
            $_SESSION['customer_id'] = $row['Customer_ID'];
            $_SESSION['full_name'] = $row['Full_Name'];
            header("Location: products.php");
            exit();
        }
    }
    $msg = "Invalid email or password.";
}
?>
<!DOCTYPE html>
<html>
<head><title>Login</title></head>
<body style="font-family: Arial; max-width: 400px; margin: 50px auto;">
    <h2>Customer Login</h2>
    <p style="color: green;"><?php echo $msg; ?></p>
    <form method="POST">
        <input type="email" name="email" placeholder="Email" required style="width:100%; padding:8px; margin:6px 0;"><br>
        <input type="password" name="password" placeholder="Password" required style="width:100%; padding:8px; margin:6px 0;"><br>
        <button type="submit" style="padding:10px 16px; margin-top:10px;">Login</button>
    </form>
    <p>New user? <a href="register.php">Create an account</a></p>
</body>
</html>