local _, ns = ...
local L = ns.L

-- The Dungeons and Raids guide's answers: every dungeon's quests in four lanes with this character's status
local DD = ns:RegisterSubsystem("DungeonsData", {})

local LANES = { "unlock", "pickup", "inside", "after" }
DD.LANES = LANES

local function avail() return ns:GetSubsystem("AvailableQuests") end
local function browser() return ns:GetSubsystem("QuestBrowserData") end
local function cfg()
    local DB = ns:GetSubsystem("DB")
    return DB and DB.db and DB.db.profile and DB.db.profile.dungeons
end

function DD:Loaded()
    return ns.CLASSIC_DUNGEONS ~= nil and ns.CLASSIC_DUNGEON_ORDER ~= nil and avail() ~= nil and browser() ~= nil
end

function DD:Order() return ns.CLASSIC_DUNGEON_ORDER or {} end
function DD:Info(id) return ns.CLASSIC_DUNGEONS and ns.CLASSIC_DUNGEONS[id] end
function DD:ForQuest(questID) return ns.CLASSIC_DUNGEON_QUESTS and ns.CLASSIC_DUNGEON_QUESTS[questID] end

-- The client's own name for the instance, in the player's language, else the shipped English one
function DD:Name(id)
    local d = self:Info(id)
    if not d then return nil end
    if type(GetRealZoneText) == "function" and d.map then
        local ok, name = pcall(GetRealZoneText, d.map)
        if ok and type(name) == "string" and name ~= "" then return name end
    end
    return d.name
end

function DD:LevelText(id)
    local d = self:Info(id)
    if not (d and d.min) then return nil end
    if d.max and d.max > d.min then return (L["Levels %d to %d"]):format(d.min, d.max) end
    if d.max then return (L["Level %d"]):format(d.min) end
    return (L["Level %d and up"]):format(d.min)
end

-- The dungeon the player stands in, by the instance id the client reports, else by the floor the map shows
function DD:Here()
    local floor
    if C_Map and C_Map.GetBestMapForUnit then
        local ok, m = pcall(C_Map.GetBestMapForUnit, "player")
        floor = ok and m or nil
    end
    local inst
    if type(GetInstanceInfo) == "function" then
        local ok, _, kind, _, _, _, _, _, id = pcall(GetInstanceInfo)
        if ok and (kind == "party" or kind == "raid") then inst = id end
    end
    for _, id in ipairs(self:Order()) do
        local d = self:Info(id)
        if inst and d.map == inst then return id end
        for _, m in ipairs(floor and d.uiMaps or {}) do
            if m == floor then return id end
        end
    end
    return nil
end

local function extra(questID) return ns.CLASSIC_DUNGEON_EXTRA and ns.CLASSIC_DUNGEON_EXTRA[questID] end

local function sourceName(s)
    if not s then return nil end
    local kind, id = s[1], s[2]
    local shipped = ns.CLASSIC_DUNGEON_NAMES
    if kind == 1 then return ns.Compat.SourceName(1, id) or (shipped and shipped.npc[id]) end
    if kind == 2 then return ns.Compat.SourceName(2, id) or (shipped and shipped.obj[id]) end
    if kind == 3 then return shipped and shipped.item[id] end
    return nil
end

function DD:Title(questID)
    local A = avail()
    local D = A and A:Data()
    if D and D.gates[questID] then return A:Title(questID) end
    if _G.QuestUtils_GetQuestName then
        local ok, name = pcall(_G.QuestUtils_GetQuestName, questID)
        if ok and type(name) == "string" and name ~= "" then return name end
    end
    local e = extra(questID)
    return e and e[1] or ("Quest #" .. questID)
end

function DD:Level(questID)
    local A = avail()
    local lvl = A and A:QuestLevel(questID)
    if lvl then return lvl end
    local e = extra(questID)
    return e and e[3] or 0
end

-- nil when the character cannot be read yet, which shows the quest
function DD:CanTake(questID)
    local A = avail()
    if not A then return nil end
    local D = A:Data()
    if D and D.gates[questID] then return A:CanEverTake(questID) end
    local e = extra(questID)
    if not e then return nil end
    return A:CanTakeMasks(e[4], e[5])
