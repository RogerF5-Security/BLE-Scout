# Infografías y evidencia visual

## Hardware LILYGO T-Dongle-S3

![Infografía técnica del LILYGO T-Dongle-S3](images/lilygo-t-dongle-s3-hardware-infographic.png)

La lámina identifica los componentes utilizados por BLE Scout:

- ESP32-S3.
- Pantalla TFT 160 × 80.
- Puerto USB-A.
- Único botón trasero/BOOT en GPIO 0; la cara de la pantalla no tiene botón.
- microSD interna.
- Radio BLE y Wi-Fi 2.4 GHz.

## Flujo BLE Scout

![Flujo de operación de BLE Scout](images/ble-scout-workflow-infographic.png)

El flujo resume la operación autónoma:

1. Conectar el dongle.
2. Escanear anuncios BLE durante 45 segundos.
3. Guardar reportes CSV y HTML en la microSD.
4. Abrir el panel local en <http://4.3.2.1:8080/>.

El recuadro inferior muestra el reverso del dongle: la pulsación corta y la
pulsación larga se realizan sobre ese botón trasero, no sobre la pantalla.

## Evidencia física

### Radar en la pantalla

![BLE Scout funcionando en el dongle real](images/device-radar.png)

### Dashboard móvil

![Dashboard BLE Scout](images/dashboard-mobile.png)

### Reporte HTML

![Reporte HTML BLE Scout](images/report-html-mobile.png)

Las dos infografías son material técnico del proyecto basado en la unidad real
validada. No son diagramas oficiales del fabricante LILYGO.
