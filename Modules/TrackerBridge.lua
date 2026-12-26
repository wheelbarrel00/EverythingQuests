local _, ns = ...
local L = ns.L

local Bridge = ns:RegisterSubsystem("TrackerBridge", {})

local CHAIN_ICON = "Interface\\AddOns\\EverythingQuests\\Media\\chain.tga"
local EQ_ICON    = "Interface\\AddOns\\EverythingQuests\\Media\\Textures\\eq-logo-v3.tga"

-- Header icons run right to left from EQOT's cogwheel, so the chain sits next to it and EQ's logo beyond.
local CHAIN_ORDER = 10
local EQ_ORDER    = 20

-- Lands between Focus (30) and Open in Map & Quest Log (40).
local DIRECTIONS_ORDER = 35
local SHOW_MAP_ORDER = 36
local JOURNEY_ORDER = 37
-- Lands between Open in Map & Quest Log (40) and Pop Out Quest Details (50).
local CHAIN_MENU_ORDER = 45
local DUNGEON_MENU_ORDER = 46

local function eqot()
    return _G.EQObjectiveTracker
end

-- '## Dependencies:' cannot set a minimum version, so an EQOT without the API module lands here nil.
local function api()
    local T = eqot()
    local mod = T and T.GetModule and T:GetModule("API")
    if not (mod and mod.AddMenuItem) then return nil end
    return mod
end

local function warnMissing()
    print("|cffEBB706EQ|r: " .. L["EQ Objective Tracker is not loaded, so the tracker is unavailable."])
end

function Bridge:ChainIconEnabled()
    local DB = ns:GetSubsystem("DB")
    return not DB or DB.db.profile.general.showChainGuideIcon ~= false
end

-- Added and removed here, since the setting lives in EQ's profile and EQOT's dbKey reads only its own.
function Bridge:ApplyChainIcon()
    local A = api()
    if not A then return end

    -- Only where a TOC lists the Chain Guide, or the icon would sit there doing nothing.
    if not self:ChainIconEnabled() or not ns:GetSubsystem("ChainGuide") then
        A:RemoveHeaderIcon("eq-chainguide")
        return
    end

    A:AddHeaderIcon({
        id      = "eq-chainguide",
        texture = CHAIN_ICON,
        tooltip = L["Open the Chain Guide"],
        order   = CHAIN_ORDER,
        onClick = function()
            local CG = ns:GetSubsystem("ChainGuide")
            if CG then CG:Toggle() end
        end,
    })
end

local function chainFor(questID)
    local CG = ns:GetSubsystem("ChainGuide")
    return questID and CG and CG.FindChainForQuest and CG:FindChainForQuest(questID) or nil
end

-- Shown only for a quest the Chain Guide lists, so no other quest gets a row that leads nowhere.
function Bridge:ApplyChainMenu()
    local A = api()
    if not A or not ns:GetSubsystem("ChainGuide") then return end

    A:AddMenuItem({
        id         = "eq-chainguide",
        providerID = "quests",
        label      = L["Open Chain Guide"],
        order      = CHAIN_MENU_ORDER,
        shouldShow = function(_, questID) return chainFor(questID) ~= nil end,
        onClick    = function(_, questID)
            local chainID = chainFor(questID)
            if not chainID then return end
            local CG = ns:GetSubsystem("ChainGuide")
            CG:Open()
            CG:NavigateChain(chainID, questID)
        end,
    })
end

-- Only on a quest that belongs to a dungeon or raid in the guide's data
function Bridge:ApplyDungeonMenu()
    local A = api()
    local DG = ns:GetSubsystem("Dungeons")
    if not (A and DG and DG.Available and DG:Available()) then return end
    A:AddMenuItem({
        id         = "eq-dungeons",
        providerID = "quests",
        label      = L["Open dungeon guide"],
        order      = DUNGEON_MENU_ORDER,
        shouldShow = function(_, questID)
            local D = ns:GetSubsystem("DungeonsData")
            return D ~= nil and D:ForQuest(questID) ~= nil
        end,
        onClick    = function(_, questID)
            local D = ns:GetSubsystem("DungeonsData")
            local id = D and D:ForQuest(questID)
            if id then DG:Open(id) end
        end,
    })
end

