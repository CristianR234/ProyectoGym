@echo off
REM Ejecuta como administrador

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Este script requiere permisos de administrador.
    pause
    exit /b 1
)

echo Limpiando DSN SAG anterior...
reg delete "HKLM\SOFTWARE\ODBC\ODBC.INI\SAG" /f 2>nul
reg delete "HKLM\SOFTWARE\WOW6432Node\ODBC\ODBC.INI\SAG" /f 2>nul
reg delete "HKLM\SOFTWARE\ODBC\ODBC.INI\ODBC Data Sources" /v "SAG" /f 2>nul
reg delete "HKLM\SOFTWARE\WOW6432Node\ODBC\ODBC.INI\ODBC Data Sources" /v "SAG" /f 2>nul

echo.
echo Creando DSN SAG en rama 32-bit (WOW6432Node)...
reg add "HKLM\SOFTWARE\WOW6432Node\ODBC\ODBC.INI\SAG" /v "Driver" /t REG_SZ /d "Microsoft Access Driver (*.mdb)" /f
reg add "HKLM\SOFTWARE\WOW6432Node\ODBC\ODBC.INI\SAG" /v "DBQ" /t REG_SZ /d "C:\Users\crist\Desktop\SAG\SAG\BD\BDSAG.mdb" /f
reg add "HKLM\SOFTWARE\WOW6432Node\ODBC\ODBC.INI\SAG" /v "DriverId" /t REG_SZ /d "25" /f
reg add "HKLM\SOFTWARE\WOW6432Node\ODBC\ODBC.INI\SAG" /v "FIL" /t REG_SZ /d "MS Access" /f
reg add "HKLM\SOFTWARE\WOW6432Node\ODBC\ODBC.INI\SAG" /v "SafeTransactions" /t REG_SZ /d "0" /f
reg add "HKLM\SOFTWARE\WOW6432Node\ODBC\ODBC.INI\ODBC Data Sources" /v "SAG" /t REG_SZ /d "Microsoft Access Driver (*.mdb)" /f

echo.
echo Creando referencia en rama 64-bit (ODBC)...
reg add "HKLM\SOFTWARE\ODBC\ODBC.INI\SAG" /v "Driver" /t REG_SZ /d "Microsoft Access Driver (*.mdb)" /f
reg add "HKLM\SOFTWARE\ODBC\ODBC.INI\SAG" /v "DBQ" /t REG_SZ /d "C:\Users\crist\Desktop\SAG\SAG\BD\BDSAG.mdb" /f
reg add "HKLM\SOFTWARE\ODBC\ODBC.INI\SAG" /v "DriverId" /t REG_SZ /d "25" /f
reg add "HKLM\SOFTWARE\ODBC\ODBC.INI\SAG" /v "FIL" /t REG_SZ /d "MS Access" /f
reg add "HKLM\SOFTWARE\ODBC\ODBC.INI\SAG" /v "SafeTransactions" /t REG_SZ /d "0" /f
reg add "HKLM\SOFTWARE\ODBC\ODBC.INI\ODBC Data Sources" /v "SAG" /t REG_SZ /d "Microsoft Access Driver (*.mdb)" /f

echo.
echo ========================================
echo DSN SAG configurado correctamente.
echo ========================================
echo.
echo Ahora ejecuta: C:\Users\crist\Desktop\SAG\SAG\SAG_NEW.exe
echo.
pause
