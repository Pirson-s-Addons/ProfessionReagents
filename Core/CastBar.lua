--========================================================
-- CastBar.lua
--========================================================
-- Encima de la barra de lanzamiento del jugador, mientras fabrica: lo que
-- falta de la fabricacion actual / lo que dura, y con "Crear todo" el tiempo
-- total que queda para toda la cola.
--
-- Solo la barra del juego: si otro addon (Quartz...) la esconde, el texto se
-- va con ella.

local _, addon = ...
addon = addon or ProfessionReagents -- clientes < 3.0 no pasan argumentos

local function Secret(v) return issecretvalue and issecretvalue(v) end

-- Inicio y fin (en segundos) del lanzamiento de profesion del jugador, o nil.
-- Antes de 8.0 UnitCastingInfo trae el rango en segundo lugar y todo va un
-- puesto mas tarde: se distingue porque ahi el sexto valor es el fin (numero).
local function TradeCast()
    if not UnitCastingInfo then return end
    local r = { UnitCastingInfo("player") }
    local s, e, trade = r[4], r[5], r[6]
    if type(r[6]) == "number" then s, e, trade = r[5], r[6], r[7] end
    if Secret(s) or Secret(e) or Secret(trade) then return end
    if not trade or type(s) ~= "number" or type(e) ~= "number" then return end
    return s / 1000, e / 1000
end

-- Fabricaciones que quedan despues de la actual. GetRemainingRecasts (10.0+ y
-- Forever) ya no cuenta la actual; los contadores viejos (el del cuadro de
-- "Crear todo") si.
local function Recasts()
    local ui = C_TradeSkillUI
    local n
    if ui and ui.GetRemainingRecasts then
        n = ui.GetRemainingRecasts()
    else
        local get = (ui and ui.GetRecipeRepeatCount) or GetTradeskillRepeatCount
        n = get and get()
        n = type(n) == "number" and not Secret(n) and n - 1
    end
    if type(n) ~= "number" or Secret(n) then return 0 end
    return math.max(n, 0)
end

local function Time(s)
    if s < 60 then return addon.L["SECONDS"]:format(("%.1f"):format(s)) end
    return ("%d:%02d"):format(math.floor(s / 60), math.floor(s % 60))
end

-- Texto de la barra en el instante now (GetTime), o nil si no se fabrica
function addon.CastBarText(now)
    local s, e = TradeCast()
    if not s then return nil end
    local dur, left = e - s, math.max(e - now, 0)
    local text = Time(left) .. " / " .. Time(dur)
    local more = Recasts()
    if more > 0 then
        text = text .. "   " .. addon.L["CAST_TOTAL"]:format(Time(left + more * dur), more + 1)
    end
    return text
end

-- Entre una fabricacion y la siguiente de "Crear todo" el juego esconde su barra
-- un momento: el panel no cuelga de ella y aguanta GAP segundos con lo ultimo.
local GAP = 1.5

-- SetColorTexture llega en 7.0; antes SetTexture acepta el color
local function Color(t, ...) if t.SetColorTexture then t:SetColorTexture(...) else t:SetTexture(...) end end

local loader = CreateFrame("Frame")
loader:RegisterEvent("PLAYER_LOGIN")
loader:SetScript("OnEvent", function()
    local bar = PlayerCastingBarFrame or CastingBarFrame
    if not bar then return end

    local panel = CreateFrame("Frame", nil, UIParent)
    panel:SetFrameStrata("HIGH")
    panel:SetHeight(18)
    panel:SetPoint("BOTTOMLEFT", bar, "TOPLEFT", 0, 6)
    panel:SetPoint("BOTTOMRIGHT", bar, "TOPRIGHT", 0, 6)
    panel:Hide()

    local bg = panel:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    Color(bg, 0, 0, 0, 0.6)
    -- Borde fino de 1 px
    for _, p in ipairs({ { "TOPLEFT", "TOPRIGHT", 0, 1 }, { "BOTTOMLEFT", "BOTTOMRIGHT", 0, 1 } }) do
        local t = panel:CreateTexture(nil, "BORDER")
        Color(t, 0.8, 0.65, 0.2, 0.5)
        t:SetPoint(p[1]); t:SetPoint(p[2]); t:SetHeight(1)
    end
    -- Relleno con el avance de toda la tanda
    local fill = panel:CreateTexture(nil, "ARTWORK")
    fill:SetPoint("TOPLEFT", 1, -1)
    fill:SetPoint("BOTTOMLEFT", 1, 1)
    Color(fill, 0.9, 0.7, 0.15, 0.3)

    local label = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    label:SetPoint("CENTER")
    label:SetShadowOffset(1, -1)

    local seen, total = 0, 0
    loader:SetScript("OnUpdate", function()
        local now = GetTime()
        local ok, text = false, nil
        if addon.db and addon.db.castTime then ok, text = pcall(addon.CastBarText, now) end
        if ok and text then
            seen = now
            label:SetText(text)
            local s, e = TradeCast()
            local more = Recasts()
            if more + 1 > total then total = more + 1 end -- inicio de la tanda
            local dur = e - s
            local done = (total - more - 1) * dur + math.min(now - s, dur)
            fill:SetWidth(math.max(panel:GetWidth() - 2, 1) * math.min(done / (total * dur), 1) + 0.01)
            panel:Show()
        elseif now - seen > GAP or Recasts() == 0 and now - seen > 0.2 then
            panel:Hide()
            total = 0
        end
    end)
end)
