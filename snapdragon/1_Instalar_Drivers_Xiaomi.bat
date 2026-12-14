@echo off
chcp 65001 >nul
setlocal EnableExtensions
cd /d "%~dp0"
title Xiaomi Bootloader Suite - Drivers USB Oficiales (Snapdragon / Fastboot)
color 0B

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Solicitando permisos de Administrador para instalar drivers USB...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b 0
)

set "MI_DIR=%~dp0mi_unlock_oficial"
set "LOG_DIR=%~dp0..\logs"
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%"
set "LOG_FILE=%LOG_DIR%\drivers_snapdragon.log"

echo ============================================================================
echo        INSTALACION DE DRIVERS USB XIAOMI ^(ADB / FASTBOOT / MI UNLOCK^)
echo ============================================================================
echo [%date% %time%] Inicio instalacion drivers > "%LOG_FILE%"

if not exist "%MI_DIR%" (
    echo.
    echo [!] No se encontro la carpeta "snapdragon\mi_unlock_oficial\".
    echo     Descarga "Modulo_Snapdragon_MiUnlock.zip" desde Releases en GitHub
    echo     y descomprimelo dentro de la carpeta "snapdragon\".
    echo.
    pause
    exit /b 1
)

if exist "%MI_DIR%\driver\win10\android_winusb.inf" (
    echo [1/3] Registrando android_winusb.inf en Windows...
    pnputil /add-driver "%MI_DIR%\driver\win10\android_winusb.inf" /install >> "%LOG_FILE%" 2>&1
    echo       Listo ^(codigo %errorlevel%^).
)
if exist "%MI_DIR%\driver_install_64.exe" (
    echo [2/3] Ejecutando driver_install_64.exe...
    "%MI_DIR%\driver_install_64.exe"
)
if exist "%MI_DIR%\MiUsbDriver.exe" (
    echo [3/3] Abriendo instalador grafico MiUsbDriver.exe...
    start "" /wait "%MI_DIR%\MiUsbDriver.exe"
)

echo.
echo [OK] Drivers instalados. Reinicia tu PC si es la primera vez que los instalas.
echo      Log guardado en: logs\drivers_snapdragon.log
pause
exit /b 0
