<?php
include "includes/header.php";
include "includes/db.php";
$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = ?");
$stmt->execute([$id]);
$product = $stmt->fetch();
// Het id uit de link: detail.php?id=2 geeft 2
$id = $_GET['id'] ?? 0;
echo "Je hebt product " . $id . " gekozen.";
?>
<img src=<?php echo $path . $id['afbeelding'] ?>>
<?php
include "includes/footer.php"



?>