end

local function readyToHandIn(questID)
    local Cache = ns:GetSubsystem("Cache")
    local q = Cache and Cache.Get and Cache:Get(questID)
    return q and q.isComplete == true
end

local function extraStatus(A, questID)
    local e = extra(questID)
    if A:InLog(questID) then return "log" end
    if A:IsCompleted(questID) then return "done" end
    if not e then return "notYet", "prerequisite" end
    if A:CanTakeMasks(e[4], e[5]) == false then return "closed", "race or class" end
    for _, p in ipairs(e[6]) do
        if not A:IsCompleted(p) then return "notYet", "prerequisite" end
    end
    if #e[7] > 0 then
        local any = false
        for _, p in ipairs(e[7]) do if A:IsCompleted(p) then any = true end end
        if not any then return "notYet", "prerequisite" end
    end
    if e[8] and not A:InLog(e[8]) and not A:IsCompleted(e[8]) then return "notYet", "prerequisite" end
    return "available"
end

-- log, ready, available, notYet, done or closed, and the reason for the last two
function DD:Status(questID)
    local A = avail()
    if not A then return nil end
    local D = A:Data()
    local s, reason
    if D and D.gates[questID] then
        s, reason = browser():Status(questID)
    else
        s, reason = extraStatus(A, questID)
    end
    if s == "log" and readyToHandIn(questID) then s = "ready" end
    return s, reason
end

-- Who starts it and where, as one line. Inside quests name the NPC or the item that starts them
function DD:Where(questID, lane)
    local A = avail()
    local D = A and A:Data()
    local QB = browser()
    if D and D.gates[questID] and lane ~= "inside" then
        local out = {}
        local n = A:StartsFor(questID, out)
        if n > 0 then
            -- The start on the map you stand on, else the lowest map, so a quest given in several cities reads the same each time
            local here = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
            local s = out[1]
            for i = 2, n do
                local o = out[i]
                if (o.mapID == here) ~= (s.mapID == here) then
                    if o.mapID == here then s = o end
                elseif o.mapID < s.mapID then
                    s = o
                end
            end
            local zone = QB:ZoneName(s.mapID)
            if s.kind == 3 then
                return zone and (L["An item that starts it drops in %s"]):format(zone) or nil, s
            end
            if s.name and zone then return s.name .. "  \194\183  " .. zone, s end
            return s.name or zone, s
        end
    end
    local e = extra(questID)
    local starter = e and e[9]
    local who = sourceName(starter)
    if starter and starter[1] == 3 and who then return (L["Starts from %s"]):format(who) end
    if who then return (L["%s, in the dungeon"]):format(who) end
    if lane == "inside" then return L["Starts inside the dungeon"] end
    return nil
end

local function chainTitle(steps)
    local counts, best, n = {}, nil, 0
    for _, st in ipairs(steps) do
        counts[st.title] = (counts[st.title] or 0) + 1
        if counts[st.title] > n then best, n = st.title, counts[st.title] end
    end
    return (n > 1 and best) or steps[1].title
end

