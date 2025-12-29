# Script de configuración para SAG con Laravel 8 + PHP 8.0 + Node 22
$projectDir = Get-Location

Write-Host "========== SAG Setup ==========" -ForegroundColor Green
Write-Host "Directorio: $projectDir" -ForegroundColor Yellow

# 1. Generar APP_KEY (si no existe)
Write-Host "`n[1/8] Generando APP_KEY..." -ForegroundColor Cyan
if ((Select-String "APP_KEY=base64" .env -ErrorAction SilentlyContinue) -eq $null) {
    php artisan key:generate
} else {
    Write-Host "APP_KEY ya existe." -ForegroundColor Yellow
}

# 2. Cachear config
Write-Host "`n[2/8] Cacheando configuración..." -ForegroundColor Cyan
php artisan config:cache

# 3. Storage link
Write-Host "`n[3/8] Configurando storage..." -ForegroundColor Cyan
if (Test-Path "public\storage") {
    Remove-Item "public\storage" -Recurse -Force
    Write-Host "Enlace anterior removido."
}
php artisan storage:link

# 4. NPM install
Write-Host "`n[4/8] Instalando dependencias Frontend..." -ForegroundColor Cyan
npm install
npm install vue-eagle-modal
if ($LASTEXITCODE -ne 0) {
    Write-Host "Error en npm install. Intentando de nuevo..." -ForegroundColor Yellow
    npm install --legacy-peer-deps
}

# 5. Compilar assets
Write-Host "`n[5/8] Compilando assets con Mix..." -ForegroundColor Cyan
npm run dev
if ($LASTEXITCODE -ne 0) {
    Write-Host "Warning: npm run dev falló. Continúa manualmente si es necesario." -ForegroundColor Yellow
}

# 6. Base de datos - Migraciones
Write-Host "`n[6/8] Ejecutando migraciones..." -ForegroundColor Cyan
Write-Host "Asegúrate de que la BD 'sag' exista y esté configurada en .env" -ForegroundColor Yellow
php artisan migrate

# 7. Voyager (opcional - descomentar si deseas datos demo)
Write-Host "`n[7/8] Instalando Voyager..." -ForegroundColor Cyan
php artisan voyager:install --with-dummy
Write-Host "Credenciales dummy: admin@admin.com / password" -ForegroundColor Yellow

# 8. Información final
Write-Host "`n[8/8] Configuración Completada ✓" -ForegroundColor Green
Write-Host "`n========== PRÓXIMOS PASOS ==========" -ForegroundColor Green
Write-Host "Para iniciar el servidor en http://127.0.0.1:8000:" -ForegroundColor Cyan
Write-Host "  php artisan serve" -ForegroundColor White
Write-Host "`nAcceso:" -ForegroundColor Cyan
Write-Host "  Landing: http://127.0.0.1:8000" -ForegroundColor White
Write-Host "  Admin/Voyager: http://127.0.0.1:8000/root (admin@admin.com / password)" -ForegroundColor White
Write-Host "`nNotas:" -ForegroundColor Yellow
Write-Host "  - PDF funcionalidad requiere reinstalar dompdf (opcional)" -ForegroundColor White
Write-Host "  - Sistema aún tiene módulos en desarrollo" -ForegroundColor White
