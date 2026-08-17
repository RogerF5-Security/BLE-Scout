# Binarios

## BLE-Scout_v1.0.0_factory.bin

Imagen combinada para instalación limpia:

- Bootloader en <code>0x0</code>.
- Tabla de particiones en <code>0x8000</code>.
- Boot App0 en <code>0xe000</code>.
- Aplicación BLE Scout en <code>0x10000</code>.

Flashear el archivo combinado en <code>0x0</code>.

## BLE-Scout_v1.0.0_update.bin

Imagen de aplicación para actualizar un equipo que ya tiene una instalación
válida de USB Army Knife. Flashear en <code>0x10000</code> sin borrar la flash.

Verificar ambos archivos con [SHA256SUMS.txt](SHA256SUMS.txt).
