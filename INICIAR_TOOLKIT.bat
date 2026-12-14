@echo off
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
cd /d "%~dp0"
title Xiaomi Bootloader Suite v2.0 — Snapdragon, MediaTek, MIUI y HyperOS
color 0B

:MENU
cls
echo ============================================================================
echo         XIAOMI BOOTLOADER SUITE v2.0  //  SNAPDRAGON + MEDIATEK
echo              Guia y Asistente Universal para MIUI y HyperOS
echo ============================================================================
echo.
echo  [01 // DETECCION AUTOMATICA ^(EMPIEZA AQUI SI NO SABES TU PROCESADOR^)]
echo     1. Detectar mi Xiaomi ^(Procesador, MIUI/HyperOS, Region y Bootloader^)
echo.
echo  [02 // MODULO SNAPDRAGON Y OFICIAL XIAOMI ^(MIUI + HYPEROS + GAMA ALTA^)]
echo     2. Instalar Drivers USB Oficiales de Xiaomi ^(Admin automatico^)
echo     3. Verificar conexion ADB/Fastboot y reiniciar a modo Fastboot
echo     4. Abrir Mi Unlock Oficial v7.6.727.43
echo.
echo  [03 // MODULO MEDIATEK ^(MTKCLIENT - MODELOS MTK COMPATIBLES CON BROM^)]
echo     5. Instalar UsbDk x64 y Driver MediaTek CDC-ACM ^(Admin automatico^)
echo     6. Desbloquear Bootloader MediaTek ^(BROM / seccfg unlock^)
echo     7. Volver a bloquear Bootloader MediaTek ^(solo con ROM stock^)
echo.
echo  [04 // GUIAS PASO A PASO]
echo     8. Abrir Guia Completa ^(Opciones desarrollador, OEM, HyperOS y Errores^)
echo     0. Salir
echo.
echo ============================================================================
set "OP="
set /p "OP=Elige una opcion (0-8): "

if "%OP%"=="1" call "%~dp0core\0_DETECTOR_XIAOMI.bat" & goto MENU
if "%OP%"=="2" call "%~dp0snapdragon\1_Instalar_Drivers_Xiaomi.bat" & goto MENU
if "%OP%"=="3" call "%~dp0snapdragon\2_Verificar_y_Entrar_Fastboot.bat" & goto MENU
if "%OP%"=="4" call "%~dp0snapdragon\3_Abrir_Mi_Unlock.bat" & goto MENU
if "%OP%"=="5" call "%~dp0mediatek\1_Instalar_UsbDk_y_Driver.bat" & goto MENU
if "%OP%"=="6" call "%~dp0mediatek\2_Desbloquear_Bootloader_MTK.bat" & goto MENU
if "%OP%"=="7" call "%~dp0mediatek\3_Bloquear_Bootloader_MTK.bat" & goto MENU
if "%OP%"=="8" (
    if exist "%~dp0docs\GUIA_MAESTRA_DESBLOQUEO.md" (
        start notepad.exe "%~dp0docs\GUIA_MAESTRA_DESBLOQUEO.md"
    ) else if exist "%~dp0README.md" (
        start notepad.exe "%~dp0README.md"
    )
    goto MENU
)
if "%OP%"=="0" exit /b 0

echo.
echo [!] Opcion invalida. Elige un numero del 0 al 8.
timeout /t 2 >nul
goto MENU
