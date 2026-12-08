local _, ns = ...

-- Feature detection only. Never branch on WOW_PROJECT_ID or a build number - Blizzard
-- backports API into Classic builds, so a version check is wrong the moment it ships.

local function method(tbl, name)
    return type(tbl) == "table" and type(tbl[name]) == "function"
end

local Has = {}
ns.Has = Has

-- A flag is legitimate only where existence and behavior agree. Every POI, world quest and
-- C_TaskQuest name exists on Classic and returns nothing usable, so the TOC is their gate.

Has.QuestDataRequest = method(C_QuestLog, "RequestLoadQuestByID")
Has.TooltipDataUnit  = method(C_TooltipInfo, "GetUnit")

-- No flag for C_MapExplorationInfo.GetExploredAreaIDsAtPosition on purpose. MEASURED 2026-08-16
-- against a retail control: present on Era and answers nil everywhere, including ground the player
-- is standing on, while retail discriminates explored from unexplored on the identical call. A
-- hide-unexplored-markers option was built against it and removed. Do not rebuild it.

local Compat = {}
ns.Compat = Compat

-- GetNumQuestLogEntries counts only visible rows on Classic, so a collapsed header hides
-- quests that are still addressable by index. Treat it as a floor and probe past it.
local PROBE_AHEAD = 75

-- Rows are stored at their quest log index, holes and all, and the second return is the highest
-- index filled, not a count - callers pass that index back to Blizzard, so never compact it.
local function walk(out, getRow, reported)
    local last = 0
    for i = 1, reported do
        local row = getRow(i)
        if row then
            out[i] = row
            last = i
        end
    end
    for i = reported + 1, reported + PROBE_AHEAD do
        local row = getRow(i)
        if not row then break end
        out[i] = row
        last = i
    end
    return last
end

-- Classic has no C_QuestLog.GetInfo, so this flat global is its only row source. Positions
-- 1, 2, 4, 6 and 8 are all measured live now - the 1.12 layout wikis label "Classic Era" is
-- wrong here. Position 2 was the last one taken from a signature and is CONFIRMED as the level
-- by /eqsprobe port on Era 1.15.9: row 2 read title Goldtooth, [2]=8, [8]=87, and the shipped
-- quest data independently puts quest 87 at level 8. Header rows read 0 there, as they should.
local function flatRow(i)
    local title, level, _, isHeader, _, isComplete, _, questID = _G.GetQuestLogTitle(i)
    if title == nil then return nil end
    return {
        title      = title,
        level      = type(level) == "number" and level or nil,
        isHeader   = isHeader and true or false,
        questID    = questID,
        isComplete = isComplete,
    }
end

function Compat.CollectQuestLog(out)
    wipe(out)

    if method(C_QuestLog, "GetInfo") then
        local reported = method(C_QuestLog, "GetNumQuestLogEntries")
            and C_QuestLog.GetNumQuestLogEntries() or 0
        return out, walk(out, C_QuestLog.GetInfo, reported)
    end

    if type(_G.GetQuestLogTitle) ~= "function" then return out, 0 end
    local reported = 0
    if type(_G.GetNumQuestLogEntries) == "function" then
        local n = _G.GetNumQuestLogEntries()
        reported = tonumber(n) or 0
    end
    return out, walk(out, flatRow, reported)
end

local function surnameSeparator()
    local consts = _G.Constants and _G.Constants.CharacterNameSeparatorConsts
    return consts and consts.CHARACTERNAME_SURNAME_SEPARATOR or " "
end

-- On WoW Forever UnitName("player") answers a surname second and chat senders carry both names, while elsewhere the player has no second part
function Compat.PlayerFullName()
    local name, surname = UnitName("player")
    if type(surname) ~= "string" or surname == "" then return name end
    return name .. surnameSeparator() .. surname
end

-- On WoW Forever names are unique across the region, and GetRealmName has answered "" since about 2026-11-20 (read from saved keys)
local regional
function Compat.RegionalNames()
    if regional ~= nil then return regional end
    local f = _G.RegionalUniqueNamesEnabled
    if type(f) ~= "function" then regional = false return false end
    local ok, on = pcall(f)
    if ok then regional = on == true end
    return ok and on == true
end

-- The key EQ keeps a character's records under, the full name alone where names are regional
function Compat.CharacterKey()
    local name = Compat.PlayerFullName() or "?"
    if Compat.RegionalNames() then return name end
    local realm = GetRealmName and GetRealmName()
    if type(realm) ~= "string" or realm == "" then realm = _G.GetNormalizedRealmName and _G.GetNormalizedRealmName() end
    if type(realm) ~= "string" or realm == "" then realm = "?" end
    return name .. "-" .. realm
end

-- Where names are regional no two characters share a full name, so a "Full Name-Realm" key folds into it, and a first-name key is left
function Compat.RegionalKey(key)
    if type(key) ~= "string" or not Compat.RegionalNames() then return nil end
    local name = key:match("^(.-)%-")
    if not name or name == "" or not name:find(surnameSeparator(), 1, true) then return nil end
    return name
