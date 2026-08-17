[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("Factory", "Update")]
    [string]$Mode,

    [Parameter(Mandatory = $false)]
    [string]$Port
)

$ErrorActionPreference = "Stop"

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$firmwareDir = Join-Path $repoRoot "firmware"

if ($Mode -eq "Factory") {
    $firmwarePath = Join-Path $firmwareDir "BLE-Scout_v1.0.0_factory.bin"
    $expectedHash = "DFD14E74A27CA0483D1098F51BEB69C003F35CDA0F2F4970827742FD0D34264E"
    $offset = "0x0"
}
else {
    $firmwarePath = Join-Path $firmwareDir "BLE-Scout_v1.0.0_update.bin"
    $expectedHash = "8A1B9018733A3363F25CB05065E39F876D098491D030E443558E8B528545917B"
    $offset = "0x10000"
}

if (-not (Test-Path -LiteralPath $firmwarePath)) {
    throw "No se encontró el firmware: $firmwarePath"
}

$actualHash = (Get-FileHash -LiteralPath $firmwarePath -Algorithm SHA256).Hash.ToUpperInvariant()
if ($actualHash -ne $expectedHash) {
    throw "SHA-256 inválido. Esperado: $expectedHash. Obtenido: $actualHash"
}

$python = Get-Command py -ErrorAction SilentlyContinue
if (-not $python) {
    $python = Get-Command python -ErrorAction SilentlyContinue
}
if (-not $python) {
    throw "Python no está instalado o no se encuentra en PATH."
}
$pythonExe = $python.Source

& $pythonExe -m esptool version *> $null
if ($LASTEXITCODE -ne 0) {
    throw "esptool no está instalado. Ejecuta: py -m pip install --upgrade esptool"
}

if ([string]::IsNullOrWhiteSpace($Port)) {
    Write-Host "Puertos serie detectados:" -ForegroundColor Cyan
    $detectedPorts = Get-CimInstance Win32_SerialPort -ErrorAction SilentlyContinue |
        Select-Object DeviceID, Name
    if ($detectedPorts) {
        $detectedPorts | Format-Table -AutoSize
    }
    else {
        Write-Host "No se detectaron puertos automáticamente."
    }
    $Port = Read-Host "Escribe el puerto del T-Dongle-S3, por ejemplo COM5"
}

if ($Port -notmatch '^COM\d+$') {
    throw "Puerto no válido: $Port"
}

Write-Host "Firmware verificado: $actualHash" -ForegroundColor Green
Write-Host "Modo: $Mode | Puerto: $Port | Offset: $offset" -ForegroundColor Cyan

if ($Mode -eq "Factory") {
    Write-Warning "El modo Factory borrará la flash interna del T-Dongle-S3."
    & $pythonExe -m esptool --chip esp32s3 --port $Port erase-flash
    if ($LASTEXITCODE -ne 0) {
        throw "No fue posible borrar la flash."
    }
}

& $pythonExe -m esptool --chip esp32s3 --port $Port --baud 460800 write-flash $offset $firmwarePath
if ($LASTEXITCODE -ne 0) {
    throw "El flasheo no terminó correctamente."
}

Write-Host ""
Write-Host "BLE Scout fue instalado correctamente." -ForegroundColor Green
Write-Host "Desconecta el dongle, inserta la microSD con autorun.ds y vuelve a conectarlo."
