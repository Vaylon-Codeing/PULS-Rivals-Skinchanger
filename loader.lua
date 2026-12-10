-- PULSE STUDIO / RIVALS v0.3.0
-- UI customization: floppa_Dampfy | Discord: floppa_dampfy
-- Upstream attribution: README.md. Only original presentation patches are bundled.
local URL = "https://raw.githubusercontent.com/Martinikaws/RivalsSkinChangerFULLMATCHA/refs/heads/main/gui.lua"

local function launch()
    local source = game:HttpGet(URL)
    assert(type(source) == "string" and #source > 10000, "Invalid upstream response")
    local function patch(a, replacement)
        local first, last = source:find(a, 1, true)
        assert(first and not source:find(a, last + 1, true), "Upstream anchor mismatch: " .. a)
        source = source:sub(1, first - 1) .. replacement .. source:sub(last + 1)
    end
    local function block(a, b, replacement)
        local first, last = source:find(a, 1, true)
        assert(first and not source:find(a, last + 1, true), "Upstream block mismatch: " .. a)
        local nextBlock = assert(source:find(b, last + 1, true), "Upstream block end missing: " .. b)
        source = source:sub(1, first - 1) .. replacement .. source:sub(nextBlock)
    end

    patch([==[local SETTINGS = "rivals_gui_settings.txt"]==], [==[local SETTINGS = "pulse_studio_v3_settings.txt"]==])
    patch([==[local DEFAULT_TOGGLE, DEFAULT_ACCENT = 0xA1, "568cff"]==], [==[local DEFAULT_TOGGLE, DEFAULT_ACCENT = 0xA1, "a7f3d0"]==])
    patch([==[local ACCENTS = {"568cff",]==], [==[local ACCENTS = {"a7f3d0", "568cff",]==])
    patch([==[local win = {w = 840, h = 660}]==], [==[local win = {w = 1140, h = 760}]==])
    patch([==[state.winW or 840]==], [==[state.winW or 1140]==])
    patch([==[state.winH or 660]==], [==[state.winH or 760]==])
    patch([==[local ANIM = {open = 0.3, close = 0.22, slide = 48}]==], [==[local ANIM = {open = 0.20, close = 0.16, slide = 12}]==])
    patch([==[bg = RGB(15, 16, 21)]==], [==[bg = RGB(14, 18, 19)]==])
    patch([==[bar = RGB(19, 20, 27)]==], [==[bar = RGB(23, 31, 31)]==])
    patch([==[panel = RGB(22, 24, 31)]==], [==[panel = RGB(19, 25, 26)]==])
    patch([==[card = RGB(29, 31, 40)]==], [==[card = RGB(33, 43, 43)]==])
    patch([==[cardHover = RGB(37, 40, 52)]==], [==[cardHover = RGB(45, 59, 57)]==])
    patch([==[line = RGB(44, 47, 60)]==], [==[line = RGB(58, 76, 73)]==])
    patch([==[text = RGB(226, 229, 236)]==], [==[text = RGB(237, 247, 241)]==])
    patch([==[dim = RGB(138, 144, 160)]==], [==[dim = RGB(169, 192, 182)]==])
    patch([==[faint = RGB(90, 96, 112)]==], [==[faint = RGB(126, 151, 142)]==])
    patch([==[local TILE_W, TILE_H = 104, 118]==], [==[local TILE_W, TILE_H = 124, 142]==])
    patch([==[text("Weapons", x + 16, y + 14, C.text, 15, 5, true)]==], [==[text("ARMORY / COLLECTION", x + 16, y + 14, C.text, 15, 5, true)]==])
    patch([==[rect(tx, ty, TILE_W, TILE_H, hot and C.cardHover or C.card, 3, 6)]==], [==[rect(tx, ty, TILE_W, TILE_H, hot and C.cardHover or C.card, 3, 3)
                rect(tx + 5, ty + 5, TILE_W - 10, TILE_H - 37, C.bg, 3, 3)
                rect(tx + 5, ty + TILE_H - 30, TILE_W - 10, 25, sel and C.accentDim or C.panel, 4, 3)]==])
    patch([==[if sel then border(tx, ty, TILE_W, TILE_H, C.accent, 6, 6, 2) end]==], [==[if sel then border(tx, ty, TILE_W, TILE_H, C.accent, 6, 3, 2) end]==])
    patch([==[if rc then rect(tx + 30, ty + TILE_H - 6, TILE_W - 60, 2, rc, 5, 1) end]==], [==[if rc then rect(tx + 5, ty + TILE_H - 5, TILE_W - 10, 2, rc, 5, 1) end]==])
    patch([==[rect(tx, cy, TILE_W, TILE_H, hot and C.cardHover or C.card, 3, 6)]==], [==[rect(tx, cy, TILE_W, TILE_H, hot and C.cardHover or C.card, 3, 3)
                rect(tx + 5, cy + 5, TILE_W - 10, TILE_H - 41, C.bg, 3, 3)
                rect(tx + 5, cy + TILE_H - 35, TILE_W - 10, 30, (current or swaps > 0) and C.accentDim or C.panel, 4, 3)]==])
    patch([==[if current or swaps > 0 then border(tx, cy, TILE_W, TILE_H, C.accentDim, 6, 6, 2) end]==], [==[if current or swaps > 0 then border(tx, cy, TILE_W, TILE_H, C.accent, 6, 3, 1) end]==])

    block([==[local function textbox(id, x, y, w, h, placeholder)]==], [==[local function button(x, y, w, h, label, primary, disabled)]==], [==[local function textbox(id, x, y, w, h, placeholder)
    local active = focus == id
    local v = state.inputs[id] or ""
    rect(x, y, w, h, C.bg, 3, 2)
    border(x, y, w, h, active and C.accent or C.line, 4, 2, 1)
    rect(x, y + h - 2, w, 2, active and C.accent or C.line, 4, 0)
    local label = (v == "" and not active) and placeholder or v
    local cursor = active and tick() % 1 < 0.5 and "|" or ""
    text(fitText(label, math.max(1, w - 24), 12) .. cursor, x + 10, y + (h - 12) / 2, (v == "" and not active) and C.faint or C.text, 12, 5)
    if clicked(x, y, w, h) then focus = id end
    return v
end
]==])

    block([==[local function button(x, y, w, h, label, primary, disabled)]==], [==[local function segmented(x, y, w, h, labels, selected)]==], [==[local function button(x, y, w, h, label, primary, disabled)
    local active = not disabled and over(x, y, w, h)
    local fill = disabled and C.panel or (primary and (active and C.accentHot or C.accent) or (active and C.cardHover or C.bar))
    rect(x, y, w, h, fill, 3, 2)
    if not primary or disabled then border(x, y, w, h, active and C.dim or C.line, 4, 2, 1) end
    if primary and not disabled and w > 72 then rect(x + 3, y + 3, 2, h - 6, C.onAccent, 4, 0, 0.4) end
    text(fitText(label, math.max(1, w - 10), 12), x + w / 2, y + (h - 12) / 2, disabled and C.faint or (primary and C.onAccent or C.text), 12, 5, primary, true)
    return not disabled and clicked(x, y, w, h)
end

]==])

    block([==[local function segmented(x, y, w, h, labels, selected)]==], [==[-- Scrolling in whole rows:]==], [==[local function segmented(x, y, w, h, labels, selected)
    local step = w / math.max(1, #labels)
    local picked
    for i, label in ipairs(labels) do
        local bx = x + (i - 1) * step
        local active = i == selected
        local hot = over(bx, y, step, h)
        rect(bx + 1, y + 1, math.max(1, step - 3), h - 2, active and C.accent or (hot and C.cardHover or C.bg), 3, 3)
        if not active then border(bx + 1, y + 1, math.max(1, step - 3), h - 2, C.line, 4, 3, 1) end
        text(fitText(label, math.max(1, step - 10), 12), bx + step / 2, y + (h - 12) / 2, active and C.onAccent or C.dim, 12, 5, active, true)
        if clicked(bx, y, step, h) then picked = i end
    end
    return picked
end

]==])

    block([==[local function sideList(id, x, y, w, h, items, selected, marked)]==], [==[-- Favourites and recently used picks]==], [==[local function sideList(id, x, y, w, h, items, selected, marked)
    local rh = 34
    local count = math.max(0, math.floor(h / rh))
    local first = scroller(id, x, y, w, h, #items, count)
    local result
    for i = first + 1, math.min(#items, first + count) do
        local name = items[i]
        local yy = y + (i - first - 1) * rh
        local active = name == selected
        rect(x, yy, w, rh - 4, active and C.accentDim or (over(x, yy, w, rh - 4) and C.cardHover or C.bg), 3, 2)
        text(string.format("%02d", i), x + 7, yy + 9, active and C.accent or C.faint, 10, 5, true)
        text(fitText(name, w - 48, 12), x + 29, yy + 8, active and C.text or C.dim, 12, 5, active)
        if marked and marked(name) then circle(x + w - 9, yy + 14, 3, C.good, 5, true) end
        if clicked(x, yy, w, rh - 4) then result = name end
    end
    if #items == 0 then text("No results", x + 7, y + 8, C.faint, 12, 5) end
    return result
end

]==])

    block([==[SETTINGS_PAGES[5] = function(x, _, w, cx, cy)]==], [==[local function drawSettings(x, y, w, h)]==], [==[SETTINGS_PAGES[5] = function(x, _, w, cx, cy)
    rect(cx, cy, w - 40, 118, C.bg, 3, 3)
    text("PULSE STUDIO", cx + 16, cy + 14, C.text, 22, 5, true)
    text("RIVALS COLLECTION / EDITION 03", cx + 16, cy + 44, C.accent, 12, 5, true)
    text("Interface by floppa_Dampfy", cx + 16, cy + 69, C.dim, 13, 5)
    text("Discord: floppa_dampfy", cx + 16, cy + 90, C.dim, 12, 5)
    text("Upstream credits: GitHub README", cx, cy + 136, C.faint, 12, 5)
    state.supportId = state.supportId or supportId() or "unavailable"
    text("Support ID: " .. state.supportId, cx, cy + 157, C.faint, 12, 5)
end

]==])

    block([==[    rect(x - 1, y - 1, w + 2, h + 2, C.line, 0, 11)]==], [==[    -- The resize grip.]==], [==[    rect(x - 1, y - 1, w + 2, h + 2, C.line, 0, 4)
    rect(x, y, w, h, C.bg, 1, 4)
    rect(x + 1, y + 1, w - 2, 39, C.bar, 2, 3)

    local mark = x + 16
    line(mark, y + 22, mark + 7, y + 22, C.accent, 5, 2)
    line(mark + 7, y + 22, mark + 11, y + 12, C.accent, 5, 2)
    line(mark + 11, y + 12, mark + 16, y + 28, C.accent, 5, 2)
    line(mark + 16, y + 28, mark + 21, y + 18, C.accent, 5, 2)
    line(mark + 21, y + 18, mark + 28, y + 18, C.accent, 5, 2)
    text("PULSE STUDIO", x + 53, y + 11, C.text, 17, 5, true)
    text("/  RIVALS", x + 190, y + 14, C.dim, 12, 5, false)
    if w >= 800 then text("COLLECTION EDITOR  /  03", x + w - 275, y + 14, C.faint, 11, 5, true) end
    if button(x + w - 36, y + 8, 26, 24, "x") then state.open = false end

    if not state.noticeSeen then
        drawNotice(x, y + 40, w, h - 40)
        circle(M.x, M.y, 2, C.accent, 9, true)
        return over(x, y, w, h)
    end

    local labels = {"Armory", "Locker", "Scene", "Utilities", "Audio", "System"}
    local descriptions = {"Weapon appearance", "Wraps, finishers & charms", "Sky & lighting", "Additional options", "Sound library", "Preferences & diagnostics"}
    local activeIndex = 1
    for i, id in ipairs(TABS) do if state.tab == id then activeIndex = i break end end

    -- The dock is below the content. Original page IDs remain unchanged.
    local dy = y + h - 43
    local step = (w - 24) / #TABS
    rect(x + 10, dy - 1, w - 20, 36, C.bar, 2, 3)
    for i, id in ipairs(TABS) do
        local dx = x + 12 + (i - 1) * step
        local active = i == activeIndex
        local hovered = over(dx, dy, step, 34)
        rect(dx + 2, dy + 2, step - 4, 30, active and C.accent or (hovered and C.cardHover or C.bar), 3, 3)
        text(labels[i], dx + step / 2, dy + 9, active and C.onAccent or C.dim, 12, 5, active, true)
        if clicked(dx, dy, step, 34) then
            state.tab, activeIndex, focus = id, i, nil
        end
    end

    -- Command strip: action and status above the workspace rather than below.
    local sy = y + 46
    local actionW = w >= 800 and 160 or 116
    local ax = x + w - actionW - 12
    local busy = shared.busy or upstreamBusy()
    local prog = busy and type(_G.__RSC_PROGRESS) == "table" and _G.__RSC_PROGRESS
    rect(x + 12, sy, w - 24, 41, C.panel, 2, 3)
    text(string.format("%02d / %s", activeIndex, labels[activeIndex]:upper()), x + 22, sy + 5, C.text, 14, 5, true)
    text(w >= 800 and descriptions[activeIndex] or keyName(state.toggleKey) .. " hides", x + 22, sy + 23, C.faint, 10, 5)
    local statusX = x + (w >= 800 and 290 or 165)
    local statusW = math.max(1, ax - statusX - 10)
    if prog and (prog[1] or 0) < 100 then
        local pct = math.max(0, math.min(100, tonumber(prog[1]) or 0))
        text(fitText(tostring(prog[2]) .. "  " .. pct .. "%", statusW, 11), statusX, sy + 6, C.dim, 11, 5)
        rect(statusX, sy + 25, statusW, 4, C.bg, 3, 1)
        rect(statusX, sy + 25, statusW * pct / 100, 4, C.accent, 4, 1)
    else
        local flag = busy and "WORKING" or (state.dirty and "UNSAVED" or "READY")
        text(flag, statusX, sy + 5, state.dirty and C.accent or C.dim, 10, 5, true)
        text(fitText(tostring(state.status), statusW, 11), statusX, sy + 21, C.faint, 11, 5)
    end
    if button(ax, sy + 6, actionW, 29, "Save & Apply", true, busy) then job("Applying...", apply) end

    local top = y + 94
    DRAW[state.tab](x + 12, top, w - 24, dy - top - 7)

]==])
    local fn, err = loadstring(source)
    assert(type(fn) == "function", "Compilation failed: " .. tostring(err))
    print("[PULSE] Studio 0.3.0")
    fn()
end

local ok, err = pcall(launch)
if not ok then
    print("[PULSE] Launch failed: " .. tostring(err))
end
