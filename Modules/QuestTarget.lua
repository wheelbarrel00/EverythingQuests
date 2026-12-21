local _, ns = ...
local L = ns.L

-- Only the game may choose a target, so the key clicks a secure macro that EQ rewrites out of combat with the nearest names
local QT = ns:RegisterSubsystem("QuestTarget", {})

local BUTTON_NAME = "EQQuestTargetButton"
local MAX_NAMES   = 6
local MACRO_LIMIT = 255
local MOVE_YARDS  = 30
local TICK        = 2
local NAME_WAIT   = 1
local NAME_TRIES  = 3
local FAR         = math.huge

local KIND_SLAY, KIND_LOOT = 1, 3
local OBJ_TYPE = { [KIND_SLAY] = "monster", [KIND_LOOT] = "item" }

local HEAD  = "/cleartarget\n"
local LINE  = "/targetexact "
local SKULL = "/tm [harm,nodead] !8\n"
local TAIL  = "/cleartarget [dead]\n/targetlasttarget [noexists]"

QT._names, QT._tries, QT._picked = {}, {}, {}
local _names, _tries, _picked = QT._names, QT._tries, QT._picked
local _world, _open, _seen, _best, _order, _near, _askedAt = {}, {}, {}, {}, {}, {}, {}

local function core()
    return LibStub and LibStub("HereBeDragons-2.0", true)
end

local function skullOn()
    local DB = ns:GetSubsystem("DB")
    local map = DB and DB.db.profile.map
    return (map and map.questTargetSkull) == true
end

local function secret(v) return _G.issecretvalue and _G.issecretvalue(v) end

local function hasBit(mask, i)
    return math.floor(mask / 2 ^ i) % 2 == 1
end

-- The game names a creature by id only once it has loaded it, so a nil here is asked again a moment later
local _tip
local function nameOf(id)
    local n = _names[id]
    if n then return n end
    if (_tries[id] or 0) >= NAME_TRIES then return nil end
    -- A try counts only once the last answer has had time to load
    local now = GetTime()
    if _askedAt[id] and now - _askedAt[id] < NAME_WAIT then return nil end
    _askedAt[id] = now
    _tries[id] = (_tries[id] or 0) + 1
    _tip = _tip or CreateFrame("GameTooltip", "EQQuestTargetScanTip", UIParent, "GameTooltipTemplate")
    _tip:SetOwner(UIParent, "ANCHOR_NONE")
    _tip:ClearLines()
    pcall(_tip.SetHyperlink, _tip, "unit:Creature-0-0-0-0-" .. id .. "-0")
    local fs = _G.EQQuestTargetScanTipTextLeft1
    local text = fs and fs:GetText()
    _tip:Hide()
    if secret(text) then return nil end
    if type(text) ~= "string" or text == "" or text == _G.UNKNOWNOBJECT then return nil end
    _names[id] = text
    return text
end

-- A quest's spawn points on the player's continent in world yards, read again on another continent
local function worldPoints(HBD, qid, pinst)
    local w = _world[qid]
    if w and w.inst == pinst then return w end
    w = { inst = pinst, n = 0, wx = {}, wy = {}, mask = {}, kind = {} }
    _world[qid] = w
    local spawns = ns.Compat and ns.Compat.ClassicSpawns and ns.Compat.ClassicSpawns()
    for map, list in pairs(spawns and spawns[qid] or {}) do
        for i = 1, #list do
            local v = list[i]
            local kind = math.floor(v % 1e9 / 1e8)
            if OBJ_TYPE[kind] then
                local rest = v % 1e8
                local wx, wy, inst = HBD:GetWorldCoordinatesFromZone(math.floor(rest / 1e4) / 1e4, (rest % 1e4) / 1e4, map)
                if wx and inst == pinst then
                    local k = w.n + 1
                    w.n, w.wx[k], w.wy[k], w.mask[k], w.kind[k] = k, wx, wy, math.floor(v / 1e9), kind
                end
            end
        end
    end
    return w
end

