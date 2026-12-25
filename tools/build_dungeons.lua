-- Builds Data/Dungeons_<flavor>.lua, the Dungeons and Raids guide's catalog, from AllTheThings (MIT), the client's own
-- Map, LFGDungeons, ContentTuning, GroupFinderActivity and DungeonEncounter tables, EQ's shipped quest tables, the quest
-- dump and the quest XP tables given with --xp (a later file wins for a quest both list).
-- usage: lua5.1 tools/build_dungeons.lua <flavor Classic|TBC|Forever> <ATT db dir> <second ATT db dir or -> <src dir> <client table dir> [<second client table dir>] [--xp=<file> ...]
local XP_FILES, pos = {}, {}
for _, a in ipairs(arg) do
    local x = a:match("^%-%-xp=(.+)$")
    if x then XP_FILES[#XP_FILES + 1] = x else pos[#pos + 1] = a end
end
local FLAVOR, ATT1, ATT2, SRC, WAGO, WAGO2 = pos[1], pos[2], pos[3], pos[4], pos[5], pos[6]
assert(FLAVOR and ATT1 and ATT2 and SRC and WAGO, "usage: build_dungeons.lua <flavor> <ATT db> <ATT db or -> <src dir> <client table dir> [<client table dir>]")
local here = arg[0]:match("^(.*[/\\])") or "./"
local root = here .. "../"

local function csv(path)
    local f = io.open(path, "rb")
    if not f then return nil end
    local text = f:read("*a"):gsub("^\239\187\191", "")
    f:close()
    local rows, row, field, i, n, quoted = {}, {}, {}, 1, #text, false
    while i <= n do
        local c = text:sub(i, i)
        if quoted then
            if c == '"' then
                if text:sub(i + 1, i + 1) == '"' then field[#field + 1] = '"'; i = i + 1 else quoted = false end
            else
                field[#field + 1] = c
            end
        elseif c == '"' then quoted = true
        elseif c == "," then row[#row + 1] = table.concat(field); field = {}
        elseif c == "\n" or c == "\r" then
            if c == "\r" and text:sub(i + 1, i + 1) == "\n" then i = i + 1 end
            row[#row + 1] = table.concat(field); field = {}
            if #row > 1 or row[1] ~= "" then rows[#rows + 1] = row end
            row = {}
        else
            field[#field + 1] = c
        end
        i = i + 1
    end
    if #field > 0 or #row > 0 then row[#row + 1] = table.concat(field); rows[#rows + 1] = row end
    local head, out = rows[1], {}
    for r = 2, #rows do
        local t = {}
        for k, name in ipairs(head) do t[name] = rows[r][k] end
        out[#out + 1] = t
    end
    return out
end

local function loadBlock(path, marker, optional)
    local f = io.open(path, "rb")
    if not f then assert(optional, "cannot open " .. path); return nil end
    local src = f:read("*a")
    f:close()
    local at = assert(src:find(marker, 1, true), "marker not found in " .. path)
    local s = src:find("return {", at, true)
    local e = src:find("}]]", s, true)
    return assert(loadstring(src:sub(s, e)))()
end

local quests = loadBlock(SRC .. "/classicQuestDB.lua", "questData = [[", true)
    or loadBlock(SRC .. "/tbcQuestDB.lua", "questData = [[")
local npcs = loadBlock(SRC .. "/classicNpcDB.lua", "npcData = [[", true) or loadBlock(SRC .. "/tbcNpcDB.lua", "npcData = [[")
local objects = loadBlock(SRC .. "/classicObjectDB.lua", "objectData = [[", true) or loadBlock(SRC .. "/tbcObjectDB.lua", "objectData = [[")
local items = loadBlock(SRC .. "/classicItemDB.lua", "itemData = [[", true) or loadBlock(SRC .. "/tbcItemDB.lua", "itemData = [[")
for _, pair in ipairs({ { "foreverQuestDB.lua", "questData = [[", quests }, { "foreverNpcDB.lua", "npcData = [[", npcs },
                        { "foreverObjectDB.lua", "objectData = [[", objects }, { "foreverItemDB.lua", "itemData = [[", items } }) do
    local extra = loadBlock(SRC .. "/" .. pair[1], pair[2], true)
    for k, v in pairs(extra or {}) do pair[3][k] = v end
end
local Q_NAME, Q_STARTEDBY, Q_FINISHEDBY, Q_REQLEVEL, Q_QUESTLEVEL, Q_RACES, Q_CLASSES = 1, 2, 3, 4, 5, 6, 7
local Q_PREGROUP, Q_PRESINGLE, Q_PARENT = 12, 13, 25

local ns = {}
for _, name in ipairs({ "QuestAvailable_", "QuestCategory_", "QuestTurnIn_", "QuestSources_" }) do
    assert(loadfile(root .. "Data/" .. name .. FLAVOR .. ".lua"))("EverythingQuests", ns)
end
local A, ZONE, SN = ns.CLASSIC_QUEST_AVAILABLE, ns.CLASSIC_QUEST_ZONE or {}, ns.CLASSIC_QUEST_SOURCES

local reader = dofile(here .. "forever_att.lua")
local att = reader(ATT1)
local att2 = ATT2 ~= "-" and reader(ATT2) or nil

-- AllTheThings keys an original dungeon by its Encounter Journal id, the client's GetInstanceInfo by its map id.
local MAP_OF = {
    [63] = 36, [64] = 33, [76] = 309, [226] = 389, [227] = 48, [228] = 230, [229] = 229, [230] = 429, [231] = 90,
    [232] = 349, [233] = 129, [234] = 47, [236] = 329, [237] = 109, [238] = 34, [239] = 70, [240] = 43, [241] = 209,
    [246] = 289, [316] = 189, [741] = 409, [742] = 469, [743] = 509, [744] = 531, [754] = 533, [760] = 249,
    [247] = 558, [248] = 543, [249] = 585, [250] = 557, [251] = 560, [252] = 556, [253] = 555, [254] = 552, [255] = 269,
    [256] = 542, [257] = 553, [258] = 554, [259] = 540, [260] = 547, [261] = 545, [262] = 546, [745] = 532, [746] = 565,
    [747] = 544, [748] = 548, [749] = 550, [750] = 534, [751] = 564, [752] = 580, [77] = 568,
}
local RAID_SIZE = { [76] = 20, [77] = 10, [741] = 40, [742] = 40, [743] = 20, [744] = 40, [754] = 40, [760] = 40, [745] = 10,
                    [746] = 25, [747] = 25, [748] = 25, [749] = 25, [750] = 25, [751] = 25, [752] = 25 }
-- The client's Group Finder names, where they differ from its Map names.
local LFG_NAME = { ["Stormwind Stockades"] = "Stormwind Stockade", ["Zul'Farak"] = "Zul'Farrak", ["Onyxia"] = "Onyxia's Lair",
                   ["Dire Maul - East"] = "Dire Maul", ["Dire Maul - West"] = "Dire Maul", ["Dire Maul - North"] = "Dire Maul",
                   ["Lower Blackrock Spire"] = "Blackrock Spire", ["Upper Blackrock Spire"] = "Blackrock Spire",
                   ["Hall of Thanes"] = "The Hall of Thanes", ["Ahn'Qiraj Ruins"] = "Ruins of Ahn'Qiraj",
                   ["Scarlet Monastery - Graveyard"] = "Scarlet Monastery", ["Scarlet Monastery - Armory"] = "Scarlet Monastery",
                   ["Scarlet Monastery - Cathedral"] = "Scarlet Monastery", ["Scarlet Monastery - Library"] = "Scarlet Monastery",
                   ["Hellfire Citadel - Hellfire Ramparts"] = "Hellfire Citadel: Ramparts",
                   ["Hellfire Citadel - Blood Furnace"] = "Hellfire Citadel: The Blood Furnace",
                   ["Hellfire Citadel - Shattered Halls"] = "Hellfire Citadel: The Shattered Halls",
                   ["Coilfang - Slave Pens"] = "Coilfang: The Slave Pens", ["Coilfang - Underbog"] = "Coilfang: The Underbog",
                   ["Coilfang - Steam Vaults"] = "Coilfang: The Steamvault", ["Auchindoun - Mana Tombs"] = "Auchindoun: Mana-Tombs",
                   ["Auchindoun - Auchenai Crypts"] = "Auchindoun: Auchenai Crypts",
                   ["Auchindoun - Sethekk Halls"] = "Auchindoun: Sethekk Halls",
                   ["Auchindoun - Shadow Labyrinth"] = "Auchindoun: Shadow Labyrinth",
                   ["Caverns of Time - Durnholde"] = "The Escape From Durnholde",
                   ["Caverns of Time - Dark Portal"] = "Opening of the Dark Portal",
                   ["Tempest Keep - The Mechanar"] = "Tempest Keep: The Mechanar",
                   ["Tempest Keep - The Botanica"] = "Tempest Keep: The Botanica",
                   ["Tempest Keep - The Arcatraz"] = "Tempest Keep: The Arcatraz",
                   ["Serpentshrine Cavern"] = "Coilfang: Serpentshrine Cavern", ["Hyjal Past"] = "The Battle for Mount Hyjal" }

local mapRows = csv(WAGO .. "/Map.csv") or {}
local mapName, mapArea = {}, {}
for _, r in ipairs(mapRows) do
    local id = tonumber(r.ID)
    if r.InstanceType == "1" or r.InstanceType == "2" then
        mapName[id] = r.MapName_lang
        local area = tonumber(r.AreaTableID)
        if area and area > 0 then mapArea[id] = area end
    end
end
local levels = {}
local function addLevels(rows, tuning)
    for _, r in ipairs(rows or {}) do
        if r.TypeID ~= "4" and r.TypeID ~= "5" then
            local name = LFG_NAME[r.Name_lang] or r.Name_lang
            local lo, hi = tonumber(r.MinLevel), tonumber(r.MaxLevel)
            if not lo and tuning then
                local t = tuning[r.ContentTuningID]
                lo = t and tonumber(t.MinLevelSquish)
            end
            if lo and lo > 0 then
                local have = levels[name]
                if not have then levels[name] = { lo, hi }
                else
                    have[1] = math.min(have[1], lo)
                    if hi then have[2] = math.max(have[2] or hi, hi) end
                end
            end
        end
    end
end
local tuningRows = csv(WAGO .. "/ContentTuning.csv")
local tuning
if tuningRows then tuning = {}; for _, r in ipairs(tuningRows) do tuning[r.ID] = r end end
addLevels(csv(WAGO .. "/LFGDungeons.csv"), tuning)
-- WoW Forever's tables give only the lowest level, so the highest comes from the Era client's Group Finder.
local eraMax = {}
if WAGO2 then
    for _, r in ipairs(csv(WAGO2 .. "/LFGDungeons.csv") or {}) do
        local name = LFG_NAME[r.Name_lang] or r.Name_lang
        local hi = tonumber(r.MaxLevel)
        if hi and hi > 0 then eraMax[name] = math.max(eraMax[name] or 0, hi) end
    end
end

-- The Group Finder's dungeon and raid activities on each map, and their lowest level and highest suggested level.
local activities, actLevels = {}, {}
for _, r in ipairs(csv(WAGO .. "/GroupFinderActivity.csv") or {}) do
    if r.GroupFinderCategoryID == "2" or r.GroupFinderCategoryID == "114" then
        local m, id = tonumber(r.MapID), tonumber(r.ID)
        activities[m] = activities[m] or {}
        activities[m][#activities[m] + 1] = id
        local lo, hi = tonumber(r.MinLevel), tonumber(r.MaxLevelSuggestion)
        local have = actLevels[m]
        if lo and lo > 0 and hi and hi > 0 then
            actLevels[m] = have and { math.min(have[1], lo), math.max(have[2], hi) } or { lo, hi }
        end
    end
end
for _, list in pairs(activities) do table.sort(list) end

-- Each map's bosses as the client lists them, from its own table and else the second client's.
local encounterRows, olderMaps = {}, {}
for n, dir in ipairs({ WAGO, WAGO2 or WAGO }) do
    local byMap = {}
    for _, r in ipairs(csv(dir .. "/DungeonEncounter.csv") or {}) do
        local m = tonumber(r.MapID)
        byMap[m] = byMap[m] or {}
        -- Difficulties 0 and 1 are both a dungeon's normal one
        local diff = tonumber(r.DifficultyID) or 0
        byMap[m][#byMap[m] + 1] = { name = r.Name_lang, order = tonumber(r.OrderIndex) or 0, id = tonumber(r.ID),
                                    diff = diff == 1 and 0 or diff }
    end
    for m, rows in pairs(byMap) do
        if not encounterRows[m] then encounterRows[m] = rows end
        if n == 2 then olderMaps[m] = true end
    end
end
local BOSS_NAMES = dofile(here .. "boss_names.lua").NAMED
-- Creatures by name, the elites, rare elites and bosses only
local npcByName = {}
local function norm(name) return (name:lower():gsub("[^%w]", "")) end
for id, row in pairs(npcs) do
    if type(row[1]) == "string" and (row[6] == 1 or row[6] == 2 or row[6] == 3) then
        local key = norm((row[1]:gsub("%s*%(%d+%)$", "")))
        npcByName[key] = npcByName[key] or {}
        table.insert(npcByName[key], id)
    end
end
for _, ids in pairs(npcByName) do table.sort(ids) end
-- Seasonal versions share a map under other difficulties, so a name no creature carries there is a seasonal boss
local droppedBosses = {}
local function bossesOf(map, dungeon, areas, encounterOrder, raid)
    local groups, sizes = {}, {}
    for _, r in ipairs(encounterRows[map] or {}) do
        groups[r.diff] = groups[r.diff] or {}
        table.insert(groups[r.diff], r)
    end
    local diffs = {}
    for d, rows in pairs(groups) do
        diffs[#diffs + 1] = d
        sizes[d] = #rows
        table.sort(rows, function(a, b) if a.order ~= b.order then return a.order < b.order end return a.id < b.id end)
    end
    table.sort(diffs, function(a, b) if sizes[a] ~= sizes[b] then return sizes[a] > sizes[b] end return a < b end)
    local seen, seenNpc, out = {}, {}, {}
    for _, d in ipairs(diffs) do
        for _, r in ipairs(groups[d]) do
            if not seen[r.name] then
                seen[r.name] = true
                local ids, fresh = {}, false
                local named = {}
                local names = { r.name }
                for _, n in ipairs(BOSS_NAMES[r.name] or {}) do names[#names + 1] = n end
                for _, n in ipairs(names) do
                    for _, id in ipairs(npcByName[norm(n)] or {}) do named[#named + 1] = id end
                end
                -- Where one of a name's creatures spawns in the dungeon, the others are namesakes, not its heroic copies
                local inside, insideName = {}, {}
                for _, id in ipairs(named) do
                    local spawns = npcs[id] and npcs[id][7]
                    if type(spawns) == "table" then
                        for a in pairs(spawns) do
                            if areas[a] then
                                inside[#inside + 1] = id
                                insideName[norm(npcs[id][1])] = true
                                break
                            end
                        end
                    end
                end
                for _, id in ipairs(named) do
                    local row = npcs[id]
                    local copyOf = row[1]:match("^(.-)%s*%(%d+%)$")
                    if copyOf and type(row[7]) ~= "table" and insideName[norm(copyOf)] then inside[#inside + 1] = id end
                end
                for _, id in ipairs(#inside > 0 and inside or named) do
                    ids[#ids + 1] = id
                    if not seenNpc[id] then fresh = true end
                    seenNpc[id] = true
                end
                if fresh or (#ids == 0 and not olderMaps[map]) then out[#out + 1] = { r.name, ids }
                elseif #ids == 0 then droppedBosses[#droppedBosses + 1] = r.name .. " (" .. dungeon .. ")" end
            end
        end
    end
    local primary, alphabetical = diffs[1] and groups[diffs[1]] or {}, true
    for k = 2, #primary do if primary[k].name < primary[k - 1].name then alphabetical = false end end
    local rank, ranked = {}, 0
    for i, b in ipairs(out) do
        for _, id in ipairs(b[2]) do
            local at = encounterOrder[id]
            if at and (not rank[i] or at < rank[i]) then rank[i] = at end
        end
        if rank[i] then ranked = ranked + 1 end
    end
    -- The client orders the fights only in the older client's dungeons and in raids, so an alphabetical list or a newer dungeon takes AllTheThings' order
    if (alphabetical or not (olderMaps[map] or raid)) and ranked >= 2 and ranked * 2 >= #out then
        local idx = {}
        for i in ipairs(out) do idx[i] = i end
        local last = #out + 1000
        table.sort(idx, function(a, b)
            local ra, rb = rank[a] or (last + a), rank[b] or (last + b)
            if ra ~= rb then return ra < rb end
            return a < b
        end)
        local sorted = {}
        for k, i in ipairs(idx) do sorted[k] = out[i] end
        out = sorted
    end
    return out
end

-- The quest XP tables: [questID] = { quest level, XP at that level }.
local questXP = {}
for _, path in ipairs(XP_FILES) do
    local chunk = assert(loadfile(path))
    local XP = { db = {} }
    setfenv(chunk, { QuestieLoader = { ImportModule = function() return XP end } })
    chunk()
    for q, v in pairs(XP.db) do
        if type(v) == "table" and (v[1] or 0) > 0 and (v[2] or 0) > 0 then questXP[q] = { v[1], v[2] } end
    end
end

-- Entrances EQ already ships in its own source, in area coordinates of the parent area.
local entrances = loadBlock(SRC .. "/dungeonEntrances.lua", "dungeonEntrances = [[", true) or {}
local area2ui = loadBlock(SRC .. "/areaIdToUiMapId.lua", "areaIdToUiMapId = [[")
local mapsXform = io.open(SRC .. "/foreverMaps.lua", "rb") and dofile(SRC .. "/foreverMaps.lua") or nil

-- The ways into WoW Forever's own dungeons, by dungeon name, in Forever's map space (foreverEntrances.lua, from build_peer_forever.lua)
local ownWays = {}
do
    local f = io.open(SRC .. "/foreverEntrances.lua", "rb")
    if f then
        f:close()
        for _, row in pairs(dofile(SRC .. "/foreverEntrances.lua")) do
            local list = {}
            for k = 2, #row do
                local m = area2ui[row[k][1]]
                list[#list + 1] = { assert(m and m > 0 and m, "no map for an entrance of " .. row[1]), row[k][2] / 100, row[k][3] / 100 }
            end
            ownWays[row[1]] = list
        end
    end
end

local inst = {}
local function takeInstances(r, firstWins)
    for id, i in pairs(r.instances) do
        local have = inst[id]
        if not have then
            inst[id] = { id = id, maps = i.maps, points = i.points, raid = i.raid, quests = {} }
        elseif not firstWins then
            if #have.points == 0 then have.points = i.points end
            if #have.maps == 0 then have.maps = i.maps end
        end
    end
    for qid, q in pairs(r.quests) do
        if q.inst and inst[q.inst] and quests[qid] then inst[q.inst].quests[qid] = true end
    end
end
takeInstances(att, true)
if att2 then
    -- A second database fills only what the first lacks: an instance, its floors, its entrance, a quest's instance.
    local first = {}
    for id in pairs(inst) do first[id] = true end
    takeInstances(att2, false)
    for id in pairs(inst) do
        if first[id] then
            for qid in pairs(inst[id].quests) do
                local q1 = att.quests[qid]
                if q1 and q1.inst and q1.inst ~= id then inst[id].quests[qid] = nil end
            end
        end
    end
end

local function zoneKeyArea(qid)
    local k = ZONE[qid]
    if k and k >= 1e7 and k < 2e7 then return k - 1e7 end
end

-- Each instance's log heading is the area most of its quests are filed under.
for id, i in pairs(inst) do
    local votes = {}
    for qid in pairs(i.quests) do
        local a = zoneKeyArea(qid)
        if a then votes[a] = (votes[a] or 0) + 1 end
    end
    local best, n = nil, 0
    for a, c in pairs(votes) do if c > n or (c == n and a < best) then best, n = a, c end end
    i.map = MAP_OF[id] or (mapName[id] and id) or nil
    -- The client's own area for the map wins: Onyxia's quests are filed under Dire Maul's heading, for one.
    i.area = (i.map and mapArea[i.map]) or best
    i.voteArea = best
end
local ownArea = {}
for _, i in pairs(inst) do if i.area then ownArea[i.area] = true end end
for _, i in pairs(inst) do
    if i.voteArea and i.voteArea ~= i.area and ownArea[i.voteArea] then i.voteArea = nil end
end
local byArea, areaClaims = {}, {}
for id, i in pairs(inst) do if i.area then areaClaims[i.area] = (areaClaims[i.area] or 0) + 1; byArea[i.area] = id end end
for a, c in pairs(areaClaims) do
    if c > 1 then
        byArea[a] = nil
        io.stderr:write(string.format("-- AREA CLAIMED TWICE: %d, so no quest joins by its heading\n", a))
    end
end
-- A heading joins a quest to its dungeon unless AllTheThings places it in another (the Caverns of Time share one heading).
local attInst = {}
for _, r in ipairs({ att, att2 }) do
    for qid, q in pairs(r and r.quests or {}) do if q.inst and not attInst[qid] then attInst[qid] = q.inst end end
end
for qid in pairs(quests) do
    local a = zoneKeyArea(qid)
    local id = a and byArea[a]
    if id and (not attInst[qid] or attInst[qid] == id) then inst[id].quests[qid] = true end
end

local function list(v)
    if type(v) == "number" then return { v } end
    if type(v) == "table" then local out = {}; for _, x in ipairs(v) do out[#out + 1] = x end; return out end
    return {}
end
-- Each quest once, as a quest can name one prerequisite in both its any-of and all-of lists
local function prereqs(qid)
    local out, seen = {}, {}
    local function add(p) if not seen[p] then seen[p] = true; out[#out + 1] = p end end
    local any, all = A.pre and A.pre[qid], A.preAll and A.preAll[qid]
    if any or all or A.gates[qid] then
        for _, p in ipairs(list(any)) do add(p) end
        for _, p in ipairs(list(all)) do add(p) end
    else
        local r = quests[qid] or {}
        for _, p in ipairs(list(r[Q_PREGROUP])) do add(p) end
        for _, p in ipairs(list(r[Q_PRESINGLE])) do add(p) end
    end
    local par = (A.parent and A.parent[qid]) or (quests[qid] and quests[qid][Q_PARENT])
    if type(par) == "number" and par > 0 then add(par) end
    if A.startsWith and A.startsWith[qid] then add(A.startsWith[qid]) end
    return out
end
local function startsInside(qid)
    local s = A.start[qid]
    if not s then return true end
    for _, pts in pairs(s) do
        for _, v in ipairs(pts) do if math.floor(v / 1e8) % 10 < 5 then return false end end
    end
    return true
end
local leadsTo = {}
for b, follows in pairs(A.leads or {}) do for _, f in ipairs(follows) do leadsTo[b] = leadsTo[b] or {}; leadsTo[b][f] = true end end

local followers = {}
for qid in pairs(quests) do
    for _, p in ipairs(prereqs(qid)) do followers[p] = followers[p] or {}; followers[p][#followers[p] + 1] = qid end
end

local function known(qid) return A.gates[qid] or A.start[qid] or ZONE[qid] or ns.CLASSIC_QUEST_TURNIN[qid] end
local function gone(qid) return A.ended and A.ended[qid] ~= nil end
local function repeatable(qid)
    local g = A.gates[qid]
    if g then return math.floor(g / 1e8) % 10 % 2 == 1 end
    local r = quests[qid]
    return r and r[24] and r[24] % 2 == 1 or false
end
local extra, extraNames, unnamedExtra = {}, { npc = {}, obj = {}, item = {} }, {}

local function sourceOf(field)
    if type(field) ~= "table" then return nil end
    if field[1] and field[1][1] then return { 1, field[1][1] } end
    if field[2] and field[2][1] then return { 2, field[2][1] } end
    if field[3] and field[3][1] then return { 3, field[3][1] } end
end
local function nameSource(s)
    if not s then return end
    local kind, id = s[1], s[2]
    if kind == 1 and not SN.npc[id] then extraNames.npc[id] = npcs[id] and npcs[id][1] end
    if kind == 2 and not SN.obj[id] then extraNames.obj[id] = objects[id] and objects[id][1] end
    if kind == 3 then extraNames.item[id] = items[id] and items[id][1] end
end
-- A quest with a record and no place to start keeps a row for who starts and takes it, its gates read from the record
local function needExtra(qid)
    local recorded = A.gates[qid] and A.names[qid]
    if recorded and A.start[qid] then return end
    local r = quests[qid]
    if not r then return end
    if type(r[Q_NAME]) ~= "string" or r[Q_NAME] == "" then unnamedExtra[#unnamedExtra + 1] = qid return end
    local start, finish = sourceOf(r[Q_STARTEDBY]), sourceOf(r[Q_FINISHEDBY])
    nameSource(start)
    nameSource(finish)
    extra[qid] = { name = r[Q_NAME], req = r[Q_REQLEVEL] or 0, lvl = r[Q_QUESTLEVEL] or 0, races = r[Q_RACES] or 0,
                   classes = r[Q_CLASSES] or 0, pre = recorded and {} or list(r[Q_PREGROUP]), one = recorded and {} or list(r[Q_PRESINGLE]),
                   parent = not recorded and (type(r[Q_PARENT]) == "number" and r[Q_PARENT] > 0) and r[Q_PARENT] or nil,
                   start = start, finish = finish }
end

-- A quest whose objective sits inside a dungeon is marked at its entrance in the shipped spawn data; those entrance
-- points, read back here, add the quest to that dungeon even when nothing else files it there.
local function convertPt(m, x, y)
    local xf = mapsXform and mapsXform[m]
    if xf then return xf[1] * x + xf[2], xf[3] * y + xf[4] end
    return x, y
end
local entranceQuests = {}
do
    local sp = {}
    local chunk = assert(loadfile(root .. "Data/QuestSpawns_" .. FLAVOR .. ".lua"))
    setfenv(chunk, setmetatable({}, { __index = _G }))
    chunk("EverythingQuests", sp)
    local spawns = assert(loadstring(sp.CLASSIC_QUEST_SPAWNS_SRC))()
    for qid, maps in pairs(spawns) do
        for m, points in pairs(maps) do
            for _, v in ipairs(points) do
                if math.floor(v % 1e9 / 1e8) >= 5 then
                    local rest = v % 1e8
                    local key = string.format("%d:%d:%d", m, math.floor(rest / 1e4), rest % 1e4)
                    entranceQuests[key] = entranceQuests[key] or {}
                    entranceQuests[key][qid] = true
                end
            end
        end
    end
end
-- The areas a dungeon's objectives are filed under: its own area, the alternative its entrance row names, and any
-- area whose row names it as the alternative.
local function areasOf(area)
    local set = {}
    if not area then return set end
    set[area] = true
    local row = entrances[area]
    if row and row[1] then set[row[1]] = true end
    for k, r in pairs(entrances) do if r[1] == area then set[k] = true end end
    return set
end
local function entranceKeys(areas, name)
    local keys = {}
    for _, w in ipairs(ownWays[name] or {}) do
        local cx, cy = math.floor(w[2] * 1e4 + 1e-6), math.floor(w[3] * 1e4 + 1e-6)
        for dx = -1, 1 do
            for dy = -1, 1 do keys[string.format("%d:%d:%d", w[1], cx + dx, cy + dy)] = true end
        end
    end
    for a in pairs(areas) do
        for _, e in ipairs(entrances[a] and entrances[a][2] or {}) do
            local m = area2ui[e[1]]
            if m and m > 0 then
                local x, y = convertPt(m, e[2] / 100, e[3] / 100)
                local cx, cy = math.floor(x * 1e4), math.floor(y * 1e4)
                -- The spawn data rounded the same point on its own, so a neighboring unit is the same entrance.
                for dx = -1, 1 do
                    for dy = -1, 1 do keys[string.format("%d:%d:%d", m, cx + dx, cy + dy)] = true end
                end
            end
        end
    end
    return keys
end
-- How many of a quest's objectives have a creature, object or item source spawning in each area.
local function objectiveAreas(qid)
    local count = {}
    local r = quests[qid]
    local o = r and r[10]
    if type(o) ~= "table" then return count end
    local function objective(npcIds, objIds)
        local spawnAreas = {}
        for _, id in ipairs(npcIds) do
            local n = npcs[id]
            if n and type(n[7]) == "table" then for a in pairs(n[7]) do spawnAreas[a] = true end end
        end
        for _, id in ipairs(objIds) do
            local b = objects[id]
            if b and type(b[4]) == "table" then for a in pairs(b[4]) do spawnAreas[a] = true end end
        end
        for a in pairs(spawnAreas) do count[a] = (count[a] or 0) + 1 end
    end
    for _, c in ipairs(o[1] or {}) do objective({ c[1] }, {}) end
    for _, c in ipairs(o[2] or {}) do objective({}, { c[1] }) end
    for _, c in ipairs(o[3] or {}) do
        local it = items[c[1]]
        if it then objective(it[2] or {}, it[3] or {}) end
    end
    for _, k in ipairs(o[5] or {}) do objective(type(k[1]) == "table" and k[1] or {}, {}) end
    return count
end

-- The Caverns of Time dungeons sit in client areas no entrance row uses, so their rows are named here
local ENTRANCE_AREA = { [251] = 2367, [255] = 2366, [750] = 3606 }
local zoneMaps = {}
for _, m in pairs(area2ui) do if m and m > 0 then zoneMaps[m] = true end end

local membership, out, pageQuests = {}, {}, {}
local LANE_RANK = { inside = 1, pickup = 2, after = 3, unlock = 4 }
-- WoW Forever has not opened these raids. Each stays out while the quest data marks any of its quests not released.
local FOREVER_NOT_RELEASED = { [76] = "Zul'Gurub", [743] = "Ruins of Ahn'Qiraj", [744] = "Ahn'Qiraj Temple", [754] = "Naxxramas" }
local ids, heldBack = {}, {}
for id, i in pairs(inst) do
    local count, unreleased = 0, 0
    for q in pairs(i.quests) do
        count = count + 1
        if A.ended and A.ended[q] == 4 then unreleased = unreleased + 1 end
    end
    if FLAVOR == "Forever" and FOREVER_NOT_RELEASED[id] then
        heldBack[#heldBack + 1] = unreleased > 0 and FOREVER_NOT_RELEASED[id]
            or (FOREVER_NOT_RELEASED[id] .. " (no longer needed: no quest of it is marked not released)")
        if unreleased > 0 then count = 0 end
    end
    if count > 0 and i.map then ids[#ids + 1] = id end
end
table.sort(heldBack)

local function lvlOf(qid)
    local g = A.gates[qid]
    if g then return math.floor(g / 1e9) % 100 end
    local r = quests[qid]
    return r and r[Q_QUESTLEVEL] or 0
end

-- Quests joined into chains where each step has one step before it and one after it among them.
local function chainsOf(members, inOrder)
    local rows = {}
    local prevOf, nextCount, nextOf = {}, {}, {}
    for q in pairs(members) do
        local ps = {}
        for _, p in ipairs(prereqs(q)) do if members[p] then ps[#ps + 1] = p end end
        if #ps == 1 then prevOf[q] = ps[1]; nextCount[ps[1]] = (nextCount[ps[1]] or 0) + 1; nextOf[ps[1]] = q end
    end
    local inChain = {}
    local heads = {}
    for q in pairs(members) do
        local p = prevOf[q]
        if not (p and nextCount[p] == 1) then heads[#heads + 1] = q end
    end
    -- The longest run of members before a quest, so an attunement lists chains of one level after the chain they wait for
    local depth = {}
    local function depthOf(q)
        if not depth[q] then
            depth[q] = 0
            local d = 0
            for _, p in ipairs(prereqs(q)) do if members[p] then d = math.max(d, depthOf(p) + 1) end end
            depth[q] = d
        end
        return depth[q]
    end
    table.sort(heads, function(a, b)
        local la, lb = lvlOf(a), lvlOf(b)
        if la ~= lb then return la < lb end
        local da, db = inOrder and depthOf(a) or 0, inOrder and depthOf(b) or 0
        if da ~= db then return da < db end
        return a < b
    end)
    for _, h in ipairs(heads) do
        local chain, q = {}, h
        while q and not inChain[q] do
            chain[#chain + 1] = q
            inChain[q] = true
            local n = nextOf[q]
            q = (n and nextCount[q] == 1 and prevOf[n] == q) and n or nil
        end
        rows[#rows + 1] = chain
    end
    return rows
end

-- Each quest marked at an entrance goes to the dungeon behind it, and where several share one entrance, such as
-- Blackrock Mountain, to the one holding most of its objectives. A quest no rule settles goes nowhere and is logged.
local byObjective, unsettled = {}, {}
do
    local claims = {}
    for _, id in ipairs(ids) do
        local areas = areasOf(inst[id].area)
        for a in pairs(areasOf(inst[id].voteArea)) do areas[a] = true end
        inst[id].allAreas = areas
        for key in pairs(entranceKeys(areas, FLAVOR == "Forever" and mapName[inst[id].map])) do
            for qid in pairs(entranceQuests[key] or {}) do
                claims[qid] = claims[qid] or {}
                claims[qid][id] = true
            end
        end
    end
    for qid, cl in pairs(claims) do
        local n = 0
        for _ in pairs(cl) do n = n + 1 end
        local keep = {}
        if n == 1 then
            keep = cl
        else
            local where = objectiveAreas(qid)
            local best, score = 0, {}
            for id in pairs(cl) do
                local most = 0
                for a in pairs(inst[id].allAreas) do most = math.max(most, where[a] or 0) end
                score[id] = most
                if most > best then best = most end
            end
            for id in pairs(cl) do if best > 0 and score[id] == best then keep[id] = true end end
            if not next(keep) then unsettled[#unsettled + 1] = qid end
        end
        for id in pairs(keep) do
            byObjective[id] = byObjective[id] or {}
            byObjective[id][qid] = true
        end
    end
end

-- AllTheThings' attunement markers: a raid's own marker is its attunement lane, every other one a key
local WING_ACTIVITY = { [-354] = 837, [-355] = 813, [-356] = 815, [-357] = 814, [-361] = 805, [-362] = 829, [-363] = 827,
                        [-364] = 828, [-365] = 816, [-366] = 1603 }
local markers = {}
for n, r in ipairs({ att, att2 }) do
    for _, a in ipairs(r and r.attunements or {}) do
        if a.inst then
            markers[a.inst] = markers[a.inst] or {}
            table.insert(markers[a.inst], { a = a, second = n == 2 })
        end
    end
end
local encounterNpc = {}
for _, r in ipairs({ att, att2 }) do
    for _, e in ipairs(r and r.encounters or {}) do if not encounterNpc[e.id] then encounterNpc[e.id] = e.npcs[1] end end
end
local function rewardQuests(item)
    local found, seen = {}, {}
    for _, r in ipairs({ att, att2 }) do
        for qid, q in pairs(r and r.quests or {}) do
            for _, it in ipairs(q.rewards or {}) do
                if it == item and not seen[qid] and quests[qid] then seen[qid] = true; found[#found + 1] = qid end
            end
        end
    end
    table.sort(found)
    return found
end
local attuneOf = {}

for _, id in ipairs(ids) do
    local i = inst[id]
    local set = {}
    for qid in pairs(i.quests) do if (known(qid) or quests[qid]) and not gone(qid) then set[qid] = true end end
    local heading = {}
    for qid in pairs(set) do heading[qid] = zoneKeyArea(qid) == i.area end
    local function reaches(from, want, dir)
        local seen, stack, head = { [from] = true }, { { from, 0 } }, 1
        while head <= #stack do
            local top = stack[head]
            head = head + 1
            local q, depth = top[1], top[2]
            local nexts = dir == "down" and (followers[q] or {}) or prereqs(q)
            for _, n in ipairs(nexts) do
                local walk = set[n] or (dir == "down" and depth < 8 and not gone(n))
                if walk and not seen[n] then
                    if set[n] and want(n) then return true end
                    seen[n] = true
                    stack[#stack + 1] = { n, depth + 1 }
                end
            end
        end
        return false
    end
    local lane = {}
    for qid in pairs(set) do
        local isHeading = function(q) return heading[q] end
        if leadsTo[qid] then
            local inSet = false
            for f in pairs(leadsTo[qid]) do if set[f] then inSet = true end end
            if inSet then lane[qid] = "unlock" end
        end
        if not lane[qid] then
            if startsInside(qid) then lane[qid] = "inside"
            elseif heading[qid] then lane[qid] = "pickup"
            elseif reaches(qid, isHeading, "down") then lane[qid] = "unlock"
            elseif reaches(qid, isHeading, "up") then lane[qid] = "after"
            else lane[qid] = "pickup" end
        end
    end
    local added, byObj = 0, {}
    for qid in pairs(byObjective[id] or {}) do
        if not lane[qid] and quests[qid] and not gone(qid) and not repeatable(qid) then
            lane[qid] = "pickup"
            set[qid] = true
            byObj[qid] = true
            added = added + 1
        end
    end
    i.objectiveAdded = added
    -- Prerequisites outside the dungeon's own quests, walked back, and follow-ups handed in outside.
    local function walkBack(q, depth)
        if depth > 8 then return end
        for _, p in ipairs(prereqs(q)) do
            if not set[p] and not lane[p] and quests[p] and not gone(p) and not repeatable(p) then
                lane[p] = "unlock"
                walkBack(p, depth + 1)
            end
        end
    end
    for qid in pairs(set) do if lane[qid] ~= "after" then walkBack(qid, 1) end end
    -- Only a follow-up that needs nothing else, a few steps on, so a dungeon quest does not drag in a whole armor set.
    local function walkOn(q, depth)
        if depth > 4 then return end
        for _, f in ipairs(followers[q] or {}) do
            if not lane[f] and quests[f] and not gone(f) and not repeatable(f) and #prereqs(f) == 1 then
                lane[f] = "after"
                walkOn(f, depth + 1)
            end
        end
    end
    for qid in pairs(set) do if not repeatable(qid) and not byObj[qid] then walkOn(qid, 1) end end
    for qid in pairs(byObj) do
        local title = quests[qid] and quests[qid][Q_NAME]
        for _, f in ipairs(followers[qid] or {}) do
            if not lane[f] and quests[f] and quests[f][Q_NAME] == title and not gone(f) and not repeatable(f) then lane[f] = "after" end
        end
    end


    -- An Era-space point on a map WoW Forever redrew is converted, as the quest data is.
    local function convert(m, x, y)
        local xf = mapsXform and mapsXform[m]
        if xf then return xf[1] * x + xf[2], xf[3] * y + xf[4] end
        return x, y
    end
    local entrance
    -- AllTheThings marks a dungeon it has no entrance for at the map's middle, 50,50.
    local function real(pt) return pt and not (pt[2] == 50 and pt[3] == 50) and pt or nil end
    local function zone(pt) return pt and zoneMaps[pt[1]] and pt or nil end
    local function firstZone(points)
        for _, pt in ipairs(points or {}) do if zone(real(pt)) then return pt end end
    end
    local first = att.instances[id] and firstZone(att.instances[id].points)
    local p = first or firstZone(i.points)
    local function rowFor(a)
        if not a then return nil end
        if entrances[a] then return entrances[a] end
        for _, r in pairs(entrances) do if r[1] == a then return r end end
    end
    local row = rowFor(i.area) or rowFor(i.voteArea) or rowFor(ENTRANCE_AREA[id])
    local e = row and row[2][1]
    local m = e and area2ui[e[1]]
    if m and m > 0 then
        entrance = { m, convert(m, e[2] / 100, e[3] / 100) }
    elseif p then
        local x, y = p[2] / 100, p[3] / 100
        if not first then x, y = convert(p[1], x, y) end
        entrance = { p[1], x, y }
    elseif FLAVOR == "Forever" and ownWays[mapName[i.map]] then
        entrance = ownWays[mapName[i.map]][1]
    end
    local name = mapName[i.map] or ("map " .. i.map)
    local lv = levels[name]
    local lo, hi = lv and lv[1], lv and lv[2]
    if lo and not hi then hi = eraMax[name] end
    if not hi and actLevels[i.map] then lo, hi = lo or actLevels[i.map][1], actLevels[i.map][2] end

    -- A raid takes its own marker from the first database, else the second's, noted, since the second is another client's.
    local own = {}
    for _, mk in ipairs(markers[id] or {}) do if not mk.second then own[#own + 1] = mk end end
    local raidOwn = false
    for _, mk in ipairs(own) do if mk.a.kind == "CreateInstance" then raidOwn = true end end
    local use = own
    if i.raid and not raidOwn then
        for _, mk in ipairs(markers[id] or {}) do if mk.second and mk.a.kind == "CreateInstance" then use[#use + 1] = mk end end
    end
    local attune, attuneItem, attuneSecond, keys, keyAt = nil, nil, nil, {}, {}
    local function addChain(q, depth)
        if attune[q] or depth > 30 or not quests[q] or gone(q) then return end
        attune[q] = true
        for _, pq in ipairs(prereqs(q)) do if not repeatable(pq) then addChain(pq, depth + 1) end end
    end
    for _, mk in ipairs(use) do
        local a = mk.a
        if i.raid and a.kind == "CreateInstance" then
            attune = attune or {}
            attuneSecond = mk.second or nil
            for _, need in ipairs(a.needs) do
                if need[1] == "q" then addChain(need[2], 1)
                else
                    attuneItem = attuneItem or need[2]
                    for _, q in ipairs(rewardQuests(need[2])) do addChain(q, 1) end
                end
            end
        else
            local itemIds, questIds = {}, {}
            for _, need in ipairs(a.needs) do
                if need[1] == "i" then itemIds[#itemIds + 1] = need[2] else questIds[#questIds + 1] = need[2] end
            end
            local k = itemIds[1] and ("i" .. itemIds[1]) or ("q" .. (questIds[1] or 0))
            local key = keyAt[k]
            if not key then
                key = { items = itemIds, quests = questIds, wings = {} }
                keyAt[k] = key
                keys[#keys + 1] = key
                if itemIds[1] then
                    local from = rewardQuests(itemIds[1])
                    if from[1] then
                        key.from = from
                        for _, q in ipairs(from) do needExtra(q); pageQuests[q] = true end
                    else
                        -- AllTheThings' parent where the dump also has it as a drop source (it files vendor items under the vendor)
                        local attSrc = att.itemSources[itemIds[1]] or (att2 and att2.itemSources[itemIds[1]])
                        local dumpIt = items[itemIds[1]]
                        local dropped = false
                        for _, v in ipairs(attSrc and dumpIt and dumpIt[attSrc[1] + 1] or {}) do if v == attSrc[2] then dropped = true end end
                        if not dropped then attSrc = nil end
                        local it = items[itemIds[1]]
                        local npc = it and type(it[2]) == "table" and it[2][1]
                        local obj = it and type(it[3]) == "table" and it[3][1]
                        if attSrc then key.drop = { attSrc[1], attSrc[2] }
                        elseif npc then key.drop = { 1, npc } elseif obj then key.drop = { 2, obj } end
                        nameSource(key.drop)
                    end
                    for _, it in ipairs(itemIds) do nameSource({ 3, it }) end
                end
                for _, q in ipairs(questIds) do needExtra(q); pageQuests[q] = true end
                if a.diff == 2 then key.heroic = true end
                if a.kind == "CreateEncounter" then key.summons = encounterNpc[a.id]
                elseif a.kind == "CreateNPC" then key.summons = a.id end
                nameSource(key.summons and { 1, key.summons })
            end
            -- An item that summons a boss inside a wing opens nothing (ATT 5.5.0's Brazier of Invocation)
            if a.wing and WING_ACTIVITY[a.wing] and not key.summons then key.wings[#key.wings + 1] = WING_ACTIVITY[a.wing] end
        end
    end
    if attune then
        for q in pairs(attune) do
            needExtra(q)
            pageQuests[q] = true
            if not attuneOf[q] or id < attuneOf[q] then attuneOf[q] = id end
        end
    end
    -- A quest with no record and no name would read "Quest #id" with nothing to gate it, until a names harvest
    for q in pairs(lane) do
        local r = quests[q]
        if not A.gates[q] and not (r and type(r[Q_NAME]) == "string" and r[Q_NAME] ~= "") then
            lane[q] = nil
            unnamedExtra[#unnamedExtra + 1] = q
        end
    end
    -- One lane's quests joined into chains, a raid's attunement quests shown in its attunement lane alone
    local lanes = {}
    for _, laneName in ipairs({ "unlock", "pickup", "inside", "after" }) do
        local members = {}
        for q, l in pairs(lane) do if l == laneName and not (attune and attune[q]) then members[q] = true end end
        lanes[laneName] = chainsOf(members)
    end
    for q, l in pairs(lane) do
        needExtra(q)
        pageQuests[q] = true
        if (l ~= "unlock" or set[q]) and not (attune and attune[q]) then
            local rank = LANE_RANK[l] + (byObj[q] and 0.5 or 0)
            local had = membership[q]
            if not had or rank < had[2] or (rank == had[2] and id < had[1]) then membership[q] = { id, rank } end
        end
    end
    local areas = {}
    for a in pairs(i.allAreas or {}) do areas[a] = true end
    if i.area then areas[i.area] = true end
    -- The encounter order of the one difficulty AllTheThings lists most bosses under
    local byDiff, bestDiff = {}, nil
    for _, enc in ipairs(att.encounters) do
        if enc.inst == id then
            local d = enc.diff or 0
            byDiff[d] = byDiff[d] or {}
            table.insert(byDiff[d], enc)
        end
    end
    for d, group in pairs(byDiff) do
        if not bestDiff or #group > #byDiff[bestDiff] or (#group == #byDiff[bestDiff] and d < bestDiff) then bestDiff = d end
    end
    -- Keys that let you in come before items that only summon a boss inside
    local entryKeys = {}
    for _, k in ipairs(keys) do if not k.summons then entryKeys[#entryKeys + 1] = k end end
    for _, k in ipairs(keys) do if k.summons then entryKeys[#entryKeys + 1] = k end end
    keys = entryKeys
    local encounterOrder = {}
    for n, enc in ipairs(bestDiff and byDiff[bestDiff] or {}) do
        for _, npc in ipairs(enc.npcs) do encounterOrder[npc] = encounterOrder[npc] or n end
    end
    local size = 5
    if i.raid then size = RAID_SIZE[id] end
    out[#out + 1] = { id = id, map = i.map, area = i.area, name = name, raid = i.raid, size = size,
                      min = lo, max = hi, uiMaps = i.maps, entrance = entrance, lanes = lanes, added = i.objectiveAdded,
                      lfg = activities[i.map], bosses = bossesOf(i.map, name, areas, encounterOrder, i.raid), keys = keys,
                      attune = attune and chainsOf(attune, true) or nil, attuneItem = attuneItem, attuneSecond = attuneSecond }
end

table.sort(out, function(a, b)
    if (a.raid and 1 or 0) ~= (b.raid and 1 or 0) then return not a.raid end
    local la, lb = a.min or 99, b.min or 99
    if la ~= lb then return la < lb end
    return a.id < b.id
end)

local function arr(t) return "{" .. table.concat(t, ",") .. "}" end
local function chainList(rows)
    local parts = {}
    for _, c in ipairs(rows) do parts[#parts + 1] = #c == 1 and tostring(c[1]) or arr(c) end
    return "{" .. table.concat(parts, ",") .. "}"
end
local o = { "local _, ns = ...\n\n",
    "-- Generated by tools/build_dungeons.lua from AllTheThings (MIT), the client's own tables, the quest XP tables and\n",
    "-- EQ's quest data. Do not edit.\n",
    "-- [instance] = AllTheThings' id: map = GetInstanceInfo's instance id, uiMaps = the dungeon's own floors,\n",
    "-- entrance = { uiMapID, x, y }, lanes = quest ids in four lanes, a table for a chain of steps, lfg = its Group Finder\n",
    "-- activities, bosses = { name, creature ids } in order, keys = { items, quests, from = the quests rewarding the item,\n",
    "-- drop = { 1 creature or 2 object, id }, wings = the activities it opens, heroic, summons = a creature },\n",
    "-- attune = the raid's attunement quests, attuneItem = the item it gives, attuneOtherClient = from the other client's data.\n",
    "ns.CLASSIC_DUNGEONS = {\n" }
local order = {}
for _, d in ipairs(out) do
    order[#order + 1] = d.id
    local e = d.entrance and string.format("{%d,%.4f,%.4f}", d.entrance[1], d.entrance[2], d.entrance[3]) or "nil"
    o[#o + 1] = string.format("[%d]={map=%d,area=%s,name=%q,raid=%s,size=%s,min=%s,max=%s,uiMaps=%s,entrance=%s,\n",
        d.id, d.map, tostring(d.area), d.name, d.raid and "true" or "nil", tostring(d.size), tostring(d.min), tostring(d.max),
        arr(d.uiMaps), e)
    if d.lfg then o[#o + 1] = "  lfg=" .. arr(d.lfg) .. ",\n" end
    if #d.bosses > 0 then
        local parts = {}
        for _, b in ipairs(d.bosses) do parts[#parts + 1] = string.format("{%q,%s}", b[1], arr(b[2])) end
        o[#o + 1] = "  bosses={" .. table.concat(parts, ",") .. "},\n"
    end
    if #d.keys > 0 then
        local parts = {}
        for _, k in ipairs(d.keys) do
            local f = {}
            if #k.items > 0 then f[#f + 1] = "items=" .. arr(k.items) end
            if #k.quests > 0 then f[#f + 1] = "quests=" .. arr(k.quests) end
            if k.from then f[#f + 1] = "from=" .. arr(k.from) end
            if k.drop then f[#f + 1] = "drop=" .. arr(k.drop) end
            if #k.wings > 0 then f[#f + 1] = "wings=" .. arr(k.wings) end
            if k.heroic then f[#f + 1] = "heroic=true" end
            if k.summons then f[#f + 1] = "summons=" .. k.summons end
            parts[#parts + 1] = "{" .. table.concat(f, ",") .. "}"
        end
        o[#o + 1] = "  keys={" .. table.concat(parts, ",") .. "},\n"
    end
    -- A raid whose attunement quests are all closed here (WoW Forever's Molten Core) has no attunement
    if d.attune and #d.attune > 0 then
        o[#o + 1] = "  attune=" .. chainList(d.attune) .. (d.attuneItem and (",attuneItem=" .. d.attuneItem) or "")
            .. (d.attuneSecond and ",attuneOtherClient=true" or "") .. ",\n"
    end
    o[#o + 1] = string.format("  unlock=%s,\n  pickup=%s,\n  inside=%s,\n  after=%s},\n",
        chainList(d.lanes.unlock), chainList(d.lanes.pickup), chainList(d.lanes.inside), chainList(d.lanes.after))
end
o[#o + 1] = "}\nns.CLASSIC_DUNGEON_ORDER = " .. arr(order) .. "\n"
local mids = {}
-- A quest no lane keys belongs to the raid whose attunement lane shows it
for q, raid in pairs(attuneOf) do if not membership[q] then membership[q] = { raid, 5 } end end
for q in pairs(membership) do mids[#mids + 1] = q end
table.sort(mids)
o[#o + 1] = "-- [questID] = the instance it belongs to\nns.CLASSIC_DUNGEON_QUESTS = {\n"
for _, q in ipairs(mids) do o[#o + 1] = string.format("[%d]=%d,", q, membership[q][1]) end
o[#o + 1] = "\n}\n-- Quests EQ's other tables carry no row or no start for, mostly those picked up inside: name, levels, races, classes,\n"
o[#o + 1] = "-- pre (all of) and one (any of) prerequisites, parent, and who starts and finishes it as { kind, id }.\nns.CLASSIC_DUNGEON_EXTRA = {\n"
local eids = {}
for q in pairs(extra) do eids[#eids + 1] = q end
table.sort(eids)
local function src(s) return s and string.format("{%d,%d}", s[1], s[2]) or "nil" end
for _, q in ipairs(eids) do
    local e = extra[q]
    o[#o + 1] = string.format("[%d]={%q,%d,%d,%d,%d,%s,%s,%s,%s,%s},\n", q, e.name, e.req, e.lvl, e.races, e.classes,
        arr(e.pre), arr(e.one), tostring(e.parent), src(e.start), src(e.finish))
end
o[#o + 1] = "}\n-- [questID] = the raid whose attunement it is part of\nns.CLASSIC_DUNGEON_ATTUNES = {\n"
local aids = {}
for q in pairs(attuneOf) do aids[#aids + 1] = q end
table.sort(aids)
for _, q in ipairs(aids) do o[#o + 1] = string.format("[%d]=%d,", q, attuneOf[q]) end
o[#o + 1] = "\n}\n-- [questID] = { quest level, XP at that level } for the quests a page lists that the tables know\nns.CLASSIC_DUNGEON_XP = {\n"
local xids, xpCount = {}, 0
for q in pairs(pageQuests) do if questXP[q] then xids[#xids + 1] = q end end
table.sort(xids)
for _, q in ipairs(xids) do
    o[#o + 1] = string.format("[%d]={%d,%d},", q, questXP[q][1], questXP[q][2])
    xpCount = xpCount + 1
    if xpCount % 8 == 0 then o[#o + 1] = "\n" end
end
o[#o + 1] = "\n}\nns.CLASSIC_DUNGEON_NAMES = {\n"
for _, kind in ipairs({ "npc", "obj", "item" }) do
    local ks = {}
    for k, v in pairs(extraNames[kind]) do if v then ks[#ks + 1] = k end end
    table.sort(ks)
    local parts = {}
    for _, k in ipairs(ks) do parts[#parts + 1] = string.format("[%d]=%q", k, extraNames[kind][k]) end
    o[#o + 1] = string.format("%s={%s},\n", kind, table.concat(parts, ","))
end
o[#o + 1] = "}\n"
io.write(table.concat(o))

local check = {}
for _, d in ipairs(out) do
    local n = 0
    for _, l in pairs(d.lanes) do for _, c in ipairs(l) do n = n + #c end end
    local an = 0
    for _, c in ipairs(d.attune or {}) do an = an + #c end
    check[#check + 1] = string.format("-- %5d map %4d %-28s area %-5s levels %s-%s size %s entrance %s quests %d (%d by objective) bosses %d keys %d attunement %d%s activities %s", d.id, d.map,
        d.name, tostring(d.area), tostring(d.min), tostring(d.max), tostring(d.size), d.entrance and "yes" or "NONE", n, d.added or 0,
        #d.bosses, #d.keys, an, d.attuneSecond and " (from the second database)" or "", d.lfg and table.concat(d.lfg, " ") or "NONE")
end
io.stderr:write(table.concat(check, "\n") .. "\n")
io.stderr:write(string.format("-- %d raid(s) WoW Forever has not opened left out: %s\n", #heldBack,
    table.concat(heldBack, ", ")))
table.sort(unsettled)
io.stderr:write(string.format("-- %d quest(s) marked at a shared entrance that no objective settles: %s\n", #unsettled,
    table.concat(unsettled, " ")))
local pq = 0
for _ in pairs(pageQuests) do pq = pq + 1 end
io.stderr:write(string.format("-- %d encounter name(s) no creature carries, left out: %s\n", #droppedBosses,
    table.concat(droppedBosses, "; ")))
if #unnamedExtra > 0 then
    local seen, nameless = {}, {}
    for _, q in ipairs(unnamedExtra) do if not seen[q] then seen[q] = true; nameless[#nameless + 1] = q end end
    table.sort(nameless)
    io.stderr:write("-- quest(s) with no name, so no row on a page and no extra row, until a names harvest: " .. table.concat(nameless, " ") .. "\n")
end
io.stderr:write(string.format("-- %d dungeons and raids, %d quests placed, %d extra rows, XP for %d of %d listed quests\n",
    #out, #mids, #eids, xpCount, pq))
