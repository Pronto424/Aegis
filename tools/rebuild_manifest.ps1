param(
  [Parameter(Mandatory=$true)][string]$VaultPath
)

$out = Join-Path $VaultPath "MANIFEST_BOOTPACKS_SHA256.csv"
Get-ChildItem -Path $VaultPath -Recurse -File |
  Where-Object { $_.FullName -ne $out } |
  ForEach-Object {
    [pscustomobject]@{ Path = $_.FullName; SHA256 = (Get-FileHash -Algorithm SHA256 -Path $_.FullName).Hash }
  } |
  Export-Csv -NoTypeInformation -Path $out -Force

Write-Host "Manifest rebuilt: $out"
