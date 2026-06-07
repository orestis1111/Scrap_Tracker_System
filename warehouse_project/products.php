<?php
include 'db.php';

$sql = "SELECT * FROM defective_batches";
$result = mysqli_query($conn, $sql);
?>

<!DOCTYPE html>
<html>
<head>
<title>Defective Batches</title>
<link rel="stylesheet" href="style.css">
</head>
<body>

<h2>Defective Batches List</h2>

<table>

<tr>
<th>ID</th>
<th>Batch Code</th>
<th>Product</th>
<th>Defect Type</th>
<th>Quantity</th>
<th>Status</th>
</tr>

<?php while($row = mysqli_fetch_assoc($result)) { ?>

<tr>
<td><?php echo $row['id']; ?></td>
<td><?php echo $row['batch_code']; ?></td>
<td><?php echo $row['product_name']; ?></td>
<td><?php echo $row['defect_type']; ?></td>
<td><?php echo $row['quantity']; ?></td>
<td><?php echo $row['status']; ?></td>
</tr>

<?php } ?>

</table>

</body>
</html>