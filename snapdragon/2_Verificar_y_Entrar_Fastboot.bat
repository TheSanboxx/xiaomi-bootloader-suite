@echo off
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
cd /d "%~dp0"
title Xiaomi Bootloader Suite - Verificar ADB/Fastboot y Entrar a Fastboot
color 0B

set "ADB=%~dp0platform-tools\adb.exe"
set "FASTBOOT=%~dp0platform-tools\fastboot.exe"

if not exist "%ADB%" (
    echo [ERROR] Falta platform-tools\adb.exe. Descarga Modulo_Snapdragon_MiUnlock.zip desde Releases.
    pause
    exit /b 1
)

call "%~dp0..\core\0_DETECTOR_XIAOMI.bat"

set "FB_DEV="
for /f "tokens=1,2" %%A in ('"%FASTBOOT%" devices 2^>^&1') do (
    if /i "%%B"=="fastboot" set "FB_DEV=%%A"
)
if defined FB_DEV exit /b 0

echo.
set "GO_FB="
set /p "GO_FB=Deseas reiniciar el Xiaomi a modo FASTBOOT ahora? (S/N): "
if /i not "%GO_FB%"=="S" exit /b 0

echo Reiniciando a Fastboot... NO desconectes el cable USB.
"%ADB%" reboot bootloader
timeout /t 7 >nul

set "FB_DEV="
for /f "tokens=1,2" %%A in ('"%FASTBOOT%" devices 2^>^&1') do (
    if /i "%%B"=="fastboot" set "FB_DEV=%%A"
)
if defined FB_DEV (
    echo [OK] Dispositivo listo en Fastboot: !FB_DEV!
    "%FASTBOOT%" getvar product 2>&1
    "%FASTBOOT%" getvar unlocked 2>&1
    "%FASTBOOT%" getvar anti 2>&1
) else (
    echo [!] El telefono entro en Fastboot pero Windows no lo detecta.
    echo     Ejecuta "1_Instalar_Drivers_Xiaomi.bat" como Administrador o cambia a un puerto USB 2.0.
)
pause
exit /b 0
