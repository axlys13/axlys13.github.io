
<?php

require_once "database.php";

if (isset($_GET["search"])) {

    $search = "%" . $_GET["search"] . "%";

    
    $sql = "
        SELECT imie, nazwisko
        FROM users
        WHERE CONCAT(imie, ' ', nazwisko) LIKE ?
        OR nazwisko LIKE ?
        ORDER BY
            CASE
                WHEN imie LIKE ? THEN 1
                WHEN nazwisko LIKE ? THEN 2
                ELSE 3
            END,
            imie ASC,
            nazwisko ASC
        LIMIT 10
    ";

    $stmt = $conn->prepare($sql);

    $search = "%" . $_GET["search"] . "%";
    $startsWith = $_GET["search"] . "%";

    $stmt->bind_param(
        "ssss",
        $search,
        $search,
        $startsWith,
        $startsWith
    );

    $stmt->execute();


    $result = $stmt->get_result();

    $users = [];

    while ($row = $result->fetch_assoc()) {
        $users[] = $row["imie"] . " " . $row["nazwisko"];
    }

    echo json_encode($users, JSON_UNESCAPED_UNICODE);
}