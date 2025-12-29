<?php
$envPath = __DIR__ . '/../.env';
$env = [];
if (file_exists($envPath)) {
    foreach (file($envPath, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES) as $line) {
        if (strpos(trim($line), '#') === 0) continue;
        $parts = explode('=', $line, 2);
        if (count($parts) === 2) {
            $env[$parts[0]] = trim($parts[1], "\"'");
        }
    }
}
$host = $env['DB_HOST'] ?? '127.0.0.1';
$port = $env['DB_PORT'] ?? '3306';
$user = $env['DB_USERNAME'] ?? 'root';
$pass = $env['DB_PASSWORD'] ?? '';
$db   = $env['DB_DATABASE'] ?? 'sag';
$sqlFile = __DIR__ . '/../sag-sys_backup.sql';
if (!file_exists($sqlFile)) {
    fwrite(STDERR, "Backup file not found: {$sqlFile}\n");
    exit(1);
}
try {
    $dsnRoot = "mysql:host={$host};port={$port}";
    $pdoRoot = new PDO($dsnRoot, $user, $pass, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    ]);
    $collation = 'utf8_general_ci';
    $charset = 'utf8';
    $pdoRoot->exec("DROP DATABASE IF EXISTS `{$db}`");
    $pdoRoot->exec("CREATE DATABASE `{$db}` CHARACTER SET {$charset} COLLATE {$collation}");

    $dsn = "mysql:host={$host};port={$port};dbname={$db}";
    $pdo = new PDO($dsn, $user, $pass, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    ]);

    $sql = file_get_contents($sqlFile);
    $pdo->exec($sql);
    echo "Backup imported into database '{$db}'." . PHP_EOL;
} catch (Throwable $e) {
    fwrite(STDERR, "Error importing backup: " . $e->getMessage() . PHP_EOL);
    exit(1);
}
