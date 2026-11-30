
<?php
session_start();

if (!isset($_SESSION["id"])) {
    header("Location: index.php");
    exit();
}

require_once "database.php";

// Obsługa formularzy
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // DODAWANIE UŻYTKOWNIKA
    if ($_POST["akcja"] == "dodaj") {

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
                header("Location: dashboard.php");
                exit();
            } else {
                $blad = "Wystąpił błąd podczas dodawania użytkownika.";
            }
        }

        $stmt->close();
    }
    // WŁĄCZENIE TRYBU EDYCJI   
    if ($_POST["akcja"] == "pokaz_edycje") {
        $edytowany_id = $_POST["id"];
    }
    // EDYTOWANIE UŻYTKOWNIKA
    if ($_POST["akcja"] == "edytuj") {

        $id = $_POST["id"];
        $imie = $_POST["imie"];
        $nazwisko = $_POST["nazwisko"];
        $login = $_POST["login"];
        
        // Sprawdzamy, czy nowy login nie należy do innego użytkownika
        $sql = "SELECT id FROM users WHERE login = ? AND id != ?";
        $stmt = $conn->prepare($sql);
        $stmt->bind_param("si", $login, $id);
        $stmt->execute();

        $wynik = $stmt->get_result();

        if ($wynik->num_rows > 0) {

            $blad = "Ten login jest już zajęty!";

        } else {

            // Aktualizujemy dane użytkownika
            $sql = "UPDATE users
                    SET imie = ?, nazwisko = ?, login = ?
                    WHERE id = ?";

            $stmt = $conn->prepare($sql);
            $stmt->bind_param("sssi", $imie, $nazwisko, $login, $id);

            if ($stmt->execute()) {
                header("Location: dashboard.php");
                exit();
            } else {
                $blad = "Wystąpił błąd podczas edycji użytkownika.";
            }
        }
        $stmt->close();
    }


    // USUWANIE UŻYTKOWNIKA
    if ($_POST["akcja"] == "usun") {

        $id = $_POST["id"];

        // Usuwamy użytkownika
        $sql = "DELETE FROM users WHERE id = ?";

        $stmt = $conn->prepare($sql);
        $stmt->bind_param("i", $id);

        if ($stmt->execute()) {
            header("Location: dashboard.php");
            exit();
        } else {
            $blad = "Wystąpił błąd podczas usuwania użytkownika.";
        }

        $stmt->close();
    }
}
// Sprawdzamy, czy któryś użytkownik jest edytowany
if (!isset($edytowany_id)) {
    $edytowany_id = 0;
}
// Pobieramy wszystkich użytkowników
$sql = "SELECT id, imie, nazwisko, login FROM users ORDER BY id ASC";
$wynik = $conn->query($sql);
?>

<?php include "includes/header.php"; ?>

<div class="content">

    <h2>Dodaj użytkownika</h2>

        <form action="dashboard.php" method="post" class="add-user-form">
        
        <input type="hidden" name="akcja" value="dodaj">
        
        <input type="text" name="imie" placeholder="Imię">

        <input type="text" name="nazwisko" placeholder="Nazwisko">

        <input type="text" name="login" placeholder="Login" required>

        <input type="password" name="haslo" placeholder="Hasło" required>

        <input type="submit" value="Dodaj">

    </form>

    <h2>Lista użytkowników</h2>

    <table class="users-table">

        <tr>
            <th>ID</th>
            <th>Imię</th>
            <th>Nazwisko</th>
            <th>Login</th>
            <th></th>
        </tr>

        <?php
        if ($wynik->num_rows > 0) {

            while ($uzytkownik = $wynik->fetch_assoc()) {
        ?>

                <tr>

                    <?php if ($edytowany_id == $uzytkownik["id"]) { ?>

                        <!-- WIERSZ W TRYBIE EDYCJI -->

                        <td><?php echo $uzytkownik["id"]; ?></td>

                        <td>
                            <input type="text"
                                name="imie"
                                value="<?php echo htmlspecialchars($uzytkownik["imie"]); ?>"
                                form="formularz-edycji">
                        </td>

                        <td>
                            <input type="text"
                                name="nazwisko"
                                value="<?php echo htmlspecialchars($uzytkownik["nazwisko"]); ?>"
                                form="formularz-edycji">
                        </td>

                        <td>
                            <input type="text"
                                name="login"
                                value="<?php echo htmlspecialchars($uzytkownik["login"]); ?>"
                                form="formularz-edycji">
                        </td>

                        <td>
                            <div class="table-actions">
                                <form action="dashboard.php" method="post" id="formularz-edycji">

                                    <input type="hidden" name="akcja" value="edytuj">
                                    <input type="hidden" name="id"
                                        value="<?php echo $uzytkownik["id"]; ?>">

                                    <input type="submit" value="Zapisz">

                                </form>

                                <form action="dashboard.php" method="get">
                                    <input type="submit" value="Anuluj">
                                </form>
                            </div>
                        </td>

                    <?php } else { ?>

                        <!-- ZWYKŁY WIERSZ -->

                        <td><?php echo $uzytkownik["id"]; ?></td>

                        <td><?php echo htmlspecialchars($uzytkownik["imie"]); ?></td>

                        <td><?php echo htmlspecialchars($uzytkownik["nazwisko"]); ?></td>

                        <td><?php echo htmlspecialchars($uzytkownik["login"]); ?></td>

                        <td>
                            <div class="table-actions">
                                <!-- FORMULARZ EDYCJI -->
                                <form action="dashboard.php" method="post">

                                    <input type="hidden" name="akcja" value="pokaz_edycje">

                                    <input type="hidden" name="id"
                                        value="<?php echo $uzytkownik["id"]; ?>">

                                    <input type="submit" value="Edytuj">

                                </form>

                                <!-- FORMULARZ USUWANIA -->
                                <form action="dashboard.php" method="post">

                                    <input type="hidden" name="akcja" value="usun">

                                    <input type="hidden" name="id"
                                        value="<?php echo $uzytkownik["id"]; ?>">

                                    <input type="submit" value="Usuń">

                                </form>
                            </div>
                        </td>

                    <?php } ?>

                </tr>

        <?php
            }

        } else {
            echo "<tr><td colspan='4'>Brak użytkowników w bazie.</td></tr>";
        }
        ?>

    </table>

</div>

<?php include "includes/footer.php"; ?>
