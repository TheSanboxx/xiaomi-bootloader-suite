@echo off
chcp 65001 >nul
setlocal EnableExtensions
cd /d "%~dp0"
title Xiaomi Bootloader Suite - Desbloquear Bootloader MediaTek (MTKClient)
color 0B

set "PY=%~dp0file\python.exe"
set "MTK=%~dp0file\mtk"
set "LOG_DIR=%~dp0..\logs"
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%"
set "LOG_FILE=%LOG_DIR%\mtk_unlock.log"

echo ============================================================================
echo        DESBLOQUEAR BOOTLOADER XIAOMI MEDIATEK ^(MTKCLIENT / BROM^)
echo ============================================================================
echo [!] SOLO para Xiaomi MediaTek compatibles con BROM ^(ej. Redmi 9, Note 8 Pro,
echo     Note 9, Helio G80/G85/G95 en MIUI^).
echo [!] Si tu MediaTek tiene HyperOS o BROM parcheado, usa el MODULO OFICIAL.
echo.

if not exist "%PY%" (
    echo [ERROR] Falta el modulo MediaTek ^(mediatek\file\python.exe^).
    echo         Descarga "Modulo_MediaTek_MTKClient.zip" desde Releases en GitHub.
    pause
    exit /b 1
)

sc query UsbDk >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] AVISO: El servicio UsbDk no esta activo. Ejecuta primero
    echo     "1_Instalar_UsbDk_y_Driver.bat" y reinicia tu PC.
    echo.
)

echo PASOS:
echo   1. Haz copia de seguridad ^(puede borrar datos^).
echo   2. Apaga completamente el telefono MediaTek.
echo   3. Manten VOLUMEN ARRIBA + VOLUMEN ABAJO y conecta el cable USB.
echo   4. Suelta los botones cuando mtkclient detecte el chip en pantalla.
echo.
echo [%date% %time%] Ejecutando: mtk xflash seccfg unlock > "%LOG_FILE%"

"%PY%" "%MTK%" xflash seccfg unlock
set "RC=%errorlevel%"
echo ExitCode=%RC% >> "%LOG_FILE%"

echo.
if %RC% equ 0 (
    echo [OK] Bootloader desbloqueado ^(codigo 0^). Desconecta el cable y enciende el equipo.
) else (
    echo [ERROR] mtkclient termino con codigo %RC%.
    echo         Si tu equipo tiene HyperOS o BROM parcheado, usa el Modulo Oficial ^(Mi Unlock^).
)
pause
exit /b %RC%