function Bridge:EQIconEnabled()
    local DB = ns:GetSubsystem("DB")
    return not DB or DB.db.profile.general.showEQIcon ~= false
end

-- EQOT's cogwheel opens its own options, so this icon is the tracker's only way into EQ's options.
function Bridge:ApplyEQIcon()
    local A = api()
    if not A then return end

    if not self:EQIconEnabled() then
        A:RemoveHeaderIcon("eq-options")
        return
    end

    A:AddHeaderIcon({
        id      = "eq-options",
        texture = EQ_ICON,
        tooltip = L["Open the Everything Quests options"],
        order   = EQ_ORDER,
        onClick = function()
            local O = ns:GetSubsystem("Options")
            if O then O:Toggle() end
        end,
    })
end

function Bridge:OpenTrackerOptions()
    local T = eqot()
    local Options = T and T.GetModule and T:GetModule("Options")
    if Options and Options.Toggle then
        Options:Toggle()
        return true
    end
    warnMissing()
    return false
end

-- EQOT's focus module follows super-track on WoW Forever since 1.27.0 and on retail since 2.25.0, so an older EQOT on retail announces nothing
local function followsSuperTrack()
    local T = eqot()
    local Focus = T and T.GetModule and T:GetModule("Focus")
    return Focus and Focus.FollowsSuperTrack and Focus:FollowsSuperTrack() and true or false
end

-- Era and TBC have no super-track for EQOT to follow, and no game arrow beside EQ's
function Bridge:FocusArrowOffered()
    return (self._focusArrow and followsSuperTrack()) and true or false
end

function Bridge:FocusArrowOn()
    -- Where no box shows, a saved false could never be ticked back, so it is not read
    if not self:FocusArrowOffered() then return true end
    local DB = ns:GetSubsystem("DB")
    local on = DB and DB.db.profile.general.focusArrow
    -- Unset, it stays on for WoW Forever, as it shipped, and is off for retail, where it is new
    if on == nil then return ns.HAS_CLASSIC_SPAWNS and true or false end
    return on ~= false
end

-- Off takes down only an arrow the focus placed. On runs the listener on the quest focused now, and does nothing with none focused
function Bridge:ApplyFocusArrowSetting()
    if not self:FocusArrowOn() then
        ns:GetSubsystem("QuestArrow"):ClearFollowed()
        return
    end
    local A = api()
    if A and A.GetFocus and self._focusArrow then self._focusArrow.onFocus(A:GetFocus()) end
end

local LENT_TICK = 0.5

-- A focus that comes back does so within a frame of the guidance stopping, or starting over for another place. Sometimes it never does, and the same quest focused later is a choice
local function lend(J, questID)
    Bridge._lent, Bridge._lentIdle, Bridge._lentMoved, Bridge._lentGone = questID, 0, 0, nil
    Bridge._lentTo = questID and J:Goal()
    if not questID or Bridge._lentWatched then return end
    Bridge._lentWatched = true
    local function tick()
        Bridge._lentIdle = J:Guiding() and 0 or Bridge._lentIdle + 1
        if Bridge._lentIdle > 1 and Bridge._lent then Bridge._lent, Bridge._lentGone = nil, true end
        local goal = J:Goal()
        -- Never handed back, the quest is no longer the one focused, and goes once the journey is over
        if Bridge._lentGone and not goal then
            Bridge._focused, Bridge._lentGone = nil, nil
            ns:GetSubsystem("QuestArrow"):ClearFollowed()
        end
        Bridge._lentMoved = goal == Bridge._lentTo and 0 or Bridge._lentMoved + 1
        if Bridge._lentMoved > 1 then Bridge._lentTo, Bridge._lentMoved = goal, 0 end
        if not (Bridge._lent or Bridge._lentGone) then Bridge._lentWatched = false return end
        C_Timer.After(LENT_TICK, tick)
    end
    C_Timer.After(LENT_TICK, tick)
end

-- Seconds between two focuses given back, so an addon that keeps taking it is not fought on every frame
local GIVE_BACK = 1

