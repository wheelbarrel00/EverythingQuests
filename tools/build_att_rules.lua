-- Writes AllTheThings (MIT) rules into a source folder for build_questcoords.lua: breadcrumbs.lua and attRules.lua.
--
--   lua5.1 tools/build_att_rules.lua <AllTheThings db folder> <source folder>
--
-- attRules.lua holds each quest's level range, the quests no character can be offered today with the reason (the Scourge
-- Invasion still runs on Season of Discovery), the dailies and the faction AllTheThings gives a quest. Loaded through
-- dofile with no arguments it returns the Forever writer, which build_forever_supplement.lua calls with --att.

local here = debug.getinfo(1, "S").source:match("^@(.*[/\\])") or "tools/"

-- The reasons build_questcoords.lua emits and Modules/MapPOI/Available.lua reads.
local NOT_IN_GAME, EVENT, INVASION, UNRELEASED = 1, 2, 3, 4

-- ATT's release phases with no build that opens them, which its own filter hides by default (src/Classes/base.lua).
local EVENT_PHASES = { [1501] = "war effort", [1502] = "war effort", [1503] = "war effort", [1701] = "Dark Portal opening" }
local INVASION_PHASES = { [1601] = true, [2108] = true }
-- An Era quest in one of these is hidden on WoW Forever only while ATT's Forever data leaves it out.
local LATE_PHASES = { [13] = true, [14] = true, [15] = true, [16] = true }

local function labelFor(dir)
    local folder = dir:gsub("[/\\]+$", ""):match("([^/\\]+)$") or dir
    local toc = io.open(dir .. "/../../AllTheThings.toc", "rb")
    local version = toc and toc:read("*a"):match("## Version:%s*([^\r\n]+)")
    if toc then toc:close() end
    return version and ("%s, db/%s"):format(version, folder) or ("db/" .. folder)
end

