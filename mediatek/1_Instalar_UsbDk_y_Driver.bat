@echo off
chcp 65001 >nul
setlocal EnableExtensions
cd /d "%~dp0"
title Xiaomi Bootloader Suite - Drivers MediaTek (UsbDk + CDC-ACM)
color 0B

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Solicitando permisos de Administrador...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b 0
)

echo ============================================================================
echo            INSTALACION DE DRIVERS MEDIATEK ^(UsbDk x64 + CDC-ACM^)
echo ============================================================================
echo.
if not exist "%~dp0UsbDk_1.0.22_x64.msi" (
    echo [!] No se encontraron los drivers de MediaTek en esta carpeta.
    echo     Descarga "Modulo_MediaTek_MTKClient.zip" desde Releases en GitHub
    echo     y descomprimelo dentro de "mediatek\".
    pause
    exit /b 1
)

if exist "%~dp0Driver\cdc-acm.inf" (
    echo [1/2] Instalando driver MediaTek CDC-ACM...
    pnputil /add-driver "%~dp0Driver\cdc-acm.inf" /install
)
echo [2/2] Abriendo instalador UsbDk 1.0.22 x64...
msiexec /i "%~dp0UsbDk_1.0.22_x64.msi"

echo.
echo [OK] Instalacion completada. REINICIA TU PC antes de usar el desbloqueo MTK.
pause
exit /b 0