local function prereqsOf(q)
    local A = avail()
    local D = A and A:Data()
    local out = {}
    local function add(list) for _, p in ipairs(list or {}) do out[#out + 1] = p end end
    if D then add(D.pre and D.pre[q]); add(D.preAll and D.preAll[q]) end
    local e = extra(q)
    if e then add(e[6]); add(e[7]) end
    return out
end

local _followers, _followersOf
local function followersOf(q)
    local A = avail()
    local D = A and A:Data()
    if _followersOf ~= D then
        _followers, _followersOf = {}, D
        local function index(tbl)
            for f, list in pairs(tbl or {}) do
                for _, p in ipairs(list) do
                    _followers[p] = _followers[p] or {}
                    _followers[p][#_followers[p] + 1] = f
                end
            end
        end
        if D then index(D.pre); index(D.preAll) end
        for f, e in pairs(ns.CLASSIC_DUNGEON_EXTRA or {}) do
            for _, p in ipairs(e[6]) do _followers[p] = _followers[p] or {}; _followers[p][#_followers[p] + 1] = f end
            for _, p in ipairs(e[7]) do _followers[p] = _followers[p] or {}; _followers[p][#_followers[p] + 1] = f end
        end
    end
    return _followers[q] or {}
end

-- The shipped English name, the same whatever the client has cached, so a run is matched the same in every language
local function englishName(q)
    local A = avail()
    local D = A and A:Data()
    local e = extra(q)
    return (D and D.names[q]) or (e and e[1])
end

-- The quest of that name among a list: where a run splits, as into an Alliance and a Horde step, the one this
-- character can take, else the lowest id
local function sameTitled(list, name)
    local found, open
    for _, q in ipairs(list) do
        if englishName(q) == name then
            if not found or q < found then found = q end
            if DD:CanTake(q) ~= false and (not open or q < open) then open = q end
        end
    end
    return open or found
end

-- A quest's place in a run of quests sharing its title, each needing the one before, and the run's length
function DD:StoryPlace(questID)
    local title = englishName(questID)
    if not title then return 1, 1 end
    local place, cur = 1, questID
    for _ = 1, 40 do
        local prev = sameTitled(prereqsOf(cur), title)
        if not prev then break end
        place, cur = place + 1, prev
    end
    local total, nxt = place, questID
    for _ = 1, 40 do
        local f = sameTitled(followersOf(nxt), title)
        if not f then break end
        total, nxt = total + 1, f
    end
    return place, total
end

local function numberSteps(steps)
    for _, st in ipairs(steps) do
        local place, total = DD:StoryPlace(st.id)
        if total > 1 then st.label = (L["%s, step %d of %d"]):format(st.title, place, total) end
    end
end

-- A chain reads as the step the character is on: one in the log, else the first not done
local function chainState(steps)
    local done, current = 0, nil
    for _, st in ipairs(steps) do
        if st.status == "done" then done = done + 1 end
        if not current and (st.status == "log" or st.status == "ready") then current = st end
    end
    if not current then
        for _, st in ipairs(steps) do
            if st.status ~= "done" then current = st break end
        end
    end
    return done, current
end

local function showAll()
    local c = cfg()
    return c ~= nil and c.ownOnly == false
end

local function wanted(id)
    if showAll() then return true end
    return DD:CanTake(id) ~= false
end

-- Closed quests leave the page, except, with the filter off, those only another race or class can take
local function shown(status, reason)
    return status ~= "closed" or (reason == "race or class" and showAll())
end

-- The rows of one lane, each a quest or a chain, with what the page shows
function DD:Rows(id, lane)
    local d = self:Info(id)
    local rows = {}
    local Group = ns:GetSubsystem("GroupData")
    local A = avail()
    for _, entry in ipairs(d and d[lane] or {}) do
        local ids = type(entry) == "table" and entry or { entry }
        local steps = {}
        for _, q in ipairs(ids) do
            if wanted(q) then
                local status, reason = self:Status(q)
                if shown(status, reason) then
                    local where, start = self:Where(q, lane)
                    steps[#steps + 1] = { id = q, title = self:Title(q), level = self:Level(q), status = status, reason = reason,
                                          where = where, start = start,
                                          repeatable = A and A:IsRepeatable(q) or false,
                                          party = Group and Group:CountForQuest(q) or 0 }
                end
            end
        end
        if #steps > 0 then
            numberSteps(steps)
            local done, current = chainState(steps)
            local head = current or steps[#steps]
            rows[#rows + 1] = {
                id = head.id, ids = ids, steps = steps, isChain = #steps > 1, done = done,
                title = (#steps > 1 and lane ~= "attune") and chainTitle(steps) or head.label or head.title, level = head.level,
                status = (#steps > 1 and done == #steps) and "done" or head.status,
                reason = head.reason, where = head.where, start = head.start, repeatable = head.repeatable,
                party = head.party, share = head.status == "log" or head.status == "ready",
            }
        end
    end
    return rows
end

-- The whole page: a raid's attunement and the four lanes, the counts, reputation, XP, bosses and the quests to share
function DD:Page(id)
    local QB = browser()
    if QB and QB.StatusPass then QB:StatusPass() end
    local page = { lanes = {}, counts = { pickup = 0, log = 0, locked = 0, inside = 0 }, done = 0, total = 0, share = {} }
    local d = self:Info(id)
    if d and d.attune then
        local rows = self:Rows(id, "attune")
        if #rows > 0 then
            local done, total = 0, 0
            for _, r in ipairs(rows) do
                for _, st in ipairs(r.steps) do
                    if st.status ~= "closed" then
                        total = total + 1
                        if st.status == "done" then done = done + 1 end
                    end
                    if st.status == "log" or st.status == "ready" then page.share[#page.share + 1] = st.id end
                end
            end
            page.lanes[1] = { key = "attune", rows = rows, done = done, total = total }
        end
    end
    for _, lane in ipairs(LANES) do
        local rows = self:Rows(id, lane)
        page.lanes[#page.lanes + 1] = { key = lane, rows = rows }
        for _, r in ipairs(rows) do
            for _, st in ipairs(r.steps) do
                local own = lane == "pickup" or lane == "inside"
                if st.status == "log" or st.status == "ready" then
                    page.counts.log = page.counts.log + 1
                    page.share[#page.share + 1] = st.id
                end
                if own and not st.repeatable and st.status ~= "closed" then
                    page.total = page.total + 1
                    if st.status == "done" then page.done = page.done + 1 end
                end
                if lane == "pickup" and st.status == "available" then page.counts.pickup = page.counts.pickup + 1 end
                if lane == "inside" and st.status ~= "done" then page.counts.inside = page.counts.inside + 1 end
                if own and st.status == "notYet" then page.counts.locked = page.counts.locked + 1 end
            end
        end
    end
    page.rep = self:Reputation(page)
    page.xp = self:XP(page)
    page.bosses = self:Bosses(id, page)
    return page
end

-- The raid whose attunement a quest is part of, the lowest raid id where it is part of two
function DD:AttuneOf(questID)
    return ns.CLASSIC_DUNGEON_ATTUNES and ns.CLASSIC_DUNGEON_ATTUNES[questID]
end

-- The XP a quest gives at the player's level: a fifth less for each level past five below it, down to a tenth, rounded
function DD:QuestXP(questID, level)
    local row = ns.CLASSIC_DUNGEON_XP and ns.CLASSIC_DUNGEON_XP[questID]
    if not row then return nil end
    local qLevel, xp = row[1], row[2]
    local mult = math.max(1, math.min(10, 2 * (qLevel - level) + 20))
    xp = xp * mult / 10
    if xp <= 100 then return 5 * math.floor((xp + 2) / 5) end
    if xp <= 500 then return 10 * math.floor((xp + 5) / 10) end
    if xp <= 1000 then return 25 * math.floor((xp + 12) / 25) end
    return 50 * math.floor((xp + 25) / 50)
end

-- The XP the dungeon's own quests still open to this character give, nil at the level cap where quests give none
function DD:XP(page)
    local level = UnitLevel and UnitLevel("player") or 0
    local cap = type(GetMaxPlayerLevel) == "function" and GetMaxPlayerLevel() or nil
    if level <= 0 or (cap and level >= cap) then return nil end
    local sum, any = 0, false
    for _, lane in ipairs(page.lanes) do
        if lane.key == "pickup" or lane.key == "inside" then
            for _, r in ipairs(lane.rows) do
                for _, st in ipairs(r.steps) do
                    if st.status ~= "done" and st.status ~= "closed" and not st.repeatable then
                        local xp = self:QuestXP(st.id, level)
                        if xp then sum, any = sum + xp, true end
                    end
                end
            end
        end
    end
    return any and sum > 0 and sum or nil
end

-- The bosses in order, each with the page's quests still to do that need one of its creatures killed or looted
function DD:Bosses(id, page)
    local d = self:Info(id)
    local out = {}
    if not (d and d.bosses) then return out end
    local mobs = ns.CLASSIC_QUEST_NPCS
    local byNpc = {}
    for _, lane in ipairs(page.lanes) do
        for _, r in ipairs(lane.rows) do
            for _, st in ipairs(r.steps) do
                if st.status ~= "done" and st.status ~= "closed" then
                    for _, v in ipairs(mobs and mobs[st.id] or {}) do
                        local npc = v % 1e7
                        byNpc[npc] = byNpc[npc] or {}
                        local list = byNpc[npc]
                        if list[#list] ~= st.id then list[#list + 1] = st.id end
                    end
                end
            end
        end
    end
    for _, b in ipairs(d.bosses) do
        local quests, seen = {}, {}
        for _, npc in ipairs(b[2]) do
            for _, q in ipairs(byNpc[npc] or {}) do
                if not seen[q] then seen[q] = true; quests[#quests + 1] = q end
            end
        end
        out[#out + 1] = { name = b[1], quests = quests }
    end
    return out
end

-- An item the client has not cached yet is asked for once, and its GET_ITEM_INFO_RECEIVED redraws the page
DD._askedItems = {}
local function itemName(itemID)
    if C_Item and C_Item.GetItemNameByID then
        local ok, name = pcall(C_Item.GetItemNameByID, itemID)
        if ok and type(name) == "string" and name ~= "" then return name end
    end
    if type(GetItemInfo) == "function" then
        local ok, name = pcall(GetItemInfo, itemID)
        if ok and type(name) == "string" and name ~= "" then return name end
    end
    if not DD._askedItems[itemID] and C_Item and C_Item.RequestLoadItemDataByID then
        DD._askedItems[itemID] = true
        pcall(C_Item.RequestLoadItemDataByID, itemID)
    end
    local shipped = ns.CLASSIC_DUNGEON_NAMES
    return shipped and shipped.item[itemID]
end
DD.ItemName = function(_, itemID) return itemName(itemID) end

local function carried(itemID)
    local fn = (C_Item and C_Item.GetItemCount) or GetItemCount
    if type(fn) ~= "function" then return nil end
    local ok, n = pcall(fn, itemID)
    return ok and type(n) == "number" and n > 0 or false
end

-- The Group Finder's name for an activity in the player's language, such as a wing
local function activityName(act)
    if C_LFGList and C_LFGList.GetActivityInfoTable then
        local ok, info = pcall(C_LFGList.GetActivityInfoTable, act)
        if ok and type(info) == "table" and type(info.fullName) == "string" and info.fullName ~= "" then return info.fullName end
    end
    return nil
end

-- The dungeon's keys: its name, whether the character has it, and where it comes from
function DD:Keys(id)
    local d = self:Info(id)
    local out = {}
    local A = avail()
    for _, k in ipairs(d and d.keys or {}) do
        local key = { lines = {} }
        if k.items then
            for _, it in ipairs(k.items) do
                key.name = key.name or itemName(it)
                if carried(it) then key.have = true end
            end
            if key.have == nil then key.have = carried(k.items[1]) end
        elseif k.quests then
            key.name = self:Title(k.quests[1])
            key.quest = k.quests[1]
            -- Having the quest in the log is enough to enter, as for The Black Morass
            key.inLog = A and A:InLog(k.quests[1]) or false
            key.have = (A and A:IsCompleted(k.quests[1])) or key.inLog
        end
        local from
        for _, q in ipairs(k.from or {}) do if not from and self:CanTake(q) ~= false then from = q end end
        from = from or (k.from and k.from[1])
        key.fromQuest = from
        if from then key.lines[#key.lines + 1] = (L["From the quest %s"]):format(self:Title(from)) end
        local src = k.drop and sourceName(k.drop)
        if src then key.lines[#key.lines + 1] = (L["Drops from %s"]):format(src) end
        local wings = {}
        for _, act in ipairs(k.wings or {}) do wings[#wings + 1] = activityName(act) end
        if #wings > 0 then key.lines[#key.lines + 1] = (L["Opens %s"]):format(table.concat(wings, ", ")) end
        local boss = k.summons and sourceName({ 1, k.summons })
        if boss then key.lines[#key.lines + 1] = (L["Summons %s"]):format(boss) end
        if k.heroic then key.lines[#key.lines + 1] = L["Needed for Heroic difficulty"] end
        if key.name then out[#out + 1] = key end
    end
    return out
end

-- The dungeon's Group Finder activities the game's own window would list for this character now
function DD:Activities(id)
    local d = self:Info(id)
    local out = {}
    if not (d and d.lfg and C_LFGList and C_LFGList.GetAvailableActivities and C_LFGList.GetActivityInfoTable) then return out end
    local offered = {}
    for _, act in ipairs(d.lfg) do
        local ok, info = pcall(C_LFGList.GetActivityInfoTable, act)
        local cat = ok and type(info) == "table" and info.categoryID
        if cat and not offered[cat] then
            offered[cat] = {}
            local filter = _G.LFGUtil_GetFilteredActivities
            local ok2, list
            if type(filter) == "function" then ok2, list = pcall(filter, cat)
            else ok2, list = pcall(C_LFGList.GetAvailableActivities, cat) end
            for _, a in ipairs(ok2 and type(list) == "table" and list or {}) do offered[cat][a] = true end
        end
        if cat and offered[cat][act] then out[#out + 1] = act end
    end
    return out
end

-- What doing the dungeon's own quests still open to this character gives, by the Quest Browser's Reputation card rules
function DD:Reputation(page)
    local QB = browser()
    if not (QB and QB.RepRewards) then return {} end
    local sum, order, names = {}, {}, {}
    for _, lane in ipairs(page.lanes) do
        if lane.key == "pickup" or lane.key == "inside" then
            for _, r in ipairs(lane.rows) do
                for _, st in ipairs(r.steps) do
                    local list = not st.repeatable and st.status ~= "done" and st.status ~= "closed" and QB:RepRewards(st.id)
                    for _, e in ipairs(list or {}) do
                        if not sum[e.faction] then order[#order + 1] = e.faction end
                        sum[e.faction] = (sum[e.faction] or 0) + e.amount
                        names[e.faction] = e.name
                    end
                end
            end
        end
    end
    table.sort(order, function(a, b) return sum[a] > sum[b] end)
    local out = {}
    for _, f in ipairs(order) do
        if names[f] and sum[f] ~= 0 then out[#out + 1] = { name = names[f], amount = sum[f] } end
    end
    return out
end

-- The list's counts for one dungeon, cheaper than a page: its own quests done and whether one is ready to pick up
function DD:Summary(id)
    local QB = browser()
    if QB and QB.StatusPass then QB:StatusPass() end
    local done, total, ready = 0, 0, false
    local A = avail()
    for _, lane in ipairs({ "pickup", "inside" }) do
        for _, entry in ipairs(self:Info(id)[lane] or {}) do
            local ids = type(entry) == "table" and entry or { entry }
            for _, q in ipairs(ids) do
                if wanted(q) and not (A and A:IsRepeatable(q)) then
                    local s = self:Status(q)
                    if s ~= "closed" then
                        total = total + 1
                        if s == "done" then done = done + 1 end
                        if s == "available" and lane == "pickup" then ready = true end
                    end
                end
            end
        end
    end
    return done, total, ready
end

-- The quests of a dungeon the character could still pick up outside, for the reminder as it zones in
function DD:Missed(id, out)
    for i = #out, 1, -1 do out[i] = nil end
    local QB = browser()
    if QB and QB.StatusPass then QB:StatusPass() end
    for _, entry in ipairs((self:Info(id) or {}).pickup or {}) do
        local ids = type(entry) == "table" and entry or { entry }
        for _, q in ipairs(ids) do
            if wanted(q) and self:Status(q) == "available" then out[#out + 1] = q end
        end
    end
    return out
end