-- The game tracks one thing at a time, so a walk's waypoint takes the focus from the very quest it leads to. Focused again, the quest keeps it, and Shortest Path Forever goes on with its own arrow and no waypoint
local function giveBack(J, Arrow, questID)
    local S = _G.C_SuperTrack
    if not (S and S.SetSuperTrackedQuestID and S.GetSuperTrackedQuestID) then return end
    -- Asked a frame later, once the journey is known and the click behind it settled
    local function taken()
        return questID ~= nil and Bridge._focused == questID and J:Walking() and J:OwnWaypoint()
            and J:LeadsTo(questID, Arrow:StandIn() and Arrow:Shows(questID)) and not UnitIsDeadOrGhost("player")
    end
    local wait = Bridge._gaveAt and Bridge._gaveAt + GIVE_BACK - GetTime() or 0
    C_Timer.After(math.max(0, wait), function()
        if (S.GetSuperTrackedQuestID() or 0) ~= 0 or not taken() then return end
        -- Taken and given back within one frame, the quest never left the tracker's focus and is not announced again
        local A = api()
        local shown = A and A.GetFocus and select(2, A:GetFocus())
        Bridge._gaveAt, Bridge._given, Bridge._gave = GetTime(), shown ~= questID and questID or nil, (Bridge._gave or 0) + 1
        S.SetSuperTrackedQuestID(questID)
    end)
end

-- A walk that turns to the focused quest while it runs changes nothing the game tells of
function Bridge:GiveFocusBack()
    local J, Arrow = ns:GetSubsystem("Journey"), ns:GetSubsystem("QuestArrow")
    if J and Arrow then giveBack(J, Arrow, self._focused) end
end

-- EQOT announces the focused row without coordinates, so EQ places the arrow, from its own data or the game's
function Bridge:ApplyFocusArrow()
    local A = api()
    if not (A and A.AddFocusListener) then return end
    if not ns:GetSubsystem("QuestArrow") then return end

    local listener = {
        id      = "eq-quest-arrow",
        -- Only these providers' entry ids are quest ids, World Quests' wherever super-track is followed
        onFocus = function(providerID, entryID)
            local Arrow = ns:GetSubsystem("QuestArrow")
            if not Arrow or (providerID ~= "quests" and providerID ~= "worldquests") then return end
            local last = Bridge._focused
            local J = ns:GetSubsystem("Journey")
            local lent, lentTo = Bridge._lent, Bridge._lentTo
            local given = Bridge._given and GetTime() - Bridge._gaveAt <= GIVE_BACK and Bridge._given
            Bridge._given = nil
            -- A walking step takes the focus for the game's own waypoint, and hands it back when its guidance stops or starts over for another place
            lend(J, J and not entryID and J:Walking() and last or nil)
            -- The focus EQ itself just gave back
            if entryID and entryID == given then return end
            if J and not entryID then giveBack(J, Arrow, last) end
            -- For a journey EQ planned that is no reason to end it, nor to let the quest go while an errand or a corpse run is walked
            if J and not entryID and (J:TookFocus() or (Arrow:Journeys() and J:Walking())) then return end
            Bridge._focused = entryID
            -- Ahead of the clear below, so with the box off no follow or clear takes down an arrow EQ holds
            if not Bridge:FocusArrowOn() then
                -- TomTom restores this character's EQ waypoints from an earlier session, a follow saved before the box went off among them
                Arrow:ClearLeftovers()
                return
            end
            -- Each quest picked up on a trip can take the focus, and the trip still has its other stops to make
            if J and Arrow:Journeys() and J:TripRuns() then return end
            -- A focus handed back is no new choice, so it starts no journey, takes no new arrow's place and sets none again at the spot just reached
            if J and entryID and entryID == lent then
                if Arrow:JustReplaced() or (J:JustEnded() and Arrow:Follows(entryID)) then return end
                if Arrow:Journeys() and (not J:Guiding() or J:Goal() ~= lentTo) then return end
            end
            -- The focus's own arrow, or any arrow for the quest just let go, so Get Directions for another quest stays
            if not entryID then
                if Arrow:Follows(last) then Arrow:Clear() else Arrow:ClearFollowed() end
                return
            end
            -- An arrow already held for this quest stays. A quest nothing can place yet stays followed with no waypoint, so its arrow comes once a spot is known
            if not (Arrow:PointAtQuest(entryID) or Arrow:Holds(entryID)) then
                Arrow:Follow(entryID, true)
            end
        end,
    }
    if A:AddFocusListener(listener) then self._focusArrow = listener end
end

