local _, ns = ...
local L = ns.L

-- Answers the calls QuestArrow makes of TomTom (AddWaypoint, RemoveWaypoint, waypoints), so every EQ arrow can come here
local E = ns:RegisterSubsystem("EQArrow", {})

local MEDIA = "Interface\\AddOns\\EverythingQuests\\Media\\Textures\\"
local ART, DEST = MEDIA .. "arrow.tga", MEDIA .. "arrow-dest.tga"
local CHECK = "Interface\\RaidFrame\\ReadyCheck-Ready"
local PIN_TEMPLATE = "EQArrowPinTemplate"
local THROTTLE = 0.05
-- Yards from the spot at which it counts as reached, then how long the check shows before the arrow goes
local ARRIVE, ARRIVED_FOR = 10, 2
local SIZE, DEFAULT_Y = 56, 180
local PI2 = math.pi * 2

-- [mapID] = { [key] = uid }, the shape QuestArrow reads to learn a waypoint went on arrival
E.waypoints = {}
local _cur, _arrivedAt
local frame, driver, minimapPin, provider

local function general()
    local DB = ns:GetSubsystem("DB")
    return DB and DB.db and DB.db.profile.general
end

local function hbd()
    return LibStub and LibStub("HereBeDragons-2.0", true)
end

local function secret(v)
    return _G.issecretvalue and _G.issecretvalue(v)
end

-- Counterclockwise from north, as GetPlayerFacing is. HereBeDragons' world x grows to the west and y to the north
function E.Bearing(px, py, sx, sy)
    local a = math.atan2(sx - px, sy - py)
    if a < 0 then a = a + PI2 end
    return a
end

-- The turn from straight up (counterclockwise, as SetRotation takes it) and the yards, or nil, nil, true for a spot on another continent
function E:Vector()
    local H = hbd()
    if not (H and _cur) then return nil end
    local px, py, pinst = H:GetPlayerWorldPosition()
    local face = _G.GetPlayerFacing and _G.GetPlayerFacing()
    if not (px and py and face) or secret(face) then return nil end
    local sx, sy, sinst = H:GetWorldCoordinatesFromZone(_cur.x, _cur.y, _cur.m)
    if not (sx and sy) or pinst ~= sinst then return nil, nil, true end
    local dx, dy = sx - px, sy - py
    return (E.Bearing(px, py, sx, sy) - face) % PI2, math.sqrt(dx * dx + dy * dy)
end

local function savePosition()
    local g = general()
    if not (g and frame) then return end
    local cx, cy = frame:GetCenter()
    local ux, uy = UIParent:GetCenter()
    if not (cx and ux) then return end
    local s = frame:GetScale()
    g.arrowPos = { x = cx * s - ux, y = cy * s - uy }
end

function E:ApplySettings()
    if not frame then return end
    local g = general() or {}
    local s = tonumber(g.arrowScale) or 1
    frame:SetScale(s)
    frame:ClearAllPoints()
    local p = type(g.arrowPos) == "table" and g.arrowPos
    local x, y = p and tonumber(p.x) or 0, p and tonumber(p.y) or DEFAULT_Y
    frame:SetPoint("CENTER", UIParent, "CENTER", x / s, y / s)
end

function E:ResetPosition()
    local g = general()
    if g then g.arrowPos = nil end
    self:ApplySettings()
end

local function menu()
    local Options = ns:GetSubsystem("Options")
    local g = general()
    if not (Options and Options.ui and g) then return end
    Options.ui:ShowMenu({
        { kind = "title", text = (_cur and _cur.title) or L["Everything Quests' arrow"] },
        { kind = "check", text = L["Lock position"], checked = g.arrowLocked == true,
          onClick = function(on) g.arrowLocked = on end },
        { text = L["Reset position"], onClick = function() E:ResetPosition() end },
        { text = L["Clear arrow"], onClick = function()
            local Arrow = ns:GetSubsystem("QuestArrow")
            if Arrow and Arrow.Clear then Arrow:Clear() else E:RemoveWaypoint(_cur) end
        end },
        { kind = "divider" },
        { text = L["Close"] },
    }, frame)
