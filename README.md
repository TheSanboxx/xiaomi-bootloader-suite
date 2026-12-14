<div align="center">

# 📱 XIAOMI BOOTLOADER SUITE v2.0

### Guía Maestra y Asistente Modular para Xiaomi, Redmi y POCO (Snapdragon • MediaTek • MIUI • HyperOS)

![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11-0078D6?style=for-the-badge&logo=windows)
![Snapdragon](https://img.shields.io/badge/Snapdragon-Oficial%20Mi%20Unlock-10B981?style=for-the-badge)
![MediaTek](https://img.shields.io/badge/MediaTek-Oficial%20%2B%20MTKClient-F59E0B?style=for-the-badge)
![OS](https://img.shields.io/badge/OS-MIUI%20%7C%20HyperOS-38BDF8?style=for-the-badge)

**Detecta automáticamente tu procesador (Snapdragon o MediaTek), capa (MIUI o HyperOS), región de ROM y estado del bootloader — descarga únicamente el módulo que necesita tu equipo.**

[Descargas por Módulo (Releases)](../../releases) • [Guía Maestra Paso a Paso](docs/GUIA_MAESTRA_DESBLOQUEO.md)

</div>

---

## ⚡ ¿Qué descarga necesito para mi Xiaomi?

En la sección **[Releases](../../releases)** tienes paquetes separados para no descargar archivos innecesarios:

| Tu Dispositivo | Qué descargar | Qué incluye |
| :--- | :--- | :--- |
| **No sé qué procesador tengo** | `Xiaomi_Suite_Core_v2.0.zip` + `Modulo_Snapdragon_MiUnlock.zip` | Menú maestro + **Detector Automático** (te dice procesador, MIUI/HyperOS, región y bootloader) + ADB/Fastboot. |
| **Snapdragon (todos) / HyperOS / Gama alta** | `Xiaomi_Suite_Core_v2.0.zip` + `Modulo_Snapdragon_MiUnlock.zip` | Drivers USB oficiales Xiaomi, `platform-tools` (ADB/Fastboot), **Mi Unlock Oficial v7.6.727.43** y scripts automatizados. |
| **MediaTek antiguos compatibles con BROM** *(ej. Redmi 9, Note 8 Pro, Note 9 en MIUI)* | `Xiaomi_Suite_Core_v2.0.zip` + `Modulo_MediaTek_MTKClient.zip` | Drivers **UsbDk x64 + CDC-ACM**, `mtkclient` portable y scripts de desbloqueo/bloqueo seguro. |

> **Nota técnica importante:** En **HyperOS** y modelos MediaTek recientes con BROM parcheado, Xiaomi requiere el flujo oficial (**Xiaomi Community + Mi Unlock Oficial**). Ningún script legítimo puede saltarse el tiempo de espera que asignan los servidores de Xiaomi en esos equipos.

---

## 🧭 Uso en 3 pasos
1. Descarga **`Xiaomi_Suite_Core_v2.0.zip`** y el módulo de tu procesador desde **[Releases](../../releases)** y descomprímelos en la misma carpeta.
2. Ejecuta **`INICIAR_TOOLKIT.bat`** y elige la **Opción 1 (Detector Automático)** para identificar tu Xiaomi y la ruta exacta que debes seguir.
3. Sigue la **[Guía Maestra Paso a Paso](docs/GUIA_MAESTRA_DESBLOQUEO.md)** (activar Opciones de desarrollador, Desbloqueo OEM, Depuración USB, Cuenta Mi / Xiaomi Community y desbloqueo).

---

## 📂 Estructura del repositorio
```text
xiaomi-bootloader-suite/
├── INICIAR_TOOLKIT.bat                # Menú principal interactivo (CMD)
├── core/
│   └── 0_DETECTOR_XIAOMI.bat          # Auto-detector de CPU, MIUI/HyperOS, región y bootloader
├── snapdragon/
│   ├── 1_Instalar_Drivers_Xiaomi.bat  # Instalador automático de drivers USB (Admin)
│   ├── 2_Verificar_y_Entrar_Fastboot.bat
│   └── 3_Abrir_Mi_Unlock.bat
├── mediatek/
│   ├── 1_Instalar_UsbDk_y_Driver.bat  # UsbDk x64 + CDC-ACM (Admin)
│   ├── 2_Desbloquear_Bootloader_MTK.bat
│   └── 3_Bloquear_Bootloader_MTK.bat
└── docs/
    └── GUIA_MAESTRA_DESBLOQUEO.md     # Guía completa desde cero (MIUI, HyperOS y errores)
```

---

## 🏆 Créditos
- **Organización, Detector Automático y Suite**: **SanboxYT ([TheSanboxx](https://github.com/TheSanboxx))**
- **Mi Unlock Tool & Drivers**: Xiaomi Corporation (software oficial)
- **Android Platform-Tools (ADB/Fastboot)**: Google LLC
- **mtkclient**: [bkerler/mtkclient](https://github.com/bkerler/mtkclient)
