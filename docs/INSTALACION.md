# Instalación paso a paso

## 1. Material necesario

- LILYGO T-Dongle-S3 **con pantalla**.
- Cable o puerto USB de datos.
- Tarjeta microSD recomendada de 8 a 32 GB.
- Windows 10/11, Linux o macOS.
- Python 3 para utilizar <code>esptool</code>.

La microSD debe tener una sola partición MBR en FAT32. No usar exFAT o NTFS.

## 2. Elegir el binario

### Instalación limpia

Usar <code>BLE-Scout_v1.0.0_factory.bin</code>. Contiene bootloader, tabla de
particiones, boot_app0 y la aplicación combinados. Se escribe en
<code>0x0</code>.

### Actualización de USB Army Knife

Usar <code>BLE-Scout_v1.0.0_update.bin</code>. Contiene solamente la aplicación
y se escribe en <code>0x10000</code>. Esta opción conserva el bootloader, la
tabla de particiones y las preferencias NVS existentes.

## 3. Preparar la microSD

1. Extraer la microSD del dongle.
2. Formatearla como **FAT32**, una sola partición.
3. Descargar [autorun.ds](../sd/autorun.ds).
4. Copiar <code>autorun.ds</code> en la raíz de la tarjeta, no dentro de una
   carpeta.
5. Expulsar la tarjeta de forma segura e insertarla en el dongle.

Los reportes se guardarán en esa misma tarjeta.

## 4. Verificar la descarga

En PowerShell, desde la carpeta del firmware:

~~~powershell
Get-FileHash .\BLE-Scout_v1.0.0_factory.bin -Algorithm SHA256
Get-FileHash .\BLE-Scout_v1.0.0_update.bin -Algorithm SHA256
~~~

Los valores correctos están en
[firmware/SHA256SUMS.txt](../firmware/SHA256SUMS.txt).

También puede usarse:

~~~powershell
.\tools\verify_firmware.ps1
~~~

## 5. Instalar esptool

### Windows

~~~powershell
py -m pip install --upgrade esptool
~~~

### Linux o macOS

~~~bash
python3 -m pip install --upgrade esptool
~~~

## 6. Entrar al modo de flasheo

1. Desconectar el T-Dongle-S3.
2. Mantener presionado el **único botón trasero/BOOT**, visible en la cara de
   la PCB. La cara de la pantalla no tiene botón.
3. Conectarlo al USB sin soltar el botón.
4. Esperar aproximadamente dos segundos y soltarlo.
5. Identificar el puerto serie.

En Windows puede verse en Administrador de dispositivos → Puertos (COM y
LPT), o con:

~~~powershell
Get-CimInstance Win32_SerialPort | Select-Object DeviceID,Name
~~~

## 7. Flashear

### Método guiado para Windows

Desde la raíz del repositorio:

Instalación limpia:

~~~powershell
powershell -ExecutionPolicy Bypass -File .\tools\flash_windows.ps1 -Mode Factory -Port COM5
~~~

Actualización:

~~~powershell
powershell -ExecutionPolicy Bypass -File .\tools\flash_windows.ps1 -Mode Update -Port COM5
~~~

Cambiar <code>COM5</code> por el puerto real.

### Método manual: instalación limpia

Este procedimiento borra la flash interna. No borra la microSD.

~~~powershell
py -m esptool --chip esp32s3 --port COM5 erase-flash
py -m esptool --chip esp32s3 --port COM5 --baud 460800 write-flash 0x0 .\firmware\BLE-Scout_v1.0.0_factory.bin
~~~

### Método manual: actualización

No ejecutar <code>erase-flash</code> en este modo.

~~~powershell
py -m esptool --chip esp32s3 --port COM5 --baud 460800 write-flash 0x10000 .\firmware\BLE-Scout_v1.0.0_update.bin
~~~

En Linux/macOS se usan los mismos parámetros con <code>python3</code> y un
puerto como <code>/dev/ttyACM0</code> o <code>/dev/cu.usbmodem*</code>.

## 8. Primer arranque

1. Desconectar el dongle al terminar el flasheo.
2. Confirmar que la microSD con <code>autorun.ds</code> está insertada.
3. Conectarlo nuevamente sin presionar el botón trasero/BOOT.
4. Esperar el escaneo BLE de 45 segundos.
5. Confirmar en pantalla:

~~~text
BLE DONE
UNIQUE
<cantidad>
SD SAVED
~~~

6. Conectarse al Wi-Fi <code>iPhone14</code>, clave
   <code>password</code>.
7. Abrir <http://4.3.2.1:8080/>.

## Problemas frecuentes

### No aparece el puerto COM

- Probar otro puerto USB o cable de datos.
- Repetir la secuencia manteniendo presionado el botón trasero/BOOT al
  conectar.
- Revisar el Administrador de dispositivos.
- Cerrar monitores serie que estén usando el puerto.

### La pantalla indica “Valid SD not found”

- Formatear nuevamente como FAT32/MBR.
- Usar una sola partición.
- Probar una microSD de 8 a 32 GB.
- Confirmar que está completamente insertada antes de energizar el equipo.

### El punto de acceso desaparece durante el escaneo

Es el comportamiento esperado. BLE Scout apaga Wi-Fi mientras usa la radio
para BLE y vuelve a levantarlo al terminar el escaneo.

### El navegador queda en blanco

- Escribir <code>http://</code>, no <code>https://</code>.
- Abrir <http://4.3.2.1:8080/ble.html?v=2>.
- Desactivar temporalmente VPN o DNS privado.
- Olvidar y reconectar la red <code>iPhone14</code>.
- Esperar a que la pantalla muestre <code>SD SAVED</code>.

### Windows muestra acceso denegado a la unidad de la SD

El firmware opera normalmente en modo USB Serial; la microSD no tiene que
montarse como unidad de Windows. Los reportes se descargan desde el dashboard o
se leen retirando la tarjeta con el dongle apagado.
