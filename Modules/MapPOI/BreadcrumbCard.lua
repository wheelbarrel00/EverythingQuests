local _, ns = ...
local L = ns.L

local BC = ns:RegisterSubsystem("BreadcrumbCard", {})

local WIDTH, PAD, GAP, ROW_GAP, BULLET_W = 280, 12, 6, 3, 12
local DOCK_GAP, FLOAT_Y, FAR = 6, -150, math.huge

local _card, _pending, _detailAt, _closedAt, _named
local _skipped, _starts, _byTitle, _order = {}, {}, {}, {}

local function avail() return ns:GetSubsystem("AvailableQuests") end

local function height(fs, size)
    local h = fs:GetStringHeight()
    if not h or h <= 0 then h = size end
    return h
end

local function zoneName(mapID)
    local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
    return info and info.name or nil
end

local function playerSpot()
    local HBD = LibStub and LibStub("HereBeDragons-2.0", true)
    if not HBD then return nil end
    local ok, x, y, inst = pcall(HBD.GetPlayerWorldPosition, HBD)
    if not ok or not x then return nil end
    return HBD, x, y, inst
end

-- Yards from the player for a start on the player's continent, else FAR, so the lowest map id decides
local function distance(HBD, px, py, pinst, s)
    if not HBD then return FAR end
    local ok, wx, wy, inst = pcall(HBD.GetWorldCoordinatesFromZone, HBD, s.x, s.y, s.mapID)
    if not ok or not wx or inst ~= pinst then return FAR end
    return math.sqrt((wx - px) ^ 2 + (wy - py) ^ 2)
end

-- One line per breadcrumb title, as one breadcrumb is often offered by several givers, naming the giver nearest you
local function crumbLines(A, questIDs)
    for k in pairs(_byTitle) do _byTitle[k] = nil end
    for i = #_order, 1, -1 do _order[i] = nil end
    local HBD, px, py, pinst = playerSpot()
    for i = 1, #questIDs do
        local title = A:Title(questIDs[i])
        local best = _byTitle[title]
        if not best then
            best = { title = title, d = FAR + 1 }
            _byTitle[title] = best
            _order[#_order + 1] = best
        end
        local n = A:StartsFor(questIDs[i], _starts)
        for j = 1, n do
            local s = _starts[j]
            local d = distance(HBD, px, py, pinst, s)
            if d < best.d or (d == best.d and best.mapID and s.mapID < best.mapID) or not best.mapID then
                best.d, best.mapID, best.name = d, s.mapID, s.name
            end
            _starts[j] = nil
        end
    end
    local lines = {}
    for i = 1, #_order do
        local b = _order[i]
        local zone = b.mapID and zoneName(b.mapID)
        if zone and b.name then
            lines[i] = L["%s, from %s in %s"]:format(b.title, b.name, zone)
        elseif zone then
            lines[i] = L["%s, in %s"]:format(b.title, zone)
        else
            lines[i] = b.title
        end
    end
    return lines
end

local function build()
    local Options = ns:GetSubsystem("Options")
    local ctx = Options and Options.ui
    if not ctx then return nil end
    local f = CreateFrame("Frame", nil, UIParent)
    f:SetWidth(WIDTH)
    f:SetClampedToScreen(true)
    f:EnableMouse(false)
    f:Hide()
    ctx:Paint(f, "surface", "borderStrong")
    f.title = ctx:CreateText(f, "", "title")
    f.lead = ctx:CreateText(f, "", "label")
    f.hint = ctx:CreateText(f, L["Everything Quests will not accept this quest for you."], "hint")
    for _, fs in ipairs({ f.title, f.lead, f.hint }) do fs:SetWordWrap(true) end
    f.rows = {}
    f.ctx = ctx
    return f
end

local function row(f, i)
    local r = f.rows[i]
    if not r then
        r = { dash = f.ctx:CreateText(f, "-", "label"), text = f.ctx:CreateText(f, "", "label") }
        r.text:SetWordWrap(true)
        f.rows[i] = r
    end
    return r
end

local function place(fs, f, x, y)
    fs:ClearAllPoints()
    fs:SetPoint("TOPLEFT", f, "TOPLEFT", x, -y)
    fs:SetPoint("TOPRIGHT", f, "TOPRIGHT", -PAD, -y)
end

-- Measured again a frame after showing, as a wrapped height read before the card is drawn can come out short
local function layout(f)
    local y = PAD
    place(f.title, f, PAD, y)
    y = y + height(f.title, 15) + GAP
    place(f.lead, f, PAD, y)
    y = y + height(f.lead, 13) + GAP
    for i = 1, f.n do
        local r = f.rows[i]
        r.dash:ClearAllPoints()
        r.dash:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, -y)
        place(r.text, f, PAD + BULLET_W, y)
        y = y + height(r.text, 13) + ROW_GAP
    end
    place(f.hint, f, PAD, y + GAP - ROW_GAP)
    y = y + GAP - ROW_GAP + height(f.hint, 12)
    f:SetHeight(y + PAD)
