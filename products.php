<?php
include 'db.php';

if (!isset($_SESSION['customer_id'])) {
    header("Location: login.php");
    exit();
}

// CREATE
if (isset($_POST['add'])) {
    $stmt = $conn->prepare("INSERT INTO product (Product_Name, Brand, Price, Stock_Quantity, Description, Availability_Status) VALUES (?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("ssdiss", $_POST['name'], $_POST['brand'], $_POST['price'], $_POST['stock'], $_POST['desc'], $_POST['status']);
    $stmt->execute();
    header("Location: products.php");
    exit();
}

// UPDATE
if (isset($_POST['update'])) {
    $stmt = $conn->prepare("UPDATE product SET Product_Name=?, Brand=?, Price=?, Stock_Quantity=?, Description=?, Availability_Status=? WHERE Product_ID=?");
    $stmt->bind_param("ssdissi", $_POST['name'], $_POST['brand'], $_POST['price'], $_POST['stock'], $_POST['desc'], $_POST['status'], $_POST['id']);
    $stmt->execute();
    header("Location: products.php");
    exit();
}

// DELETE
if (isset($_GET['delete'])) {
    $id = (int)$_GET['delete'];
    
    // Remove dependent child records first so foreign key constraints don't block deletion
    $conn->query("DELETE FROM order_detail WHERE Product_ID = $id");
    $conn->query("DELETE FROM inventory WHERE Product_ID = $id");
    $conn->query("DELETE FROM supplier_product WHERE Product_ID = $id");

    $stmt = $conn->prepare("DELETE FROM product WHERE Product_ID=?");
    $stmt->bind_param("i", $id);
    $stmt->execute();
    header("Location: products.php");
    exit();
}              


// Fetch record for Edit
$edit_row = null;
if (isset($_GET['edit'])) {
    $stmt = $conn->prepare("SELECT * FROM product WHERE Product_ID=?");
    $stmt->bind_param("i", $_GET['edit']);
    $stmt->execute();
    $edit_row = $stmt->get_result()->fetch_assoc();
}
?>
<!DOCTYPE html>
<html>
<head><title>Product Management</title></head>
<body style="font-family: Arial; max-width: 950px; margin: 30px auto;">
    <div style="display:flex; justify-content:space-between; align-items:center;">
        <h2>E-Commerce Product Management</h2>
        <div>Welcome, <b><?php echo htmlspecialchars($_SESSION['full_name']); ?></b> | <a href="logout.php">Logout</a></div>
    </div>

    <!-- CREATE / UPDATE FORM -->
    <form method="POST" style="background:#f4f4f4; padding:15px; margin-bottom:20px; border-radius:5px;">
        <h3><?php echo $edit_row ? "Update Product" : "Add New Product"; ?></h3>
        <?php if ($edit_row): ?>
            <input type="hidden" name="id" value="<?php echo $edit_row['Product_ID']; ?>">
        <?php endif; ?>
        
        <input type="text" name="name" placeholder="Product Name" value="<?php echo $edit_row['Product_Name'] ?? ''; ?>" required>
        <input type="text" name="brand" placeholder="Brand" value="<?php echo $edit_row['Brand'] ?? ''; ?>">
        <input type="number" step="0.01" name="price" placeholder="Price" value="<?php echo $edit_row['Price'] ?? ''; ?>" required>
        <input type="number" name="stock" placeholder="Stock Qty" value="<?php echo $edit_row['Stock_Quantity'] ?? '0'; ?>">
        <input type="text" name="desc" placeholder="Description" value="<?php echo $edit_row['Description'] ?? ''; ?>">
        <select name="status">
            <?php $curr = $edit_row['Availability_Status'] ?? 'In Stock'; ?>
            <option value="In Stock" <?php if($curr=='In Stock') echo 'selected'; ?>>In Stock</option>
            <option value="Out of Stock" <?php if($curr=='Out of Stock') echo 'selected'; ?>>Out of Stock</option>
            <option value="Discontinued" <?php if($curr=='Discontinued') echo 'selected'; ?>>Discontinued</option>
        </select>
        
        <button type="submit" name="<?php echo $edit_row ? 'update' : 'add'; ?>">
            <?php echo $edit_row ? "Update" : "Add Product"; ?>
        </button>
        <?php if ($edit_row): ?><a href="products.php" style="margin-left:8px;">Cancel</a><?php endif; ?>
    </form>

    <!-- READ TABLE -->
    <table border="1" cellpadding="8" cellspacing="0" width="100%">
        <tr style="background:#ddd;">
            <th>ID</th><th>Product Name</th><th>Brand</th><th>Price</th><th>Stock</th><th>Description</th><th>Status</th><th>Actions</th>
        </tr>
        <?php
        $res = $conn->query("SELECT * FROM product");
        while ($row = $res->fetch_assoc()):
        ?>
        <tr>
            <td><?php echo $row['Product_ID']; ?></td>
            <td><?php echo htmlspecialchars($row['Product_Name']); ?></td>
            <td><?php echo htmlspecialchars($row['Brand'] ?? ''); ?></td>
            <td><?php echo $row['Price']; ?></td>
            <td><?php echo $row['Stock_Quantity']; ?></td>
            <td><?php echo htmlspecialchars($row['Description'] ?? ''); ?></td>
            <td><?php echo $row['Availability_Status']; ?></td>
            <td>
                <a href="products.php?edit=<?php echo $row['Product_ID']; ?>">Edit</a> |
                <a href="products.php?delete=<?php echo $row['Product_ID']; ?>" onclick="return confirm('Delete this product?');">Delete</a>
            </td>
        </tr>
        <?php endwhile; ?>
    </table>
</body>
</html>