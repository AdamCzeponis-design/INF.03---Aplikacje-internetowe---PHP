<form method="post">
    <label for="karta">Mam karte klubowa</label>
    <button type="submit">Oblicz rabat</button>
    <input type="checkbox" name="karta_klubowa" value="tak" id="karta">
</form>

<?php
    // Gdzie lezy blad logiczny w ponizszym kodzie?
    $karta = $_POST['karta_klubowa']; 

    if ($karta == "tak") {
        echo "Przydzielono rabat 20 zl!";
    } else {
        echo "Brak rabatu.";
    }
?>


