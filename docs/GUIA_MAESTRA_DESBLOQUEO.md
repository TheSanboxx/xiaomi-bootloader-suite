# Guía Maestra: Cómo Desbloquear el Bootloader en Cualquier Xiaomi (MIUI y HyperOS)

Esta guía cubre el proceso completo desde cero para **Xiaomi, Redmi y POCO**, diferenciando **Snapdragon vs. MediaTek** y **MIUI vs. HyperOS**.

---

## Paso 0: Haz copia de seguridad y identifica tu equipo
> **ADVERTENCIA:** Desbloquear el bootloader **borra todos los datos** del teléfono (fotos, apps, archivos). Haz respaldo antes de empezar.

### ¿No sabes qué procesador o versión tienes?
1. **Automático (recomendado):** Ejecuta `INICIAR_TOOLKIT.bat` → Opción **1 (Detector Automático)**. Te dirá al instante tu modelo, codename, si es **Snapdragon** o **MediaTek**, si corre **MIUI** o **HyperOS**, la región de tu ROM y si el bootloader está bloqueado.
2. **Sin PC:** Ve a **Ajustes → Acerca del teléfono → Todas las especificaciones** y revisa el campo **CPU** (`Qualcomm Snapdragon` vs `MediaTek Helio / Dimensity`) y la versión de **MIUI / HyperOS**.

---

## Paso 1: Preparar el teléfono (Obligatorio en TODOS los Xiaomi)
1. **Activar Opciones de desarrollador:**
   - Ve a **Ajustes → Acerca del teléfono**.
   - Toca **7 veces seguidas** en **Versión de MIUI** o **Versión de OS (HyperOS)** hasta ver *"¡Ya eres programador!"*.
2. **Activar Desbloqueo OEM y Depuración USB:**
   - Ve a **Ajustes → Ajustes adicionales → Opciones de desarrollador**.
   - Activa **Desbloqueo OEM** (*OEM Unlocking*).
   - Activa **Depuración USB** (*USB Debugging*).
3. **Vincular tu Cuenta Mi (para el método oficial):**
   - **Desactiva el Wi-Fi** y activa los **Datos Móviles** (con SIM insertada).
   - Dentro de *Opciones de desarrollador*, entra a **Estado de Mi Unlock** (*Mi Unlock status*).
   - Pulsa **Aceptar** y luego **Agregar cuenta y dispositivo**. Debe aparecer: *"Agregado con éxito"*.

---

## Paso 2: Elige tu ruta según Procesador y Sistema

### Ruta A — Snapdragon (TODOS) y MediaTek modernos / HyperOS (Método Oficial)
> Aplica a todos los **Snapdragon** (POCO, Redmi Note, Xiaomi gama media y gama alta) y a todos los **MediaTek con HyperOS** o con BROM parcheado.

1. **Solo si tienes HyperOS:**
   - Instala y abre la app oficial **Xiaomi Community** (región **Global**).
   - Tu cuenta Mi debe tener **más de 30 días de antigüedad**.
   - Ve a **Yo (Me) → Desbloquear bootloader (Unlock bootloader)** y solicita el permiso (el cupo diario se reinicia a medianoche hora de Beijing, 00:00 GMT+8).
2. **Instalar drivers en el PC:**
   - Ejecuta `INICIAR_TOOLKIT.bat` → Opción **2 (`1_Instalar_Drivers_Xiaomi.bat`)** y reinicia el PC si es tu primera vez.
3. **Entrar en modo Fastboot:**
   - Usa la Opción **3 (`2_Verificar_y_Entrar_Fastboot.bat`)**, o apaga el equipo y mantén **Volumen Abajo + Encendido** hasta ver el logo de **FASTBOOT**.
4. **Desbloquear con Mi Unlock Oficial:**
   - Usa la Opción **4 (`3_Abrir_Mi_Unlock.bat`)**, inicia sesión con la **misma Cuenta Mi** y pulsa **Unlock**.
   - **Sobre el tiempo de espera:** Los servidores de Xiaomi asignan el tiempo de espera (habitualmente 72 h o 168 h / 7 días; algunos dispositivos o cuentas elegibles pueden recibir menor espera). Si aparece un contador, **NO cierres sesión en tu Cuenta Mi** ni vuelvas a pulsar *Agregar cuenta y dispositivo* hasta que llegue a cero.

### Ruta B — MediaTek compatibles con BROM (MTKClient)
> Aplica únicamente a modelos **MediaTek con acceso BROM abierto** (por ejemplo: Redmi 9, Redmi Note 8 Pro, Redmi Note 9, algunos Helio G80/G85/G95 en MIUI). Si tu equipo tiene **HyperOS** o seguridad BROM actualizada, usa la **Ruta A (Oficial)**.

1. Descarga `Modulo_MediaTek_MTKClient.zip` desde **Releases** y descomprímelo dentro de `mediatek\`.
2. Ejecuta `INICIAR_TOOLKIT.bat` → Opción **5 (`1_Instalar_UsbDk_y_Driver.bat`)** y **reinicia el PC**.
3. Ejecuta Opción **6 (`2_Desbloquear_Bootloader_MTK.bat`)**, apaga el teléfono completamente y conéctalo manteniendo **Volumen Arriba + Volumen Abajo**.
4. Cuando termine con código `0`, desconecta el cable y enciende el equipo.

---

## Solución rápida de errores comunes
- **Windows no detecta el teléfono en Fastboot:** Cambia a un puerto **USB 2.0** (en PCs con procesador AMD Ryzen los puertos USB 3.0 suelen fallar en Fastboot) y vuelve a correr el instalador de drivers como Administrador.
- **Error `Couldn't verify` / `Add account again`:** Activa datos móviles (sin Wi-Fi), cierra y vuelve a iniciar sesión en tu Cuenta Mi y repite *Agregar cuenta y dispositivo*.
- **Error `Application quota limit reached` en HyperOS:** Xiaomi tiene cupo diario global; inténtalo justo a las 00:00 hora de China (GMT+8).
- **ROM China (`CNXM`) en equipos recientes:** Xiaomi exige requisitos adicionales de cuenta China nivel 5 en HyperOS CN; el detector automático te avisará si tu ROM es `CNXM`.
