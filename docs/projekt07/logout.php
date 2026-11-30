
<?php
session_start();

// Usuwamy dane sesji
session_unset();

// Kończymy sesję
session_destroy();

// Wracamy do logowania
header("Location: index.php");
exit();
?>
