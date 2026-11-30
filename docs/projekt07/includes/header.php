
<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

if (isset($_SESSION["id"])) {

    require_once __DIR__ . "/../database.php";

    $sql = "SELECT imie, nazwisko, login FROM users WHERE id = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("i", $_SESSION["id"]);
    $stmt->execute();

    $stmt->bind_result($imie, $nazwisko, $login);

    $stmt->fetch();

    $stmt->close();
}
?>

<!DOCTYPE html>
<html lang="pl">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Projekt - Zarządzanie użytkownikami</title>

    <link rel="stylesheet" href="style.css">
</head>

<body>

<div class="page-wrapper">

    <div class="topbar">

        <h2>Panel użytkowników</h2>

        <div class="topbar-right">

            <?php
            if (isset($_SESSION["id"]) && isset($imie)) {
            ?>

                <div class="user-info">

                    <strong>
                        <?php echo htmlspecialchars($imie . " " . $nazwisko); ?>
                    </strong>

                    <span>
                        <?php echo htmlspecialchars($login); ?>
                    </span>

                </div>

                <a href="logout.php" class="logout-button">
                    Wyloguj
                </a>

            <?php
            }
            ?>

        </div>

    </div>
