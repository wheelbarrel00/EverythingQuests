-- Writes peerForeverRows.lua into the WoW Forever source folder for build_questcoords.lua: a peer quest database's Forever
-- player traces and hand fixes, as operations the generator lays over the Forever rows after the map conversion, since they
-- were read on Forever. Of the peer's layer built from Wowhead the reputation each quest rewards is taken, a name and a
-- finisher where the data has none, whole rows for quests the players' traces show taken that the data lacks, and the name
-- and places of a giver or taker of a quest EQ holds, new to WoW Forever, each where no other layer has one. The source folder
-- must hold classicQuestDB.lua, classicNpcDB.lua, classicObjectDB.lua, areaIdToUiMapId.lua and attRules.lua and, when the
-- converter ran, foreverQuestDB.lua, foreverNpcDB.lua and foreverObjectDB.lua.
--
--   lua5.1 tools/build_peer_forever.lua <Forever source folder> <peer database folder> <WoW Forever's Faction table, as CSV>
--                                       <WoW Forever's QuestV2 table, as CSV>

local srcDir, peerDir, factionCsv, questCsv = ...
assert(srcDir and peerDir and factionCsv and questCsv,
    "usage: lua5.1 tools/build_peer_forever.lua <Forever source folder> <peer database folder> <WoW Forever's Faction table, as CSV>"
    .. " <WoW Forever's QuestV2 table, as CSV>")

local function readAll(path)
    local f = assert(io.open(path, "rb"), "cannot open " .. path)
    local s = f:read("*a")
    f:close()
    return s
end

