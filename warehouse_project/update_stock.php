<?php
include 'db.php';

if(isset($_POST['update'])){

    $id = $_POST['id'];
    $status = $_POST['status'];

    $sql = "UPDATE defective_batches
            SET status='$status'
            WHERE id='$id'";

    mysqli_query($conn, $sql);

    echo "Batch status updated!";
}
?>

<!DOCTYPE html>
<html>
<head>
<title>Update Batch Status</title>
<link rel="stylesheet" href="style.css">
</head>
<body>

<h2>Update Batch Status</h2>

<form method="POST">

<input type="number"
name="id"
placeholder="Batch ID" required>

<input type="text"
name="status"
placeholder="New Status" required>

<button type="submit"
name="update">
Update
</button>

</form>

</body>
</html>