end

function BC:Hide()
    _pending = nil
    if _card then _card:Hide() end
end

-- The portrait some quests show beside the window sits where the card would, so the card goes beside it or its border
local function dock(f)
    local frame = _G.QuestFrame
    local anchor = frame
    for _, name in ipairs({ "QuestModelScene", "QuestNPCModel" }) do
        local p = _G[name]
        if p and p.IsVisible and p:IsVisible() then
            anchor = (p.Border and p.Border.IsShown and p.Border:IsShown()) and p.Border or p
            break
        end
    end
    f:ClearAllPoints()
    f:SetFrameStrata(frame:GetFrameStrata())
    f:SetFrameLevel(frame:GetFrameLevel() + 10)
    f:SetPoint("TOPLEFT", anchor, "TOPRIGHT", DOCK_GAP, 0)
end

-- Beside Blizzard's quest window, or near the top of the screen when a dialog addon has hidden it
local function show(questID, docked)
    local A = avail()
    if not (A and A:HoldsForBreadcrumb(questID)) then return end
    _card = _card or build()
    local f = _card
    if not f then return end
    A:SkippedBreadcrumbs(questID, _skipped)
    local lines = crumbLines(A, _skipped)
    f.title:SetText(#lines > 1 and L["Breadcrumbs still open"] or L["Breadcrumb still open"])
    local lead = #lines > 1 and L["Accepting %s closes breadcrumb quests you can still pick up:"]
                 or L["Accepting %s closes a breadcrumb quest you can still pick up:"]
    f.lead:SetText(lead:format(A:Title(questID)))
    for i = 1, #lines do
        local r = row(f, i)
        r.text:SetText(lines[i])
        r.dash:Show()
        r.text:Show()
    end
    for i = #lines + 1, #f.rows do
        f.rows[i].dash:Hide()
        f.rows[i].text:Hide()
    end
    f.n = #lines
    if docked then
        dock(f)
    else
        f:ClearAllPoints()
        f:SetFrameStrata("DIALOG")
        f:SetPoint("TOP", UIParent, "TOP", 0, FLOAT_Y)
    end
    layout(f)
    f:Show()
    _named = questID
    C_Timer.After(0, function() if f:IsShown() then layout(f) end end)
end

-- A frame after the offer, once Blizzard's own handler has shown its window or closed it, as it closes an item's offer
local function decide(questID)
    if _pending ~= questID then return end
    _pending = nil
    local frame = _G.QuestFrame
    if frame and frame:IsVisible() then return show(questID, true) end
    if _closedAt and _closedAt >= _detailAt then return end
    show(questID, false)
end

local function autoAccepted()
    local f = _G.QuestGetAutoAccept
    if type(f) ~= "function" then return false end
    local ok, v = pcall(f)
    return ok and v == true
end

-- A quest the server accepted for you never waits on an Accept
local function onDetail()
    BC:Hide()
    _named = nil
    local A = avail()
    if not (A and A:WarnsBeforeAccept()) then return end
    if autoAccepted() then return end
    local f = _G.GetQuestID
    local questID = type(f) == "function" and f() or nil
    if type(questID) ~= "number" or questID <= 0 then return end
    _pending, _detailAt = questID, GetTime()
    C_Timer.After(0, function() decide(questID) end)
end

function BC:OnEnable()
    if not ns.CLASSIC_QUEST_AVAILABLE then return end
    local Events = ns:GetSubsystem("Events")
    local function hide() BC:Hide() end
    Events:On("QUEST_DETAIL", onDetail)
    for _, event in ipairs({ "QUEST_FINISHED", "QUEST_GREETING", "QUEST_PROGRESS", "QUEST_COMPLETE", "GOSSIP_SHOW" }) do
        Events:On(event, hide)
    end
    -- Era and TBC pass the log index first, so the quest is the last argument, and another quest accepted leaves the card
    Events:On("QUEST_ACCEPTED", function(_, ...)
        local questID = select(select("#", ...), ...)
        if questID == nil or questID ~= _named then return end
        local A = avail()
        if A then A:MarkWarned(questID) end
        _named = nil
        BC:Hide()
    end)
    -- The quest window calls CloseQuest on every hide, and the game calls it for an offer it will not show
    if hooksecurefunc and _G.CloseQuest then
        hooksecurefunc("CloseQuest", function()
            _closedAt = GetTime()
            BC:Hide()
        end)
    end
end
