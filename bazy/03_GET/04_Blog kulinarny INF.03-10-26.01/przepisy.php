<?php
    $link = new mysqli('localhost', 'root', '', '5e_2_przepisy');

    $ID = $_GET['id'] ?? 7;

    $sql = "SELECT nazwa, rodzaj
            FROM potrawy
            INNER JOIN rodzaje ON potrawy.idrodzaje=rodzaje.idrodzaje
            WHERE idPotrawy = $ID;";
    $result = $link -> query($sql);
    $menu = $result -> fetch_assoc();

    $sql = "SELECT nazwa, trudnosc, kalorie
            FROM potrawy
            WHERE idPotrawy=$ID;";
    $result = $link -> query($sql);
    $data = $result -> fetch_assoc(); 
    if($data['trudnosc']==1){
        $difficulty ='łatwy';
    }
    else if($data['trudnosc']==2){
        $difficulty= 'średni';
    }
    else{
        $difficulty='trudny';
    }

    $sql = "SELECT nazwa, alergen
            FROM potrawy
                INNER JOIN lista_alergenow USING (idPotrawy)
                INNER JOIN alergeny USING (idAlergeny)
            WHERE idPotrawy = $ID;";
    $result = $link -> query($sql);
    $alergens = $result -> fetch_all(1);

    $sql = "SELECT przepis, plik 
            FROM potrawy
            WHERE idPotrawy =$ID;";
    $result = $link -> query($sql);
    $recipe = $result -> fetch_assoc();
?>

<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blog kulinarny</title>
    <link rel="stylesheet" href="styl.css">
</head>
<body>
    <aside>
        <a href="?id=1">Sernik</a>
        <a href="?id=2">Sałatka</a>
        <a href="?id=3">Pankejki</a>
        <a href="?id=4">Nugetsy</a>
        <a href="?id=5">Łosoś</a>
        <a href="?id=6">Kociołek</a>
        <a href="?id=7">Jagnięcina</a>
        <a href="?id=8">Hamburgery</a>
        <a href="?id=9">Eklerki</a>
        <a href="?id=10">Churros</a>
    </aside>

    <main>
        <h1><!-- skrypt1 -->
            <?=$menu['rodzaj']?>
        </h1>
        <!-- SELECT nazwa, trudnosc, kalorie -->
        <h2>
            <?=$data['nazwa']?>
        </h2>
        <p>
            <?php
                echo"trudność: {$difficulty}, kalorie: {$data['kalorie']}kcal";
            ?>
        </p>
        <img src="./separator" alt="przepis">
        <p>Alergeny <!-- skrypt3 -->
            
            <?php
            
                foreach($alergens as $alergen){
                    echo"{$alergen['nazwa']} {$alergen['alergen']}";
                }
            
            ?>
        </p>
        <h2>Składniki</h2>
        <ul>
            <li>Lorem 1 kg</li>
            <li>Ipsum 2 szt.</li>
            <li>Dolor 200 g</li>
            <li>Sit amet (szczypta)</li>
        </ul>
        <p><!-- skrypt4 -->
            <?=$recipe['przepis']?>
        </p>
        
    </main>

    <section style="background-image: url(churros.jpg);">

    <h1>Blog kulinarny</h1>
    </section>
</body>
</html>

<?php
    $link -> close();
?>