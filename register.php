<?php
include 'db.php';
$msg = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $name = $_POST['full_name'];
    $email = $_POST['email'];
    $phone = $_POST['phone'];
    $address = $_POST['address'];
    $password = password_hash($_POST['password'], PASSWORD_DEFAULT);

    $stmt = $conn->prepare("INSERT INTO customer (Full_Name, Email, Phone_Number, Address, Password) VALUES (?, ?, ?, ?, ?)");
    $stmt->bind_param("sssss", $name, $email, $phone, $address, $password);

    if ($stmt->execute()) {
        header("Location: login.php?registered=1");
        exit();
    } else {
        $msg = "Error: Email already registered or invalid input.";
    }
}
?>
<!DOCTYPE html>
<html>
<head><title>Register</title></head>
<body style="font-family: Arial; max-width: 400px; margin: 50px auto;">
    <h2>Customer Registration</h2>
    <p style="color: red;"><?php echo $msg; ?></p>
    <form method="POST">
        <input type="text" name="full_name" placeholder="Full Name (Username)" required style="width:100%; padding:8px; margin:6px 0;"><br>
        <input type="email" name="email" placeholder="Email" required style="width:100%; padding:8px; margin:6px 0;"><br>
        <input type="text" name="phone" placeholder="Phone Number" style="width:100%; padding:8px; margin:6px 0;"><br>
        <input type="text" name="address" placeholder="Address" style="width:100%; padding:8px; margin:6px 0;"><br>
        <input type="password" name="password" placeholder="Password" required style="width:100%; padding:8px; margin:6px 0;"><br>
        <button type="submit" style="padding:10px 16px; margin-top:10px;">Register</button>
    </form>
    <p>Already have an account? <a href="login.php">Login here</a></p>
</body>
</html>