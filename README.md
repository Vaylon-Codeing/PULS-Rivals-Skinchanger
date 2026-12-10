# PULSE / RIVALS

A custom interface theme and responsive layout for the existing RIVALS skin changer on Matcha LuaVM.

**PULSE UI customization:** floppa_Dampfy  
**Discord:** floppa_dampfy

## Version 0.2.0 — preview

- Dark graphite palette and violet accent
- PULSE branding and redesigned About page
- Vertical navigation on wide windows; compact navigation on smaller windows
- Independent UI settings, shared upstream cosmetic configuration
- Existing upstream pages and engine logic are retained rather than reimplemented

## Launcher

Review the source and its dependencies before execution.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Vaylon-Codeing/PULS-Rivals-Skinchanger/main/loader.lua"))()
```

The launcher retrieves the upstream GUI at runtime and applies targeted presentation changes in memory. It does not host a copy of the upstream GUI or engine. The original source, notice, and engine remain independent of PULSE. If a required source anchor changes, the launcher stops with an error instead of silently running a partially patched interface.

## Upstream credits

The original skin changer and GUI are not authored by PULSE. Credit remains with their respective developers and contributors.

- Martini (Martinikaws) — original skin changer.
- mr.vage — main GUI contributor.
- Gain — external UI inspiration, as acknowledged by the upstream GUI.
- dantekarati — idea contributor.
- choperr0333 / @Giounis — testers and supporters, as listed upstream.
- WilliamO2025 — incremental apply work adapted from their fork, as documented upstream.
- Other contributors and asset authors retain their respective rights.

Original project: https://github.com/Martinikaws/RivalsSkinChangerFULLMATCHA

## Compatibility and security

The source anchors were checked against the upstream GUI when this preview was prepared. Matcha runtime and RIVALS gameplay tests have not been performed. Feature parity is intended, not verified. Upstream updates can break the launcher; remote code can change without notice. Use only in environments where the relevant modifications are permitted.

PULSE publishes its own presentation patch only; no permission to redistribute upstream source is claimed.
