# Operator Commands (Common)

## Bannered Save (commit-safe)
```
[ARCHON]
BANNER: SAVE
SCOPE: identity:Archon
TARGET: repo:Archon
STATUS: active
AUTHORITATIVE: yes
NOTES: Commit updated doctrine/tools
[/ARCHON]
```

## Git loop
```powershell
git status
git add -A
git commit -m "Message"
git push
```

## Spread (from Archon)
```powershell
.\tools\sync_shared_doctrine.ps1
.\tools\sync_shared_doctrine.ps1 -Commit
```

## Harvest Export
```powershell
.\tools\harvest_identities_plus.ps1 -ExportFiles -ZipExport
```
