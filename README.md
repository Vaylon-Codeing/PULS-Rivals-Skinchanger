# PULSE / RIVALS

Original PULSE interface prototype for Matcha LuaVM.

**UI author & maintainer:** floppa_Dampfy  
**Discord:** floppa_dampfy

## Status: 0.1.0 preview

This release provides a native Matcha menu with independent configuration editing, skin and cosmetic mapping, skin swaps, visual and audio options, backup and reload actions. Names and values must be entered manually. It does not contain a skin-changing engine, image catalog, or an automated unlock system.

## Launch

Inspect `loader.lua` before running it. The launcher registers the PULSE tab in Matcha, using the documented UI binding API.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Vaylon-Codeing/PULS-Rivals-Skinchanger/main/loader.lua"))()
```

Open the PULSE / RIVALS tab. Stage your cosmetic mapping, then save the configuration. The preview does not apply changes to the game itself.

## Interoperability

PULSE can read and write the text-based `rivals_config.lua` format used by Martini's separate RIVALS changer. Existing unknown sections and unrelated lines are preserved. A verified backup is created before overwriting an existing file. PULSE does not download, ship, execute, or claim authorship of that third-party engine. Any independently obtained compatible engine must be handled under its own terms.

Reference: https://github.com/Martinikaws/RivalsSkinChangerFULLMATCHA

Matcha UI reference: https://huoadf.github.io/matcha-docs/ui-binding/

## Verification

This is an untested preview for the documented Matcha UI API. It has not been run in Matcha or RIVALS. Do not treat it as a feature-complete replacement for the existing changer.
