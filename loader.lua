-- PULSE / RIVALS — Obsidian Edition v0.4.0
-- UI customization: floppa_Dampfy | Discord: floppa_dampfy
-- Original presentation changes only. Upstream attribution: README.md.
local URL = "https://raw.githubusercontent.com/Martinikaws/RivalsSkinChangerFULLMATCHA/refs/heads/main/gui.lua"

local function launch()
    local source = game:HttpGet(URL)
    assert(type(source) == "string" and #source > 10000, "Invalid upstream response")
    local function patch(a, replacement)
        local first,last = source:find(a,1,true)
        assert(first and not source:find(a,last+1,true),"Upstream anchor mismatch: "..a)
        source=source:sub(1,first-1)..replacement..source:sub(last+1)
    end
    local function block(a,b,replacement)
        local first,last=source:find(a,1,true)
        assert(first and not source:find(a,last+1,true),"Upstream block mismatch: "..a)
        local nextBlock=assert(source:find(b,last+1,true),"Upstream block end missing: "..b)
        source=source:sub(1,first-1)..replacement..source:sub(nextBlock)
    end

    patch([==[local SETTINGS = "rivals_gui_settings.txt"]==],[==[local SETTINGS = "pulse_obsidian_v4_settings.txt"]==])
    patch([==[local DEFAULT_TOGGLE, DEFAULT_ACCENT = 0xA1, "568cff"]==],[==[local DEFAULT_TOGGLE, DEFAULT_ACCENT = 0xA1, "e7e7ec"]==])
    patch([==[local ACCENTS = {"568cff",]==],[==[local ACCENTS = {"e7e7ec", "568cff",]==])
    patch([==[local win = {w = 840, h = 660}]==],[==[local win = {w = 1200, h = 780}]==])
    patch([==[state.winW or 840]==],[==[state.winW or 1200]==])
    patch([==[state.winH or 660]==],[==[state.winH or 780]==])
    patch([==[local ANIM = {open = 0.3, close = 0.22, slide = 48}]==],[==[local ANIM = {open = 0.38, close = 0.24, slide = 16}]==])
    patch([==[bg = RGB(15, 16, 21)]==],[==[bg = RGB(12, 12, 15)]==])
    patch([==[bar = RGB(19, 20, 27)]==],[==[bar = RGB(17, 17, 20)]==])
    patch([==[panel = RGB(22, 24, 31)]==],[==[panel = RGB(15, 15, 19)]==])
    patch([==[card = RGB(29, 31, 40)]==],[==[card = RGB(24, 24, 29)]==])
    patch([==[cardHover = RGB(37, 40, 52)]==],[==[cardHover = RGB(34, 34, 40)]==])
    patch([==[line = RGB(44, 47, 60)]==],[==[line = RGB(42, 42, 49)]==])
    patch([==[text = RGB(226, 229, 236)]==],[==[text = RGB(244, 244, 247)]==])
    patch([==[dim = RGB(138, 144, 160)]==],[==[dim = RGB(166, 166, 178)]==])
    patch([==[faint = RGB(90, 96, 112)]==],[==[faint = RGB(115, 115, 130)]==])
    patch([==[local TILE_W, TILE_H = 104, 118]==],[==[local TILE_W, TILE_H = 128, 150]==])
    patch([==[text("Weapons", x + 16, y + 14, C.text, 15, 5, true)]==],[==[text("Collection", x + 16, y + 14, C.text, 17, 5, true)]==])
    patch([==[local ok = pcall(function() M.x, M.y = mouse.X, mouse.Y + (state.mouseOffset or 0) end)]==],[==[local ok = pcall(function() M.x, M.y = mouse.X / pulse.scale, (mouse.Y + (state.mouseOffset or 0)) / pulse.scale end)]==])
    patch([==[    return ok and vp or V2(1920, 1080)]==],[==[    vp = ok and vp or V2(1920, 1080)
    return V2(vp.X / pulse.scale, vp.Y / pulse.scale)]==])
    patch([==[        measurer.Size, measurer.Font, measurer.Text = size, bold and FONT_BOLD or FONT, s]==],[==[        measurer.Size, measurer.Font, measurer.Text = math.floor(size * pulse.scale + 0.5), bold and FONT_BOLD or FONT, s]==])
    patch([==[        return measurer.TextBounds.X]==],[==[        return measurer.TextBounds.X / pulse.scale]==])
    patch([==[    local changed = M.x ~= state.paintX or M.y ~= state.paintY or M.down or M.press or M.release or M.wheel ~= 0]==],[==[    local changed = pulse.moving or M.x ~= state.paintX or M.y ~= state.paintY or M.down or M.press or M.release or M.wheel ~= 0]==])
    patch([==[local function beginFrame()
    for k in pairs(Used) do Used[k] = 0 end]==],[==[local function beginFrame()
    pulse.moving = false
    pulse.now = tick()
    if pulse.now - pulse.swept > 4 then
        pulse.swept = pulse.now
        for key, entry in pairs(pulse.hover) do if pulse.now - entry.t > 5 then pulse.hover[key] = nil end end
    end
    for k in pairs(Used) do Used[k] = 0 end]==])
    patch([==[    put(o, c, "ZIndex", z or 1) put(o, c, "Transparency", (alpha or 1) * Fade) put(o, c, "Visible", true)]==],[==[    local opacity = alpha or ((color == C.panel and z == 2) and 0.83 or 1)
    put(o, c, "ZIndex", z or 1) put(o, c, "Transparency", opacity * Fade) put(o, c, "Visible", true)]==])
    patch([==[rect(tx, ty, TILE_W, TILE_H, hot and C.cardHover or C.card, 3, 6)]==],[==[local lift = pulse.motion("item:" .. id .. ":" .. item.name, hot and 1 or 0)
                if lift > 0.01 then rect(tx, ty, TILE_W, TILE_H, C.cardHover, 3, 10, lift * 0.55) end]==])
    patch([==[if sel then border(tx, ty, TILE_W, TILE_H, C.accent, 6, 6, 2) end]==],[==[if sel then line(tx + 10, ty + TILE_H - 3, tx + TILE_W - 10, ty + TILE_H - 3, C.accent, 6, 2) end]==])
    patch([==[if rc then rect(tx + 30, ty + TILE_H - 6, TILE_W - 60, 2, rc, 5, 1) end]==],[==[if rc then circle(tx + TILE_W / 2, ty + TILE_H - 9, 2, rc, 5, true) end]==])
    patch([==[rect(tx, cy, TILE_W, TILE_H, hot and C.cardHover or C.card, 3, 6)]==],[==[local lift = pulse.motion("weapon:" .. wpn.name, hot and 1 or 0)
                if lift > 0.01 then rect(tx, cy, TILE_W, TILE_H, C.cardHover, 3, 10, lift * 0.55) end]==])
    patch([==[if current or swaps > 0 then border(tx, cy, TILE_W, TILE_H, C.accentDim, 6, 6, 2) end]==],[==[if current or swaps > 0 then line(tx + 12, cy + TILE_H - 3, tx + TILE_W - 12, cy + TILE_H - 3, C.accent, 6, 1) end]==])
    patch([==[local V2, RGB = Vector2.new, Color3.fromRGB]==],[==[local V2, RGB = Vector2.new, Color3.fromRGB
local pulse = {scale = 1, hover = {}, now = 0, swept = 0, moving = false, page = nil, pageAt = 0}
do
    local ok, vp = pcall(function() return workspace.CurrentCamera.ViewportSize end)
    if ok and vp and vp.Y then
        pulse.scale = math.max(1, math.min(2, vp.Y / 1080))
    end
end
function pulse.motion(key, target)
    local now = pulse.now
    local item = pulse.hover[key]
    if not item then item = {v = 0, t = now - 1 / 60}; pulse.hover[key] = item end
    local dt = math.max(0, math.min(0.10, now - item.t))
    item.t = now
    item.v = item.v + (target - item.v) * (1 - math.exp(-17 * dt))
    if math.abs(item.v - target) < 0.012 then item.v = target else pulse.moving = true end
    return item.v
end
function pulse.mix(a, b, t)
    return Color3.new(a.R + (b.R - a.R) * t, a.G + (b.G - a.G) * t, a.B + (b.B - a.B) * t)
end]==])
    patch([==[local function put(o, c, k, v) if c[k] ~= v then c[k] = v; o[k] = v end end]==],[==[local function put(o, c, k, v)
    if c[k] == v then return end
    c[k] = v
    if type(v) == "number" and (k == "Size" or k == "Corner" or k == "Thickness" or k == "Radius") then
        o[k] = math.floor(v * pulse.scale + 0.5)
    else
        o[k] = v
    end
end]==])
    patch([==[o[k] = V2(x, y) end]==],[==[o[k] = V2(x * pulse.scale, y * pulse.scale) end]==])
    patch([==[    local ok, body = pcall(fetch, path:find("^https?://") and path or (SITE .. path))]==],[==[    if path == "https://raw.githubusercontent.com/Vaylon-Codeing/PULS-Rivals-Skinchanger/main/assets/obsidian-4k.png.b64" then
        local ok, encoded = pcall(fetch, path)
        if not ok or type(encoded) ~= "string" or #encoded > 4000000 then return nil end
        encoded = encoded:gsub("%s+", "")
        local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
        local map = {}
        for i = 1, #alphabet do map[alphabet:byte(i)] = i - 1 end
        local chunks, small = {}, {}
        if #encoded % 4 ~= 0 then return nil end
        for i = 1, #encoded, 4 do
            local a, b, c, d = encoded:byte(i, i + 3)
            if map[a] == nil or map[b] == nil or (map[c] == nil and c ~= 61) or (map[d] == nil and d ~= 61) then return nil end
            local n = map[a] * 262144 + map[b] * 4096 + (map[c] or 0) * 64 + (map[d] or 0)
            local x, y, z = math.floor(n / 65536), math.floor(n / 256) % 256, n % 256
            small[#small + 1] = c == 61 and string.char(x) or (d == 61 and string.char(x, y) or string.char(x, y, z))
            if #small >= 2048 then chunks[#chunks + 1] = table.concat(small); small = {} end
            if i % 65536 == 1 then task.wait() end
        end
        chunks[#chunks + 1] = table.concat(small)
        local png = table.concat(chunks)
        if png:sub(1, 8) ~= string.char(137, 80, 78, 71, 13, 10, 26, 10) then return nil end
        pcall(writefile, file, png)
        return png
    end
    local ok, body = pcall(fetch, path:find("^https?://") and path or (SITE .. path))]==])

    block([==[local function textbox(id, x, y, w, h, placeholder)]==],[==[local function button(x, y, w, h, label, primary, disabled)]==],[==[local function textbox(id, x, y, w, h, placeholder)
    local active = focus == id
    local v = state.inputs[id] or ""
    local a = pulse.motion("input:" .. id, (active or over(x,y,w,h)) and 1 or 0)
    rect(x, y, w, h, pulse.mix(C.bg, C.card, 0.25 + a * 0.45), 3, 7, 0.82)
    if active then line(x + 8, y + h - 1, x + w - 8, y + h - 1, C.accent, 4, 1) end
    local label = (v == "" and not active) and placeholder or v
    local cursor = active and tick() % 1 < 0.5 and "|" or ""
    text(fitText(label, math.max(1, w - 20), 12) .. cursor, x + 10, y + (h - 12) / 2, (v == "" and not active) and C.faint or C.text, 12, 5)
    if clicked(x, y, w, h) then focus = id end
    return v
end
]==])

    block([==[local function button(x, y, w, h, label, primary, disabled)]==],[==[local function segmented(x, y, w, h, labels, selected)]==],[==[local function button(x, y, w, h, label, primary, disabled)
    local hot = not disabled and over(x,y,w,h)
    local a = pulse.motion("btn:" .. label .. ":" .. math.floor(x) .. ":" .. math.floor(y), hot and 1 or 0)
    if primary and not disabled then
        rect(x, y, w, h, pulse.mix(C.accent, C.accentHot, a), 3, 8)
    elseif not disabled then
        rect(x, y, w, h, C.card, 3, 7, 0.38 + a * 0.52)
    end
    text(fitText(label, math.max(1, w - 10), 12), x + w / 2, y + (h - 12) / 2,
        disabled and C.faint or (primary and C.onAccent or pulse.mix(C.dim,C.text,a)), 12, 5, primary, true)
    return not disabled and clicked(x,y,w,h)
end

]==])

    block([==[local function segmented(x, y, w, h, labels, selected)]==],[==[-- Scrolling in whole rows:]==],[==[local function segmented(x, y, w, h, labels, selected)
    local step = w / math.max(1,#labels)
    local picked
    for i, label in ipairs(labels) do
        local bx = x + (i - 1) * step
        local active = i == selected
        local a = pulse.motion("seg:" .. label .. ":" .. math.floor(x) .. ":" .. math.floor(y), (active or over(bx,y,step,h)) and 1 or 0)
        if a > 0.01 then rect(bx + 2, y + 2, math.max(1,step-4), h - 4, C.card, 3, 7, a * 0.5) end
        if active then line(bx + step * 0.36, y + h - 2, bx + step * 0.64, y + h - 2, C.accent, 5, 1) end
        text(fitText(label, math.max(1,step-8),12), bx + step / 2, y + (h - 12) / 2, active and C.text or pulse.mix(C.faint,C.dim,a), 12, 5, active, true)
        if clicked(bx,y,step,h) then picked = i end
    end
    return picked
end

]==])

    block([==[local function sideList(id, x, y, w, h, items, selected, marked)]==],[==[-- Favourites and recently used picks]==],[==[local function sideList(id, x, y, w, h, items, selected, marked)
    local rh = 32
    local count = math.max(0, math.floor(h / rh))
    local first = scroller(id,x,y,w,h,#items,count)
    local result
    for i = first + 1, math.min(#items,first+count) do
        local name = items[i]
        local yy = y + (i-first-1) * rh
        local active = name == selected
        local a = pulse.motion("row:" .. id .. ":" .. name, (active or over(x,yy,w,rh-4)) and 1 or 0)
        if a > 0.01 then rect(x,yy,w,rh-4,C.card,3,7,a*0.58) end
        if active then circle(x+9,yy+14,2,C.accent,5,true) end
        text(fitText(name,w-38,12),x+18,yy+8,active and C.text or pulse.mix(C.dim,C.text,a*0.4),12,5,active)
        if marked and marked(name) then circle(x+w-9,yy+14,2,C.good,5,true) end
        if clicked(x,yy,w,rh-4) then result=name end
    end
    if #items == 0 then text("No results",x+8,y+8,C.faint,12,5) end
    return result
end

]==])

    block([==[SETTINGS_PAGES[5] = function(x, _, w, cx, cy)]==],[==[local function drawSettings(x, y, w, h)]==],[==[SETTINGS_PAGES[5] = function(x, _, w, cx, cy)
    text("PULSE", cx + 2, cy + 14, C.text, 28, 5, true)
    text("Obsidian edition  /  04", cx + 3, cy + 51, C.dim, 13, 5)
    text("Interface by floppa_Dampfy", cx + 3, cy + 80, C.dim, 12, 5)
    text("Discord: floppa_dampfy", cx + 3, cy + 101, C.text, 12, 5)
    text("Upstream credits: GitHub README", cx + 3, cy + 126, C.faint, 12, 5)
    state.supportId = state.supportId or supportId() or "unavailable"
    text("Support ID: " .. state.supportId, cx + 3, cy + 150, C.faint, 12, 5)
end

]==])

    block([==[    rect(x - 1, y - 1, w + 2, h + 2, C.line, 0, 11)]==],[==[    -- The resize grip.]==],[==[    rect(x - 1, y - 1, w + 2, h + 2, C.line, 0, 14)
    rect(x, y, w, h, C.bg, 0, 13)
    -- Real, original 3840 x 2160 PNG material; clean fallback until decoded.
    picture("https://raw.githubusercontent.com/Vaylon-Codeing/PULS-Rivals-Skinchanger/main/assets/obsidian-4k.png.b64",x+2,y+2,w-4,h-4,1,"pulse-obsidian-material",0.76)
    rect(x + 2, y + 2, w - 4, 39, C.bg, 3, 11, 0.80)
    line(x+16,y+41,x+w-16,y+41,C.line,4,1)

    local mark = x + 18
    line(mark,y+22,mark+7,y+22,C.text,5,1.5)
    line(mark+7,y+22,mark+11,y+12,C.text,5,1.5)
    line(mark+11,y+12,mark+16,y+29,C.text,5,1.5)
    line(mark+16,y+29,mark+21,y+18,C.text,5,1.5)
    line(mark+21,y+18,mark+29,y+18,C.text,5,1.5)
    text("P U L S E", x+57,y+10,C.text,18,5,true)
    text("RIVALS",x+160,y+14,C.dim,10,5,true)
    if w >= 800 then text("OBSIDIAN",x+w-110,y+14,C.faint,10,5,true) end
    if button(x+w-36,y+8,26,24,"x") then state.open=false end
    if not state.noticeSeen then
        drawNotice(x,y+40,w,h-40)
        circle(M.x,M.y,2,C.accent,9,true)
        return over(x,y,w,h)
    end

    local labels={"Armory","Locker","Scene","Tools","Audio","Settings"}
    local descriptions={"Collection","Cosmetics","Environment","Utilities","Sound library","Preferences"}
    local selected=1
    for i,id in ipairs(TABS) do if state.tab==id then selected=i break end end
    local rail=w>=1100 and h>=540
    local left, top, contentW = x+12,y+82,w-24
    local function choose(i,id)
        state.tab,selected,focus=id,i,nil
    end
    if rail then
        left,top,contentW=x+96,y+58,w-108
        line(x+84,y+55,x+84,y+h-48,C.line,3,1)
        for i,id in ipairs(TABS) do
            local bx,by=x+8,y+60+(i-1)*58
            local active=state.tab==id
            local a=pulse.motion("nav:"..id,(active or over(bx,by,70,53)) and 1 or 0)
            local col=active and C.text or pulse.mix(C.faint,C.dim,a)
            if a>0.01 then rect(bx,by,70,51,C.card,3,10,a*0.48) end
            if active then rect(bx+1,by+9,2,31,C.accent,4,1) end
            local ix,iy=bx+35,by+16
            if i==1 then
                circle(ix,iy,6,col,5,false,1)
                line(ix-9,iy,ix-3,iy,col,5,1) line(ix+3,iy,ix+9,iy,col,5,1)
                line(ix,iy-9,ix,iy-3,col,5,1) line(ix,iy+3,ix,iy+9,col,5,1)
            elseif i==2 then
                line(ix-8,iy-4,ix,iy-8,col,5,1) line(ix,iy-8,ix+8,iy-4,col,5,1)
                line(ix-8,iy-4,ix,iy,col,5,1) line(ix,iy,ix+8,iy-4,col,5,1)
                line(ix-8,iy+1,ix,iy+5,col,5,1) line(ix,iy+5,ix+8,iy+1,col,5,1)
            elseif i==3 then
                circle(ix,iy,4,col,5,false,1)
                for k=0,7 do local t=k*math.pi/4;line(ix+math.cos(t)*6,iy+math.sin(t)*6,ix+math.cos(t)*9,iy+math.sin(t)*9,col,5,1) end
            elseif i==4 then
                for k=-1,1 do local xx=ix+k*6;line(xx,iy-7,xx,iy+7,col,5,1);circle(xx,iy+k*3,2,col,5,true) end
            elseif i==5 then
                for k=-2,2 do local hh=3+(2-math.abs(k))*3;line(ix+k*4,iy-hh,ix+k*4,iy+hh,col,5,1) end
            else
                circle(ix,iy,7,col,5,false,1) circle(ix,iy,2,col,5,false,1)
                for k=0,3 do local t=k*math.pi/2;line(ix+math.cos(t)*7,iy+math.sin(t)*7,ix+math.cos(t)*9,iy+math.sin(t)*9,col,5,1) end
            end
            text(labels[i],ix,by+32,col,11,5,active,true)
            if clicked(bx,by,70,53) then choose(i,id) end
        end
    else
        local step=(w-24)/#TABS
        for i,id in ipairs(TABS) do
            local bx=x+12+(i-1)*step
            local active=state.tab==id
            local a=pulse.motion("nav:"..id,(active or over(bx,y+47,step,29)) and 1 or 0)
            if a>0.01 then rect(bx+2,y+47,step-4,27,C.card,3,7,a*0.48) end
            if active then line(bx+step*0.38,y+74,bx+step*0.62,y+74,C.accent,5,1) end
            text(labels[i],bx+step/2,y+54,active and C.text or pulse.mix(C.faint,C.dim,a),12,5,active,true)
            if clicked(bx,y+47,step,29) then choose(i,id) end
        end
    end

    local fy=y+h-42
    local page=state.tab
    if pulse.page~=page then pulse.page=page;pulse.pageAt=pulse.now end
    local t=math.max(0,math.min(1,(pulse.now-pulse.pageAt)/0.24))
    local savedFade=Fade
    if t<1 then pulse.moving=true;Fade=savedFade*(0.30+0.70*(1-(1-t)^3)) end
    DRAW[page](left,top,contentW,fy-top-7)
    Fade=savedFade

    line(x+14,fy-3,x+w-14,fy-3,C.line,4,1)
    local busy=shared.busy or upstreamBusy()
    local prog=busy and type(_G.__RSC_PROGRESS)=="table" and _G.__RSC_PROGRESS
    local actionW=w>=800 and 144 or 117
    local ax=x+w-actionW-14
    local hint=keyName(state.toggleKey).."  /  Hide"
    if w>=800 then text(hint,ax-22-textWidth(hint,11),fy+14,C.faint,11,5) end
    local statusW=math.max(1,ax-x-(w>=800 and 190 or 26))
    if prog and (prog[1] or 0)<100 then
        local pct=math.max(0,math.min(100,tonumber(prog[1]) or 0))
        text(fitText(tostring(prog[2]).."  "..pct.."%",statusW,11),x+18,fy+4,C.dim,11,5)
        rect(x+18,fy+23,statusW,2,C.line,3,1)
        rect(x+18,fy+23,statusW*pct/100,2,C.accent,4,1)
    else
        circle(x+19,fy+19,2,state.dirty and C.accent or C.faint,5,true)
        text(fitText(tostring(state.status),statusW-12,11),x+30,fy+13,state.dirty and C.text or C.dim,11,5)
    end
    if button(ax,fy+5,actionW,29,"Save & Apply",true,busy) then job("Applying...",apply) end

]==])
    local fn,err=loadstring(source)
    assert(type(fn)=="function","Compilation failed: "..tostring(err))
    print("[PULSE] Obsidian 0.4.0")
    fn()
end

local ok,err=pcall(launch)
if not ok then print("[PULSE] Launch failed: "..tostring(err)) end