end

local function build()
    if frame then return frame end
    frame = CreateFrame("Button", "EQArrowFrame", UIParent)
    frame:SetSize(SIZE, SIZE)
    frame:SetFrameStrata("MEDIUM")
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:RegisterForClicks("RightButtonUp")
    frame.arrow = frame:CreateTexture(nil, "ARTWORK")
    frame.arrow:SetAllPoints()
    frame.arrow:SetTexture(ART)
    frame.check = frame:CreateTexture(nil, "ARTWORK")
    frame.check:SetPoint("CENTER")
    frame.check:SetSize(SIZE * 0.8, SIZE * 0.8)
    frame.check:SetTexture(CHECK)
    frame.check:Hide()
    frame.title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    frame.title:SetPoint("TOP", frame, "BOTTOM", 0, -2)
    frame.dist = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    frame.dist:SetPoint("TOP", frame.title, "BOTTOM", 0, -1)
    frame:SetScript("OnDragStart", function(f)
        local g = general()
        if not (g and g.arrowLocked) then f:StartMoving() end
    end)
    frame:SetScript("OnDragStop", function(f)
        f:StopMovingOrSizing()
        savePosition()
        E:ApplySettings()
    end)
    frame:SetScript("OnClick", function(_, button)
        if button == "RightButton" then menu() end
    end)
    frame:Hide()
    E:ApplySettings()
    return frame
end

local function zoneName(mapID)
    local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
    return info and info.name or ""
end

-- Hidden with no position or facing (such as inside an instance) or in a pet battle. On another continent it names the zone
function E:Update()
    if not (_cur and frame) then return end
    local pb = _G.C_PetBattles
    local battle = pb and pb.IsInBattle and pb.IsInBattle()
    local turn, yards, away = self:Vector()
    if battle or not (turn or away) then
        frame:Hide()
        return
    end
    frame:Show()
    if away then
        frame.arrow:Hide()
        frame.check:Hide()
        frame.dist:SetText(zoneName(_cur.m))
        return
    end
    if not _arrivedAt and yards <= ARRIVE then _arrivedAt = GetTime() end
    if _arrivedAt then
        frame.arrow:Hide()
        frame.check:Show()
        frame.dist:SetText("")
        if GetTime() - _arrivedAt >= ARRIVED_FOR then self:RemoveWaypoint(_cur) end
        return
    end
    frame.check:Hide()
    frame.arrow:Show()
    frame.arrow:SetRotation(turn)
    frame.dist:SetText(L["%d yards"]:format(math.floor(yards + 0.5)))
end

local function drive(on)
    if not driver then
        driver = CreateFrame("Frame")
        driver.t = 0
    end
    if on then
        driver:SetScript("OnUpdate", function(d, elapsed)
            d.t = d.t + elapsed
            if d.t < THROTTLE then return end
            d.t = 0
            E:Update()
        end)
    else
        driver:SetScript("OnUpdate", nil)
    end
end

-- The destination on the minimap, where HereBeDragons-Pins is loaded (Era, TBC and WoW Forever)
local function minimapMark(show)
    local Pins = ns.HAS_CLASSIC_SPAWNS and LibStub and LibStub("HereBeDragons-Pins-2.0", true)
    if not Pins then return end
    if not minimapPin then
        minimapPin = CreateFrame("Frame", nil, UIParent)
        minimapPin:SetSize(12, 12)
        local t = minimapPin:CreateTexture(nil, "OVERLAY")
        t:SetAllPoints()
        t:SetTexture(DEST)
    end
    pcall(Pins.RemoveMinimapIcon, Pins, E, minimapPin)
    if show and _cur then pcall(Pins.AddMinimapIconMap, Pins, E, minimapPin, _cur.m, _cur.x, _cur.y, false, true) end
end

local function refreshMap()
    if provider and _G.WorldMapFrame and _G.WorldMapFrame:IsShown() then provider:RefreshAllData() end
