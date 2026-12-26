local _, ns = ...

-- Answers the calls QuestArrow makes of TomTom with journeys in Shortest Path Forever, so an EQ arrow can go there with TomTom installed too
local J = ns:RegisterSubsystem("Journey", {})

local OWNER = "Everything Quests"
-- The owner Shortest Path Forever gives the journeys it starts for TomTom's calls
local TOMTOM_OWNER = "TomTom"
local MAX_STOPS = 64
-- Seconds after a journey ends in which the quest it hands the focus back to is that end, not a new choice
local JUST_ENDED = 1
-- Seconds between looks at whether you are alive again
local ALIVE_TICK = 2

J.waypoints = {}
local _cur, _pending, _trip

local function api()
    local S = _G.ShortestPathForever
    local A = type(S) == "table" and S.API
    if type(A) ~= "table" or (A.version ~= 1 and A.version ~= 2) then return nil end
    for _, name in ipairs({ "NavigateRoute", "Cancel", "CurrentStop", "Ended", "Active", "Journey" }) do
        if type(A[name]) ~= "function" then return nil end
    end
    return A
end

local function current(owner)
    local A = api()
    if not A then return false end
    local ok, index = pcall(A.CurrentStop, owner)
    return ok and type(index) == "number"
end

local function ended(owner)
    local A = api()
    if not A then return nil end
    local ok, reason, at = pcall(A.Ended, owner)
    if ok and type(reason) == "string" and type(at) == "number" then return reason, at end
    return nil
end

function J:Present()
    return api() ~= nil
end

local function navigate(stops)
    local A = api()
    if not A then return false end
    local ok, taken = pcall(A.NavigateRoute, OWNER, stops)
    if not (ok and taken == true) then return false end
    J:Resume()
    local Bridge = ns:GetSubsystem("TrackerBridge")
    if Bridge and Bridge.GiveFocusBack then Bridge:GiveFocusBack() end
    return true
end

-- Whose journey runs and where to, nil when there is none. One just picked tells no more than that it is loading, all through a fight
function J:Goal()
    local A = api()
    if not A then return nil end
    local ok, j, why = pcall(A.Journey)
    if not ok then return nil end
    if type(j) ~= "table" or type(j.goal) ~= "table" then return why == "loading" and why or nil end
    return ("%s:%s:%s:%s"):format(tostring(j.owner), tostring(j.goal.map), tostring(j.goal.x), tostring(j.goal.y))
end

-- Goal for a journey that is not the owner's own. A corpse run reads as a journey, and is no choice
function J:Others(owner)
    if UnitIsDeadOrGhost("player") or current(owner or OWNER) then return nil end
    return self:Goal()
end

-- before is what Others answered then. One loading then and planned now is taken for the same one
function J:PickedSince(before, owner)
    local now = self:Others(owner)
    return now ~= nil and now ~= before and before ~= "loading"
end

-- Asked for the place it already goes to, a journey whose guidance is off is left that way
function J:Resume(owner)
    local A = api()
    if A and type(A.Resume) == "function" and not self:Guiding() then pcall(A.Resume, owner or OWNER) end
end

-- Journeys are refused in combat, so one asked for then starts once combat ends and you are alive, unless EQ or the player picked another since
local function start(stops)
    _pending = nil
    local Events = ns:GetSubsystem("Events")
    if InCombatLockdown() and Events and Events.RunWhenOutOfCombat then
        _pending = stops
        local before = J:Others()
        local died = false
        local function begin()
            if _pending ~= stops then return end
            local Arrow = ns:GetSubsystem("QuestArrow")
            -- A followed quest asks again by itself once you are alive, and nothing else does
            local dead = UnitIsDeadOrGhost("player") and not (Arrow and Arrow.AsksAgain and Arrow:AsksAgain(_cur))
            -- The corpse run can still read as a journey just after you are alive, so that takes a second look
            if dead or died then
                died = dead
                C_Timer.After(ALIVE_TICK, function()
                    if _pending == stops then Events:RunWhenOutOfCombat("eq.journey", begin) end
                end)
                return
            end
            _pending = nil
            local picked = J:PickedSince(before)
            -- A journey waiting behind a corpse run cannot be read, so nothing is planned over it
            if not picked and not UnitIsDeadOrGhost("player") and navigate(stops) then return end
            local uid = _cur
            _cur, _trip = nil, nil
            -- The one it was to replace ran on through the fight
            if current(OWNER) then pcall(api().Cancel, OWNER) end
            local again = Arrow and Arrow.NotStarted and Arrow:NotStarted(uid, not picked, before)
            if not (picked or again) then
                print("|cffEBB706EQ|r: " .. ns.L["Shortest Path Forever did not take the journey. Its journeys may be turned off, or the game gives no position here."])
            end
        end
        Events:RunWhenOutOfCombat("eq.journey", begin)
        return true
    end
    return navigate(stops)
