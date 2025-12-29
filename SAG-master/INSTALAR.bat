@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo.
echo ═══════════════════════════════════════════════════════════
echo   INSTALADOR DE SAG - Sistema Administrativo Gimnasio
echo ═══════════════════════════════════════════════════════════
echo.

REM Verificar si existe PHP
php --version >nul 2>&1
if errorlevel 1 (
    echo ❌ ERROR: PHP no está instalado o no está en PATH
    echo    Descarga e instala PHP desde: https://windows.php.net/
    pause
    exit /b 1
)

REM Verificar si existe Node.js
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ ERROR: Node.js no está instalado
    echo    Descarga e instala Node.js desde: https://nodejs.org/
    pause
    exit /b 1
)

echo ✓ PHP detectado: 
php --version | findstr /R "^PHP"

echo ✓ Node.js detectado: 
node --version

echo.
echo [1/7] Limpiando instalaciones previas...
if exist vendor (rmdir /s /q vendor >nul 2>&1)
if exist node_modules (rmdir /s /q node_modules >nul 2>&1)

echo.
echo [2/7] Instalando dependencias PHP (Composer)...
php composer.phar install --no-audit --ignore-platform-req=php
if errorlevel 1 (
    echo ❌ Error en composer install
    pause
    exit /b 1
)

echo.
echo [3/7] Instalando dependencias Frontend...
npm install --legacy-peer-deps --no-save
if errorlevel 1 (
    echo ❌ Error en npm install
    pause
    exit /b 1
)

echo.
echo [4/7] Configurando .env...
if not exist .env (
    copy .env.example .env >nul
    echo ✓ Archivo .env creado
) else (
    echo ✓ .env ya existe
)

echo.
echo [5/7] Generando APP_KEY...
php artisan key:generate --force
php artisan config:cache

echo.
echo [6/7] Compilando assets (CSS/JS)...
npm run dev
if errorlevel 1 (
    echo ⚠ Advertencia: Compilación de assets incompleta
)

echo.
echo [7/7] Creando symlink de storage...
php artisan storage:link >nul 2>&1

echo.
echo ═══════════════════════════════════════════════════════════
echo   ✅ INSTALACIÓN COMPLETADA
echo ═══════════════════════════════════════════════════════════
echo.
echo Para iniciar el servidor:
echo   php artisan serve
echo.
echo Luego accede a: http://127.0.0.1:8000
echo.
echo Credenciales de prueba:
echo   Email: admin@admin.com
echo   Contraseña: admin123
echo.
pause
