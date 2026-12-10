-- PULSE / RIVALS | Original theme and layout patch
-- UI customization: floppa_Dampfy | Discord: floppa_dampfy
-- Upstream credits and scope: README.md
-- No third-party source is bundled. The upstream GUI is retrieved at runtime.
-- The upstream engine, notice, diagnostics and controls are not rewritten.
local URL = "https://raw.githubusercontent.com/Martinikaws/RivalsSkinChangerFULLMATCHA/refs/heads/main/gui.lua"

local function run()
    local source = game:HttpGet(URL)
    assert(type(source) == "string" and #source > 10000, "Invalid upstream response")

    local function patch(old, new)
        local a, b = source:find(old, 1, true)
        assert(a and not source:find(old, b + 1, true), "Upstream changed: " .. old)
        source = source:sub(1, a - 1) .. new .. source:sub(b + 1)
    end

    patch([==[local SETTINGS = "rivals_gui_settings.txt"]==], [==[local SETTINGS = "pulse_gui_settings.txt"]==])
    patch([==[local DEFAULT_TOGGLE, DEFAULT_ACCENT = 0xA1, "568cff"]==], [==[local DEFAULT_TOGGLE, DEFAULT_ACCENT = 0xA1, "a78bfa"]==])
    patch([==[state.winW or 840]==], [==[state.winW or 1120]==])
    patch([==[state.winH or 660]==], [==[state.winH or 740]==])
    patch([==[text("Rivals", x + 16]==], [==[text("PULSE", x + 16]==])
    patch([==[textWidth("Rivals ", 16, true)]==], [==[textWidth("PULSE ", 16, true)]==])
    patch([==[text("Skin Changer",]==], [==[text("/ RIVALS",]==])
    patch([==[local win = {w = 840, h = 660}]==], [==[local win = {w = 1120, h = 740}]==])
    patch([==[bg = RGB(15, 16, 21)]==], [==[bg = RGB(10, 10, 15)]==])
    patch([==[bar = RGB(19, 20, 27)]==], [==[bar = RGB(15, 15, 23)]==])
    patch([==[panel = RGB(22, 24, 31)]==], [==[panel = RGB(19, 19, 28)]==])
    patch([==[card = RGB(29, 31, 40)]==], [==[card = RGB(27, 27, 39)]==])
    patch([==[cardHover = RGB(37, 40, 52)]==], [==[cardHover = RGB(44, 35, 67)]==])
    patch([==[line = RGB(44, 47, 60)]==], [==[line = RGB(47, 43, 61)]==])
    patch([==[text = RGB(226, 229, 236)]==], [==[text = RGB(240, 240, 248)]==])
    patch([==[dim = RGB(138, 144, 160)]==], [==[dim = RGB(161, 156, 179)]==])
    patch([==[faint = RGB(90, 96, 112)]==], [==[faint = RGB(112, 106, 133)]==])
    patch([==[local ANIM = {open = 0.3, close = 0.22, slide = 48}]==], [==[local ANIM = {open = 0.24, close = 0.18, slide = 24}]==])

    -- Keep all existing pages, replacing just the window navigation.
    -- Narrow windows retain upstream's horizontal navigation.
    local win = assert(source:find("local function drawWindow(slide)", 1, true))
    local first = assert(source:find("    -- Tabs", win, true))
    local last = assert(source:find("    -- Footer", first, true))
    local compact = source:sub(first, last - 1)
    local wide = [==[
    local sidebarW = 166
    local top = y + 52
    local left = x + 12
    local sideH = h - 102
    rect(left, top, sidebarW, sideH, C.panel, 2, 8)
    text("WORKSPACE", left + 14, top + 15, C.faint, 11, 5, true)
    for i, name in ipairs(TABS) do
        local bx, by = left + 8, top + 42 + (i - 1) * 44
        local bw = sidebarW - 16
        local selected = state.tab == name
        if selected then
            rect(bx, by, bw, 36, C.accentDim, 3, 7)
            rect(bx + 2, by + 7, 3, 22, C.accent, 4, 2)
        elseif over(bx, by, bw, 36) then
            rect(bx, by, bw, 36, C.cardHover, 3, 7)
        end
        text(string.format("%02d", i), bx + 12, by + 11, selected and C.accent or C.faint, 11, 5, true)
        text(name, bx + 38, by + 9, selected and C.text or C.dim, 14, 5, selected)
        if clicked(bx, by, bw, 36) then
            state.tab = name
            focus = nil
        end
    end
    line(left + 12, top + sideH - 54, left + sidebarW - 12, top + sideH - 54, C.line, 3, 1)
    text("PULSE / 0.2", left + 14, top + sideH - 42, C.text, 12, 5, true)
    text("floppa_dampfy", left + 14, top + sideH - 23, C.faint, 11, 5)
    DRAW[state.tab](left + sidebarW + 12, top, w - sidebarW - 36, sideH)
]==]
    source = source:sub(1, first - 1)
        .. "    if w >= 1040 and h >= 550 then\n"
        .. wide .. "\n    else\n" .. compact .. "\n    end\n"
        .. source:sub(last)

    -- PULSE's about page links to repository attribution; preserve support ID.
    local about = assert(source:find("SETTINGS_PAGES[5] = function(x, _, w, cx, cy)", 1, true))
    local ending = assert(source:find("end\nlocal function drawSettings", about, true))
    local page = [==[
SETTINGS_PAGES[5] = function(x, _, w, cx, cy)
    text("PULSE / RIVALS", cx, cy + 14, C.text, 18, 5, true)
    text("Interface customization by floppa_Dampfy", cx, cy + 43, C.dim, 12, 5)
    text("Discord: floppa_dampfy", cx, cy + 64, C.accent, 12, 5)
    text("Upstream credits: GitHub README", cx, cy + 85, C.faint, 12, 5)
    text("github.com/Vaylon-Codeing/PULS-Rivals-Skinchanger", cx, cy + 106, C.faint, 12, 5)
    state.supportId = state.supportId or supportId() or "unavailable"
    text("Upstream support ID: " .. state.supportId, cx, cy + 127, C.dim, 12, 5)
end
]==]
    source = source:sub(1, about - 1) .. page .. source:sub(ending + 4)

    local compiled, err = loadstring(source)
    assert(type(compiled) == "function", "Compilation failed: " .. tostring(err))
    print("[PULSE] Starting customized upstream GUI")
    compiled()
end

local ok, err = pcall(run)
if not ok then
    print("[PULSE] Launch failed: " .. tostring(err))
    print("[PULSE] No fallback is executed automatically.")
end
