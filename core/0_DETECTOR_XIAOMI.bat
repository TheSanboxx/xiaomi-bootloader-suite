@echo off
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
title Xiaomi Bootloader Suite v2.0 - Detector Automatico de Dispositivo
color 0B

set "ROOT=%~dp0.."
set "ADB=%ROOT%\snapdragon\platform-tools\adb.exe"
set "FASTBOOT=%ROOT%\snapdragon\platform-tools\fastboot.exe"
if not exist "%ADB%" set "ADB=%~dp0platform-tools\adb.exe"
if not exist "%FASTBOOT%" set "FASTBOOT=%~dp0platform-tools\fastboot.exe"

set "LOG_DIR=%ROOT%\logs"
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%"
set "LOG_FILE=%LOG_DIR%\detector_xiaomi.log"

cls
echo ============================================================================
echo        XIAOMI BOOTLOADER SUITE v2.0 // DETECTOR AUTOMATICO DE EQUIPO
echo ============================================================================
echo.

if not exist "%ADB%" (
    echo [ERROR] No se encontro adb.exe / fastboot.exe.
    echo         Descarga el Modulo Snapdragon ^(incluye platform-tools^) o coloca
    echo         adb.exe y fastboot.exe en "snapdragon\platform-tools\".
    echo.
    pause
    exit /b 1
)

echo [%date% %time%] Inicio de deteccion > "%LOG_FILE%"
echo [1/3] Buscando telefono en modo FASTBOOT...

set "FB_DEV="
for /f "tokens=1,2" %%A in ('"%FASTBOOT%" devices 2^>^&1') do (
    if /i "%%B"=="fastboot" set "FB_DEV=%%A"
)

if defined FB_DEV (
    echo     [OK] Dispositivo detectado en FASTBOOT: !FB_DEV!
    echo FASTBOOT=!FB_DEV!>>"%LOG_FILE%"
    goto :FASTBOOT_INFO
)

echo     No esta en Fastboot. Buscando por ADB ^(telefono encendido^)...
"%ADB%" start-server >nul 2>&1

set "ADB_DEV="
set "ADB_STATE="
for /f "skip=1 tokens=1,2" %%A in ('"%ADB%" devices 2^>^&1') do (
    if not "%%A"=="" if not "%%A"=="*" (
        set "ADB_DEV=%%A"
        set "ADB_STATE=%%B"
    )
)

if not defined ADB_DEV (
    echo.
    echo [!] No se detecto ningun telefono por ADB ni por Fastboot.
    echo.
    echo     COMO CONECTARLO CORRECTAMENTE:
    echo       1. En tu Xiaomi ve a: Ajustes ^> Acerca del telefono
    echo          y toca 7 veces en "Version de MIUI" o "Version de OS ^(HyperOS^)".
    echo       2. Ve a: Ajustes adicionales ^> Opciones de desarrollador.
    echo       3. Activa "Depuracion USB" y "Desbloqueo OEM".
    echo       4. Conecta el cable USB de datos al PC y acepta "Permitir depuracion USB".
    echo       5. Si prefieres Fastboot: apaga el telefono y manten VOLUMEN ABAJO + ENCENDIDO.
    echo.
    pause
    exit /b 1
)

if /i "!ADB_STATE!"=="unauthorized" (
    echo.
    echo [!] Telefono detectado ^(!ADB_DEV!^), pero falta AUTORIZACION en pantalla.
    echo     Desbloquea el telefono, marca "Permitir siempre desde esta computadora"
    echo     y pulsa ACEPTAR. Luego vuelve a ejecutar este detector.
    echo.
    pause
    exit /b 1
)

echo     [OK] Telefono conectado por ADB: !ADB_DEV!
echo.
echo [2/3] Leyendo procesador, capa ^(MIUI/HyperOS^), Android y bootloader...

set "DEV_BRAND=Desconocida"
set "DEV_MODEL=Desconocido"
set "DEV_MARKET="
set "DEV_CODE=Desconocido"
set "DEV_ANDROID=Desconocido"
set "DEV_PLATFORM=Desconocido"
set "DEV_HW=Desconocido"
set "DEV_HYPEROS="
set "DEV_MIUI="
set "DEV_ROM=Desconocida"
set "DEV_LOCKED=Desconocido"

for /f "delims=" %%I in ('"%ADB%" shell getprop ro.product.brand 2^>nul') do set "DEV_BRAND=%%I"
for /f "delims=" %%I in ('"%ADB%" shell getprop ro.product.model 2^>nul') do set "DEV_MODEL=%%I"
for /f "delims=" %%I in ('"%ADB%" shell getprop ro.product.marketname 2^>nul') do set "DEV_MARKET=%%I"
for /f "delims=" %%I in ('"%ADB%" shell getprop ro.product.device 2^>nul') do set "DEV_CODE=%%I"
for /f "delims=" %%I in ('"%ADB%" shell getprop ro.build.version.release 2^>nul') do set "DEV_ANDROID=%%I"
for /f "delims=" %%I in ('"%ADB%" shell getprop ro.board.platform 2^>nul') do set "DEV_PLATFORM=%%I"
for /f "delims=" %%I in ('"%ADB%" shell getprop ro.hardware 2^>nul') do set "DEV_HW=%%I"
for /f "delims=" %%I in ('"%ADB%" shell getprop ro.mi.os.version.name 2^>nul') do set "DEV_HYPEROS=%%I"
for /f "delims=" %%I in ('"%ADB%" shell getprop ro.miui.ui.version.name 2^>nul') do set "DEV_MIUI=%%I"
for /f "delims=" %%I in ('"%ADB%" shell getprop ro.build.version.incremental 2^>nul') do set "DEV_ROM=%%I"
for /f "delims=" %%I in ('"%ADB%" shell getprop ro.boot.flash.locked 2^>nul') do set "DEV_LOCKED=%%I"

