<?php
$link = new mysqli('localhost','root','','w3schools');

$ID_G = $_GET['ID']?? NULL;

$product_G = []

if ($ID_G) {
    $sql = "SELECT *
FROM Order_details
WHERE productID = $ID_G;";
$result = $link -> query($sql);
$product_G = $result -> fetch_all(1);
} ;

// $sql = "SELECT *
// FROM Order_details
// WHERE productID = $ID_G;";
// $result = $link -> query($sql);
// $product_G = $result -> fetch_all(1);

$sql = "SELECT ProductName, Price, ProductID
        FROM products;";
$result = $link -> query($sql);
$products = $result -> fetch_all(1);



?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
   <!-- SELECT ProductName, Price -->
    <!-- <a href='produkty.php?ID={ProductID}'>
        <div class='blok'>
            <p>   {ProductName},  </p>
             <p>{Price}</p>   
        </div>
    </a> -->

    <section class="top">
    <?php
        foreach ($products as $product) {
            echo "
            <a href='produkty.php?ID={$product['ProductID']}'>
                <div class='blok'>
                    <p>{$product['ProductName']},</p>
                    <p>{$product['Price']}</p>   
                </div>
            </a>
            ";
            
        }
        
        ?>

    </section>
    

    <main></main>

</body>
</html>

<?php
$link -> close()
?>