local function sortedKeys(t)
    local keys = {}
    for k in pairs(t) do keys[#keys + 1] = k end
    table.sort(keys)
    return keys
end

-- The event first, so a war effort quest ATT's TBC data also calls removed gives the same reason on every client.
local function copyCode(c, raids)
    if EVENT_PHASES[c.phase] then return EVENT end
    if INVASION_PHASES[c.phase] then return INVASION end
    if c.unobtainable == 1 or c.unobtainable == 2 then return NOT_IN_GAME end
    if raids and LATE_PHASES[c.phase] then return UNRELEASED end
    return nil
end

-- Quests ATT calls gone that a review against Wowhead found in the game, or could not settle, so they stay marked.
-- TBC 5642 and 5643, Shadowguard, stay as their kept siblings do. Forever 3504's follow-up 3505 is handed in on Forever.
local KEPT = {
    Vanilla = { [8411] = true },
    TBC = { [4485] = true, [4486] = true, [5642] = true, [5643] = true, [5652] = true, [5654] = true, [5656] = true, [5657] = true, [5680] = true,
            [7863] = true, [7864] = true, [7866] = true, [7867] = true, [8260] = true, [8261] = true, [8263] = true, [8264] = true },
    Forever = { [8411] = true, [5674] = true, [3504] = true },
}

-- Era quests a review found WoW Forever never offers though ATT keeps them: 9032, the Horde Bodley's Unfortunate Fate, which 8960 replaces for both factions
local CLOSE_FOREVER = { [9032] = true }

-- Horde shaman quests of the Era that ATT keeps from the Skyborne, who have Call of Earth and Call of Fire chains of their own on
-- Zephras Isle. The mask is Orc, Tauren and Troll.
local NOT_SKYBORNE = { mask = 162, 1462, 1464, 1519, 1520, 1521, 1522, 1523, 1524, 1525, 1526, 1527, 2983, 2984 }

-- Quests of the WoW Forever beta that were removed before it went live, closed though players of the beta were seen taking them
local BETA_ONLY = { [87318] = true, [88757] = true, [88758] = true, [93928] = true }

-- The Skyborne, which no race mask can name. A quest ATT lists for them alone is theirs, bar the one other Horde races were seen
-- taking, and four that ATT lists for one side were seen with both.
local HIGH_ORDER, WINDSHAPER, THEIRS_ALONE = 1, 2, 4
local SKYBORNE_SHARE = { [96136] = true }
local SKYBORNE_BOTH = { [96996] = true, [98341] = true, [98738] = true, [99203] = true }
-- Quests ATT lists for some races and the Skyborne that a review found right, where the converter counts the Skyborne as their whole faction
local SKYBORNE_BESIDE = { 1049, 79365, 92101, 92102, 93510, 93551, 98340, 98362, 98393, 98397 }
-- Era class quests the Skyborne take beside the races of the Era mask: aquatic form and cure poison, Mirror Lake and the mage robes.
-- They learn bear form on Zephras Isle, and 1860, 1879, 1880, 1919 and 1939 stay with the Humans and Gnomes.
local SKYBORNE_ERA = {
    { side = HIGH_ORDER, mask = 8, 26, 29, 272, 5061, 6121, 6122, 6123, 6124, 6125 },
    { side = WINDSHAPER, mask = 32, 27, 28, 30, 31, 6126, 6127, 6128, 6129, 6130 },
    { side = HIGH_ORDER, mask = 65, 1861, 1920, 1921, 1938, 1940, 1941, 1942 },
}

-- [questID] = { sides, race mask }, the mask holding every other race that takes it, or the side's for a quest of the Skyborne alone.
local function skyborneRows(forever, seenByOthers)
    local rows, lines, shared, disputed, whole, changed = {}, {}, {}, {}, {}, {}
    local beside = {}
    for _, id in ipairs(SKYBORNE_BESIDE) do beside[id] = true end
    local oneSided = {}
    for id in pairs(SKYBORNE_SHARE) do oneSided[id] = true end
    for id in pairs(SKYBORNE_BOTH) do oneSided[id] = true end
    for _, id in ipairs(sortedKeys(forever)) do
        local sides, mask = 0, 0
        for _, r in ipairs(forever[id].races or {}) do
            if r == 95 then sides = sides + HIGH_ORDER elseif r == 96 then sides = sides + WINDSHAPER else mask = mask + 2 ^ (r - 1) end
        end
        if sides > 0 and mask == 0 then
            if SKYBORNE_SHARE[id] or sides ~= HIGH_ORDER + WINDSHAPER then oneSided[id] = nil end
            if SKYBORNE_SHARE[id] then
                shared[#shared + 1] = id
            elseif seenByOthers and seenByOthers[id] then
                disputed[#disputed + 1] = id
            else
                if SKYBORNE_BOTH[id] then sides = HIGH_ORDER + WINDSHAPER end
                rows[id] = { sides + THEIRS_ALONE, sides == HIGH_ORDER and 77 or sides == WINDSHAPER and 178 or 0 }
            end
        elseif sides > 0 and beside[id] then
            rows[id] = { sides, mask }
            beside[id] = nil
        elseif sides > 0 then
            whole[#whole + 1] = id
        end
    end
    for id in pairs(beside) do changed[#changed + 1] = id end
    for id in pairs(oneSided) do changed[#changed + 1] = id end
    for _, group in ipairs(SKYBORNE_ERA) do
        for _, id in ipairs(group) do rows[id] = rows[id] or { group.side, group.mask } end
    end
    table.sort(changed)
    local alone = 0
    for _, r in pairs(rows) do if r[1] >= THEIRS_ALONE then alone = alone + 1 end end
    lines[1] = ("-- att Skyborne: %d quest(s) theirs alone, %d they take beside some other races, quests the data leaves out among them"):format(alone, #sortedKeys(rows) - alone)
    for _, note in ipairs({ { shared, "listed for the Skyborne alone but shared, by review" },
                            { disputed, "listed for the Skyborne alone, but the collector saw another race offered it, REVIEW" },
                            { whole, "listed for the Skyborne beside some races, held at the whole side until reviewed" },
                            { changed, "reviewed by hand, no longer listed so, REVIEW" } }) do
        if #note[1] > 0 then lines[#lines + 1] = "-- att Skyborne, " .. note[2] .. ": " .. table.concat(note[1], " ") end
    end
    return rows, lines
end

-- Keeps a reviewed quest open, and lists it so a later ATT release that agrees can retire it
local function review(rules, kept, keptBy, leftOut)
    for id in pairs(kept) do
        if rules.ended[id] == NOT_IN_GAME or (leftOut and leftOut[id]) then
            rules.ended[id] = nil
            keptBy.kept[#keptBy.kept + 1] = id
        else
            keptBy.unneeded[#keptBy.unneeded + 1] = id
        end
    end
end

-- A quest ATT lists twice is closed only when every copy is, as ATT shows a thing any copy offers.
local function endedCode(q, raids, open)
    local code = copyCode(q, raids)
    if not code then return nil end
    for _, alt in ipairs(q.alts or {}) do
        if not copyCode(alt, raids) then
            open[#open + 1] = q.id
            return nil
        end
    end
    return code
end

local function write(rules, path, label)
    local parts = { ("-- Generated by tools/build_att_rules.lua from AllTheThings (MIT), %s.\n"):format(label),
        "-- caps [questID] = { lowest, highest level it is offered at }, ended [questID] = 1 not in the game, 2 a world event\n",
        "-- that is not running, 3 the Scourge Invasion, 4 content not released here, daily [questID] = 1,\n",
        "-- faction [questID] = 1 Horde, 2 Alliance" .. (rules.races and ", races [questID] = the race mask it is held to" or "") .. "\n",
        rules.skyborne and "-- skyborne [questID] = { 1 High Order, 2 Windshaper, 4 theirs alone, the race mask of the others }\n" or "", "return {\n" }
    local PARTS = { "caps", "ended", "daily", "faction" }
    if rules.races then PARTS[#PARTS + 1] = "races" end
    if rules.skyborne then PARTS[#PARTS + 1] = "skyborne" end
    for _, part in ipairs(PARTS) do
        parts[#parts + 1] = part .. " = {\n"
        local t = rules[part]
        for _, id in ipairs(sortedKeys(t)) do
            local v = t[id]
            parts[#parts + 1] = type(v) == "table" and ("[%d]={%d,%d},\n"):format(id, v[1], v[2]) or ("[%d]=%d,\n"):format(id, v)
        end
        parts[#parts + 1] = "},\n"
    end
    parts[#parts + 1] = "}\n"
    local f = assert(io.open(path, "wb"), "cannot write " .. path)
    f:write(table.concat(parts))
    f:close()
    local back = assert(loadfile(path))()
    for _, part in ipairs(PARTS) do
        local n = 0
        for id, v in pairs(back[part]) do
            n = n + 1
            local want = rules[part][id]
            if type(want) == "table" then
                assert(type(v) == "table" and v[1] == want[1] and v[2] == want[2], ("%s: %s of quest %d changed on reload"):format(path, part, id))
            else
                assert(v == want, ("%s: %s of quest %d changed on reload"):format(path, part, id))
            end
        end
        assert(n == #sortedKeys(rules[part]), ("%s: %s row count changed on reload"):format(path, part))
    end
end

local function report(rules, open, path, keptBy)
    local byCode = {}
    for _, code in pairs(rules.ended) do byCode[code] = (byCode[code] or 0) + 1 end
    local lines = { ("-- att rules: %d level range(s), %d daily, %d faction(s); ended: %d not in the game, %d world event, %d Scourge Invasion, %d not released, written to %s")
        :format(#sortedKeys(rules.caps), #sortedKeys(rules.daily), #sortedKeys(rules.faction), byCode[NOT_IN_GAME] or 0,
                byCode[EVENT] or 0, byCode[INVASION] or 0, byCode[UNRELEASED] or 0, path) }
    if #open > 0 then
        table.sort(open)
        lines[#lines + 1] = "-- att ended left out, another copy of the quest is open: " .. table.concat(open, " ")
    end
    for _, k in ipairs({ { "kept", "-- att ended kept by review: " }, { "unneeded", "-- att review keep no longer needed: " } }) do
        local list = keptBy[k[1]]
        if #list > 0 then
            table.sort(list)
            lines[#lines + 1] = k[2] .. table.concat(list, " ")
        end
    end
    return lines
end

local function idList(t) return "{" .. table.concat(t, ",") .. "}" end

-- attObjectives.lua: ATT's place for each objective, which build_questcoords.lua uses for an objective it has no point for.
-- fs = 1 marks a quest read from ATT's Forever data, whose points are never converted and are set aside on the maps Forever redrew.
local function writeObjectives(sources, path, label)
    local parts = { ("-- Generated by tools/build_att_rules.lua from AllTheThings (MIT), %s.\n"):format(label),
        "-- [questID] = { { n = objective, npc = {...}, item = {...}, obj = {...}, at = { uiMapID, x, y, ... } }, ..., fs = 1 from ATT's Forever data }\nreturn {\n" }
    local quests, spots = 0, 0
    local rows = {}
    for _, src in ipairs(sources) do
        for id, q in pairs(src.quests) do
            if q.objectives and not rows[id] and not (src.skip and src.skip[id]) then rows[id] = { q = q, fs = src.fs } end
        end
    end
    for _, id in ipairs(sortedKeys(rows)) do
        local q, line = rows[id].q, {}
        for _, o in ipairs(q.objectives) do
            local at = {}
            for _, p in ipairs(o.points) do at[#at + 1] = ("%d,%s,%s"):format(p[1], p[2], p[3]); spots = spots + 1 end
            line[#line + 1] = ("{n=%s,npc=%s,item=%s,obj=%s,at={%s}}"):format(tostring(o.n), idList(o.npc), idList(o.item),
                idList(o.obj), table.concat(at, ","))
        end
        parts[#parts + 1] = ("[%d]={%s%s},\n"):format(id, table.concat(line, ","), rows[id].fs and ",fs=1" or "")
        quests = quests + 1
    end
    parts[#parts + 1] = "}\n"
    local f = assert(io.open(path, "wb"), "cannot write " .. path)
    f:write(table.concat(parts))
    f:close()
    local back, n = assert(loadfile(path))(), 0
    for id, row in pairs(back) do
        n = n + 1
        assert(#row == #rows[id].q.objectives, ("%s: objectives of quest %d changed on reload"):format(path, id))
    end
    assert(n == quests, path .. ": quest count changed on reload")
    return ("-- att objectives: %d quest(s), %d spot(s), written to %s"):format(quests, spots, path)
end

-- WoW Forever: an Era quest ATT's Forever data leaves out is not released there, unless it closes otherwise or a Forever copy stands for it
local function writeForever(forever, eraDir, outDir, foreverDir, twins, seen, replaced, seenByOthers)
    local era = dofile(here .. "forever_att.lua")(eraDir).quests
    local rules, open = { caps = {}, ended = {}, daily = {}, faction = {} }, {}
    for id, q in pairs(forever) do
        rules.ended[id] = endedCode(q, false, open)
        rules.faction[id] = q.faction
        if q.daily then rules.daily[id] = 1 end
    end
    local copyOf, fromCopy, leftOut = {}, {}, {}
    for f, e in pairs(twins or {}) do
        if forever[f] and not forever[e] and (not copyOf[e] or f < copyOf[e]) then copyOf[e] = f end
    end
    for id, q in pairs(era) do
        if not forever[id] then
            if copyOf[id] then
                q = forever[copyOf[id]]
                fromCopy[#fromCopy + 1] = ("%d (as %d)"):format(id, copyOf[id])
            end
            local code = endedCode(q, not copyOf[id], open)
            if not code and not copyOf[id] then code, leftOut[id] = UNRELEASED, true end
            rules.ended[id] = code
            rules.faction[id] = q.faction
        end
    end
    local replacedBy = {}
    for _, e in ipairs(sortedKeys(replaced or {})) do
        if not rules.ended[e] then rules.ended[e] = NOT_IN_GAME end
        replacedBy[#replacedBy + 1] = ("%d (by %d)"):format(e, replaced[e])
    end
    local closedBy, closedUnneeded = {}, {}
    for _, id in ipairs(sortedKeys(CLOSE_FOREVER)) do
        -- Players seen taking it would prove the review wrong, so the closure then gives way and is listed for retiring
        if rules.ended[id] or not era[id] or (seen and seen[id]) then closedUnneeded[#closedUnneeded + 1] = id
        else rules.ended[id] = NOT_IN_GAME; closedBy[#closedBy + 1] = id end
    end
    local keptBy = { kept = {}, unneeded = {} }
    review(rules, KEPT.Forever, keptBy, leftOut)
    -- A quest players were seen taking on WoW Forever is in the game, even where ATT calls it never implemented or removed
    local seenOpen, betaOnly = {}, {}
    for _, id in ipairs(sortedKeys(BETA_ONLY)) do
        if (forever[id] or (seen and seen[id])) and not rules.ended[id] then rules.ended[id] = NOT_IN_GAME end
        if rules.ended[id] then betaOnly[#betaOnly + 1] = id end
    end
    for id in pairs(seen or {}) do
        if rules.ended[id] == NOT_IN_GAME and not BETA_ONLY[id] then rules.ended[id] = nil; seenOpen[#seenOpen + 1] = id end
    end
    local racesUnneeded = {}
    for _, id in ipairs(NOT_SKYBORNE) do
        local listed, skyborne = forever[id] and forever[id].races, false
        for _, r in ipairs(listed or {}) do if r == 95 or r == 96 then skyborne = true end end
        if listed and #listed > 0 and not skyborne then
            rules.races = rules.races or {}
            rules.races[id] = NOT_SKYBORNE.mask
        else
            racesUnneeded[#racesUnneeded + 1] = id
        end
    end
    local skyLines
    rules.skyborne, skyLines = skyborneRows(forever, seenByOthers)
    local path = outDir .. "/attRules.lua"
    local label = labelFor(foreverDir) .. " and " .. eraDir:gsub("[/\\]+$", ""):match("([^/\\]+)$")
    write(rules, path, label)
    local lines = report(rules, open, path, keptBy)
    table.sort(seenOpen)
    lines[#lines + 1] = ("-- att quests ATT calls not in the game that players were seen taking, kept open: %d: %s")
        :format(#seenOpen, table.concat(seenOpen, " "))
    if #replacedBy > 0 then
        lines[#lines + 1] = "-- att Era quests replaced by a new id players were seen taking, closed: " .. table.concat(replacedBy, ", ")
    end
    if rules.races then lines[#lines + 1] = "-- att Horde shaman quests kept from the Skyborne: " .. table.concat(sortedKeys(rules.races), " ") end
    if #racesUnneeded > 0 then lines[#lines + 1] = "-- att Horde shaman quests ATT does not keep from the Skyborne: " .. table.concat(racesUnneeded, " ") end
    if #betaOnly > 0 then lines[#lines + 1] = "-- att quests of the beta alone, closed by review: " .. table.concat(betaOnly, " ") end
    for _, line in ipairs(skyLines) do lines[#lines + 1] = line end
    if #closedBy > 0 then lines[#lines + 1] = "-- att Era quests closed by review: " .. table.concat(closedBy, " ") end
    if #closedUnneeded > 0 then lines[#lines + 1] = "-- att review closure no longer needed: " .. table.concat(closedUnneeded, " ") end
    if #fromCopy > 0 then
        table.sort(fromCopy)
        lines[#lines + 1] = "-- att rules read from the Forever copy of the same quest: " .. table.concat(fromCopy, ", ")
    end
    -- An Era quest's places come from ATT's Era data alone, in the Era map space the generator converts like the rest of the dump.
    lines[#lines + 1] = writeObjectives({ { quests = era }, { quests = forever, fs = true, skip = era } }, outDir .. "/attObjectives.lua", label)
    return rules, lines
end

local attDir, outDir = ...
if not attDir then return writeForever end
assert(outDir, "usage: lua5.1 tools/build_att_rules.lua <AllTheThings db folder> <source folder>")
assert(not attDir:gsub("[/\\]+$", ""):match("Camelot$"), "WoW Forever's rules come from build_forever_supplement.lua --att")

local att = dofile(here .. "forever_att.lua")(attDir).quests
local rules, open = { caps = {}, ended = {}, daily = {}, faction = {} }, {}
for id, q in pairs(att) do
    if q.maxLevel then rules.caps[id] = { q.reqLevel or 0, q.maxLevel } end
    rules.ended[id] = endedCode(q, false, open)
    if q.daily then rules.daily[id] = 1 end
    rules.faction[id] = q.faction
end
local keptBy = { kept = {}, unneeded = {} }
review(rules, KEPT[attDir:gsub("[/\\]+$", ""):match("([^/\\]+)$")] or {}, keptBy)
local path = outDir .. "/attRules.lua"
write(rules, path, labelFor(attDir))
for _, line in ipairs(report(rules, open, path, keptBy)) do io.stderr:write(line .. "\n") end
io.stderr:write(writeObjectives({ { quests = att } }, outDir .. "/attObjectives.lua", labelFor(attDir)) .. "\n")

local writeCrumbs = dofile(here .. "build_breadcrumbs.lua")
local n, links = writeCrumbs(att, outDir .. "/breadcrumbs.lua", attDir)
io.stderr:write(("-- breadcrumbs: %d quest(s) leading to %d follow-up(s), written to %s/breadcrumbs.lua\n"):format(n, links, outDir))
