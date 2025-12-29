#!/usr/bin/env pwsh
# Script de instalación para SAG

Write-Host "`n" -ForegroundColor Green
Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "   INSTALADOR DE SAG - Sistema Administrativo Gimnasio" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Verificar PHP
try {
    $phpVersion = php --version 2>&1 | Select-Object -First 1
    Write-Host "✓ PHP detectado: $phpVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ ERROR: PHP no está instalado o no está en PATH" -ForegroundColor Red
    Write-Host "   Descarga e instala PHP desde: https://windows.php.net/" -ForegroundColor Yellow
    pause
    exit 1
}

# Verificar Node.js
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js detectado: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ ERROR: Node.js no está instalado" -ForegroundColor Red
    Write-Host "   Descarga e instala Node.js desde: https://nodejs.org/" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host ""
Write-Host "[1/7] Limpiando instalaciones previas..." -ForegroundColor Yellow
@("vendor", "node_modules") | ForEach-Object {
    if (Test-Path $_) {
        Remove-Item -Recurse -Force $_ -ErrorAction SilentlyContinue
    }
}

Write-Host "[2/7] Instalando dependencias PHP (Composer)..." -ForegroundColor Yellow
php composer.phar install --no-audit --ignore-platform-req=php
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error en composer install" -ForegroundColor Red
    pause
    exit 1
}

Write-Host "[3/7] Instalando dependencias Frontend..." -ForegroundColor Yellow
npm install --legacy-peer-deps --no-save
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error en npm install" -ForegroundColor Red
    pause
    exit 1
}

Write-Host "[4/7] Configurando .env..." -ForegroundColor Yellow
if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "✓ Archivo .env creado" -ForegroundColor Green
} else {
    Write-Host "✓ .env ya existe" -ForegroundColor Green
}

Write-Host "[5/7] Generando APP_KEY..." -ForegroundColor Yellow
php artisan key:generate --force
php artisan config:cache

Write-Host "[6/7] Compilando assets (CSS/JS)..." -ForegroundColor Yellow
npm run dev
if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠ Advertencia: Compilación de assets incompleta" -ForegroundColor Yellow
}

Write-Host "[7/7] Creando symlink de storage..." -ForegroundColor Yellow
php artisan storage:link | Out-Null

Write-Host ""
Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host "   ✅ INSTALACIÓN COMPLETADA" -ForegroundColor Green
Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host ""
Write-Host "Para iniciar el servidor:" -ForegroundColor Cyan
Write-Host "   php artisan serve" -ForegroundColor White
Write-Host ""
Write-Host "Luego accede a: http://127.0.0.1:8000" -ForegroundColor Cyan
Write-Host ""
Write-Host "Credenciales de prueba:" -ForegroundColor Yellow
Write-Host "   Email: admin@admin.com" -ForegroundColor White
Write-Host "   Contraseña: admin123" -ForegroundColor White
Write-Host ""
Read-Host "Presiona Enter para cerrar"
