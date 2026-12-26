local _, ns = ...

-- Spots a group member still needs and you do not, for the world map and the minimap
local P = ns:RegisterSubsystem("PartyPins", {})

local MAX_GROUP = 5
local PER_QUEST = 20
P._sig = ""

local TYPES = { m = "monster", o = "object", i = "item" }

function P:Enabled()
    local DB = ns:GetSubsystem("DB")
    local p = DB and DB.db and DB.db.profile
    return (p and p.map and p.map.partyPins) == true and not (p.group and p.group.partyProgress == false)
end

function P:Wanted()
    if not (ns.HAS_CLASSIC_SPAWNS and self:Enabled()) then return false end
    if not (IsInGroup and IsInGroup()) or (IsInRaid and IsInRaid()) then return false end
    return (GetNumGroupMembers and GetNumGroupMembers() or 0) <= MAX_GROUP
end

-- The client's objective order, or nil where a member's list has a gap and nothing in it can be lined up
local function inOrder(objectives)
    local n = 0
    for _ in pairs(objectives) do n = n + 1 end
    for i = 1, n do
        if not objectives[i] then return nil end
    end
    return n
end

local function allDone(objectives)
    local any = false
    for _, o in pairs(objectives) do
        any = true
        if not o.finished then return false end
    end
    return any
end

-- One quest as PointsFor reads it, an objective open while any member online still needs it. Lists that cannot be lined up leave every spot open
local function viewOf(questID, isOnline)
    local D = ns:GetSubsystem("GroupData")
    local rows = D:ForQuest(questID)
    local needed, count, aligned = false, nil, true
    for i = 1, #rows do
        local objs = rows[i].objectives
        if next(objs) ~= nil and isOnline(rows[i].name) and not allDone(objs) then
            needed = true
            local n = inOrder(objs)
            if not n or (count and n ~= count) then aligned = false end
            count = count or n
        end
    end
    if not needed then return nil end
    local view = { isComplete = false, objectives = {} }
    if not aligned then return view end
    for i = 1, #rows do
        local objs = rows[i].objectives
        if next(objs) ~= nil and isOnline(rows[i].name) and not allDone(objs) then
            for k = 1, count do
                local o = objs[k]
                local v = view.objectives[k]
                if not v then
                    v = { type = TYPES[o.typeChar] or "other", finished = true }
                    view.objectives[k] = v
                end
                if not o.finished then v.finished = false end
            end
        end
    end
    return view
end

local function signature(views)
    local parts = {}
    for i = 1, #views do
        local v = views[i]
        parts[#parts + 1] = v.questID
        for k = 1, #v.view.objectives do parts[#parts + 1] = v.view.objectives[k].finished and "x" or "o" end
    end
    return table.concat(parts, ",")
end

-- Sorted by quest id, so the quest that takes a shared spot is the same at every redraw
function P:Views()
    local out = {}
    local D = ns:GetSubsystem("GroupData")
    if not (D and self:Wanted()) then return out end
    local isOnline = D.Roster().isOnline
    local ids, n = D:Quests()
    for i = 1, n do
        local view = viewOf(ids[i], isOnline)
        if view then out[#out + 1] = { questID = ids[i], view = view } end
    end
    return out
end

-- An array of { x, y, quests = { { questID, kind, mask }, ... } }, one per spot, the first quest giving the badge
function P:SpotsFor(mapID)
    local spots = {}
    local Provider = ns:GetSubsystem("MapPOIProvider")
    local Cache = ns:GetSubsystem("Cache")
    if not (Provider and Cache and mapID) then return spots end
    local views = self:Views()
    local cells = {}
    for i = 1, #views do
        local questID, view = views[i].questID, views[i].view
        local mine = Cache:Get(questID)
        if mine and ns.QuestIsDone(mine) then mine = nil end
        -- What your own quest still needs is left to your own pins, before the limit so it cannot use up a member's share
        local n, _, source = Provider:PointsFor(questID, mapID, view, false, PER_QUEST, mine and Provider:Wanter(mine))
        -- A member's hand-in is theirs alone, and the single point is most often a hand-in
        if source == "spawn" and n > 0 then
            for k = 1, n do
                local x, y = Provider._ptX[k], Provider._ptY[k]
                local kind, mask = Provider._ptKind[k], Provider._ptMask[k]
                local at = ns.QuestPinCell(cells, x, y)
                local spot = at and spots[at]
                if not spot then
                    spots[#spots + 1] = { x = x, y = y, quests = { { questID, kind, mask } } }
                    ns.QuestPinCell(cells, x, y, #spots)
                else
                    local seen = false
                    for q = 1, #spot.quests do
                        local e = spot.quests[q]
                        seen = seen or (e[1] == questID and e[2] == kind and e[3] == mask)
                    end
                    if not seen then spot.quests[#spot.quests + 1] = { questID, kind, mask } end
                end
            end
        end
    end
    return spots
end

function P:Repaint()
    self._sig = signature(self:Views())
    local M = ns:GetSubsystem("MapPOIProvider")
    if M and M.provider and M.provider.RefreshAllData then M.provider:RefreshAllData() end
    local MM = ns:GetSubsystem("MinimapQuestPins")
    if MM and MM.Rebuild then MM:Rebuild() end
end

-- A count going up moves no pin, so only a quest or an objective opening or closing redraws
function P:OnStoreChanged()
    if signature(self:Views()) ~= self._sig then self:Repaint() end
end

function P:OnEnable()
    local D = ns:GetSubsystem("GroupData")
    local Events = ns:GetSubsystem("Events")
    if not (D and D.OnTouch and Events and ns.HAS_CLASSIC_SPAWNS) then return end
    local function soon()
        Events:Debounce("PartyPins", 0.5, function() P:OnStoreChanged() end)
    end
    D:OnTouch(soon)
    -- A group growing past five, or turning into a raid, need not change the store
    Events:On("GROUP_ROSTER_UPDATE", soon)
end
