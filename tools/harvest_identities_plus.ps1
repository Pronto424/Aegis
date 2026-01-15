param(
  [switch]$ZipExport
)

# AEGIS: simple self-export bootpack zip creator (repo-root -> zip)
$root = Resolve-Path "."
$ts = Get-Date -Format "yyyyMMdd_HHmmss"
$zip = Join-Path $root ("_aegis_export_" + $ts + ".zip")

if (Test-Path $zip) { Remove-Item -Force $zip }

Compress-Archive -Path (Join-Path $root "*") -DestinationPath $zip -Force
Write-Host "Created export zip: $zip"