end

function J:AddWaypoint(mapID, x, y, opts)
    local questID = opts and opts.questID
    local stop = { map = mapID, x = x, y = y, title = opts and opts.title }
    if questID then
        local Cache = ns:GetSubsystem("Cache")
        local q = Cache and Cache:Get(questID)
        if q and ns.QuestIsDone and ns.QuestIsDone(q) then
            stop.handins = { questID }
        else
            stop.questID = questID
        end
    end
    if not start({ stop }) then return nil end
    _trip = nil
    _cur = { mapID, x, y, title = stop.title, questID = questID }
    wipe(self.waypoints)
    self.waypoints[mapID] = { _cur }
    return _cur
end

function J:RemoveWaypoint(uid)
    if not uid or uid ~= _cur then return end
    _cur, _pending = nil, nil
    wipe(self.waypoints)
    local A = api()
    if A and current(OWNER) then pcall(A.Cancel, OWNER) end
end

-- A journey over leaves no word with EQ, so its owner's current stop is asked for
function J:Showing(uid)
    return uid ~= nil and uid == _cur and (_pending ~= nil or current(OWNER))
end

-- One waiting gives way to a newer one Shortest Path Forever takes for TomTom, which never passes through here
function J:Forget() _pending = nil end

-- Whether a journey asked for in combat has yet to start
function J:Waiting() return _pending ~= nil end

-- Stops past the most one route holds are left out, the last one kept, as that is where the trip goes
function J:Trip(stops)
    local n = #stops
    if n == 0 then return false end
    local last = stops[n]
    for i = n, MAX_STOPS + 1, -1 do stops[i] = nil end
    if n > MAX_STOPS then stops[MAX_STOPS] = last end
    if not start(stops) then return false end
    _cur, _trip = nil, true
    wipe(self.waypoints)
    return true
end

function J:TripRuns()
    if _trip and not _pending and not current(OWNER) then _trip = nil end
    return _trip == true
end

-- Whether the quest focus was let go by the journey itself, which takes it for the game's own waypoint on each walk
function J:TookFocus()
    return self:Walking() and (current(OWNER) or current(TOMTOM_OWNER))
end

-- Whether the journey running is EQ's to this quest, or the one planned for EQ's TomTom waypoint when standIn says that is the quest's
function J:LeadsTo(questID, standIn)
    if standIn and current(TOMTOM_OWNER) then return true end
    return questID ~= nil and _cur ~= nil and _cur.questID == questID and _pending == nil and current(OWNER)
end

-- Shortest Path Forever keeps its waypoint here only while that is the one up, which tells it from a map pin of the player's
function J:OwnWaypoint()
    local saved = _G.ShortestPathForeverCharDB
    return type(saved) == "table" and saved.guideWaypoint ~= nil
end

-- Any journey's walk, the player's own included, which hands the quest focus back once its guidance stops or starts over
function J:Walking()
    local S = _G.C_SuperTrack
    return (S and S.IsSuperTrackingUserWaypoint and S.IsSuperTrackingUserWaypoint() and self:Guiding()) and true or false
end

function J:Guiding()
    local A = api()
    if not A then return false end
    local ok, on = pcall(A.Active)
    return ok and on == true
end

local function endedNow(owner)
    local reason, at = ended(owner)
    return reason ~= nil and reason ~= "cancelled" and not current(owner) and GetTime() - at <= JUST_ENDED
end

function J:JustEnded()
    return endedNow(OWNER) or endedNow(TOMTOM_OWNER)
end

J.TOMTOM_OWNER = TOMTOM_OWNER

function J:DebugLine()
    local A = api()
    if not A then return "journeys: Shortest Path Forever absent or its API not one EQ knows" end
    local reason, at = ended(OWNER)
    local Bridge = ns:GetSubsystem("TrackerBridge")
    return ("journeys: API %s.%s  EQ's running=%s  TomTom's running=%s  trip=%s  EQ's last ended=%s  took the focus=%s  given back=%d"):format(
        tostring(A.version), tostring(A.minor), tostring(current(OWNER)), tostring(current(TOMTOM_OWNER)),
        tostring(self:TripRuns()), reason and ("%s %.0fs ago"):format(reason, GetTime() - at) or "-", tostring(self:TookFocus()), Bridge and Bridge._gave or 0)
end
