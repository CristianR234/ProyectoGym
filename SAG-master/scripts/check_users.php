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

try {
    $dsn = "mysql:host={$host};port={$port};dbname={$db}";
    $pdo = new PDO($dsn, $user, $pass, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    ]);
    
    // Verificar usuarios en la tabla users
    $stmt = $pdo->query("SELECT id, name, email, password FROM users LIMIT 10");
    $users = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    echo "=== Usuarios en la BD ===\n";
    if (empty($users)) {
        echo "No hay usuarios en la tabla 'users'.\n";
    } else {
        foreach ($users as $u) {
            echo "ID: {$u['id']}, Nombre: {$u['name']}, Email: {$u['email']}\n";
        }
    }
    
    // Verificar tabla user_role (relación usuario-rol)
    echo "\n=== Usuarios y Roles ===\n";
    $stmt = $pdo->query("
        SELECT u.id, u.name, u.email, ur.role_id 
        FROM users u 
        LEFT JOIN user_role ur ON u.id = ur.user_id 
        LIMIT 10
    ");
    $userRoles = $stmt->fetchAll(PDO::FETCH_ASSOC);
    foreach ($userRoles as $ur) {
        echo "Usuario: {$ur['name']} ({$ur['email']}) -> Role ID: {$ur['role_id']}\n";
    }
    
    // Verificar roles disponibles
    echo "\n=== Roles disponibles ===\n";
    $stmt = $pdo->query("SELECT id, name FROM role LIMIT 10");
    $roles = $stmt->fetchAll(PDO::FETCH_ASSOC);
    if (empty($roles)) {
        echo "No hay roles definidos.\n";
    } else {
        foreach ($roles as $r) {
            echo "ID: {$r['id']}, Nombre: {$r['name']}\n";
        }
    }
    
} catch (Throwable $e) {
    fwrite(STDERR, "Error: " . $e->getMessage() . PHP_EOL);
    exit(1);
}
