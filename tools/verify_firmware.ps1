$ErrorActionPreference = "Stop"

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$checks = @(
    @{
        File = Join-Path $repoRoot "firmware\BLE-Scout_v1.0.0_factory.bin"
        Hash = "DFD14E74A27CA0483D1098F51BEB69C003F35CDA0F2F4970827742FD0D34264E"
    },
    @{
        File = Join-Path $repoRoot "firmware\BLE-Scout_v1.0.0_update.bin"
        Hash = "8A1B9018733A3363F25CB05065E39F876D098491D030E443558E8B528545917B"
    }
)

$failed = $false
foreach ($check in $checks) {
    if (-not (Test-Path -LiteralPath $check.File)) {
        Write-Host "FALTA: $($check.File)" -ForegroundColor Red
        $failed = $true
        continue
    }

    $actual = (Get-FileHash -LiteralPath $check.File -Algorithm SHA256).Hash.ToUpperInvariant()
    if ($actual -eq $check.Hash) {
        Write-Host "OK: $(Split-Path -Leaf $check.File)" -ForegroundColor Green
    }
    else {
        Write-Host "ERROR: $(Split-Path -Leaf $check.File)" -ForegroundColor Red
        Write-Host "Esperado: $($check.Hash)"
        Write-Host "Obtenido: $actual"
        $failed = $true
    }
}

if ($failed) {
    exit 1
}

Write-Host "Todos los binarios son íntegros." -ForegroundColor Green
