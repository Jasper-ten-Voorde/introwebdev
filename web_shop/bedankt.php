<?php
include "includes/db.php";

// Gegevens uit het formulier
$voornaam = htmlspecialchars($_POST['voornaam'] ?? '');
$aantal = (int) ($_POST['aantal'] ?? 1); // (int) maakt er altijd een heel getal van

// Zoek het bestelde product op in de database
$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = ?");
$stmt->execute([$_POST['product_id'] ?? 0]);
$product = $stmt->fetch();
?>
<?php include "includes/header.php"; ?>
<div class="thankyou">
<h2>Thank you, <?php echo $voornaam; ?>!</h2>
<p>You'r order of <strong><?php echo $product['naam']; ?></strong> is received.</p>
<?php $totaal = $aantal * $product['prijs']; ?>
<p>
    Amount: <?php echo htmlspecialchars($aantal); ?><br>
    Total: &euro; <?php echo number_format($totaal, 2, ',', '.'); ?>
</p>
</div>
<?php include "includes/footer.php"; ?>