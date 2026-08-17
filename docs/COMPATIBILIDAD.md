# Compatibilidad

## Binarios publicados

Los binarios de la versión 1.0.0 están construidos y validados únicamente para
el **LILYGO T-Dongle-S3 con pantalla**.

Configuración de compilación:

| Componente | Configuración |
|---|---|
| SoC | ESP32-S3 |
| Flash física | 16 MB |
| Particionado usado | USB Army Knife <code>default_8MB.csv</code> |
| Pantalla | TFT 160 × 80 |
| Almacenamiento | microSD por SD_MMC |
| Botón trasero/BOOT | GPIO 0, activo en bajo |
| LED | APA102, datos GPIO 40, reloj GPIO 39 |
| Bluetooth | BLE mediante NimBLE |
| Wi-Fi | 2.4 GHz |

## Matriz

| Dispositivo | Binario publicado | Código adaptable | Estado |
|---|---:|---:|---|
| LILYGO T-Dongle-S3 con pantalla | Sí | Sí | Validado físicamente |
| LILYGO T-Dongle-S3 sin pantalla | No | Sí | No validado |
| Pocket Dongle S3 | No | Sí | Requiere pines y build propios |
| Waveshare ESP32-S3-GEEK | No | Sí | Requiere adaptación de pantalla/SD |
| T-Watch S3 | No | Sí | Requiere UI y almacenamiento propios |
| M5Stack AtomS3U | No | Parcial | Sin pantalla ni microSD |
| ESP32-S2 | No | No para BLE | El ESP32-S2 no integra Bluetooth |
| RP2040 | No | No para BLE | No ejecuta ESP32 Marauder/NimBLE |

No flashear el archivo precompilado en otro modelo aunque también utilice
ESP32-S3. Los pines, pantalla y esquema de almacenamiento pueden ser
diferentes.

## microSD

Configuración recomendada:

- 8 a 32 GB.
- FAT32.
- Tabla MBR.
- Una sola partición.
- <code>autorun.ds</code> en la raíz.

La capacidad real necesaria es pequeña; el límite recomendado busca máxima
compatibilidad con la implementación SD_MMC.
