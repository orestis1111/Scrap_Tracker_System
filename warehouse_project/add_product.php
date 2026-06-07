<?php
include 'db.php';

if(isset($_POST['submit'])){

    $batch_code = $_POST['batch_code'];
    $product_name = $_POST['product_name'];
    $defect_type = $_POST['defect_type'];
    $quantity = $_POST['quantity'];
    $status = $_POST['status'];

    $sql = "INSERT INTO defective_batches
    (batch_code, product_name, defect_type, quantity, status)

    VALUES
    ('$batch_code', '$product_name', '$defect_type',
    '$quantity', '$status')";

    mysqli_query($conn, $sql);

    echo "Defective batch added successfully!";
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Add Defective Batch</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<h2>Add Defective Batch</h2>

<form method="POST">

<input type="text" name="batch_code"
placeholder="Batch Code" required>

<input type="text" name="product_name"
placeholder="Product Name" required>

<input type="text" name="defect_type"
placeholder="Defect Type" required>

<input type="number" name="quantity"
placeholder="Quantity" required>

<input type="text" name="status"
placeholder="Status" required>

<button type="submit" name="submit">
Add Batch
</button>

</form>

</body>
</html>