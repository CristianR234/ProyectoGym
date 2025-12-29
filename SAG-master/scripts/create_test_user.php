<?php
// Cargar autoloader de Laravel
require __DIR__ . '/../vendor/autoload.php';
$app = require_once __DIR__ . '/../bootstrap/app.php';

use Illuminate\Support\Facades\Hash;
use App\Models\User;

// Crear la instancia de la aplicación
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

// Crear usuario de prueba
$testUser = User::firstOrCreate(
    ['email' => 'admin@admin.com'],
    [
        'name' => 'Admin Usuario',
        'password' => Hash::make('admin123'),
        'email_verified_at' => now(),
    ]
);

echo "✅ Usuario de prueba creado/actualizado:\n";
echo "Email: admin@admin.com\n";
echo "Contraseña: admin123\n";
echo "ID: " . $testUser->id . "\n";
?>
