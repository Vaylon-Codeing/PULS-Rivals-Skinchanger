-- PULSE / RIVALS | Original UI by floppa_Dampfy
-- Discord: floppa_dampfy | v0.1.0 preview
-- This file is a configuration editor, not a skin-changing engine.

local TAB = "PULSE / RIVALS"
local FILE = "rivals_config.lua"
local BACKUP = "pulse_previous_config.txt"
local PREFIX = "pulse_rivals_"
assert(UI and type(UI.AddTab) == "function", "Matcha UI binding is required")
assert(type(readfile) == "function" and type(writefile) == "function" and type(isfile) == "function", "Matcha workspace API is required")

local state = {lines = {}, baseline = nil, ready = false, status = "Initializing", dirty = false}
local sections = {"Skins", "Skin swaps", "Wraps", "Finishers", "Charms", "Skybox", "Lighting", "Sounds"}
local sectionIds = {"skins", "skins", "wraps", "finishers", "charms", "skybox", "lighting", "sounds"}

local function clean(s)
    return tostring(s or ""):match("^%s*(.-)%s*$")
end

local function token(s, name)
    s = clean(s)
    assert(#s > 0 and #s <= 160, name .. " must contain 1-160 characters")
    assert(not s:find("[\r\n|>=]"), name .. " contains a reserved delimiter")
    assert(not s:match("^%-%-") and not s:match("^%["), name .. " cannot start with a comment or header")
    return s
end

local function currentFile()
    if not isfile(FILE) then return nil end
    local raw = readfile(FILE)
    assert(type(raw) == "string", "Cannot read the existing config")
    return raw
end

local function heading(line)
    local name = line:match("^%s*%[([^%]]+)%]%s*$")
    if name then return clean(name):lower() end
end

local function matchKey(line, key, owned)
    if line:match("^%s*%-%-") then return false end
    if owned then
        local w, o = line:match("^%s*([^|]+)|([^>]+)>")
        return w ~= nil and clean(w) == key and clean(o) == owned
    end
    local k = line:match("^%s*([^=]+)=")
    return k ~= nil and clean(k) == key
end

local function reload()
    local raw = currentFile()
    local body = (raw or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    if body:sub(1,3) == string.char(239,187,191) then body = body:sub(4) end
    local lines = {}
    if body ~= "" then
        if body:sub(-1) ~= "\n" then body = body .. "\n" end
        for line in body:gmatch("(.-)\n") do lines[#lines+1] = line end
    end
    state.lines, state.baseline = lines, raw
    state.ready, state.dirty = true, false
    state.status = raw and "Existing config loaded" or "New config"
end

local function guarded(fn)
    return function()
        local ok, err = pcall(fn)
        if not ok then
            state.status = "Error: " .. tostring(err)
            print("[PULSE] " .. state.status)
        end
    end
end

local function edit(section, key, owned, value)
    assert(state.ready, "Reload the configuration first")
    local result, active, inserted, pos = {}, "skins", false, nil
    local row = nil
    if value then
        if owned then row = key .. "|" .. owned .. ">" .. value
        else row = key .. "=" .. value end
    end
    for _, line in ipairs(state.lines) do
        local h = heading(line)
        if h then active = h end
        if not h and active == section and matchKey(line, key, owned) then
            if row and not inserted then result[#result+1] = row; inserted = true end
        else
            result[#result+1] = line
        end
        if active == section then pos = #result + 1 end
    end
    if row and not inserted then
        if pos then
            table.insert(result, pos, row)
        elseif section == "skins" then
            table.insert(result, 1, row)
        else
            result[#result+1] = "[" .. section .. "]"
            result[#result+1] = row
        end
    end
    state.lines = result
    state.dirty = true
    state.status = row and "Mapping staged; save when ready" or "Mapping removed from draft"
end

local function save()
    assert(state.ready, "Reload the configuration first")
    local actual = currentFile()
    assert(actual == state.baseline, "Config changed externally; reload before saving")
    if not state.dirty then state.status = "No pending changes"; return end
    local body = table.concat(state.lines, "\n")
    if #state.lines > 0 then body = body .. "\n" end
    if actual ~= nil and actual ~= body then
        writefile(BACKUP, actual)
        assert(readfile(BACKUP) == actual, "Backup verification failed")
    end
    writefile(FILE, body)
    assert(readfile(FILE) == body, "Save verification failed")
    state.baseline, state.dirty = body, false
    state.status = "Config saved. Apply with your separate compatible engine."
end

local function value(id)
    return UI.GetValue(PREFIX .. id)
end

local function stage(remove)
    local index = tonumber(value("section")) or 0
    local section = sectionIds[index+1]
    assert(section, "Select a valid category")
    local key = token(value("source"), "Source")
    local owned = index == 1 and token(value("owned"), "Owned skin") or nil
    local target = not remove and token(value("target"), "Target") or nil
    edit(section, key, owned, target)
end

guarded(reload)()
pcall(function() UI.RemoveTab(TAB) end)

UI.AddTab(TAB, function(tab)
    local editPanel = tab:Section("PULSE | Loadout editor", "Left")
    editPanel:Text("RIVALS / COSMETICS")
    editPanel:Spacing()
    editPanel:Combo(PREFIX .. "section", "Category", sections, 0)
    editPanel:InputText(PREFIX .. "source", "Weapon / source / option key", "")
    if tonumber(value("section")) == 1 then
        editPanel:InputText(PREFIX .. "owned", "Owned skin", "")
    end
    editPanel:InputText(PREFIX .. "target", "Target skin / value", "")
    editPanel:Button("Stage mapping", guarded(function() stage(false) end))
    editPanel:Button("Remove mapping", guarded(function() stage(true) end))
    editPanel:Spacing()
    editPanel:Text("Exact names required. No skin unlocks.")

    local manage = tab:Section("Configuration", "Right")
    manage:Text(state.status)
    manage:Text(state.dirty and "UNSAVED CHANGES" or "No pending edits")
    manage:Text(tostring(#state.lines) .. " config lines")
    manage:Button("Save configuration", guarded(save))
    manage:Button("Reload / discard draft", guarded(reload))
    manage:Button("Print draft to console", guarded(function()
        print("[PULSE] Config preview:\n" .. table.concat(state.lines, "\n"))
    end))
    manage:Spacing()
    manage:Text("PULSE v0.1.0 PREVIEW")
    manage:Text("UI by floppa_Dampfy")
    manage:Text("Discord: floppa_dampfy")
    manage:Text("Engine not included")
end)

print("[PULSE] Open the PULSE / RIVALS tab in Matcha.")
