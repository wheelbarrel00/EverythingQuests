-- Reads the quests and encounters in one of AllTheThings' compiled databases (MIT licensed): db/Camelot for WoW Forever, db/Vanilla and db/TBC for Era and TBC.

local function readAll(path)
    local f = assert(io.open(path, "rb"), "cannot open " .. path)
    local s = f:read("*a")
    f:close()
    return s
end

local function scriptFiles(dir)
    local files = {}
    for file in readAll(dir .. "/Database.xml"):gmatch('<Script%s+file="([^"]+)"') do
        -- ATT 5.5.0 split LocalizationDB's untranslated half into NameDB: header and category names, no quests
        if not file:find("LocalizationDB", 1, true) and not file:find("NameDB", 1, true) then files[#files + 1] = file end
    end
    assert(#files > 0, "no Script entries in " .. dir .. "/Database.xml")
    return files
end

-- Anything the data asks of ATT's runtime, such as a tooltip handler, answers this stand-in.
local inert
inert = setmetatable({}, { __index = function() return inert end, __call = function() return inert end })

local function numbers(v)
    if type(v) ~= "table" then return nil end
    local out = {}
    for i = 1, #v do
        if type(v[i]) == "number" then out[#out + 1] = v[i] end
    end
    return #out > 0 and out or nil
end

-- ATT 5.5.10 writes a single id under its own field (sourceQuest, qg, cr) and keeps the list field for more than one
local function ids(one, many)
    return numbers(many) or (type(one) == "number" and { one }) or nil
end

local function pair(v)
    if type(v) == "table" and type(v[1]) == "number" and type(v[2]) == "number" then return { v[1], v[2] } end
end

-- The world and continent maps, where a pin would sit in the middle of a continent (84138 and 84213 start on Kalimdor's in 5.4.18).
local NOT_A_ZONE = { [947] = true, [1414] = true, [1415] = true, [1945] = true }

-- ATT 5.5.10 packs a point as mapID * 1e10 + x * 1e7 + y * 100, one number or a list, with { x, y, mapID } for a point a number cannot hold
local function packedPoints(coords)
    local out = {}
    for i, p in ipairs(type(coords) == "number" and { coords } or coords) do
        local ui, x, y
        if type(p) == "number" then
            local xy = p % 1e10
            ui, x, y = (p - xy) / 1e10, (xy - xy % 1e5) / 1e7, xy % 1e5 / 100
        else
            ui, x, y = p[3], p[1], p[2]
        end
        assert(type(ui) == "number" and type(x) == "number" and type(y) == "number", "a point AllTheThings writes in a shape this reader does not know")
        if not NOT_A_ZONE[ui] then out[#out + 1] = { ui, x, y, i } end
    end
    table.sort(out, function(a, b) if a[1] ~= b[1] then return a[1] < b[1] end return a[4] < b[4] end)
    for _, p in ipairs(out) do p[4] = nil end
    return out
end

local function pointsOf(t)
    local out = {}
    local first = type(t.coords) == "table" and t.coords[1]
    if type(t.coords) == "number" or type(first) == "number" or (type(first) == "table" and type(first[1]) == "number") then
        out = packedPoints(t.coords)
    elseif type(t.coords) == "table" then
        local maps = {}
        for ui in pairs(t.coords) do if type(ui) == "number" and not NOT_A_ZONE[ui] then maps[#maps + 1] = ui end end
        table.sort(maps)
        for _, ui in ipairs(maps) do
            for _, p in ipairs(t.coords[ui]) do
                if type(p) == "table" and type(p[1]) == "number" and type(p[2]) == "number" then
                    out[#out + 1] = { ui, p[1], p[2] }
                end
            end
        end
    end
    if type(t.coord) == "table" and type(t.coord[3]) == "number" and not NOT_A_ZONE[t.coord[3]] then
        out[#out + 1] = { t.coord[3], t.coord[1], t.coord[2] }
    end
    return out
end

local function objectivesOf(t)
    local out = {}
    for _, child in ipairs(type(t.g) == "table" and t.g or {}) do
        local ct = type(child) == "table" and rawget(child, "kind") == "CreateQuestObjective" and child.t
        if ct then
            local o = { n = child.id, npc = ids(ct.cr, ct.crs) or {}, item = {}, obj = {}, points = pointsOf(ct) }
            for _, p in ipairs(type(ct.providers) == "table" and ct.providers or {}) do
                local into = type(p) == "table" and type(p[2]) == "number" and ({ n = o.npc, i = o.item, o = o.obj })[p[1]]
                if into then into[#into + 1] = p[2] end
            end
            if #o.points > 0 then out[#out + 1] = o end
        end
    end
    return #out > 0 and out or nil
end

local function normalize(id, t, ctx)
    local q = { id = id, map = ctx.map, inst = ctx.inst, givers = {}, objects = {} }
    local givers = ids(t.qg, t.qgs) or {}
    for _, g in ipairs(givers) do q.givers[#q.givers + 1] = g end
    for _, p in ipairs(type(t.providers) == "table" and t.providers or {}) do
        if type(p) == "table" and p[1] == "n" and type(p[2]) == "number" then q.givers[#q.givers + 1] = p[2] end
        if type(p) == "table" and p[1] == "o" and type(p[2]) == "number" then q.objects[#q.objects + 1] = p[2] end
    end
    q.points = pointsOf(t)
    q.reqLevel = type(t.lvl) == "table" and t.lvl[1] or t.lvl
    if type(q.reqLevel) ~= "number" then q.reqLevel = nil end
    q.maxLevel = type(t.lvl) == "table" and t.lvl[2] or nil
    if type(q.maxLevel) ~= "number" then q.maxLevel = nil end
    q.faction = (t.r == 1 or t.r == 2) and t.r or nil
    q.races = numbers(t.races)
    q.classes = numbers(t.c)
    q.pre = ids(t.sourceQuest, t.sourceQuests)
    q.preCount = type(t.sqreq) == "number" and t.sqreq or nil
    q.excl = numbers(t.altQuests)
    -- ATT files a profession's quests under its profession, their required skill, unless a header above says the skill is not required
    q.skill = not ctx.noSkill and (type(t.requireSkill) == "number" and t.requireSkill or ctx.prof) or nil
    q.minRep = pair(t.minReputation)
    q.maxRep = pair(t.maxReputation)
    q.repeatable = t.repeatable and true or nil
    q.breadcrumb = t.isBreadcrumb and true or nil
    q.next = numbers(t.nextQuests)
    -- Halves that differ only in giver and place are one quest with each faction's giver, as the level 60 library books
    local halves, onlyPlace = { t.aqd, t.hqd }, true
    for i = 1, 2 do
        local h = halves[i]
        if type(h) ~= "table" then onlyPlace = false
        else for k in pairs(h) do if k ~= "coords" and k ~= "qgs" and k ~= "qg" then onlyPlace = false end end end
    end
    if onlyPlace then
        for i = 1, 2 do
            local h = halves[i]
            for _, g in ipairs(ids(h.qg, h.qgs) or {}) do q.givers[#q.givers + 1] = g end
            for _, p in ipairs(pointsOf(h)) do q.points[#q.points + 1] = p end
        end
    end
    q.variants = (t.aqd or t.hqd) and not onlyPlace or nil
    q.unobtainable = type(ctx.u) == "number" and ctx.u or nil
    q.addedIn = type(ctx.awp) == "number" and ctx.awp or nil
    q.removedIn = type(ctx.rwp) == "number" and ctx.rwp or nil
    q.phase = type(ctx.phase) == "number" and ctx.phase or nil
    q.daily = t.isDaily and true or nil
    q.objectives = objectivesOf(t)
    return q
end

local DETAIL = {
    { "reqLevel", "maxLevel", label = "level range" }, { "faction", label = "faction" }, { "races", label = "races", set = true },
    { "classes", label = "classes", set = true }, { "pre", "preCount", label = "prerequisites", set = true },
    { "excl", label = "exclusive quests", set = true }, { "skill", label = "skill" }, { "minRep", label = "reputation floor" },
    { "maxRep", label = "reputation ceiling" }, { "repeatable", label = "repeatable" },
    { "breadcrumb", "next", label = "breadcrumb", set = true },
}
local AVAILABILITY = { { "unobtainable", "unobtainable" }, { "addedIn", "added patch" }, { "removedIn", "removed patch" },
                       { "variants", "faction split" } }

local function sameSet(a, b)
    local inA, inB = {}, {}
    for _, v in ipairs(a) do inA[v] = true end
    for _, v in ipairs(b) do
        if not inA[v] then return false end
        inB[v] = true
    end
    for _, v in ipairs(a) do if not inB[v] then return false end end
    return true
end

local function same(a, b, set)
    if type(a) ~= "table" or type(b) ~= "table" then return a == b end
    if set then return sameSet(a, b) end
    if #a ~= #b then return false end
    for i = 1, #a do if a[i] ~= b[i] then return false end end
    return true
end

local function join(q, d, note)
    note.copies = note.copies + 1
    local qHas, dHas = #q.givers + #q.objects > 0, #d.givers + #d.objects > 0
    local sameGivers = sameSet(q.givers, d.givers) and sameSet(q.objects, d.objects)
    -- Copies naming different givers may be different listings, so nothing of the later one is taken.
    if qHas and dHas and not sameGivers then
        note.conflicts[#note.conflicts + 1] = "givers"
        return
    end
    local alt = {}
    for _, f in ipairs(AVAILABILITY) do
        alt[f[1]] = d[f[1]]
        if not same(q[f[1]], d[f[1]]) then note.opened[#note.opened + 1] = f[2] end
    end
    alt.phase = d.phase
    q.alts = q.alts or {}
    q.alts[#q.alts + 1] = alt
    for _, group in ipairs(DETAIL) do
        local has, gives, differs = false, false, false
        for _, k in ipairs(group) do
            if q[k] ~= nil then has = true end
            if d[k] ~= nil then gives = true end
            if not same(q[k], d[k], group.set) then differs = true end
        end
        if gives and not has then
            for _, k in ipairs(group) do q[k] = d[k] end
            note.filled[#note.filled + 1] = group.label
        elseif gives and differs then
            note.conflicts[#note.conflicts + 1] = group.label
        end
    end
    -- A point belongs to the givers its copy names, so only a copy naming the same ones adds its points.
    if dHas and not qHas then
        q.givers, q.objects, q.points = d.givers, d.objects, d.points
        note.filled[#note.filled + 1] = "givers"
    end
    if d.objectives and not q.objectives then q.objectives = d.objectives end
    if d.rewards and not q.rewards then q.rewards = d.rewards end
    if not sameGivers then return end
    for _, p in ipairs(d.points) do
        local known = false
        for _, have in ipairs(q.points) do
            if have[1] == p[1] and have[2] == p[2] and have[3] == p[3] then known = true end
        end
        if not known then
            q.points[#q.points + 1] = p
            note.points = note.points + 1
        end
    end
end

return function(dir)
    local handlers = {}
    local att = setmetatable({}, { __index = function(self, k)
        if type(k) == "string" and k:match("^Create") then
            local ctor = function(id, t)
                if type(id) == "table" and t == nil then id, t = nil, id end
                t = type(t) == "table" and t or {}
                -- The data can run a function over a built group that reads and writes its fields (5.4.12's library books).
                return setmetatable({ kind = k, id = id, t = t }, { __index = t, __newindex = t })
            end
            rawset(self, k, ctor)
            return ctor
        end
        return inert
    end })
    att.AddEventHandler = function(event, fn) handlers[#handlers + 1] = { fn = fn, hidden = event == "OnBuildHiddenDataCache" } end
    -- ATT keeps a quest's Alliance and Horde halves apart until it knows the player, so the reader takes neither half.
    att.ResolveQuestData = function(t) return t end
    att.L = inert
    -- TBC's holiday data compares an item count with a number while it builds.
    att.WOWAPI = setmetatable({}, { __index = function() return function() return 0 end end })

    local files = scriptFiles(dir)
    for _, file in ipairs(files) do
        local src = readAll(dir .. "/" .. file):gsub("^\239\187\191", "")
        local chunk = assert(loadstring(src, "=" .. file))
        setfenv(chunk, {})
        chunk("AllTheThings", att)
    end
    local categories, hidden = {}, {}
    for _, h in ipairs(handlers) do
        setfenv(h.fn, {})
        h.fn(h.hidden and hidden or categories)
    end

    local quests, duplicates, notes, encounters, instances, attunements, itemSources = {}, 0, {}, {}, {}, {}, {}
    local function walk(node, ctx)
        if type(node) ~= "table" or node == inert then return end
        local kind = rawget(node, "kind")
        if not kind then
            for _, child in ipairs(node) do walk(child, ctx) end
            return
        end
        local t = node.t
        -- ATT sets u, awp, rwp and phase on a group for everything below it, and wing, difficulty and source come from nodes above
        ctx = { map = ctx.map, inst = ctx.inst, u = ctx.forced or t.u or ctx.u, forced = ctx.forced, awp = t.awp or ctx.awp,
                rwp = t.rwp or ctx.rwp, phase = t.phase or ctx.phase, wing = ctx.wing, diff = ctx.diff, src = ctx.src, prof = ctx.prof,
                noSkill = t.DontEnforceSkillRequirements and true or ctx.noSkill }
        if ctx.inst and (kind == "CreateHeader" or kind == "CreateCustomHeader") and type(node.id) == "number" then
            ctx.wing = ctx.wing or node.id
        elseif kind == "CreateDifficulty" and type(node.id) == "number" then ctx.diff = node.id end
        -- A marker split into faction halves (aqd, hqd) needs either half's items
        local needs = type(t.attunement) == "table" and t.attunement or nil
        if type(needs) ~= "table" and (type(t.aqd) == "table" or type(t.hqd) == "table") then
            for _, half in ipairs({ t.aqd or {}, t.hqd or {} }) do
                for _, n in ipairs(type(half.attunement) == "table" and half.attunement or {}) do
                    needs = needs or {}
                    needs[#needs + 1] = n
                end
            end
        end
        if type(needs) == "table" then
            attunements[#attunements + 1] = { kind = kind, id = node.id, inst = kind == "CreateInstance" and node.id or ctx.inst,
                                              wing = ctx.wing, diff = ctx.diff, needs = needs }
        end
        if (kind == "CreateNPC" or kind == "CreateObject") and type(node.id) == "number" and node.id > 0 then
            ctx.src = { kind == "CreateNPC" and 1 or 2, node.id }
        elseif kind == "CreateItem" and type(node.id) == "number" and ctx.src and not itemSources[node.id] then
            itemSources[node.id] = ctx.src
        end
        if kind == "CreateProfession" and type(node.id) == "number" then ctx.prof = node.id end
        if kind == "CreateMap" then ctx.map = node.id
        elseif kind == "CreateInstance" and type(node.id) == "number" then
            ctx.inst = node.id
            local i = instances[node.id] or { id = node.id, maps = {}, points = {} }
            instances[node.id] = i
            local seen = {}
            for _, m in ipairs(i.maps) do seen[m] = true end
            for _, m in ipairs(numbers(t.maps) or {}) do if not seen[m] then seen[m] = true; i.maps[#i.maps + 1] = m end end
            if type(t.mapID) == "number" and not seen[t.mapID] then i.maps[#i.maps + 1] = t.mapID end
            if #i.points == 0 then i.points = pointsOf(t) end
            i.raid = i.raid or (t.isRaid and true) or nil
            i.parent = i.parent or ctx.map
        end
        if kind == "CreateQuest" and type(node.id) == "number" then
            local q = normalize(node.id, t, ctx)
            for _, child in ipairs(type(t.g) == "table" and t.g or {}) do
                if type(child) == "table" and rawget(child, "kind") == "CreateItem" and type(child.id) == "number" then
                    q.rewards = q.rewards or {}
                    q.rewards[#q.rewards + 1] = child.id
                end
            end
            if quests[node.id] then
                duplicates = duplicates + 1
                notes[node.id] = notes[node.id] or { id = node.id, copies = 1, filled = {}, conflicts = {}, opened = {}, points = 0 }
                join(quests[node.id], q, notes[node.id])
            else
                quests[node.id] = q
            end
        end
        if kind == "CreateEncounter" and type(node.id) == "number" then
            local npcs = ids(t.cr, t.crs) or {}
            if type(t.npcID) == "number" then table.insert(npcs, 1, t.npcID) end
            encounters[#encounters + 1] = { id = node.id, inst = ctx.inst, npcs = npcs, u = ctx.u, wing = ctx.wing, diff = ctx.diff }
        end
        if type(t.g) == "table" then for _, child in ipairs(t.g) do walk(child, ctx) end end
        for _, child in ipairs(t) do walk(child, ctx) end
    end
    local function walkAll(set, ctxFor)
        local names = {}
        for name in pairs(set) do names[#names + 1] = name end
        table.sort(names)
        for _, name in ipairs(names) do walk(set[name], ctxFor(name)) end
    end
    walkAll(categories, function() return {} end)
    -- ATT builds its own list from the listed categories alone, and marks everything in Never Implemented as never implemented.
    walkAll(hidden, function(name) return name == "NeverImplemented" and { u = 1, forced = 1 } or {} end)

    local merged = {}
    for _, note in pairs(notes) do merged[#merged + 1] = note end
    table.sort(merged, function(a, b) return a.id < b.id end)
    return { quests = quests, files = #files, duplicates = duplicates, merged = merged, encounters = encounters,
             instances = instances, attunements = attunements, itemSources = itemSources }
end
