local _, ns = ...

local C = ns:RegisterSubsystem("ChainGuideCharacters", {})

local function realmName()
    return GetRealmName and GetRealmName() or "?"
end

-- Through 2.12.0 a WoW Forever character was keyed by its first name alone, moved here only where names are not regional
local function migrateFirstNameKey(cache, new)
    local first, surname = UnitName("player")
    if type(first) ~= "string" or type(surname) ~= "string" or surname == "" then return end
    local old = first .. "-" .. realmName()
    if old ~= new and cache[old] ~= nil and cache[new] == nil then cache[new], cache[old] = cache[old], nil end
end

local function mergeRecords(into, from)
    if type(from.completed) == "table" then
        into.completed = into.completed or {}
        for q, v in pairs(from.completed) do if v then into.completed[q] = v end end
    end
    into.class = into.class or from.class
    into.faction = into.faction or from.faction
    if (tonumber(from.lastSeen) or 0) > (tonumber(into.lastSeen) or 0) then into.lastSeen = from.lastSeen end
end

-- Where names are regional, every character's realm-keyed record folds into its full name, and this character's first-name one into its own
local function migrateRealmKeys(cache, mine)
    local first = ns.Compat.FirstNameKey()
    local moves = {}
    for k, v in pairs(cache) do
        if type(v) == "table" and v.completed ~= nil then
            local to = ns.Compat.RegionalKey(k) or (k == first and mine) or nil
            if to and to ~= k then moves[#moves + 1] = k end
        end
    end
    table.sort(moves)
    for _, old in ipairs(moves) do
        local new = ns.Compat.RegionalKey(old) or mine
        if cache[new] == nil then cache[new] = cache[old] else mergeRecords(cache[new], cache[old]) end
        cache[old] = nil
    end
end

function C:OnInitialize()
    local DB = ns:GetSubsystem("DB")
    self.cache = DB.chainCache
    self.charKey = ns.Compat.CharacterKey()
    if ns.Compat.RegionalNames() then
        migrateRealmKeys(self.cache, self.charKey)
    else
        migrateFirstNameKey(self.cache, self.charKey)
    end
    -- Keep this two-step - wrapping UnitClass in parens or an "or" truncates it to its first return and the locale-independent classFile ends up nil
    local _, classFile
    if UnitClass then _, classFile = UnitClass("player") end
    local rec = self.cache[self.charKey]
    if not rec then
        rec = {
            name      = ns.Compat.PlayerFullName(),
            class     = classFile,
            faction   = UnitFactionGroup and UnitFactionGroup("player"),
            completed = {},
        }
        self.cache[self.charKey] = rec
    else
        -- A record folded in from another key can carry another class, so this character's own is set each login
        rec.class = classFile or rec.class
        rec.faction = (UnitFactionGroup and UnitFactionGroup("player")) or rec.faction
    end
    rec.name = ns.Compat.PlayerFullName()
    -- Stamped each login, so this record outlives a prune for its time limit after you switch characters
    rec.lastSeen = time()
    self.char = rec
end

function C:OnEnable()
    local Events = ns:GetSubsystem("Events")
    Events:On("QUEST_TURNED_IN", function(_, questID)
        if questID and self.char then
            self.char.completed[questID] = true
        end
    end)
end

function C:PruneStaleRecords(now, ttl)
    if not self.cache then return 0 end
    local removed = 0
    for k, v in pairs(self.cache) do
        if type(v) == "table" and v.completed ~= nil and k ~= self.charKey then
            if not v.lastSeen then
                v.lastSeen = now
            elseif now - v.lastSeen > ttl then
                self.cache[k] = nil
                removed = removed + 1
            end
        end
    end
    return removed
end

-- The cache also holds tables such as questCoords, which carry no completed list
function C:RecordKeys()
    local list = {}
    for k, v in pairs(self.cache or {}) do
        if type(k) == "string" and type(v) == "table" and v.completed ~= nil then list[#list + 1] = k end
    end
    return list
end

function C:DeleteRecord(key)
    if not self.cache or key == self.charKey then return false end
    local v = self.cache[key]
    if type(v) ~= "table" or v.completed == nil then return false end
    self.cache[key] = nil
    return true
end

-- Where the Classic data loads, the availability gate's own reads, so the guide and the map cannot disagree
local function classicGate()
    return ns.CLASSIC_QUEST_AVAILABLE and ns:GetSubsystem("AvailableQuests")
end

function C:IsQuestCompleted(questID)
    if not questID then return false end
    local A = classicGate()
    if A then
        return A:IsCompleted(questID) and true or false
    elseif C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted
        and C_QuestLog.IsQuestFlaggedCompleted(questID) then
        return true
    end
    return self.char and self.char.completed and self.char.completed[questID] == true
end

function C:IsQuestActive(questID)
    if not questID then return false end
    local A = classicGate()
    if A then return (A:InLog(questID)) and true or false end
    if not (C_QuestLog and C_QuestLog.GetLogIndexForQuestID) then return false end
    return C_QuestLog.GetLogIndexForQuestID(questID) ~= nil
end

function C:IsChainComplete(chain)
    if not chain or not chain.items or #chain.items == 0 then return false end
    local DB = ns:GetSubsystem("ChainGuideDatabase")
    for i = #chain.items, 1, -1 do
        local raw = chain.items[i]
        if raw.type ~= "chain" and not raw.breadcrumb then
            local item = DB:GetVariation(raw)
            return self:IsQuestCompleted(item.id)
        end
    end
    return false
end

-- Faction-paired steps share one overlay cell - counting both would inflate the denominator and block 100%
local _cpStatus = {}
local _cpKeys   = {}
function C:ChainProgress(chain)
    if not chain then return 0, 0, 0 end
    if chain._generated then
        local CS = ns:GetSubsystem("ChainGuideClassicSource")
        if CS then return CS:Progress(chain) end
    end
    local DB = ns:GetSubsystem("ChainGuideDatabase")
    DB:NormalizeChain(chain)
    local items = chain.items
    if not items or #items == 0 then return 0, 0, 0 end
    local char = DB:CurrentCharacter()
    local complete, active, total = 0, 0, 0
    wipe(_cpStatus)
    local nKeys = 0
    for i = 1, #items do
        local raw = items[i]
        if raw.type ~= "chain" and not raw.breadcrumb then
            local item = DB:GetVariation(raw, char)
            local s = self:IsQuestCompleted(item.id) and 2
                      or (self:IsQuestActive(item.id) and 1 or 0)
            local key = (raw.x and raw.y) and (raw.y * 4096 + raw.x) or nil
            if key then
                local prev = _cpStatus[key]
                if prev == nil then
                    nKeys = nKeys + 1
                    _cpKeys[nKeys] = key
                    _cpStatus[key] = s
                elseif s > prev then
                    _cpStatus[key] = s
                end
            else
                total = total + 1
                if s == 2 then complete = complete + 1
                elseif s == 1 then active = active + 1 end
            end
        end
    end
    for k = 1, nKeys do
        total = total + 1
        local s = _cpStatus[_cpKeys[k]]
        if s == 2 then complete = complete + 1
        elseif s == 1 then active = active + 1 end
    end
    return complete, active, total
end
