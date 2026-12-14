@echo off
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
cd /d "%~dp0"
title Xiaomi Bootloader Suite - Mi Unlock Oficial
color 0B

set "FASTBOOT=%~dp0platform-tools\fastboot.exe"
set "MIUNLOCK=%~dp0mi_unlock_oficial\miflash_unlock.exe"

if not exist "%MIUNLOCK%" (
    echo [ERROR] No se encontro miflash_unlock.exe en "snapdragon\mi_unlock_oficial\".
    echo         Descarga "Modulo_Snapdragon_MiUnlock.zip" desde Releases en GitHub.
    pause
    exit /b 1
)

echo ============================================================================
echo                 MI UNLOCK OFICIAL v7.6.727.43 ^(XIAOMI^)
echo ============================================================================
echo.
if exist "%FASTBOOT%" (
    set "FB_DEV="
    for /f "tokens=1,2" %%A in ('"%FASTBOOT%" devices 2^>^&1') do (
        if /i "%%B"=="fastboot" set "FB_DEV=%%A"
    )
    if defined FB_DEV (
        echo [OK] Telefono detectado en Fastboot: !FB_DEV!
    ) else (
        echo [!] Aun no hay dispositivo en Fastboot ^(puedes conectarlo ahora^).
    )
)

echo.
echo RECORDATORIOS IMPORTANTES ANTES DE PULSAR UNLOCK:
echo   1. Desbloquear el bootloader BORRA TODOS TUS DATOS ^(haz copia de seguridad^).
echo   2. Inicia sesion con la MISMA cuenta Mi vinculada en Estado de Mi Unlock.
echo   3. En HyperOS debes tener el permiso aprobado en Xiaomi Community.
echo   4. Si muestra espera ^(72h/168h^), NO cierres sesion ni vuelvas a vincular.
echo.
start "" /d "%~dp0mi_unlock_oficial" "%MIUNLOCK%"
timeout /t 3 >nul
exit /b 0