set "CPU_FAMILY=DESCONOCIDO"
echo !DEV_PLATFORM! !DEV_HW! | findstr /i "qcom msm sdm sm6 sm7 sm8 kona lahaina taro kalama pineapple bengal trinket holi parrot" >nul && set "CPU_FAMILY=SNAPDRAGON (Qualcomm)"
echo !DEV_PLATFORM! !DEV_HW! | findstr /i "mt6 mt8 mediatek" >nul && set "CPU_FAMILY=MEDIATEK (MTK)"

set "OS_LAYER=MIUI / Android"
if defined DEV_HYPEROS (
    set "OS_LAYER=HyperOS (!DEV_HYPEROS!)"
) else if defined DEV_MIUI (
    set "OS_LAYER=MIUI (!DEV_MIUI!)"
)

set "ROM_REGION=Global / Otra"
echo !DEV_ROM! | findstr /i "CNXM" >nul && set "ROM_REGION=CHINA (CN) - Reglas estrictas de cuenta China"
echo !DEV_ROM! | findstr /i "MIXM" >nul && set "ROM_REGION=Global (MI)"
echo !DEV_ROM! | findstr /i "EUXM" >nul && set "ROM_REGION=Europa (EEA)"
echo !DEV_ROM! | findstr /i "INXM" >nul && set "ROM_REGION=India (IN)"

set "BL_STATUS=Desconocido"
if "!DEV_LOCKED!"=="1" set "BL_STATUS=BLOQUEADO (Locked)"
if "!DEV_LOCKED!"=="0" set "BL_STATUS=DESBLOQUEADO (Unlocked)"

echo.
echo ============================================================================
echo   RESULTADO DEL DIAGNOSTICO AUTOMATICO
echo ============================================================================
echo   Marca / Modelo    : !DEV_BRAND! !DEV_MODEL! !DEV_MARKET!
echo   Codename          : !DEV_CODE!
echo   Procesador        : !CPU_FAMILY! ^(plataforma: !DEV_PLATFORM!^)
echo   Capa del Sistema  : !OS_LAYER!
echo   Android           : Android !DEV_ANDROID!
echo   Version de ROM    : !DEV_ROM! ^(!ROM_REGION!^)
echo   Bootloader        : !BL_STATUS!
echo ============================================================================
echo.

echo [3/3] RUTA RECOMENDADA PARA TU EQUIPO:
if "!DEV_LOCKED!"=="0" (
    echo   [OK] Tu bootloader YA ESTA DESBLOQUEADO. No necesitas desbloquearlo de nuevo.
) else if defined DEV_HYPEROS (
    echo   -^> Tienes HyperOS ^(!CPU_FAMILY!^).
    echo   -^> Usa el MODULO SNAPDRAGON / OFICIAL XIAOMI:
    echo      1. Solicita permiso en la app "Xiaomi Community" ^(cuenta ^>30 dias^).
    echo      2. Vincula cuenta en Opciones de desarrollador ^> Estado de Mi Unlock.
    echo      3. Usa Mi Unlock Oficial en el Modulo Snapdragon/Oficial.
) else if "!CPU_FAMILY!"=="MEDIATEK (MTK)" (
    echo   -^> Tienes MediaTek con !OS_LAYER!.
    echo   -^> Si tu modelo es compatible con BROM ^(ej. Redmi 9 / Helio G80-G95 en MIUI^),
    echo      puedes probar el MODULO MEDIATEK ^(MTKClient^).
    echo   -^> Si el BROM esta parcheado en tu modelo, usa el MODULO OFICIAL ^(Mi Unlock^).
) else (
    echo   -^> Tienes !CPU_FAMILY! con !OS_LAYER!.
    echo   -^> Usa el MODULO SNAPDRAGON / OFICIAL XIAOMI ^(Drivers + Fastboot + Mi Unlock^).
)

echo.
(
    echo Marca=!DEV_BRAND!
    echo Modelo=!DEV_MODEL! !DEV_MARKET!
    echo Codename=!DEV_CODE!
    echo CPU=!CPU_FAMILY! ^(!DEV_PLATFORM!^)
    echo Capa=!OS_LAYER!
    echo Android=!DEV_ANDROID!
    echo ROM=!DEV_ROM! ^(!ROM_REGION!^)
    echo Bootloader=!BL_STATUS!
)>>"%LOG_FILE%"

echo Reporte guardado en: logs\detector_xiaomi.log
echo.
pause
exit /b 0

:FASTBOOT_INFO
echo.
echo [2/3] Consultando variables del Bootloader en Fastboot...
echo ----------------------------------------------------------------------------
"%FASTBOOT%" getvar product 2>&1
"%FASTBOOT%" getvar unlocked 2>&1
"%FASTBOOT%" getvar anti 2>&1
echo ----------------------------------------------------------------------------
echo   * Si dice "unlocked: yes" -> Ya esta DESBLOQUEADO.
echo   * Si dice "unlocked: no"  -> Listo para abrir Mi Unlock Oficial.
echo.
pause
exit /b 0