end

local firstNameKey, firstNameRead
-- This character's first-name key from 2.12.0, only where one Chain Guide record under its first name has its class and faction. Read once, before any record moves
function Compat.FirstNameKey()
    if firstNameRead then return firstNameKey end
    firstNameRead = true
    if not Compat.RegionalNames() then return nil end
    local first, surname = UnitName("player")
    if type(first) ~= "string" or first == "" or type(surname) ~= "string" or surname == "" then return nil end
    local _, class = UnitClass("player")
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    local cache = _G.EverythingQuestsChainCache
    if type(cache) ~= "table" or not class or not faction then return nil end
    local prefix = first .. "-"
    for k, v in pairs(cache) do
        if type(k) == "string" and k:sub(1, #prefix) == prefix and type(v) == "table" and v.completed ~= nil
           and v.class == class and v.faction == faction then
            if firstNameKey then firstNameKey = nil return nil end
            firstNameKey = k
        end
    end
    return firstNameKey
end

-- True while EQOT runs Blizzard's tracker in place of its window, a choice EQOT fixes at login.
function Compat.BlizzardTrackerInUse()
    local T = _G.EQObjectiveTracker
    local A = T and T.GetModule and T:GetModule("API")
    return (A and type(A.UsesBlizzardTracker) == "function" and A:UsesBlizzardTracker()) and true or false
end

-- Where the tracked set lives on Classic, resolved in ONE place because the reader below and
-- the repaint in Modules/TrackerBridge.lua must never disagree about which object owns it.
-- Absent on retail, where the module is not in EQOT's TOC and C_QuestLog answers instead.
function Compat.TrackedSet()
    if Compat.BlizzardTrackerInUse() then return nil end
    local T = _G.EQObjectiveTracker
    local TS = T and T.GetModule and T:GetModule("TrackedSet")
    return (type(TS) == "table" and type(TS.IsTracked) == "function") and TS or nil
end

-- MEASURED 2026-08-16 on Era 1.15.9 by /eqsprobe mappoi: GetQuestWatchType is absent, and the
-- pre-namespace IsQuestWatched(logIndex) answered FALSE for all 14 quests while EQOT named 10 of
-- them tracked. EQOT owns the tracked set on this flavor and empties Blizzard's list behind every
-- add, so reading that global hides every owned pin - a confident wrong answer, worse than none.
-- Read it ONLY while Blizzard's tracker is in use, when EQOT leaves that list alone.
-- Returns nil where nothing can answer, and a caller must treat nil as "cannot tell" and SHOW
-- the quest - collapsing nil into "not tracked" empties the map by the other route.
function Compat.IsQuestWatched(questID)
    if method(C_QuestLog, "GetQuestWatchType") then
        return C_QuestLog.GetQuestWatchType(questID) ~= nil
    end
    if Compat.BlizzardTrackerInUse() then
        -- By log index, the way Blizzard's own Vanilla and TBC quest log reads it.
        local getIndex, watched = _G.GetQuestLogIndexByID, _G.IsQuestWatched
        if type(getIndex) ~= "function" then return nil end
        local index = getIndex(questID)
        if not (index and index > 0) then return nil end
        -- pcall'd because a quest addon may have replaced or removed the global.
        local ok, on = pcall(watched, index)
        if not ok then return nil end
        return on and true or false
    end
    local TS = Compat.TrackedSet()
    if TS then
        local ok, tracked = pcall(TS.IsTracked, TS, questID)
        if ok then return tracked end
    end
    return nil
end

-- Sorted so a caller that caps the result keeps the same subset each run. The flat global
-- answers a set keyed by questID, not an array, so an index walk finds nothing and reads zero.
function Compat.CompletedQuestIDs(out)
    wipe(out)
    local n = 0

    if method(C_QuestLog, "GetAllCompletedQuestIDs") then
        local list = C_QuestLog.GetAllCompletedQuestIDs()
        if type(list) == "table" then
            for i = 1, #list do
                n = n + 1
                out[n] = list[i]
            end
        end
    end

    if n == 0 and type(_G.GetQuestsCompleted) == "function" then
        local set = _G.GetQuestsCompleted()
        if type(set) == "table" then
            for id, done in pairs(set) do
                if done then
                    n = n + 1
                    out[n] = id
                end
            end
        end
    end

    table.sort(out)
    return out, n
end

-- MEASURED on Era: GetQuestLogRewardXP IGNORES its argument and reports whatever quest log
-- entry is SELECTED. Existence is identical on both flavors, so the split cannot be a Has flag.
function Compat.RewardXPNeedsSelection()
    return type(_G.C_QuestLog) ~= "table" or type(_G.C_QuestLog.GetInfo) ~= "function"
end

-- WoW Forever is the one client with the Classic quest data that also has the modern quest log
function Compat.IsForever()
    return ns.HAS_CLASSIC_SPAWNS == true and not Compat.RewardXPNeedsSelection()
end

-- Opening the map on another zone from addon code taints its mapID on retail and WoW Forever (measured 2026-12-07), so the client opens it.
-- On WoW Forever under the Gamepad UI the player opens the map, as EQ Objective Tracker does. Nil means use the old route, also if the client refuses.
function Compat.OpenWorldMap(mapID)
    if ns.HAS_CLASSIC_SPAWNS and not Compat.IsForever() then return nil end
    if not (C_Map and C_Map.OpenWorldMap) then return nil end
    local IU = _G.InputUtil
    if Compat.IsForever() and IU and IU.IsGamepadUIEnabled and IU.IsGamepadUIEnabled() == true then
        print("|cffEBB706EQ|r: " .. ns.L["While the Gamepad UI is on, open the map with your controller."])
        return "gamepad"
    end
    if not pcall(C_Map.OpenWorldMap, mapID) then return nil end
    return "client"
end

-- NEVER call this from a mouseover. Each answer costs a SelectQuestLogEntry on Classic, which
-- moves the player's own quest log, so only rows missing from out are asked about.
function Compat.CollectRewardXP(rows, last, out)
    local getXP = _G.GetQuestLogRewardXP
    if type(getXP) ~= "function" then return false end

    local function want(info)
        return info and not info.isHeader and info.questID and out[info.questID] == nil
    end

    if not Compat.RewardXPNeedsSelection() then
        for i = 1, last do
            local info = rows[i]
            if want(info) then
                local ok, xp = pcall(getXP, info.questID)
                if ok and type(xp) == "number" then out[info.questID] = xp end
            end
        end
        return true
    end

    local selectEntry = _G.SelectQuestLogEntry
    if type(selectEntry) ~= "function" then return false end

    local before
    if type(_G.GetQuestLogSelection) == "function" then
        local ok, sel = pcall(_G.GetQuestLogSelection)
        if ok then before = sel end
    end

    local moved = false
    for i = 1, last do
        local info = rows[i]
        if want(info) and pcall(selectEntry, i) then
            moved = true
            local ok, xp = pcall(getXP)
            if ok and type(xp) == "number" then out[info.questID] = xp end
        end
    end

    -- Restored even when a row raised, or the quest log is left pointing somewhere the player
    -- did not put it.
    if moved and before then pcall(selectEntry, before) end
    return true
end

-- Call this rather than indexing ns.CLASSIC_QUEST_SPAWNS. Lua 5.1 has no __pairs, so a lazy
-- table cannot be made transparent - an iterating reader would silently see it empty.
-- Use ns.HAS_CLASSIC_SPAWNS for the flavor question, never the table.
-- See tools/build_questcoords.lua for why the data ships as a string.
function Compat.ClassicSpawns()
    if not ns.CLASSIC_QUEST_SPAWNS then
        local src = ns.CLASSIC_QUEST_SPAWNS_SRC
        if not src then return nil end
        local chunk = loadstring(src)
        local ok, built = pcall(chunk)
        -- A failure here must not retry on every pin drawn, so the source is dropped either way
        ns.CLASSIC_QUEST_SPAWNS_SRC = nil
        if not (ok and type(built) == "table") then return nil end
        ns.CLASSIC_QUEST_SPAWNS = built
    end
    return ns.CLASSIC_QUEST_SPAWNS
end

-- KIND picks the id space because creature and object ids overlap (261 is both Guard Thomas and
-- Damaged Crate). It is normalized first, because an object entrance arrives as kind 6.
function Compat.SourceName(kind, srcID)
    if type(srcID) ~= "number" or srcID <= 0 then return nil end
    local S = ns.CLASSIC_QUEST_SOURCES
    if not S then return nil end
    local real = (ns.QuestRealKind and ns.QuestRealKind(kind)) or kind
    local t = (real == 2) and S.obj or S.npc
    return t and t[srcID]
end

-- Classic sends plain text, not a hyperlink: the client strips a link type it does not know,
-- and GetQuestLink cannot name a quest that is not in your log.
-- The level is baked in so the receiver renders the sender's, not its own flavor's.
function Compat.QuestLinkText(questID, title, level)
    if type(questID) ~= "number" or questID <= 0 then return nil end

    if not ns.HAS_CLASSIC_SPAWNS then
        local get = _G["GetQuestLink"]
        if type(get) == "function" then
            local ok, link = pcall(get, questID)
            if ok and type(link) == "string" and link:find("|Hquest:", 1, true) then
                return link
            end
        end
    end

    if type(title) ~= "string" or title == "" then return nil end
    if type(level) == "number" and level > 0 then
        return ("[[%d] %s (%d)]"):format(level, title, questID)
    end
    return ("[%s (%d)]"):format(title, questID)
end