-- Guarded per method: '## Dependencies:' cannot promise an EQOT new enough to offer the switch.
function Bridge:SupportsBlizzardTracker()
    local A = api()
    return (A and type(A.GetBlizzardTrackerSetting) == "function"
            and type(A.SetBlizzardTrackerSetting) == "function") and true or false
end

function Bridge:GetBlizzardTrackerSetting()
    local A = api()
    return (A and A.GetBlizzardTrackerSetting and A:GetBlizzardTrackerSetting()) and true or false
end

-- Why Blizzard's tracker runs this session: "setting", "gamepad" (EQOT's WoW Forever box with the Gamepad UI on), or nil
function Bridge:BlizzardTrackerReason()
    local A = api()
    if not (A and type(A.BlizzardTrackerReason) == "function") then return nil end
    local ok, why = pcall(A.BlizzardTrackerReason, A)
    return ok and why or nil
end

function Bridge:SetBlizzardTrackerSetting(on)
    local A = api()
    return (A and A.SetBlizzardTrackerSetting and A:SetBlizzardTrackerSetting(on)) and true or false
end

-- A zero delay folds a frame's burst of watch changes into one repaint.
local repaintPending = false
local function repaint()
    repaintPending = false
    local Cache = ns:GetSubsystem("Cache")
    if Cache then Cache:InvalidateWatched() end
    local P = ns:GetSubsystem("MapPOIProvider")
    if P and P.provider and P.provider.RefreshAllData then
        P.provider:RefreshAllData()
    end
    local MM = ns:GetSubsystem("MinimapQuestPins")
    if MM and MM.Rebuild then MM:Rebuild() end
end

local function requestRepaint()
    if repaintPending then return end
    repaintPending = true
    C_Timer.After(0, repaint)
end

-- Checked per call, because EQOT's own window empties Blizzard's list behind every add.
local function watchChanged()
    if ns.Compat.BlizzardTrackerInUse() then requestRepaint() end
end

-- Classic's tracked-only filter reads lists EQ hears no quest event for, so changes repaint from here.
function Bridge:ApplyTrackedRepaint()
    -- OnDirty and hooksecurefunc both register for good, so this runs once.
    if self._trackedRepaint then return end

    -- Wired whichever tracker is in use, since EQOT may read that choice after this runs.
    local classicWatch = not (C_QuestLog and C_QuestLog.GetQuestWatchType)
        and type(_G.AddQuestWatch) == "function" and type(_G.RemoveQuestWatch) == "function"
    local TS = ns.Compat.TrackedSet()
    local fromSet = TS and type(TS.OnDirty) == "function"
    if not (classicWatch or fromSet) then return end
    self._trackedRepaint = true
    if classicWatch then
        -- Blizzard's Classic shift-click, auto-watch and quest timer all go through these two.
        hooksecurefunc("AddQuestWatch", watchChanged)
        hooksecurefunc("RemoveQuestWatch", watchChanged)
    end
    if fromSet then pcall(TS.OnDirty, TS, requestRepaint) end
end

local ZONE_COUNTER_ID = "eq-forever-zones"

-- Its quest count catches the log arriving at login, which fires no QUEST_ACCEPTED. Era and TBC have only the bare global
local function questsInLog()
    local count = (C_QuestLog and C_QuestLog.GetNumQuestLogEntries) or _G.GetNumQuestLogEntries
    if not count then return nil end
    local shown, quests = count()
    return quests or shown
end

-- EQOT's own reads miss accepts and level changes and can read EQ's caches before they clear, so EQ tells it of each
local function watchQuestChanges(changed)
    local Events = ns:GetSubsystem("Events")
    Events:On("QUEST_ACCEPTED", changed)
    Events:On("QUEST_TURNED_IN", changed)
    Events:On("QUEST_REMOVED", changed)
    Events:On("PLAYER_LEVEL_UP", changed)
    Events:On("PLAYER_LEVEL_CHANGED", changed)
    local lastInLog = questsInLog()
    Events:On("QUEST_LOG_UPDATE", function()
        local n = questsInLog()
        if n ~= lastInLog then
            lastInLog = n
            changed()
        end
    end)
end

