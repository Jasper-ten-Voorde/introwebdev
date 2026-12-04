<?php
include "includes/header.php";

include "includes/db.php";

$id = $_GET['id'];

$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = ?");
$stmt->execute([$id]);
$product = $stmt->fetch();
$path = "./images/";
?>
<br>
<?php if ($product) { ?>

<img src=<?php echo $path . $product['afbeelding'] ?> width="300px" height="300px">

<h2><?php echo $product['naam']; ?></h2>

<p><?php echo str_replace('. ' , '.<br>', htmlspecialchars($product['omschrijving'])); ?></p>

<div class='prijs'>&euro; <?php echo number_format($product['prijs'], 2, ',', '.'); ?></div> 

 <a href="checkout.php?id=<?php echo $product['id']; ?>"> <button class="btn">Buy</button></a>

<?php } else { ?>

    <p>this product doesnt exist.</p>

<?php } ?>


<?php


include "includes/footer.php"



?>
