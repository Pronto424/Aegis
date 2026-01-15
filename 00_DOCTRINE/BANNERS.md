# Archon Control Banner (Canonical)

> **Status:** Authoritative spec for banners used across all identities.
> **Rule:** Missing/ambiguous banners = **hard stop**. Artifacts win over memory.

## Canonical Banner Block

Copy this header to the top of any command, doctrine, artifact, or handoff:

```
[ARCHON]
BANNER: <SAVE | FREEZE | DOCTRINE | ARTIFACT | NOTE | DEPRECATED>
SCOPE: <global | identity:<name> | project:<name> | artifact:<name>>
TARGET: <repo:<name> | identity:<name> | file:<path> | zip:<name> | doctrine:<name>>
STATUS: <active | frozen | superseded>
AUTHORITATIVE: <yes | no>
NOTES: <one-line intent, no prose>
[/ARCHON]
```

## Semantics

- **SAVE**: Must be committed/pushed to the appropriate GitHub repo.
- **FREEZE**: Immutable until explicitly unfrozen (requires explicit banner changing status).
- **DOCTRINE**: Overrides project-local logic. Conflicts resolve in favor of doctrine.
- **ARTIFACT**: File/ZIP is subject to validation & hygiene gate before save.
- **NOTE**: Reference only; not binding.
- **DEPRECATED**: Preserved; non-authoritative.

## Enforcement Rules

- If `BANNER`, `SCOPE`, or `TARGET` is missing → **halt**.
- If `AUTHORITATIVE: yes` and content conflicts elsewhere → this wins unless superseded.
- If `FREEZE` content is targeted by a spread/sync step → refuse unless explicit override.