-- EQOT's zone bar counts quest lines, which Forever lacks, so on Forever EQ counts the zone from its own chains
function Bridge:ApplyZoneCounter()
    local A = api()
    if not (A and A.AddZoneCounter and A.ZoneCountChanged) then return end
    local CS = ns:GetSubsystem("ChainGuideClassicSource")
    -- EQ Objective Tracker's bar routes zones on WoW Forever only
    if not (CS and ns.Compat.IsForever()) then return end
    if self._zoneCounter then return end
    self._zoneCounter = A:AddZoneCounter({
        id    = ZONE_COUNTER_ID,
        count = function(mapID) return CS:ZoneCount(mapID) end,
    }) and true or false
    if not self._zoneCounter then return end

    watchQuestChanges(function() A:ZoneCountChanged() end)
end

function Bridge:ZoneCountChanged()
    local A = self._zoneCounter and api()
    if A and A.ZoneCountChanged then A:ZoneCountChanged() end
end

local CHAIN_SOURCE_ID = "eq-chains"
local CHAIN_SETTLE = 0.2

-- No client quest line names a Classic quest's chain, so EQOT's count after a title asks EQ on WoW Forever, Era and TBC, never on retail
function Bridge:ApplyChainSource()
    local A = api()
    if not (A and A.AddChainSource and A.ChainChanged) then return end
    local CS = ns:GetSubsystem("ChainGuideClassicSource")
    if not (CS and ns.HAS_CLASSIC_SPAWNS) or self._chainSource then return end
    self._chainSource = A:AddChainSource({
        id    = CHAIN_SOURCE_ID,
        chain = function(questID) return CS:ChainStep(questID) end,
    }) and true or false
    if not self._chainSource then return end

    -- Settled after the gate's own handlers, and never from inside chain, which EQOT calls while it draws
    local Events = ns:GetSubsystem("Events")
    watchQuestChanges(function() Events:Debounce("eq-chain-changed", CHAIN_SETTLE, function() A:ChainChanged() end) end)
end

function Bridge:ChainChanged()
    local A = self._chainSource and api()
    if A and A.ChainChanged then A:ChainChanged() end
end

local DISTANCE_ID = "eq-distance"

-- EQOT's Distance sort asks the game on retail and Forever, and only Era and TBC list the module that answers here
function Bridge:ApplyDistanceSource()
    local A = api()
    if not (A and A.AddDistanceSource and A.DistanceChanged) then return end
    local D = ns:GetSubsystem("QuestDistance")
    if not D or self._distance then return end
    self._distance = A:AddDistanceSource({
        id       = DISTANCE_ID,
        distance = function(questID) return D:Yards(questID) end,
    }) and true or false
    if self._distance then D:Watch(function() Bridge:QuestPlacesChanged() end) end
end

local ZONE_SOURCE_ID = "eq-zones"

-- EQOT's current zone filter asks the game's map on retail and Forever. Era and TBC's quest log names one zone per quest
function Bridge:ApplyZoneSource()
    local A = api()
    if not (A and A.AddZoneSource and A.ZonesChanged) then return end
    local D = ns:GetSubsystem("QuestDistance")
    if not D or self._zoneSource then return end
    self._zoneSource = A:AddZoneSource({
        id     = ZONE_SOURCE_ID,
        inZone = function(questID, mapID) return D:InZone(questID, mapID) end,
    }) and true or false
    if self._zoneSource then D:Watch(function() Bridge:QuestPlacesChanged() end) end
end

function Bridge:QuestPlacesChanged()
    local A = api()
    if not A then return end
    if self._distance then A:DistanceChanged() end
    if self._zoneSource then A:ZonesChanged() end
end

local function say(text) print("|cffEBB706EQ|r: " .. text) end

-- The nearest objective still needed, or the hand-in once the quest is ready, as the arrow places it
local function questPlace(questID)
    local Arrow = ns:GetSubsystem("QuestArrow")
    local mapID, x, y, title
    if Arrow and Arrow.PointFor then mapID, x, y, title = Arrow:PointFor(questID) end
    title = title or (ns.Util and ns.Util.QuestTitle and ns.Util.QuestTitle(questID, true)) or tostring(questID)
    if not mapID then
        say((L["No place is known yet for the next step of %s."]):format(title))
        return nil
    end
    return mapID, x, y, title, Arrow
end

local function zoneName(mapID)
    local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
    return info and info.name or tostring(mapID)
end