local function nearest(w, kind, slot, px, py)
    local best = FAR
    if not (w and px) then return best end
    for k = 1, w.n do
        if w.kind[k] == kind and hasBit(w.mask[k], slot) then
            local dx, dy = w.wx[k] - px, w.wy[k] - py
            local d = dx * dx + dy * dy
            if d < best then best = d end
        end
    end
    return best
end

local function addQuests(set, list)
    for _, v in pairs(list or {}) do
        if type(v) == "table" then addQuests(set, v) else set[v] = true end
    end
end

-- Inside an instance: the quests the dungeon guide does there, its area, and the names a quest log heading can match
local function instanceHere()
    if not (IsInInstance and IsInInstance()) then return nil end
    local here = { zone = GetRealZoneText and GetRealZoneText() }
    if GetInstanceInfo then
        local ok, name, _, _, _, _, _, _, id = pcall(GetInstanceInfo)
        if ok then
            here.name = name
            if id and not secret(id) then
                for _, d in pairs(ns.CLASSIC_DUNGEONS or {}) do
                    if d.map == id then
                        here.area, here.quests = d.area, {}
                        addQuests(here.quests, d.pickup)
                        addQuests(here.quests, d.inside)
                        break
                    end
                end
            end
        end
    end
    return here
end

local function filedHere(here, qid, q)
    if here.quests and here.quests[qid] then return true end
    local zone = ns.CLASSIC_QUEST_ZONE
    if here.area and zone and zone[qid] == 1e7 + here.area then return true end
    local h = q.zone
    if not h or secret(h) then return false end
    return (here.zone ~= nil and not secret(here.zone) and h == here.zone)
        or (here.name ~= nil and not secret(here.name) and h == here.name)
end

