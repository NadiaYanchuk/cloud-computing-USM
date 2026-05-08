<?php
$pageTitle = $pageTitle ?? 'PHP Site';
$currentPage = $currentPage ?? '';
?>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($pageTitle, ENT_QUOTES, 'UTF-8') ?> | Дом Книги</title>
    <link rel="stylesheet" href="/assets/css/style.css">
</head>
<body>
    <header class="site-header">
        <div class="container">
            <a class="logo" href="/index.php">Дом Книги</a>
            <nav class="site-nav">
                <a class="<?= $currentPage === 'home' ? 'active' : '' ?>" href="/index.php">Главная</a>
                <a class="<?= $currentPage === 'about' ? 'active' : '' ?>" href="/about.php">Каталог</a>
                <a class="<?= $currentPage === 'contact' ? 'active' : '' ?>" href="/contact.php">Контакты</a>
            </nav>
        </div>
    </header>
    <main class="container content">
