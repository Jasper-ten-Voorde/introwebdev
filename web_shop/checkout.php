<?php
include "includes/db.php";
$id = $_GET['id'] ?? 0;
$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = ?");
$stmt->execute([$id]);
$product = $stmt->fetch();
?>
<?php include "includes/header.php"; ?>
<body>
   
    <h1>Checkout</h1>
    <h2>Bestellen: <?php echo $product['naam']; ?></h2>
    <a href="javascript:history.back();"><h3>back</h3></a>
    <form action="bedankt.php" method="post" class="formulier">
           
        
        
        
        <div class="veld">
            <label for="voornaam">First name</label>
            <input type="text" id="voornaam" name="voornaam" required>
        </div>  

        <div class="veld">
          <label for="achternaam">Surname</label>
          <input type="text" id="achternaam" name="achternaam" required>
        </div>

        <div class="veld">
            <label for="email">E-mail</label>
            <input type="email" id="email" name="email" required>
        </div>

        <div class="veld"> 
            <label for="phone">Phone-Number</label>
            <input type="tel" id="phone" name="phone">
        </div>

        <div class="veld">
            <label for="city">City</label>
            <input type="text" id="city" name="city">
        </div>
        
        <div class="veld">
            <label for="street">Street</label>
            <input type="text" id="street" name="street">
        </div>

        <div class="veld">
            <label for="postcode">Postal code</label>
            <input for="text" id="postcode" name="postcode">
        </div>

        <div class="veld">
            <label for="dead">Dead or alive?</label>
            <select id="dead" name="dead">
                <option value="alive">Alive</option>
                <option value="dead">Dead</option>
            </select>

        </div>

        <div class="veld">
            <label for="aantal">Amount</label>
            <input type="number" id="aantal" name="aantal" min="1" max="10" required>
        </div>

        <div class="veld vinkje">
            
            <label for="terms">Do you agree with the <a href="terms.html">Terms & Conditions</a></label>
            <input type="checkbox" id="terms" name="terms" required>
        </div>
        
     <input type="submit" value="Place order" class="knop">
     
     <div class="veld">
         <input type="hidden" name="product_id" value="<?php echo$product['id']; ?>">
        </div>
    </form>



</body>    
</html>