end

function E:AddWaypoint(m, x, y, opts)
    if not (m and x and y) then return nil end
    if _cur then self:RemoveWaypoint(_cur) end
    local uid = { m = m, x = x, y = y, title = opts and opts.title, from = opts and opts.from }
    _cur, _arrivedAt = uid, nil
    self.waypoints[m] = { [("%s:%s"):format(x, y)] = uid }
    build()
    frame.title:SetText(uid.title or "")
    drive(true)
    self:Update()
    minimapMark(true)
    refreshMap()
    return uid
end

function E:RemoveWaypoint(uid)
    if uid == nil or uid ~= _cur then return end
    _cur, _arrivedAt = nil, nil
    wipe(self.waypoints)
    drive(false)
    if frame then frame:Hide() end
    minimapMark(false)
    refreshMap()
end

function E:Current()
    return _cur
end

-- The world map pin, on EQ's shadow canvas like every other EQ map pin, so Blizzard's map providers are never touched
EQArrowPinMixin = CreateFromMixins(MapCanvasPinMixin)
local Pin = EQArrowPinMixin

function Pin:OnLoad()
    self:UseFrameLevelType("PIN_FRAME_LEVEL_QUEST_PING")
    self:SetScalingLimits(1, 0.8, 1.2)
    -- Hover for its tooltip, while a click still reaches the map
    self:EnableMouse(true)
    if self.SetMouseClickEnabled then self:SetMouseClickEnabled(false) end
end

-- Era and TBC define no QUEST_PING level, so this shares the quest pins' override, which defers wherever it is defined
function Pin:ApplyFrameLevel()
    local base = _G.EQQuestPinMixin and _G.EQQuestPinMixin.ApplyFrameLevel
    if base then return base(self) end
    return MapCanvasPinMixin.ApplyFrameLevel(self)
end

function Pin:OnAcquired(x, y, title)
    self.title = title
    self:SetPosition(x, y)
    self.icon:SetTexture(DEST)
    self:Show()
end

function Pin:OnReleased()
    self.title = nil
end

function Pin:OnMouseEnter()
    if not self.title then return end
    local tip = ns.Util.PinTooltip()
    tip:SetOwner(self, "ANCHOR_RIGHT")
    tip:SetText(self.title, 1.0, 0.82, 0.0, 1, true)
    tip:Show()
end

function Pin:OnMouseLeave()
    ns.Util.PinTooltip():Hide()
end

-- Empty on purpose, because the retail client's inherited one calls the protected SetPassThroughButtons
function Pin:CheckMouseButtonPassthrough() end

local providerMixin = CreateFromMixins(MapCanvasDataProviderMixin)

function providerMixin:OnAdded(canvas)
    MapCanvasDataProviderMixin.OnAdded(self, canvas)
    canvas:SetPinTemplateType(PIN_TEMPLATE, "FRAME")
end

function providerMixin:RemoveAllData()
    local map = self:GetMap()
    if map then map:RemoveAllPinsByTemplate(PIN_TEMPLATE) end
end

function providerMixin:RefreshAllData()
    self:RemoveAllData()
    local map = self:GetMap()
    if not (map and _cur) then return end
    if map:GetMapID() == _cur.m then map:AcquirePin(PIN_TEMPLATE, _cur.x, _cur.y, _cur.title) end
end

function providerMixin:OnMapChanged()
    self:RefreshAllData()
end

local function attach()
    if provider or not _G.WorldMapFrame then return end
    local Lib = LibStub and LibStub("LibMapPinHandler-1.0", true)
    local shadow = Lib and Lib:GetShadowCanvas(_G.WorldMapFrame)
    if not shadow then return end
    provider = CreateFromMixins(providerMixin)
    shadow:AddDataProvider(provider)
end

function E:OnEnable()
    local Events = ns:GetSubsystem("Events")
    if Events and Events.On then Events:On("PLAYER_ENTERING_WORLD", attach) end
end