local function sortedKeys(t)
    local keys = {}
    for k in pairs(t) do keys[#keys + 1] = k end
    table.sort(keys, function(a, b)
        if type(a) == type(b) then return a < b end
        return type(a) == "number"
    end)
    return keys
end

local function ser(v)
    local t = type(v)
    if t == "number" then return v == math.floor(v) and ("%d"):format(v) or ("%.15g"):format(v) end
    if t == "string" then return ("%q"):format(v) end
    if t == "boolean" then return tostring(v) end
    assert(t == "table", "cannot write a " .. t)
    local parts = {}
    for _, k in ipairs(sortedKeys(v)) do parts[#parts + 1] = ("[%s]=%s"):format(ser(k), ser(v[k])) end
    return "{" .. table.concat(parts, ",") .. "}"
end

local function csvRows(text)
    local rows, row, field, quoted, i = {}, {}, {}, false, 1
    while i <= #text do
        local c = text:sub(i, i)
        if quoted then
            if c == '"' and text:sub(i + 1, i + 1) == '"' then field[#field + 1] = '"'; i = i + 1
            elseif c == '"' then quoted = false
            else field[#field + 1] = c end
        elseif c == '"' then quoted = true
        elseif c == "," then row[#row + 1] = table.concat(field); field = {}
        elseif c == "\n" then row[#row + 1] = table.concat(field); field = {}; rows[#rows + 1] = row; row = {}
        elseif c ~= "\r" then field[#field + 1] = c end
        i = i + 1
    end
    if #field > 0 or #row > 0 then row[#row + 1] = table.concat(field); rows[#rows + 1] = row end
    return rows
end

-- A faction with a share to its parent passes part of every gain to the parent and the parent's other factions
local sharing = {}
do
    local rows = csvRows(readAll(factionCsv))
    local col = {}
    for i, name in ipairs(rows[1] or {}) do col[name] = i end
    assert(col.ID and col.ParentFactionID and col.ParentFactionMod_1, factionCsv .. " has no ID, ParentFactionID or ParentFactionMod_1 column")
    local n = 0
    for r = 2, #rows do
        local id, parent = tonumber(rows[r][col.ID]), tonumber(rows[r][col.ParentFactionID])
        local share = tonumber(rows[r][col.ParentFactionMod_1])
        if id then n = n + 1; if parent and parent ~= 0 and share and share > 0 then sharing[id] = true end end
    end
    assert(n > 100 and sharing[72] and sharing[369] and not sharing[529] and not sharing[890],
        factionCsv .. " does not read as the Faction table: Stormwind and Gadgetzan pass a share, the Argent Dawn and the Silverwing Sentinels none")
end

-- Each quest's completion bit, and a quest the table lacks can never be flagged complete, as the converter has it
local questBit = {}
do
    local rows = csvRows(readAll(questCsv))
    assert(rows[1] and rows[1][1] == "ID" and rows[1][2] == "UniqueBitFlag", questCsv .. " does not start ID,UniqueBitFlag")
    for r = 2, #rows do
        local id, bit = tonumber(rows[r][1]), tonumber(rows[r][2])
        if id then questBit[id] = bit or 0 end
    end
end
local eraQuests, eraBits, eraCount = {}, {}, 0
for id in readAll(srcDir .. "/classicQuestDB.lua"):gmatch("\n%[(%d+)%] = {") do
    id = tonumber(id)
    eraQuests[id], eraCount = true, eraCount + 1
    if (questBit[id] or 0) > 0 then eraBits[questBit[id]] = true end
end
assert(eraCount > 3000, srcDir .. "/classicQuestDB.lua does not read as the Era quest data")
local held = {}
do
    local f = io.open(srcDir .. "/foreverQuestDB.lua", "rb")
    if f then
        for id, row in f:read("*a"):gmatch("\n%[(%d+)%]=([^\n]*)") do held[tonumber(id)] = row end
        f:close()
    end
end

local function run(path, env, ...)
    local chunk = assert(loadstring(readAll(path):gsub("^\239\187\191", ""), "=" .. path))
    setfenv(chunk, setmetatable(env, { __index = _G }))
    return chunk(...)
end

-- The peer's field keys, with its list operations: a key plus 1000 adds to a list, minus 1000 removes from one.
local Lib = { Enum = {}, Meta = {} }
local KEYS = {}
for _, e in ipairs({ { "quest", "Quest" }, { "npc", "Npc" }, { "object", "Object" }, { "item", "Item" } }) do
    local meta = run(peerDir .. "/src/meta/" .. e[1] .. "Meta.lua", {}, nil, Lib)
    local keys = {}
    for name, i in pairs(meta.keys) do
        keys[name], keys[name .. "_add"], keys[name .. "_remove"] = i, i + 1000, i - 1000
    end
    KEYS[e[1]] = keys
end

-- The enum files fill Lib.Enum and some read what others define, so they load until nothing more does.
do
    local files = { "constants", "expansions", "factions", "icons", "items", "npcs", "phases", "professions", "quests",
                    "waypoints", "zones" }
    local left = files
    while #left > 0 do
        local failed = {}
        for _, name in ipairs(left) do
            local ok, err = pcall(run, peerDir .. "/src/corrections/enum/" .. name .. ".lua", {}, nil, Lib)
            if not ok then failed[#failed + 1] = name; failed.err = err end
        end
        assert(#failed < #left, "enum files will not load: " .. table.concat(failed, " ") .. ": " .. tostring(failed.err))
        left = failed
    end
end
local E = Lib.Enum
-- Forever's set holds only what differs from Classic's
local FOREVER = E.byExpansion and E.byExpansion.Forever or {}
local CLASSIC = E.byExpansion and E.byExpansion.Classic or {}
-- Names the fixes use that the peer's own list lacks: Booty Bay is area 35
local UNLISTED = { zoneIDs = { BOOTY_BAY = 35 } }
local function enum(name)
    local t = FOREVER[name] or CLASSIC[name] or E[name]
    assert(type(t) == "table", "no enum " .. name)
    return setmetatable({}, { __index = function(_, k)
        local v = t[k]
        if v == nil and UNLISTED[name] then v = UNLISTED[name][k] end
        assert(v ~= nil, ("enum %s has no %s"):format(name, tostring(k)))
        return v
    end })
end

local modules = {}
local QuestieDB = setmetatable({ questKeys = KEYS.quest, npcKeys = KEYS.npc, objectKeys = KEYS.object, itemKeys = KEYS.item },
    { __index = function(t, k) local v = enum(k); rawset(t, k, v); return v end })
local IMPORTS = {
    QuestieDB = QuestieDB,
    ZoneDB = { zoneIDs = enum("zoneIDs"), private = {} },
    QuestieProfessions = setmetatable({}, { __index = function(t, k) local v = enum(k); rawset(t, k, v); return v end }),
    Phasing = { phases = enum("phases") },
    QuestieCorrections = setmetatable({}, { __index = function(t, k) local v = {}; rawset(t, k, v); return v end }),
    l10n = setmetatable({}, { __call = function(_, s) return s end }),
}
local Loader = {
    CreateModule = function(_, name) modules[name] = modules[name] or {}; return modules[name] end,
    ImportModule = function(_, name) return assert(IMPORTS[name], "no stand-in for module " .. name) end,
}

-- The peer's area to map table, to place its areas on ours through the map they draw on
local peerUi
do
    local zoneDB = { private = {} }
    run(peerDir .. "/support/Forever/Zones/areaIdToUiMapId.lua", { QuestieLoader = { ImportModule = function() return zoneDB end } })
    peerUi = assert(loadstring(zoneDB.private.areaIdToUiMapId))()
end

local function block(path, marker)
    local s = readAll(path)
    local a = assert(s:find("return {", assert(s:find(marker, 1, true)), true))
    return assert(loadstring(s:sub(a, assert(s:find("}]]", a, true)))))()
end
local ourUi = block(srcDir .. "/areaIdToUiMapId.lua", "areaIdToUiMapId = [[")
local uiArea = {}
for area, ui in pairs(ourUi) do
    if type(area) == "number" and area > 0 and (not uiArea[ui] or area < uiArea[ui]) then uiArea[ui] = area end
end
local NOT_A_ZONE = { [947] = true, [1414] = true, [1415] = true, [1945] = true }
local moved, dropped = 0, 0
-- By the map Forever draws the area on, which can differ from the dump's table: Mount Hyjal 616 is 2482 there, not retail's 198.
local function ourArea(zone)
    local ui = peerUi[zone]
    if not ui then
        if ourUi[zone] and not NOT_A_ZONE[ourUi[zone]] then return zone end
    elseif ui > 0 and not NOT_A_ZONE[ui] then
        if ourUi[zone] == ui then return zone end
        if uiArea[ui] then moved = moved + 1; return uiArea[ui] end
    end
    dropped = dropped + 1
end
-- WoW Forever's own dungeons and raids, whose maps EQ never draws: [area] = { name, { area EQ draws, x, y }, ... }, the ways in.
-- The Era's list names every other dungeon in the peer's, Season of Discovery's included.
local ways = {}
do
    local eraAreas = {}
    for area, row in pairs(block(srcDir .. "/dungeonEntrances.lua", "dungeonEntrances = [[")) do
        eraAreas[area] = true
        if row[1] then eraAreas[row[1]] = true end
    end
    -- The Ruins stand over the Undercity, whose map the peer uses, and AllTheThings has the same spot on Tirisfal's
    local ALSO = { [16611] = { 85, 63.2, 67.5 } }
    local db = { private = {} }
    run(peerDir .. "/support/Forever/Zones/dungeons.lua", {
        QuestieLoader = { ImportModule = function(_, name) return name == "ZoneDB" and db or setmetatable({ Current = 1 }, { __index = function() return 99 end }) end },
        UnitFactionGroup = function() return "Horde" end,
    })
    for area, row in pairs(db.private.dungeons) do
        if not eraAreas[area] then
            local list = { row[1] }
            for _, p in ipairs(row[4]) do
                local a = ourArea(p[1])
                if a then list[#list + 1] = { a, p[2], p[3] } end
            end
            list[#list + 1] = ALSO[area]
            assert(#list > 1, "no way into " .. row[1] .. " on a map EQ draws")
            ways[area] = list
        end
    end
    moved, dropped = 0, 0
end
-- A real point only on maps EQ does not draw comes back nil, so the operation is skipped rather than emptying the field;
-- a dungeon's -1,-1 alone still clears it, as the peer means
local keptWhole = {}
local function places(byZone)
    if type(byZone) ~= "table" then return byZone end
    local out, lost = {}, false
    for zone, pts in pairs(byZone) do
        local area = not ways[zone] and ourArea(zone)
        if ways[zone] then
            -- Inside one of these dungeons, so the generator marks its way in, as for the Era's
            out[zone] = { { -1, -1 } }
        elseif area then
            out[area] = out[area] or {}
            for _, p in ipairs(pts) do out[area][#out[area] + 1] = p end
        else
            for _, p in ipairs(pts) do if type(p) == "table" and p[1] ~= -1 then lost = true end end
        end
    end
    if lost and next(out) == nil then return nil end
    return out
end

-- The Skyborne bits, 32 and 33, do not fit EQ's race slot, so either one stands for its whole faction.
local unfoldable = {}
local function fold(mask, id)
    if type(mask) ~= "number" then return mask end
    if mask < 4294967296 then return mask == 255 and 0 or mask end
    local hi, low = math.floor(mask / 4294967296), mask % 4294967296
    local function with(v, bits)
        for _, b in ipairs({ 1, 2, 4, 8, 16, 32, 64, 128 }) do
            if math.floor(bits / b) % 2 == 1 and math.floor(v / b) % 2 == 0 then v = v + b end
        end
        return v
    end
    local named = low
    if hi % 2 == 1 then low = with(low, 77) end
    if math.floor(hi / 2) % 2 == 1 then low = with(low, 178) end
    -- Folding would add races the peer left out (92101's Undead), so EQ keeps its own value, which fails open
    if named ~= 0 and low ~= named then
        unfoldable[#unfoldable + 1] = id
        return nil
    end
    -- Every race gates nothing, as the converter has it since 2.7.0
    return low == 255 and 0 or low
end

-- The fields EQ reads, a name only where EQ has none, never the zone (the converter's dungeon flags)
local FIELDS = {
    quest = { name = "fill", startedBy = 2, finishedBy = 3, requiredLevel = 4, questLevel = 5, requiredRaces = 6, requiredClasses = 7,
              triggerEnd = 9, objectives = 10, preQuestGroup = 12, preQuestSingle = 13, exclusiveTo = 16,
              requiredSkill = 18, requiredMinRep = 19, requiredMaxRep = 20, nextQuestInChain = 22, specialFlags = 24, parentQuest = 25,
              reputationReward = 26, availableUntilCompleted = 33, availableStartingWith = 34 },
    npc = { name = "fill", spawns = 7, friendlyToFaction = 13 },
    object = { name = "fill", spawns = 4 },
    item = { name = "fill", npcDrops = 2, objectDrops = 3, vendors = 14 },
}
local byIndex = {}
for entity, fields in pairs(FIELDS) do
    byIndex[entity] = {}
    for name, want in pairs(fields) do
        local i = assert(KEYS[entity][name], entity .. " has no field " .. name)
        if want ~= "fill" then assert(i == want, ("%s.%s is field %d, not %d"):format(entity, name, i, want)) end
        byIndex[entity][i] = name
    end
end

-- From the Wowhead layer a name and a finisher where the data has none, and reputation, which the traces log with the game's shares
local WOWHEAD = { [1] = true, [3] = true, [26] = true }
-- A trace's races and classes join every one seen with the quest, a paladin quest's druids among them, so neither is taken
local TRACE_SKIP = { [6] = true, [7] = true, [26] = true }
-- Objectives a review set aside on the traces come from the Wowhead layer instead, only where nothing else gives them
local REFILL = { [93362] = { [10] = true } }
local LAYERS = {
    { "generated/foreverBaseQuest.lua", "ForeverBaseQuest", "quest", only = WOWHEAD, fill = { [3] = true }, keep = "wowhead", fillLast = true,
      refill = REFILL },
    { "traces/foreverQuestTraces.lua", "ForeverQuestTraces", "quest", without = TRACE_SKIP, oneFaction = true, keep = "traced" },
    { "traces/foreverQuestRelationTraces.lua", "ForeverQuestRelationTraces", "quest" },
    { "traces/foreverNpcTraces.lua", "ForeverNpcTraces", "npc" },
    { "traces/foreverObjectTraces.lua", "ForeverObjectTraces", "object" },
    { "traces/foreverItemTraces.lua", "ForeverItemTraces", "item" },
    { "foreverQuestFixes.lua", "ForeverQuestFixes", "quest" },
    { "foreverNPCFixes.lua", "ForeverNpcFixes", "npc" },
    { "foreverObjectFixes.lua", "ForeverObjectFixes", "object" },
    { "foreverItemFixes.lua", "ForeverItemFixes", "item" },
}
local ENTITY = { quest = "quests", npc = "npcs", object = "objects", item = "items" }
local out = { quests = {}, npcs = {}, objects = {}, items = {} }
local counts = {}
-- A fix the peer marks "-- unverified" on its own line is its guess, mostly a race limit lifted, so it is not taken.
local function unverified(path, entity)
    local skip, id = {}, nil
    for line in readAll(path):gmatch("[^\n]+") do
        local open = line:match("^%s*%[(%d+)%]%s*=%s*{")
        if open then id = tonumber(open) end
        local name = line:match("%[%a+Keys%.([%w_]+)%]")
        if id and name and line:find("%-%-%s*unverified") then
            skip[id] = skip[id] or {}
            skip[id][assert(KEYS[entity][name], "no field " .. name)] = true
        end
    end
    return skip
end

-- Fix lines a review found wrong: 99199's race and next step, two rewards copied from traces, 93567's lone Praise, 8254 chained to itself.
-- Trace lines a review found wrong: 98906's and 98908's battleground wins logged outside the battleground, 98286's skill-up on Stormwind, and
-- 93362's and 92544's objectives, whose one kill credit put every creature on every objective, 97965's and 97967's skill-ups on their own
-- giver, and 94963's giver as a kill
local WRONG = { ["foreverQuestFixes.lua"] = { [99199] = { "requiredRaces", "nextQuestInChain" },
                                              [87288] = { "reputationReward" }, [93963] = { "reputationReward" },
                                              [93567] = { "preQuestSingle" }, [8254] = { "nextQuestInChain" } },
                ["traces/foreverQuestTraces.lua"] = { [98906] = { "triggerEnd" }, [98908] = { "triggerEnd" },
                                                     [98286] = { "triggerEnd" }, [93362] = { "objectives" },
                                                     [97965] = { "triggerEnd" }, [97967] = { "triggerEnd" },
                                                     [92544] = { "objectives" }, [94963] = { "objectives" } } }

local guesses, wrongs, wrongSeen, refilled = 0, 0, {}, {}
local traceReward = {}
local kept = { wowhead = {}, traced = {} }
-- The Wowhead layer's fills go after every other layer's, so a name or finisher players were seen with comes first
local lastFills = {}
for _, layer in ipairs(LAYERS) do
    -- Icon hints the peer's objective rows carry, which EQ does not read
    local hints = setmetatable({}, { __index = function(_, k) return k end })
    local path = peerDir .. "/src/corrections/Forever/" .. layer[1]
    run(path, { QuestieLoader = Loader, Questie = hints })
    local m = assert(modules[layer[2]], "no module " .. layer[2])
    local patch = m:Load()
    local entity, n = layer[3], 0
    local skip = unverified(path, entity)
    local wrong = {}
    for id, names in pairs(WRONG[layer[1]] or {}) do
        wrong[id] = {}
        for _, name in ipairs(names) do wrong[id][assert(KEYS[entity][name], "no field " .. name)] = true end
    end
    for id, row in pairs(patch) do
        if layer.keep then kept[layer.keep][id] = row end
        for key, value in pairs(row) do
            local op, field = "set", key
            if key >= 1000 then op, field = "add", key - 1000 elseif key <= 0 then op, field = "remove", key + 1000 end
            local name = byIndex[entity][field]
            if layer.oneFaction and field == 26 and op == "set" and type(value) == "table" and #value == 1 then traceReward[id] = value end
            local refill = layer.refill and layer.refill[id] and layer.refill[id][field]
            local taken = refill or not (layer.only and not layer.only[field] or layer.without and layer.without[field])
            -- Only where the data has none, so the Wowhead layer never replaces a finisher the game was seen to use
            if layer.fill and layer.fill[field] or refill then
                if op == "set" then op = "fill" else taken = false end
            end
            if name and wrong[id] and wrong[id][key] then
                wrongs = wrongs + 1
                wrongSeen[layer[1] .. " " .. id .. " " .. name] = true
            elseif name and skip[id] and skip[id][key] then
                guesses = guesses + 1
            elseif name and taken then
                if FIELDS[entity][name] == "fill" then op = "fill" end
                if field == 7 and entity == "npc" or field == 4 and entity == "object" then
                    value = places(value)
                    if value == nil then keptWhole[#keptWhole + 1] = entity .. " " .. id end
                end
                if field == 9 and entity == "quest" and type(value) == "table" then
                    local p = places(value[2])
                    if value[2] ~= nil and p == nil then keptWhole[#keptWhole + 1] = "quest " .. id; value = nil else value = { value[1], p } end
                end
                if field == 6 and entity == "quest" then value = fold(value, id) end
                if value ~= nil then
                    if refill then refilled[id .. " " .. field] = true end
                    local list = layer.fillLast and op == "fill" and lastFills or out[ENTITY[entity]]
                    list[id] = list[id] or {}
                    list[id][#list[id] + 1] = { field, op, value }
                    n = n + 1
                end
            end
        end
    end
    counts[#counts + 1] = ("%s %d"):format(layer[2], n)
end
for _, id in ipairs(sortedKeys(REFILL)) do
    for _, field in ipairs(sortedKeys(REFILL[id])) do
        if not refilled[id .. " " .. field] then
            io.stderr:write(("-- peer Forever refill not applied: quest %d field %d, the Wowhead layer gives none to take\n"):format(id, field))
        end
    end
end
for _, id in ipairs(sortedKeys(lastFills)) do
    out.quests[id] = out.quests[id] or {}
    for _, o in ipairs(lastFills[id]) do table.insert(out.quests[id], o) end
end

-- A quest players took that the Wowhead layer holds comes in whole if the client can complete it and it copies no Era quest
local newQuests, notInTable, eraCopies, unplaced = {}, {}, {}, {}
-- Oasis is offered only during Tooga's escort, which the data cannot hold, as the converter has it
local OUTSIDE_THE_DATA = { [97540] = true }
for _, id in ipairs(sortedKeys(kept.traced)) do
    local w, t = kept.wowhead[id], kept.traced[id]
    if w and not eraQuests[id] and not held[id] and not OUTSIDE_THE_DATA[id] then
        local bit = questBit[id]
        if not bit then
            notInTable[#notInTable + 1] = id
        elseif bit > 0 and eraBits[bit] then
            eraCopies[#eraCopies + 1] = id
        else
            local row = {}
            -- A field's own value first, so an addition only fills a field the row does not have
            for _, key in ipairs(sortedKeys(w)) do
                local field, value = key >= 1000 and key - 1000 or key, w[key]
                if key > 0 and byIndex.quest[field] and row[field] == nil then
                    if field == 6 then value = fold(value, id) end
                    if field == 9 and type(value) == "table" then value = { value[1], places(value[2]) or {} } end
                    row[field] = value
                end
            end
            -- The traces' givers and finishers come as additions after the row is made, so they count toward placing it
            local function has(f) return type(row[f]) == "table" or type(t[f + 1000]) == "table" or type(t[f]) == "table" end
            row[1] = row[1] or t[1]
            if type(row[1]) == "string" and (has(2) or has(3)) then
                newQuests[id] = row
            else
                unplaced[#unplaced + 1] = id
            end
        end
    end
end

-- Where the peer splits a quest's givers or finishers by the reader's faction, EQ shows the quest to both, so it takes both sides'
local splitFinishers, splitRewards = 0, 0
for _, source in ipairs({ { "foreverQuestFixes.lua", "ForeverQuestFixes" },
                          { "traces/foreverQuestDynamicTraces.lua", "ForeverQuestDynamicTraces", optional = true } }) do
    local path = peerDir .. "/src/corrections/Forever/" .. source[1]
    local env = { QuestieLoader = Loader, Questie = setmetatable({}, { __index = function(_, k) return k end }),
                  UnitClassBase = function() return "WARRIOR" end }
    local f = io.open(path, "rb")
    if f or not source.optional then
        assert(f, "no " .. path):close()
        modules[source[2]] = nil
        run(path, env)
        local m = assert(modules[source[2]], "no module " .. source[2])
        local union = {}
        for _, side in ipairs(m.LoadDynamic and { "Alliance", "Horde" } or {}) do
            env.UnitFactionGroup = function() return side end
            for id, row in pairs(m:LoadDynamic()) do
                -- Each side's own reward from the fixes, never the traces, such as the writs' trade faction, joined so the card shows the reader's side
                if type(row[26]) == "table" and not source.optional then
                    union[id] = union[id] or {}
                    union[id][26] = union[id][26] or {}
                    union[id].sides = (union[id].sides or 0) + 1
                    for _, r in ipairs(row[26]) do union[id][26][r[1]] = union[id][26][r[1]] or r[2] end
                end
                for _, field in ipairs({ 2, 3 }) do
                    local by = row[field]
                    if type(by) == "table" then
                        union[id] = union[id] or {}
                        union[id][field] = union[id][field] or { {}, {} }
                        for kind = 1, 2 do
                            for _, v in ipairs(by[kind] or {}) do union[id][field][kind][v] = true end
                        end
                    end
                end
            end
        end
        for _, id in ipairs(sortedKeys(union)) do
            out.quests[id] = out.quests[id] or {}
            for _, field in ipairs({ 2, 3 }) do
                local u = union[id][field]
                if u then table.insert(out.quests[id], { field, "add", { sortedKeys(u[1]), sortedKeys(u[2]) } }) end
            end
            local r = union[id][26]
            if r then
                local list = {}
                for _, faction in ipairs(sortedKeys(r)) do list[#list + 1] = { faction, r[faction] } end
                -- A reward one side's fixes alone give leaves the other side's own, so it joins the quest's rather than replacing it
                table.insert(out.quests[id], { 26, union[id].sides > 1 and "set" or "add", list })
                splitRewards = splitRewards + 1
            end
            if union[id][2] or union[id][3] then splitFinishers = splitFinishers + 1 end
        end
    end
end

-- A quest new to WoW Forever the other layers give no reputation takes a trace naming one faction that passes no share, which can
-- only be its own reward; an Era quest keeps the Era data's, since a trace there can be kill reputation or a battleground's own
local fromTraces = 0
for id, value in pairs(traceReward) do
    local list = out.quests[id] or {}
    local given = sharing[value[1][1]] or eraQuests[id]
    for _, o in ipairs(list) do if o[1] == 26 then given = true end end
    if not given then
        list[#list + 1] = { 26, "set", value }
        out.quests[id] = list
        fromTraces = fromTraces + 1
    end
end

-- Values a review keeps against the peer's: a quest field held at our value, or one of a creature's or object's areas dropped
local HOLD = {
    -- [questID] = { field = n, keep = value }: The Darkmoon Faire stays with its herald's faction, which the peer opened to every race
    quests = { [7905] = { field = 6, keep = 77 }, [7926] = { field = 6, keep = 178 } },
    -- [npcID] = { field = n, dropArea = areaID or keep = its places }: Sebastian Jurgens stands off Tanaris, and his Winterspring trace is Nami's spot
    -- Umarak stands at the Maraudine camp in AllTheThings, the Wowhead layer and an older trace, and one trace put them far north of it
    npcs = { [228956] = { field = 7, dropArea = 618 }, [253066] = { field = 7, keep = { [405] = { { 43.4, 78.6 } } } } },
    -- The Vertically Composited Patch Hampler lies in the Burning Steppes, and one trace put it in Mount Hyjal
    objects = { [456814] = { field = 4, dropArea = 9002482 } },
}
-- A kept place counts as agreed when the peer's places all lie within a map unit of it
local function agrees(value, keep)
    if type(keep) ~= "table" or type(value) ~= "table" then return value == keep end
    for area in pairs(keep) do if value[area] == nil then return false end end
    for area, spots in pairs(value) do
        local at = keep[area] and keep[area][1]
        if not at then return false end
        for _, p in ipairs(spots) do
            if math.abs(p[1] - at[1]) > 1 or math.abs(p[2] - at[2]) > 1 then return false end
        end
    end
    return true
end
for name, holds in pairs(HOLD) do
    for id, h in pairs(holds) do
        local list, needed = out[name][id] or {}, false
        for _, o in ipairs(list) do
            if o[1] == h.field and h.keep ~= nil then needed = o[2] == "set" and not agrees(o[3], h.keep) end
            if o[1] == h.field and h.dropArea and type(o[3]) == "table" and o[3][h.dropArea] then
                o[3][h.dropArea] = nil
                needed = true
            end
        end
        if h.keep ~= nil and needed then list[#list + 1] = { h.field, "set", h.keep } end
        if needed then
            out[name][id] = list
            io.stderr:write(("-- peer Forever hold: %s %d field %d %s\n"):format(name, id, h.field,
                h.keep ~= nil and ("kept at " .. (type(h.keep) == "table" and "its reviewed place" or tostring(h.keep))) or ("area " .. h.dropArea .. " dropped")))
        else
            io.stderr:write(("-- peer Forever hold no longer needed: %s %d field %d, the peer now agrees\n"):format(name, id, h.field))
        end
    end
end

-- Objectives a review names where the game lists only a count and no layer names the creature: the quest text asks for Atrexis
do
    local OBJECTIVES = { [96986] = { { { 247126 } } } }
    for _, id in ipairs(sortedKeys(OBJECTIVES)) do
        local given = false
        for _, o in ipairs(out.quests[id] or {}) do if o[1] == 10 then given = true end end
        if given then
            io.stderr:write(("-- peer Forever objective no longer needed: quest %d, the peer gives one now\n"):format(id))
        else
            out.quests[id] = out.quests[id] or {}
            table.insert(out.quests[id], { 10, "set", OBJECTIVES[id] })
            io.stderr:write(("-- peer Forever objective by review: quest %d\n"):format(id))
        end
    end
end

-- Links a review adds where neither layer links two steps: [questID] = the quest it follows
local LINKS = {}
for _, id in ipairs(sortedKeys(LINKS)) do
    local r, linked = newQuests[id], false
    if r and (r[12] or r[13]) or held[id] and held[id]:find("%[1[23]%]=") then linked = true end
    for _, o in ipairs(out.quests[id] or {}) do if o[1] == 12 or o[1] == 13 then linked = true end end
    if linked then
        io.stderr:write(("-- peer Forever link no longer needed: quest %d, the data links it now\n"):format(id))
    else
        out.quests[id] = out.quests[id] or {}
        table.insert(out.quests[id], { 13, "fill", { LINKS[id] } })
        io.stderr:write(("-- peer Forever link by review: quest %d follows %d\n"):format(id, LINKS[id]))
    end
end

-- Era quests that stand in for a WoW Forever copy EQ lacks, as the converter keeps them, each taking its copy's giver and finisher
local STAND_INS = { [8958] = 84185, [9009] = 84206, [9012] = 84209, [9013] = 84210 }
do
    local rules = dofile(srcDir .. "/attRules.lua")
    for _, e in ipairs(sortedKeys(STAND_INS)) do
        local copy, took = STAND_INS[e], {}
        if not rules.ended[e] and not held[copy] and not newQuests[copy] then
            for _, o in ipairs(out.quests[copy] or {}) do
                if (o[1] == 2 or o[1] == 3) and o[2] == "set" then took[o[1]] = o[3] end
            end
        end
        if took[2] or took[3] then
            out.quests[e] = out.quests[e] or {}
            for _, field in ipairs({ 2, 3 }) do
                if took[field] then table.insert(out.quests[e], { field, "set", took[field] }) end
            end
            io.stderr:write(("-- peer Forever stand-in: quest %d takes %d's giver and finisher\n"):format(e, copy))
        else
            io.stderr:write(("-- peer Forever stand-in no longer needed: quest %d, closed or its copy %d is in the data\n"):format(e, copy))
        end
    end
end

-- A giver or taker of a quest EQ holds, new to WoW Forever, takes the Wowhead layer's name where no other layer names it, and its places where none places it
local wowheadPlaced = { npc = {}, object = {} }
do
    -- A quest's starters and finishers are { creatures, objects }
    local people = { npc = {}, object = {} }
    local function note(value)
        for i, entity in ipairs({ "npc", "object" }) do
            local list = type(value) == "table" and value[i]
            for _, n in pairs(type(list) == "table" and list or {}) do people[entity][n] = true end
        end
    end
    for _, row in pairs(held) do
        local chunk = loadstring("return " .. (row:gsub(",%s*$", "")))
        local ok, t = false, nil
        if chunk then ok, t = pcall(chunk) end
        assert(ok and type(t) == "table", "a converter quest row does not load: " .. row:sub(1, 80))
        note(t[2]); note(t[3])
    end
    for id, ops in pairs(out.quests) do
        if eraQuests[id] or held[id] or newQuests[id] then
            for _, o in ipairs(ops) do if (o[1] == 2 or o[1] == 3) and o[2] ~= "remove" then note(o[3]) end end
        end
    end
    for _, row in pairs(newQuests) do note(row[2]); note(row[3]) end
    for _, e in ipairs({ { "npc", "Npc", "npcs", "npcData", 7 }, { "object", "Object", "objects", "objectData", 4 } }) do
        local entity, file, rows, marker, SPAWNS = e[1], e[2], out[e[3]], e[4], e[5]
        local era = {}
        for id in readAll(srcDir .. "/classic" .. file .. "DB.lua"):gmatch("\n%[(%d+)%] = {") do era[tonumber(id)] = true end
        assert(next(era), srcDir .. "/classic" .. file .. "DB.lua does not read as the Era data")
        local placed = {}
        local converted = io.open(srcDir .. "/forever" .. file .. "DB.lua", "rb")
        if converted then
            converted:close()
            for id, row in pairs(block(srcDir .. "/forever" .. file .. "DB.lua", marker .. " = [[")) do
                if type(row[SPAWNS]) == "table" and next(row[SPAWNS]) then placed[id] = true end
            end
        end
        for id, ops in pairs(rows) do
            for _, o in ipairs(ops) do if o[1] == SPAWNS and o[2] ~= "remove" and type(o[3]) == "table" and next(o[3]) then placed[id] = true end end
        end
        run(peerDir .. "/src/corrections/Forever/generated/foreverBase" .. file .. ".lua", { QuestieLoader = Loader })
        local base = assert(modules["ForeverBase" .. file], "no module ForeverBase" .. file):Load()
        assert(KEYS[entity].spawns == SPAWNS, entity .. " spawns are not field " .. SPAWNS)
        for _, id in ipairs(sortedKeys(people[entity])) do
            local row = not era[id] and base[id]
            if row then
                local spawns = not placed[id] and (row[SPAWNS] or row[SPAWNS + 1000])
                local where = spawns and places(spawns)
                rows[id] = rows[id] or {}
                if where and next(where) then
                    table.insert(rows[id], { SPAWNS, "fill", where })
                    wowheadPlaced[entity][#wowheadPlaced[entity] + 1] = id
                end
                local name = row[KEYS[entity].name]
                if type(name) == "string" then table.insert(rows[id], { 1, "fill", name }) end
                if #rows[id] == 0 then rows[id] = nil end
            end
        end
    end
end

-- A trace's races gate nothing here, but another race seen with a quest held to the Skyborne alone calls for a review.
-- Reviewed: 98517's own text is the Skyborne's, and only classes a Skyborne can be were seen with 99203 and 99216.
do
    local REVIEWED = { [98517] = true, [99203] = true, [99216] = true }
    local others = {}
    local sky = dofile(srcDir .. "/attRules.lua").skyborne or {}
    for _, id in ipairs(sortedKeys(sky)) do
        local seen = sky[id][1] >= 4 and not REVIEWED[id] and kept.traced[id] and kept.traced[id][6]
        if type(seen) == "number" and (seen == 0 or seen % 4294967296 > 0) then others[#others + 1] = id end
    end
    if #others > 0 then
        io.stderr:write("-- peer Forever players of other races seen with quests held to the Skyborne alone, REVIEW: " .. table.concat(others, " ") .. "\n")
    end
end

if #unfoldable > 0 then
    table.sort(unfoldable)
    io.stderr:write("-- peer Forever races left out, Skyborne beside some original races EQ cannot hold: " .. table.concat(unfoldable, " ") .. "\n")
end
local parts = { "-- Generated by tools/build_peer_forever.lua: a peer quest database's WoW Forever traces and hand fixes, each\n",
    "-- { field, set | fill | add | remove, value } in the order applied, in Forever's map space.\nreturn {\n" }
out.newQuests = newQuests
for _, name in ipairs({ "quests", "npcs", "objects", "items", "newQuests" }) do
    parts[#parts + 1] = name .. " = {\n"
    for _, id in ipairs(sortedKeys(out[name])) do parts[#parts + 1] = ("[%d]=%s,\n"):format(id, ser(out[name][id])) end
    parts[#parts + 1] = "},\n"
end
parts[#parts + 1] = "}\n"
for file, list in pairs(WRONG) do
    for _, id in ipairs(sortedKeys(list)) do
        for _, name in ipairs(list[id]) do
            if not wrongSeen[file .. " " .. id .. " " .. name] then
                io.stderr:write(("-- peer Forever fix found wrong by review no longer needed: quest %d %s\n"):format(id, name))
            end
        end
    end
end
local path = srcDir .. "/peerForeverRows.lua"
local f = assert(io.open(path, "wb"), "cannot write " .. path)
f:write(table.concat(parts))
f:close()
assert(loadfile(path), path .. " does not load back")
do
    local out2 = { "-- Generated by tools/build_peer_forever.lua: [area] = { name, { area, x, y }, ... }, the ways into WoW Forever's own\n",
        "-- dungeons and raids, in Forever's map space.\nreturn {\n" }
    for _, area in ipairs(sortedKeys(ways)) do out2[#out2 + 1] = ("[%d]=%s,\n"):format(area, ser(ways[area])) end
    out2[#out2 + 1] = "}\n"
    local g = assert(io.open(srcDir .. "/foreverEntrances.lua", "wb"))
    g:write(table.concat(out2))
    g:close()
    assert(loadfile(srcDir .. "/foreverEntrances.lua"), "foreverEntrances.lua does not load back")
    io.stderr:write(("-- peer Forever dungeon entrances: %d\n"):format(#sortedKeys(ways)))
end
io.stderr:write("-- peer Forever operations: " .. table.concat(counts, ", ") .. "\n")
io.stderr:write(("-- peer Forever fixes marked unverified, not taken: %d, found wrong by review, not taken: %d\n"):format(guesses, wrongs))
io.stderr:write(("-- peer Forever givers and finishers taken from both factions' rows: %d quest(s), reputation: %d\n"):format(splitFinishers, splitRewards))
io.stderr:write(("-- peer Forever reputation from a trace naming one faction that passes no share, for a quest the other layers give none: %d\n"):format(fromTraces))
io.stderr:write(("-- peer Forever places: %d area(s) placed through their map, %d left out\n"):format(moved, dropped))
io.stderr:write(("-- peer Forever places all on maps EQ does not draw, so the field kept: %d: %s\n"):format(#keptWhole, table.concat(keptWhole, ", ")))
for _, e in ipairs({ { "npc", "creatures" }, { "object", "objects" } }) do
    local list = wowheadPlaced[e[1]]
    io.stderr:write(("-- peer Forever %s given a place from the Wowhead layer, givers or takers new to WoW Forever of quests EQ holds that no layer placed: %d: %s\n")
        :format(e[2], #list, table.concat(list, " ")))
end
local newIds = sortedKeys(newQuests)
io.stderr:write(("-- peer Forever quests players were seen taking, from the Wowhead layer where the data lacks them: %d: %s\n")
    :format(#newIds, table.concat(newIds, " ")))
io.stderr:write(("-- peer Forever quests left out, not in the client's quest table: %s, sharing an Era quest's completion bit: %s, with no name or giver: %s\n")
    :format(table.concat(notInTable, " "), table.concat(eraCopies, " "), table.concat(unplaced, " ")))
io.stderr:write("-- peer Forever rows written to " .. path .. "\n")
