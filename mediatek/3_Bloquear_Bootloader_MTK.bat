@echo off
chcp 65001 >nul
setlocal EnableExtensions
cd /d "%~dp0"
title Xiaomi Bootloader Suite - Bloquear Bootloader MediaTek (MTKClient)
color 0C

set "PY=%~dp0file\python.exe"
set "MTK=%~dp0file\mtk"
set "LOG_DIR=%~dp0..\logs"
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%"
set "LOG_FILE=%LOG_DIR%\mtk_lock.log"

echo ============================================================================
echo           VOLVER A BLOQUEAR BOOTLOADER MEDIATEK ^(SOLO ROM STOCK^)
echo ============================================================================
echo [!] PELIGRO DE BRICK: Solo bloquea el bootloader si tienes la ROM OFICIAL
echo     exacta de tu region instalada, SIN root y SIN recovery TWRP.
echo.
if not exist "%PY%" (
    echo [ERROR] Falta el modulo MediaTek. Descarga Modulo_MediaTek_MTKClient.zip desde Releases.
    pause
    exit /b 1
)

set "CONF="
set /p "CONF=Escribe SI para confirmar el bloqueo: "
if /i not "%CONF%"=="SI" (
    echo Operacion cancelada.
    pause
    exit /b 0
)

echo Apaga el telefono MediaTek y conectalo manteniendo VOLUMEN ARRIBA + VOLUMEN ABAJO...
echo [%date% %time%] Ejecutando: mtk xflash seccfg lock > "%LOG_FILE%"
"%PY%" "%MTK%" xflash seccfg lock
set "RC=%errorlevel%"
echo ExitCode=%RC% >> "%LOG_FILE%"

if %RC% equ 0 (
    echo [OK] Bootloader bloqueado correctamente.
) else (
    echo [ERROR] mtkclient termino con codigo %RC%.
)
pause
exit /b %RC%
