# Construcción desde código

Este repositorio publica un overlay reproducible sobre USB Army Knife.

## Base exacta

- Repositorio: <https://github.com/i-am-shodan/USBArmyKnife>
- Commit:
  <code>59db1bab0ce06497023118211a4c073ec6f36453</code>
- Entorno PlatformIO: <code>LILYGO-T-Dongle-S3</code>

## Preparación

Instalar Git, Python y PlatformIO:

~~~powershell
py -m pip install --upgrade platformio
~~~

Desde la raíz de BLE-Scout:

~~~powershell
git clone https://github.com/i-am-shodan/USBArmyKnife.git USBArmyKnife-BLE-Scout
git -C .\USBArmyKnife-BLE-Scout checkout 59db1bab0ce06497023118211a4c073ec6f36453
Copy-Item -Path .\source\overlay\* -Destination .\USBArmyKnife-BLE-Scout -Recurse -Force
Copy-Item -LiteralPath .\sd\autorun.ds -Destination .\USBArmyKnife-BLE-Scout\data\autorun.ds -Force
Set-Location .\USBArmyKnife-BLE-Scout
pio run --environment LILYGO-T-Dongle-S3
~~~

La aplicación resultante estará en:

~~~text
.pio/build/LILYGO-T-Dongle-S3/firmware.bin
~~~

Ese archivo es equivalente al binario <code>update</code> y se escribe en
<code>0x10000</code>.

## Generar una imagen factory

La imagen completa combina:

| Dirección | Componente |
|---:|---|
| <code>0x0</code> | <code>bootloader.bin</code> |
| <code>0x8000</code> | <code>partitions.bin</code> |
| <code>0xe000</code> | <code>boot_app0.bin</code> |
| <code>0x10000</code> | <code>firmware.bin</code> |

Ejemplo con esptool:

~~~powershell
py -m esptool --chip esp32s3 merge-bin -o BLE-Scout_factory.bin --flash-mode dio --flash-freq 80m --flash-size 8MB 0x0 .\.pio\build\LILYGO-T-Dongle-S3\bootloader.bin 0x8000 .\.pio\build\LILYGO-T-Dongle-S3\partitions.bin 0xe000 "$env:USERPROFILE\.platformio\packages\framework-arduinoespressif32\tools\partitions\boot_app0.bin" 0x10000 .\.pio\build\LILYGO-T-Dongle-S3\firmware.bin
~~~

## Modificaciones incluidas

- Captura y deduplicación de anuncios BLE.
- Persistencia CSV/HTML y nombres incrementales.
- Exposición del contador BLE al intérprete DuckyScript.
- Comandos <code>BLE_SCOUT_DISPLAY_STATUS</code> y
  <code>BLE_SCOUT_DISPLAY_COMPLETE</code>.
- Primitivas TFT para círculos, rellenos y líneas.
- Radar nativo sin dependencia de una imagen en la SD.
- Dashboard BLE autocontenido y rutas web ligeras.
- Actualización de caché de almacenamiento después de guardar resultados.
- Inclusión de RSSI en el inventario Wi-Fi.

La carpeta [overlay](overlay) conserva la ruta original de cada archivo para que
pueda revisarse y copiarse directamente sobre el commit base.