-- On Era and TBC, which keep this row in place of the Chain Guide's: the arrow, else the place in chat and the map
function Bridge:Directions(questID)
    local mapID, x, y, title, Arrow = questPlace(questID)
    if not mapID then return end
    if Arrow:Available() and Arrow:Set(mapID, x, y, title, questID) then return end
    say((L["Next step for %1$s: %2$s in %3$s."]):format(title, ("%.1f, %.1f"):format(x * 100, y * 100), zoneName(mapID)))
    if Arrow.Hint then Arrow:Hint() end
    local QB = ns:GetSubsystem("QuestBrowser")
    if QB and QB.ShowMap then QB:ShowMap(mapID) end
end

-- A journey to the quest's next place, whichever arrow is picked. The arrow slot takes it where arrows go to Shortest Path Forever already
function Bridge:PlanJourney(questID)
    local J = ns:GetSubsystem("Journey")
    if not (J and J:Present()) then return end
    local mapID, x, y, title, Arrow = questPlace(questID)
    if not mapID then return end
    local taken
    if Arrow:Journeys() then
        taken = Arrow:Set(mapID, x, y, title, questID)
    else
        taken = J:AddWaypoint(mapID, x, y, { title = title, questID = questID })
    end
    if not taken then
        say(L["Shortest Path Forever did not take the journey. Its journeys may be turned off, or the game gives no position here."])
    elseif J:Waiting() or Arrow:Waiting() then
        say(L["The journey starts when combat ends."])
    end
end

function Bridge:ApplyJourneyMenu()
    local A = api()
    if not (A and ns:GetSubsystem("Journey")) then return end
    A:AddMenuItem({
        id         = "eq-journey",
        providerID = "quests",
        label      = L["Plan journey"],
        order      = JOURNEY_ORDER,
        shouldShow = function()
            local J = ns:GetSubsystem("Journey")
            return J ~= nil and J:Present()
        end,
        onClick    = function(_, questID) Bridge:PlanJourney(questID) end,
    })
end

-- The map at the quest's next place with its markers lit, and no arrow
function Bridge:ShowOnMap(questID)
    local mapID = questPlace(questID)
    if not mapID then return end
    local QB = ns:GetSubsystem("QuestBrowser")
    if QB and QB.ShowMap then
        QB:ShowMap(mapID, function() if ns.QuestPinFlash then ns.QuestPinFlash(questID) end end)
    end
end

-- Whether the player turned EQOT's zone bar on, so no quest says it is left out of a bar that is not there
function Bridge:ZoneBarShown()
    local A = api()
    return (self._zoneCounter and A and A.ZoneBarShown and A:ZoneBarShown()) and true or false
end

function Bridge:OnEnable()
    local A = api()
    if not A then
        warnMissing()
        return
    end

    -- Era and TBC: on retail and WoW Forever the tracker's own Open in Map & Quest Log already opens the map on the quest
    if ns.HAS_CLASSIC_SPAWNS and not ns.Compat.IsForever() and ns:GetSubsystem("QuestBrowser") then
        A:AddMenuItem({
            id         = "eq-directions",
            providerID = "quests",
            label      = L["Get Directions"],
            order      = DIRECTIONS_ORDER,
            onClick    = function(_, questID) Bridge:Directions(questID) end,
        })
        A:AddMenuItem({
            id         = "eq-showmap",
            providerID = "quests",
            label      = L["Show on Map"],
            order      = SHOW_MAP_ORDER,
            onClick    = function(_, questID) Bridge:ShowOnMap(questID) end,
        })
    elseif ns:GetSubsystem("ChainGuideWaypoint") then
        A:AddMenuItem({
            id         = "eq-directions",
            providerID = "quests",
            label      = L["Get Directions"],
            order      = DIRECTIONS_ORDER,
            onClick    = function(_, questID)
                local WP = ns:GetSubsystem("ChainGuideWaypoint")
                if WP and WP.GoTo then WP:GoTo(questID) end
            end,
        })
    end
    self:ApplyJourneyMenu()
    self:ApplyChainMenu()
    self:ApplyDungeonMenu()

    self:ApplyChainIcon()
    self:ApplyEQIcon()
    self:ApplyFocusArrow()
    self:ApplyTrackedRepaint()
    self:ApplyZoneCounter()
    self:ApplyDistanceSource()
    self:ApplyZoneSource()
    self:ApplyChainSource()
end
