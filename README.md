# PULSE STUDIO / RIVALS

Original presentation customization for the existing RIVALS skin changer on Matcha LuaVM.

**PULSE interface:** floppa_Dampfy  
**Discord:** floppa_dampfy

## Studio Edition — v0.3.0 (preview)

A distinct graphite-and-mint visual direction: bottom navigation dock, command strip, new branding, redesigned search fields, segmented controls, buttons, list rows, and larger framed collection cards.

The underlying upstream pages and engine are retained. The interface uses an independent settings file; existing cosmetic configuration remains shared. Page internals have not all been rewritten.

## Launcher

Review the code and remote dependencies before executing.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Vaylon-Codeing/PULS-Rivals-Skinchanger/main/loader.lua"))()
```

The loader fetches the upstream GUI and applies original presentation patches at runtime. It does not redistribute the upstream GUI or engine. Required anchors are validated before execution; an upstream update can invalidate them.

## Upstream attribution

The original skin changer and GUI were created by their respective developers, not by PULSE.

- Martini (Martinikaws) — original skin changer.
- mr.vage — main GUI contributor.
- Gain — external UI inspiration, as acknowledged by upstream.
- dantekarati — idea contributor.
- choperr0333 / @Giounis — testers and supporters, as listed upstream.
- WilliamO2025 — incremental apply work adapted from their fork.
- Other contributors and asset authors retain their respective rights.

Original project: https://github.com/Martinikaws/RivalsSkinChangerFULLMATCHA

## Validation and limitations

23 exact source anchors and six replacement regions were checked against the upstream GUI before committing this version. Runtime compilation and execution in Matcha, gameplay compatibility, and visual inspection have not been verified. This is a presentation patch, not an independently implemented skin changer. Feature parity is intended, not guaranteed. Remote code may change without notice. Use only in environments where modifications are permitted.
