
<?php
session_start();
require_once "database.php";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $login = $_POST["login"];
    $haslo = $_POST["haslo"];

    // Szukamy użytkownika w bazie
    $sql = "SELECT id, haslo, salt FROM users WHERE login = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("s", $login);
    $stmt->execute();

    $stmt->bind_result($id, $hash, $salt);

    if ($stmt->fetch()) {

        // Sprawdzamy hasło
        $sprawdzony_hash = hash("sha256", $haslo . $salt);

        if (hash_equals($hash, $sprawdzony_hash)) {

            // Dane użytkownika zapisujemy w sesji
            $_SESSION["id"] = $id;

            header("Location: dashboard.php");
            exit();

        } else {
            $blad = "Nieprawidłowe hasło!";
        }

    } else {
        $blad = "Nie znaleziono użytkownika o podanym loginie!";
    }

    $stmt->close();
}
?>
<?php include "includes/header.php"; ?>

<div class="login-container">
    <div class="login-box">

        <h1>Logowanie</h1>

        <form action="" method="post">
            <div class="form-row">
                <label for="login">Login:</label>
                <input type="text" id="login" name="login" required>
            </div>
            
            <div class="form-row">
                <label for="haslo">Hasło:</label>
                <input type="password" id="haslo" name="haslo" required>
            </div>
            
            <br>

            <input type="submit" value="Zaloguj">

            <?php
                if (isset($blad)) {
                    echo "<br><br>";
                    echo htmlspecialchars($blad);
                }
            ?>

        </form>
        <br>
        <a href="register.php">Zarejestruj się</a>
    </div>
</div>

<?php include "includes/footer.php"; ?>