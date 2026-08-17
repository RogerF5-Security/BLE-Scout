# Operación e interpretación

## Secuencia automática

Al energizar el dispositivo:

1. Espera 2.5 segundos.
2. Enciende el LED azul.
3. Apaga temporalmente Wi-Fi.
4. Inicia la captura de anuncios BLE.
5. Actualiza pantalla, radar y contador durante 45 segundos.
6. Detiene la captura y escribe CSV/HTML en la microSD.
7. Reactiva Wi-Fi y enciende el LED verde.
8. Muestra <code>BLE DONE / SD SAVED</code>.
9. Espera una acción del botón.

## Controles

Ambas acciones usan el **único botón trasero/BOOT (GPIO 0)**, situado en la
cara de la PCB. La cara frontal de la pantalla no tiene botón. El firmware lo
lee como activo en bajo.

- **Pulsación corta del botón trasero:** reinicia inmediatamente el flujo BLE.
- **Pulsación larga del botón trasero:** inventario de puntos de acceso Wi-Fi 2.4 GHz durante
  20 segundos; guarda la lista en la microSD y vuelve al flujo BLE tras la
  siguiente interacción.

Mantener este botón presionado mientras se conecta el USB es una acción
distinta: pone el ESP32-S3 en modo de flasheo. Para iniciar una auditoría normal,
se conecta el dongle sin mantenerlo presionado.

## Dashboard

Conectarse a <code>iPhone14</code> con la clave <code>password</code> y abrir:

- Dashboard: <http://4.3.2.1:8080/>
- Dashboard directo: <http://4.3.2.1:8080/ble.html?v=2>
- Interfaz avanzada: <http://4.3.2.1:8080/advanced.html>

El dashboard muestra:

- Estado del script.
- Dispositivos BLE únicos de la última sesión.
- Errores.
- Memoria utilizada.
- Reportes existentes en la microSD.
- Descarga directa HTML/CSV.

El estado <code>Running</code> después de completar el escaneo significa que
el payload está esperando la siguiente pulsación; no indica que el escaneo BLE
siga capturando.

## Contenido de los reportes

| Campo | Descripción |
|---|---|
| <code>mac</code> | Dirección anunciada por el dispositivo |
| <code>name</code> | Nombre BLE, si fue publicado |
| <code>best_rssi_dbm</code> | Señal más fuerte observada |
| <code>first_seen_ms</code> | Primera observación desde el inicio |
| <code>last_seen_ms</code> | Última observación desde el inicio |
| <code>sightings</code> | Cantidad de anuncios observados |
| <code>service_uuid</code> | UUID de servicio anunciado |
| <code>manufacturer_data_hex</code> | Datos de fabricante en hexadecimal |

## Lectura práctica del RSSI

| RSSI aproximado | Interpretación orientativa |
|---:|---|
| -30 a -50 dBm | Muy cercano o señal muy fuerte |
| -51 a -67 dBm | Cercano |
| -68 a -80 dBm | Alcance medio |
| Menor de -80 dBm | Lejano, obstruido o débil |

El RSSI cambia por orientación, paredes, cuerpo humano, potencia del emisor e
interferencia. Sirve para ordenar y comparar observaciones, no para calcular
distancia exacta.

## Límites técnicos

- Máximo de 128 registros BLE únicos por sesión.
- Solo anuncios BLE; no realiza pairing, conexión GATT ni descifrado.
- Muchos sistemas usan direcciones BLE privadas y rotatorias.
- Un equipo puede aparecer con distintas MAC en momentos diferentes.
- El radar representa actividad y progreso; no calcula ángulo, rumbo o
  coordenadas.
- El inventario Wi-Fi cubre 2.4 GHz; el ESP32-S3 no escanea 5 GHz.
- El punto de acceso web se apaga durante el escaneo BLE y regresa al terminar.

## Conservación de evidencias

Los nombres incrementales evitan sobrescribir sesiones anteriores. Para una
auditoría:

1. Registrar fecha, hora y ubicación de la prueba.
2. Descargar tanto HTML como CSV.
3. Calcular SHA-256 de los archivos conservados.
4. Correlacionar por nombre, UUID, fabricante y patrón temporal; no asumir que
   una MAC rotatoria identifica permanentemente al mismo equipo.
