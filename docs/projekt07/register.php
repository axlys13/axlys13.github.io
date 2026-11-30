
<?php
require_once "database.php";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $imie = $_POST["imie"];
    $nazwisko = $_POST["nazwisko"];
    $login = $_POST["login"];
    $haslo = $_POST["haslo"];

    // Sprawdzamy, czy login jest już zajęty
    $sql = "SELECT id FROM users WHERE login = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("s", $login);
    $stmt->execute();
    $wynik = $stmt->get_result();

    if ($wynik->num_rows > 0) {
        $blad = "Ten login jest już zajęty!";
    } else {

        // Generujemy salt i hash hasła
        $salt = bin2hex(random_bytes(16));
        $hash = hash("sha256", $haslo . $salt);

        // Dodajemy użytkownika do bazy
        $sql = "INSERT INTO users (imie, nazwisko, login, haslo, salt)
                VALUES (?, ?, ?, ?, ?)";

        $stmt = $conn->prepare($sql);
        $stmt->bind_param("sssss", $imie, $nazwisko, $login, $hash, $salt);

        if ($stmt->execute()) {
            $komunikat = "Konto zostało utworzone!";
        } else {
            $blad = "Wystąpił błąd podczas rejestracji.";
        }
    }
}
?>

<?php include "includes/header.php"; ?>

<div class="login-container">
    <div class="login-box">

        <h1>Rejestracja</h1>

        <form action="" method="post">

                <div class="form-row">
                    <label for="imie">Imię:</label>
                    <input type="text" id="imie" name="imie" required>
                </div>

                <div class="form-row">
                    <label for="nazwisko">Nazwisko:</label>
                    <input type="text" id="nazwisko" name="nazwisko" required>
                </div>

                <div class="form-row">
                    <label for="login">Login:</label>
                    <input type="text" id="login" name="login" required>
                </div>

                <div class="form-row">
                    <label for="haslo">Hasło:</label>
                    <input type="password" id="haslo" name="haslo" required>
                </div><br>

            <input type="submit" value="Zarejestruj">

            <?php
                if (isset($blad)) {
                    echo "<br><br>";
                    echo htmlspecialchars($blad);
                }

                if (isset($komunikat)) {
                    echo "<br><br>";
                    echo htmlspecialchars($komunikat);
                }
            ?>

        </form>
        <br>
        <a href="index.php">Zaloguj się</a>
    </div>
</div>

<?php include "includes/footer.php"; ?>
