@echo off
REM Este script requiere ser ejecutado COMO ADMINISTRADOR

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo.
    echo ERROR: Este script DEBE ejecutarse como Administrador.
    echo.
    echo Cierra esto y haz clic derecho en el archivo - "Ejecutar como administrador"
    echo.
    pause
    exit /b 1
)

echo Eliminando DSN SAG anterior...
powershell -Command "Remove-OdbcDsn -Name 'SAG' -DsnType 'System' -Platform '32-bit' -ErrorAction SilentlyContinue; Remove-OdbcDsn -Name 'SAG' -DsnType 'User' -Platform '32-bit' -ErrorAction SilentlyContinue"

echo.
echo Creando DSN SAG correctamente...
powershell -Command "Add-OdbcDsn -Name 'SAG' -DriverName 'Microsoft Access Driver (*.mdb)' -DsnType 'System' -Platform '32-bit' -SetPropertyValue @('DBQ=C:\Users\crist\Desktop\SAG\SAG\BD\BDSAG.mdb','DriverId=25','FIL=MS Access','SafeTransactions=0')"

if %errorLevel% equ 0 (
    echo.
    echo ========================================
    echo DSN SAG creado correctamente
    echo ========================================
    echo.
    echo Ahora ejecuta: C:\Users\crist\Desktop\SAG\SAG\SAG_NEW.exe
) else (
    echo.
    echo ERROR: No se pudo crear el DSN
)

echo.
pause