-- Creatures still needed for an unfinished kill or loot objective, nearest spawn first, then by id
function QT:Candidates()
    wipe(_best)
    wipe(_order)
    local Cache = ns:GetSubsystem("Cache")
    local mobs = ns.CLASSIC_QUEST_NPCS
    if not (Cache and mobs) then return _order end
    wipe(_near)
    local HBD = core()
    local px, py, pinst
    if HBD then px, py, pinst = HBD:GetPlayerWorldPosition() end
    -- Inside an instance the game gives no position, so that instance's own quests come first
    local here = not px and instanceHere() or nil
    for qid, q in pairs(Cache:All()) do
        local list = mobs[qid]
        if list and q.objectives and not q.isComplete then
            wipe(_open)
            wipe(_seen)
            for _, o in ipairs(q.objectives) do
                local t = o.type
                if t then
                    local slot = _seen[t] or 0
                    _seen[t] = slot + 1
                    if not o.finished then _open[t .. slot] = true end
                end
            end
            local w = (HBD and px and pinst) and worldPoints(HBD, qid, pinst) or nil
            for i = 1, #list do
                local v = list[i]
                local kind = math.floor(v % 1e8 / 1e7)
                local slot = math.floor(v / 1e8)
                local otype = OBJ_TYPE[kind]
                if otype and _open[otype .. slot] then
                    local id = v % 1e7
                    local key = qid * 1000 + kind * 100 + slot
                    local d = _near[key]
                    if not d then
                        if here then
                            d = filedHere(here, qid, q) and 0 or FAR
                        else
                            d = nearest(w, kind, slot, px, py)
                        end
                        _near[key] = d
                    end
                    if not _best[id] then _order[#_order + 1] = id end
                    if not _best[id] or d < _best[id] then _best[id] = d end
                end
            end
        end
    end
    table.sort(_order, function(a, b)
        if _best[a] ~= _best[b] then return _best[a] < _best[b] end
        return a < b
    end)
    return _order
end

-- The nearest names that fit one macro, nearest written last so it wins, and whether a name is still loading
function QT:MacroText()
    local order = self:Candidates()
    wipe(_picked)
    local used = #HEAD + #TAIL + (skullOn() and #SKULL or 0)
    local names, pending = {}, false
    local waiting = 0
    for i = 1, #order do
        if #names + waiting >= MAX_NAMES then break end
        local id = order[i]
        local name = nameOf(id)
        if not name then
            if (_tries[id] or 0) < NAME_TRIES then
                pending = true
                -- A name still loading keeps its place, so farther creatures are not asked for meanwhile
                waiting = waiting + 1
            end
        elseif not _picked[name] then
            local cost = #LINE + #name + 1
            if used + cost <= MACRO_LIMIT then
                used = used + cost
                _picked[name] = true
                names[#names + 1] = name
            end
        end
    end
    if #names == 0 then return "", pending end
    local parts = { HEAD }
    for i = #names, 1, -1 do parts[#parts + 1] = LINE .. names[i] .. "\n" end
    if skullOn() then parts[#parts + 1] = SKULL end
    parts[#parts + 1] = TAIL
    return table.concat(parts), pending
end

local _lastX, _lastY, _waiting

function QT:Refresh()
    local btn = self.button
    if not btn then return end
    local Events = ns:GetSubsystem("Events")
    if InCombatLockdown() then
        Events:RunWhenOutOfCombat("QuestTarget", function() QT:Refresh() end)
        return
    end
    local text, pending = self:MacroText()
    if btn:GetAttribute("macrotext") ~= text then btn:SetAttribute("macrotext", text) end
    local HBD = core()
    if HBD then _lastX, _lastY = HBD:GetPlayerWorldPosition() end
    if pending and not _waiting then
        _waiting = true
        C_Timer.After(NAME_WAIT, function()
            _waiting = false
            QT:Refresh()
        end)
    end
end

local function movedFar()
    local HBD = core()
    if not HBD then return false end
    local x, y = HBD:GetPlayerWorldPosition()
    if not (x and _lastX) then return x ~= nil and _lastX == nil end
    local dx, dy = x - _lastX, y - _lastY
    return dx * dx + dy * dy >= MOVE_YARDS * MOVE_YARDS
end

-- What the key picked, or a red line in the game's own error text when it found no living quest mob
local function checkTarget()
    local name = UnitExists("target") and UnitName("target")
    -- A secret name cannot be compared, so no line is shown for it
    if name and secret(name) then return end
    if name and _picked[name] and not UnitIsDead("target") then return end
    if UIErrorsFrame then UIErrorsFrame:AddMessage(L["No quest mob nearby"], 1.0, 0.1, 0.1, 1.0) end
end

-- The press the game acted on, by its own rule, since the button hears both the key going down and coming up
local function acted(btn, down)
    local onDown = SecureActionButton_ShouldUseOnKeyDown and SecureActionButton_ShouldUseOnKeyDown(btn)
    return (down and true or false) == (onDown and true or false)
end

local function makeButton()
    local btn = CreateFrame("Button", BUTTON_NAME, UIParent, "SecureActionButtonTemplate")
    btn:RegisterForClicks("AnyUp", "AnyDown")
    btn:SetAttribute("type", "macro")
    btn:SetAttribute("macrotext", "")
    btn:SetScript("PostClick", function(self, _, down)
        if acted(self, down) then C_Timer.After(0, checkTarget) end
    end)
    QT.button = btn
    QT:Refresh()
end

function QT:OnEnable()
    if not (ns.CLASSIC_QUEST_NPCS and ns.Compat and ns.Compat.ClassicSpawns) then return end
    local Events = ns:GetSubsystem("Events")
    Events:RunWhenOutOfCombat("QuestTargetButton", makeButton)
    local function soon() Events:Debounce("QuestTarget", 0.5, function() QT:Refresh() end) end
    Events:On("QUEST_LOG_UPDATE", soon)
    Events:On("QUEST_ACCEPTED", soon)
    Events:On("QUEST_REMOVED", function(_, questID)
        if questID then _world[questID] = nil end
        soon()
    end)
    Events:On("ZONE_CHANGED_NEW_AREA", soon)
    Events:On("PLAYER_ENTERING_WORLD", function()
        wipe(_tries)
        wipe(_askedAt)
        soon()
    end)
    C_Timer.NewTicker(TICK, function()
        if not InCombatLockdown() and movedFar() then QT:Refresh() end
    end)
    soon()
end
