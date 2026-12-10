# PULSE / RIVALS — Obsidian Edition

**Interface customization:** floppa_Dampfy  
**Discord:** floppa_dampfy

## v0.4.0 preview

Original graphite/silver visual theme, subtle real 3840 × 2160 procedural PNG material, resolution-aware Drawing scaling (1× to 2× at launch), slim icon navigation, animated hover states and page transitions, minimalist controls, and freestanding catalog previews. The texture is stored as base64 and decoded locally; a dark fallback remains if it cannot load. Existing catalog images are supplied upstream and are not necessarily 4K. The separate v4 UI settings file initializes the new visual defaults without changing the existing cosmetic configuration.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Vaylon-Codeing/PULS-Rivals-Skinchanger/main/loader.lua"))()
```

## Upstream attribution

PULSE authors only the presentation modifications. The existing GUI pages and engine are fetched from the original project at runtime; they are not authored by PULSE or redistributed here.

- Martini (Martinikaws) — original skin changer.
- mr.vage — main GUI contributor.
- Gain — external UI inspiration, as acknowledged by upstream.
- dantekarati — idea contributor.
- choperr0333 / @Giounis — testers and supporters, as listed upstream.
- WilliamO2025 — incremental apply work adapted from their fork.
- Other contributors and asset authors retain their respective rights.

Original project: https://github.com/Martinikaws/RivalsSkinChangerFULLMATCHA

## Validation and limitations

34 exact source anchors and six replacement regions were checked against the upstream source. The PNG was verified by lossless decompression of its generated pixel data. Matcha runtime compilation, actual appearance, texture decode support, frame rate, and feature compatibility have not been tested. DPI is selected on launch; reload after changing screen resolution. The loader depends on upstream code and can break when it changes. Review remote dependencies before execution and use only where modifications are permitted.
