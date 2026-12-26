local _, ns = ...
local L = ns.L

-- The Dungeons and Raids window: the dungeon list down the left, and one dungeon's quests in four lanes on the right.
local DG = ns:RegisterSubsystem("Dungeons", {})

local DEFAULT_W, DEFAULT_H = 1180, 780
local MIN_W, MIN_H = 860, 520
local SIDEBAR_W = 280
local SIDE_PAD, FIELD_GAP, CHECK_GAP, LIST_GAP = 12, 8, 10, 8
local PAD_TOP, PAD_SIDE, PAD_BOTTOM = 20, 24, 28
local META_GAP, BLOCK_GAP, LANE_GAP, LABEL_GAP = 4, 14, 16, 6
-- A start source kind: 1 NPC, 2 object, 3 item
local ITEM_START = 3
local ROW_PAD, ICON_W, LEVEL_W, LINE_GAP, STEP_H = 12, 18, 26, 2, 18
local PARTY_W, ACTION_W, ACTION_GAP = 56, 26, 2
local SHARE_H, BOSS_H, CHIP_GAP = 22, 28, 6
local SEP = "  \194\183  "

local GOSSIP_AVAILABLE = "Interface\\GossipFrame\\AvailableQuestIcon"
local GOSSIP_ACTIVE    = "Interface\\GossipFrame\\ActiveQuestIcon"
local GOSSIP_INCOMPLETE = "Interface\\GossipFrame\\IncompleteQuestIcon"
local LOCK_ICON        = "Interface\\Buttons\\LockButton-Locked-Up"
local ENTRANCE_ICON    = "Interface\\AddOns\\EverythingQuests\\Media\\Textures\\entrance"
local BROWSER_ICON     = "Interface\\AddOns\\EverythingQuests\\Media\\Textures\\icon-browser"
local QUEST_GOLD = { 1, 0.82, 0 }

local function data() return ns:GetSubsystem("DungeonsData") end
local function avail() return ns:GetSubsystem("AvailableQuests") end
-- The Quest Browser has a page only for a quest in its gate table, not for one only the dungeon data knows
local function hasBrowserPage(questID)
    local A = avail()
    local D = A and A.Data and A:Data()
    return D ~= nil and D.gates[questID] ~= nil
end
-- The text's own width, not the width a reused string was last cut to
local function textWidth(fs)
    if fs.GetUnboundedStringWidth then return fs:GetUnboundedStringWidth() or 0 end
    return fs:GetStringWidth() or 0
end
local function cfg()
    local DB = ns:GetSubsystem("DB")
    return DB and DB.db and DB.db.profile and DB.db.profile.dungeons
end

local LANE_TITLE = {
    attune = function() return L["Attunement"] end,
    unlock = function() return L["Unlock first"] end,
    pickup = function() return L["Pick up before you go"] end,
    inside = function() return L["Inside"] end,
    after  = function() return L["Afterwards"] end,
}
local LANE_HINT = {
    attune = function() return nil end,
    unlock = function() return L["Do these before the locked quests below open up"] end,
    pickup = function() return nil end,
    inside = function() return L["Picked up in the dungeon"] end,
    after  = function() return L["Follow-ups you hand in outside"] end,
}

-- The difficulty color the game gives a quest of this level, else plain text
local function levelColor(level)
    if level and level > 0 and type(GetQuestDifficultyColor) == "function" then
        local ok, c = pcall(GetQuestDifficultyColor, level)
        if ok and type(c) == "table" and c.r then return c.r, c.g, c.b end
    end
    return 0.77, 0.78, 0.81
end

-- Pools of the page's frames, so a page drawn again makes no new ones
DG._pools, DG._active = {}, {}

local function release()
    for kind, list in pairs(DG._active) do
        local pool = DG._pools[kind]
        for i = #list, 1, -1 do
            local w = list[i]
            w:Hide()
            w:ClearAllPoints()
            pool[#pool + 1] = w
            list[i] = nil
        end
    end
end

local function acquire(kind, make)
    DG._pools[kind] = DG._pools[kind] or {}
    DG._active[kind] = DG._active[kind] or {}
    local w = table.remove(DG._pools[kind]) or make()
    w:Show()
    local active = DG._active[kind]
    active[#active + 1] = w
    return w
end

-- The game's own quest log index for a quest, on either kind of client
local function logIndex(questID)
    if C_QuestLog and C_QuestLog.GetLogIndexForQuestID then
        local ok, i = pcall(C_QuestLog.GetLogIndexForQuestID, questID)
        return ok and i or nil
    end
    local rows, last = ns.Compat.CollectQuestLog({})
    for i = 1, last or 0 do
        if rows[i] and rows[i].questID == questID then return i end
    end
    return nil
end

-- Sharing asks the game as its own quest log does, and is refused in combat
local function shareOne(questID)
    if InCombatLockdown() then return "combat" end
    if not (IsInGroup and IsInGroup()) then return "group" end
    local index = logIndex(questID)
    if not index or type(QuestLogPushQuest) ~= "function" then return "log" end
    if C_QuestLog and C_QuestLog.IsPushableQuest then
        local ok, can = pcall(C_QuestLog.IsPushableQuest, questID)
        if not (ok and can) then return "pushable" end
        QuestLogPushQuest(index)
        return nil
    end
    if type(SelectQuestLogEntry) ~= "function" or type(GetQuestLogPushable) ~= "function" then return "log" end
    local okOld, old = pcall(GetQuestLogSelection)
    local why = "pushable"
    if pcall(SelectQuestLogEntry, index) then
        local okAsk, can = pcall(GetQuestLogPushable)
        if okAsk and can then
            QuestLogPushQuest()
            why = nil
        end
    end
    if okOld and type(old) == "number" then pcall(SelectQuestLogEntry, old) end
    return why
end

local SHARE_REFUSED = {
    combat   = function() return L["|cffEBB706EQ|r: quests cannot be shared during combat."] end,
    group    = function() return L["|cffEBB706EQ|r: you need to be in a group to share a quest."] end,
    log      = function() return L["|cffEBB706EQ|r: that quest is no longer in your quest log."] end,
    pushable = function() return L["|cffEBB706EQ|r: the game does not let that quest be shared."] end,
}

function DG:Share(questID)
    local why = shareOne(questID)
    if why and SHARE_REFUSED[why] then print(SHARE_REFUSED[why]()) end
    return why == nil
end

-- One a second, as a player clicking Share on each would
function DG:ShareAll(list)
    if InCombatLockdown() then print(SHARE_REFUSED.combat()) return end
    if not (IsInGroup and IsInGroup()) then print(SHARE_REFUSED.group()) return end
    for i, questID in ipairs(list) do
        C_Timer.After((i - 1) * 1, function() shareOne(questID) end)
    end
end

-- Where a quest's directions point: its next step while in your log, else where it starts, else the entrance
function DG:Directions(questID, title)
    local QB = ns:GetSubsystem("QuestBrowser")
    local QBD = ns:GetSubsystem("QuestBrowserData")
    local record = QBD and QBD:Record(questID)
    if record and QB then
        local kind, m, x, y = QBD:Waypoint(record)
        if kind then
            QB:GoTo(m, x, y, title, kind == "quest" and questID or nil)
            return
        end
    end
    self:Entrance()
end

function DG:Entrance()
    local D = data()
    local d = D and self._sel and D:Info(self._sel)
    local QB = ns:GetSubsystem("QuestBrowser")
    if d and d.entrance and QB then
        QB:GoTo(d.entrance[1], d.entrance[2], d.entrance[3], D:Name(self._sel))
    end
end

function DG:OpenChain(questID)
    local CG = ns:GetSubsystem("ChainGuide")
    local chainID = CG and CG:FindChainForQuest(questID)
    if not chainID then
        print(L["|cffEBB706EQ|r: this quest is not part of a chain in the Chain Guide."])
        return
    end
    if self.frame then self.frame:Hide() end
    CG:Open()
    CG:NavigateChain(chainID, questID)
end

function DG:OpenBrowser(questID)
    local QB = ns:GetSubsystem("QuestBrowser")
    if QB and QB.Available and QB:Available() then QB:Open(questID) end
end

-- WoW Forever's Looking For Group window takes the activities, and Era's and TBC's are set through their dropdowns
function DG:FindGroup()
    local D = data()
    if not (D and self._sel) then return end
    if InCombatLockdown() then
        print(L["|cffEBB706EQ|r: Looking For Group cannot open during combat."])
        return
    end
    local acts = D:Activities(self._sel)
    if #acts == 0 then return end
    -- One search holds one category, as the window's own picks do
    local first = C_LFGList.GetActivityInfoTable(acts[1])
    local cat = type(first) == "table" and first.categoryID
    local same = {}
    for _, act in ipairs(acts) do
        local info = C_LFGList.GetActivityInfoTable(act)
        if type(info) == "table" and info.categoryID == cat then same[#same + 1] = act end
    end
    acts = same
    local browse = _G.LFGBrowseFrame
    if type(_G.LFGVanilla_ShowFrame) == "function" then
        pcall(_G.LFGVanilla_ShowFrame, 2)
        if browse and browse.SetSelectedSearchActivities then pcall(browse.SetSelectedSearchActivities, browse, acts) end
    elseif type(_G.ShowLFGParentFrame) == "function" then
        pcall(_G.ShowLFGParentFrame, 2)
        if browse and cat and browse.CategoryDropdown and browse.ActivityDropdown then
            pcall(function()
                browse.CategoryDropdown:SetValue(cat)
                browse.ActivityDropdown:ValueReset()
                for _, act in ipairs(acts) do browse.ActivityDropdown:ValueSetSelected(act, true) end
                -- The activity menu stays disabled until it is set up again with a category
                if browse.RefreshDropdowns then browse:RefreshDropdowns() end
                _G.LFGBrowse_DoSearch()
            end)
        end
    end
end

local function canFindGroup()
    if InCombatLockdown() then return false end
    if not (type(_G.LFGVanilla_ShowFrame) == "function" or type(_G.ShowLFGParentFrame) == "function") then return false end
    return not (C_LFGInfo and C_LFGInfo.CanPlayerUsePremadeGroup) or C_LFGInfo.CanPlayerUsePremadeGroup() == true
end

-- Prints the quests still to pick up with links, and points the arrow at the first one
function DG:Prepare()
    local D = data()
    if not (D and self._sel) then return end
    local missed = D:Missed(self._sel, {})
    local name = D:Name(self._sel)
    if #missed == 0 then
        print((L["|cffEBB706EQ|r: nothing left to pick up for %s."]):format(name))
        return
    end
    local QL = ns:GetSubsystem("QuestLink")
    local parts = {}
    for _, q in ipairs(missed) do parts[#parts + 1] = (QL and QL.Link and QL:Link(q)) or D:Title(q) end
    print((L["|cffEBB706EQ|r: to pick up for %s: %s"]):format(name, table.concat(parts, ", ")))
    self:Directions(missed[1], D:Title(missed[1]))
end

-- The nearest start of any quest left, from the spot before it. With none on this continent the lowest map's comes next, and the walk goes on from there
local function nextStart(left, wx, wy, inst)
    local best, bestD, away
    for q, starts in pairs(left) do
        for i = 1, #starts do
            local s = starts[i]
            if inst and s.inst == inst then
                local d = (s.wx - wx) ^ 2 + (s.wy - wy) ^ 2
                if not bestD or d < bestD or (d == bestD and q < best.quest) then best, bestD = s, d end
            elseif not away or s.mapID < away.mapID or (s.mapID == away.mapID and q < away.quest) then
                away = s
            end
        end
    end
    return best or away
end

-- A stop for each giver with a quest left to pick up, nearest first, then the entrance. An item that drops is left out, as no one spot gives it
function DG:TripStops(id)
    local D = data()
    local Avail = ns:GetSubsystem("AvailableQuests")
    local HBD = LibStub and LibStub("HereBeDragons-2.0", true)
    local stops = {}
    if not (D and Avail and HBD) then return stops end
    local left, n = {}, 0
    for _, q in ipairs(D:Missed(id, {})) do
        local starts, kept = {}, {}
        Avail:StartsFor(q, starts)
        for i = 1, #starts do
            local s = starts[i]
            if s.kind ~= ITEM_START then
                s.quest = q
                s.wx, s.wy, s.inst = HBD:GetWorldCoordinatesFromZone(s.x, s.y, s.mapID)
                if s.wx and s.wy then kept[#kept + 1] = s end
            end
        end
        if #kept > 0 then left[q], n = kept, n + 1 end
    end
    local wx, wy, inst = HBD:GetPlayerWorldPosition()
    if not (wx and wy) then inst = nil end
    local last
    for _ = 1, n do
        local s = nextStart(left, wx, wy, inst)
        left[s.quest] = nil
        wx, wy, inst = s.wx, s.wy, s.inst
        local title = D:Title(s.quest)
        if last and last.map == s.mapID and last.x == s.x and last.y == s.y then
            last.title = last.title .. ", " .. title
        else
            last = { map = s.mapID, x = s.x, y = s.y, title = title, tooltip = s.name }
            stops[#stops + 1] = last
        end
    end
    local d = D:Info(id)
    if d and d.entrance then
        stops[#stops + 1] = { map = d.entrance[1], x = d.entrance[2], y = d.entrance[3], title = D:Name(id) }
    end
    return stops
end

function DG:Trip()
    local J = ns:GetSubsystem("Journey")
    if not (J and J:Present() and self._sel) then return end
    local stops = self:TripStops(self._sel)
    local say
    if #stops == 0 then
        say = L["No place is known yet for the next step of %s."]:format(data():Name(self._sel))
    elseif not J:Trip(stops) then
        say = L["Shortest Path Forever did not take the journey. Its journeys may be turned off, or the game gives no position here."]
    else
        local Arrow = ns:GetSubsystem("QuestArrow")
        if Arrow and Arrow.Clear then Arrow:Clear() end
        if J:Waiting() then say = L["The journey starts when combat ends."] end
    end
    if say then print("|cffEBB706EQ|r: " .. say) end
end

local function rowClick(self)
    local QL = ns:GetSubsystem("QuestLink")
    if QL and QL:WantsShare() and QL:Share(self._questID) then return end
    if self._isChain then
        DG._open[self._openKey] = not DG._open[self._openKey]
        DG:RenderPage()
        return
    end
    if hasBrowserPage(self._questID) then DG:OpenBrowser(self._questID) end
end

local function makeAction(ctx, parent, texture, tip, onClick)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(ACTION_W, ACTION_W)
    local t = b:CreateTexture(nil, "ARTWORK")
    t:SetSize(14, 14)
    t:SetPoint("CENTER")
    t:SetTexture(texture)
    t:SetVertexColor(ctx:Color("navText"))
    b.icon = t
    local hl = b:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetColorTexture(ctx:Color("hover"))
    b:SetScript("OnClick", onClick)
    b:SetScript("OnEnter", function(s) ctx:ShowTooltip(s, tip, nil) end)
    b:SetScript("OnLeave", function() ctx:HideTooltip() end)
    return b
end

local function makeRow(ctx, content)
    local r = CreateFrame("Button", nil, content)
    local hl = r:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetColorTexture(ctx:Color("hover"))
    r:SetScript("OnClick", rowClick)
    local _, edges = ctx:Paint(r, nil, "divider", "T")
    r.div = edges[1]
    r.icon = r:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(16, 16)
    r.icon:SetPoint("TOPLEFT", r, "TOPLEFT", ROW_PAD, -9)
    r.level = ctx:CreateText(r, "", "value")
    r.level:SetWidth(LEVEL_W)
    r.level:SetJustifyH("RIGHT")
    r.level:SetPoint("TOPLEFT", r, "TOPLEFT", ROW_PAD + ICON_W, -10)
    r.title = ctx:CreateText(r, "", "value")
    r.title:SetWordWrap(false)
    r.where = ctx:CreateText(r, "", "hint")
    r.where:SetWordWrap(false)
    r.party = ctx:CreateText(r, "", "label")
    r.party:SetWidth(PARTY_W)
    r.party:SetJustifyH("LEFT")
    r.partyHit = CreateFrame("Frame", nil, r)
    r.partyHit:SetAllPoints(r.party)
    r.partyHit:SetScript("OnEnter", function(s)
        local Group = ns:GetSubsystem("GroupData")
        local names = {}
        for _, h in ipairs(Group and Group:ForQuest(r._questID) or {}) do names[#names + 1] = Ambiguate(h.name, "none") end
        ctx:ShowTooltip(s, L["Groupmates with this quest"], table.concat(names, "\n"))
    end)
    r.partyHit:SetScript("OnLeave", function() ctx:HideTooltip() end)
    r.book = makeAction(ctx, r, BROWSER_ICON, L["Open in the Quest Browser"], function() DG:OpenBrowser(r._questID) end)
    r.chain = makeAction(ctx, r, ctx:Texture("icon-chain"), L["Open in the Chain Guide"], function() DG:OpenChain(r._questID) end)
    r.dir = makeAction(ctx, r, ctx:Texture("icon-map"), L["Get Directions"],
        function() DG:Directions(r._questID, r._title) end)
    r.book:SetPoint("TOPRIGHT", r, "TOPRIGHT", -ROW_PAD + 6, -5)
    r.chain:SetPoint("RIGHT", r.book, "LEFT", -ACTION_GAP, 0)
    r.dir:SetPoint("RIGHT", r.chain, "LEFT", -ACTION_GAP, 0)
    r.share = ctx:CreateButton(r, L["Share"], nil, function() DG:Share(r._questID) end,
        L["Shares this quest with your group, as the quest log's Share button does."])
    r.share:SetHeight(SHARE_H)
    r.share:SetPoint("RIGHT", r.dir, "LEFT", -6, 0)
    r.party:SetPoint("RIGHT", r.dir, "LEFT", -6 - 64, 0)
    return r
end

local function makeStep(ctx, parent)
    local s = CreateFrame("Frame", nil, parent)
    s:SetHeight(STEP_H)
    s.dot = s:CreateTexture(nil, "ARTWORK")
    s.dot:SetSize(7, 7)
    s.dot:SetPoint("LEFT", s, "LEFT", 0, 0)
    s.text = ctx:CreateText(s, "", "label")
    s.text:SetPoint("LEFT", s.dot, "RIGHT", 8, 0)
    s.text:SetWordWrap(false)
    s.where = ctx:CreateText(s, "", "hint")
    s.where:SetPoint("LEFT", s.text, "RIGHT", 8, 0)
    s.where:SetPoint("RIGHT", s, "RIGHT", 0, 0)
    s.where:SetWordWrap(false)
    return s
end

local function makeCard(ctx, content)
    local c = CreateFrame("Frame", nil, content)
    ctx:Paint(c, "surface", "surfaceBorder")
    return c
end

local function makeInsideCard(ctx, content)
    local c = CreateFrame("Frame", nil, content)
    ctx:Paint(c, "chrome", "inputBorder")
    return c
end

-- A key's tag, with where the key comes from on hover
local function makeKeyTag(ctx, parent)
    local t = ctx:CreateTag(parent, "", "outline")
    t:EnableMouse(true)
    t:SetScript("OnEnter", function(s) ctx:ShowTooltip(s, s._title, s._body) end)
    t:SetScript("OnLeave", function() ctx:HideTooltip() end)
    return t
end

local function makeBossRow(ctx, content)
    local r = CreateFrame("Frame", nil, content)
    r:SetHeight(BOSS_H)
    local _, edges = ctx:Paint(r, nil, "divider", "T")
    r.div = edges[1]
    r.name = ctx:CreateText(r, "", "value")
    r.name:SetPoint("LEFT", r, "LEFT", ROW_PAD, 0)
    r.tag = ctx:CreateTag(r, "", "accent")
    r.tag:SetPoint("RIGHT", r, "RIGHT", -ROW_PAD, 0)
    r:EnableMouse(true)
    r:SetScript("OnEnter", function(s)
        if s._body then ctx:ShowTooltip(s, L["Quests that need this boss"], s._body) end
    end)
    r:SetScript("OnLeave", function() ctx:HideTooltip() end)
    return r
end

local function statusIcon(ctx, r, status, lane)
    r.icon:SetVertexColor(1, 1, 1)
    r.icon:SetTexCoord(0, 1, 0, 1)
    if status == "available" and lane == "inside" then
        r.icon:SetTexture(ENTRANCE_ICON)
    elseif status == "available" then r.icon:SetTexture(GOSSIP_AVAILABLE)
    elseif status == "ready" then r.icon:SetTexture(GOSSIP_ACTIVE)
    elseif status == "log" then r.icon:SetTexture(GOSSIP_INCOMPLETE)
    elseif status == "done" then
        r.icon:SetTexture(ctx:Texture("check"))
        r.icon:SetVertexColor(ctx:Color("muted"))
    elseif status == "notYet" then r.icon:SetTexture(LOCK_ICON)
    else r.icon:SetTexture(nil) end
end

-- What the second line says after where the quest starts: why it is locked, or which step a chain is on
local function noteFor(row)
    local QB = ns:GetSubsystem("QuestBrowser")
    if row.status == "closed" then return QB and QB.ReasonText and QB:ReasonText(row.reason) end
    if row.status == "notYet" then
        if row.reason == "prerequisite" or row.reason == "breadcrumb in your log" then return L["Needs an earlier quest first"] end
        local text = QB and QB.ReasonText and QB:ReasonText(row.reason)
        return text
    end
    if row.status == "ready" then return L["Ready to hand in"] end
    return nil
end

local function tagsFor(row)
    local tags = {}
    if row.isChain then tags[#tags + 1] = (L["Chain, %d of %d"]):format(row.done, #row.steps) end
    local D = data()
    local raid
    for _, st in ipairs(row.steps or {}) do raid = raid or (D and D:AttuneOf(st.id)) end
    if raid and raid ~= DG._sel then tags[#tags + 1] = (L["%s attunement"]):format(D:Name(raid)) end
    local A = avail()
    if A and A.LeadsTo and A:LeadsTo(row.id) then tags[#tags + 1] = L["Breadcrumb, optional"] end
    if row.repeatable then tags[#tags + 1] = L["Repeatable"] end
    return tags
end

local function stepColor(ctx, s, status)
    if status == "done" then s.dot:SetColorTexture(ctx:Color("muted"))
    elseif status == "log" or status == "ready" then s.dot:SetColorTexture(ctx:Color("label"))
    elseif status == "available" then s.dot:SetColorTexture(QUEST_GOLD[1], QUEST_GOLD[2], QUEST_GOLD[3])
    else s.dot:SetColorTexture(ctx:Color("borderStrong")) end
end

local function drawRow(ctx, card, row, lane, y, width)
    local r = acquire("row", function() return makeRow(ctx, card) end)
    r:SetParent(card)
    r:SetPoint("TOPLEFT", card, "TOPLEFT", 0, -y)
    r:SetWidth(width)
    r.div:SetShown(y > 0)
    r._questID, r._title, r._isChain = row.id, row.title, row.isChain
    r._openKey = DG._sel .. ":" .. lane .. ":" .. row.ids[1]
    statusIcon(ctx, r, row.status, lane)
    r.level:SetText(row.level and row.level > 0 and row.level or "")
    r.level:SetTextColor(levelColor(row.level))

    local textLeft = ROW_PAD + ICON_W + LEVEL_W + 10
    local caret = row.isChain and (DG._open[r._openKey] and "\226\136\146  " or "+  ") or ""
    r.title:ClearAllPoints()
    r.title:SetPoint("TOPLEFT", r, "TOPLEFT", textLeft, -10)
    r.title:SetText(caret .. row.title)
    if row.status == "done" or row.status == "notYet" or row.status == "closed" then r.title:SetTextColor(ctx:Color("muted"))
    else r.title:SetTextColor(ctx:Color("text")) end

    local right = ROW_PAD + 3 * ACTION_W + 2 * ACTION_GAP + 6 + 64 + PARTY_W
    local maxTitle = width - textLeft - right
    local tags, tagsW = {}, 0
    for _, text in ipairs(tagsFor(row)) do
        local tag = acquire("tag", function() return ctx:CreateTag(card, "", "outline") end)
        tag:SetParent(r)
        tag:SetText(text)
        tags[#tags + 1] = tag
        tagsW = tagsW + tag:GetWidth() + 6
    end
    local titleW = math.max(40, math.min(math.ceil(textWidth(r.title)) + 1, maxTitle - (tagsW > 0 and tagsW + 4 or 0)))
    r.title:SetWidth(titleW)
    local x = textLeft + titleW + 10
    for _, tag in ipairs(tags) do
        tag:ClearAllPoints()
        tag:SetPoint("LEFT", r, "TOPLEFT", x, -18)
        x = x + tag:GetWidth() + 6
    end

    local where = row.where or ""
    local note = noteFor(row)
    if note then where = (where ~= "" and (where .. SEP) or "") .. note end
    r.where:ClearAllPoints()
    r.where:SetPoint("TOPLEFT", r.title, "BOTTOMLEFT", 0, -LINE_GAP)
    r.where:SetWidth(math.max(40, width - textLeft - right))
    r.where:SetText(where)

    local Group = ns:GetSubsystem("GroupData")
    local members = (GetNumGroupMembers and GetNumGroupMembers() or 0) - 1
    r.party:SetText((members > 0 and row.party > 0) and ("%d/%d"):format(row.party, members) or "")
    r.partyHit:SetShown(members > 0 and row.party > 0 and Group ~= nil)
    r.share:SetShown(row.share and members > 0)
    r.dir:SetShown(row.status ~= "done")
    r.book:SetShown(hasBrowserPage(row.id))

    local h = 10 + (r.title:GetStringHeight() or 15) + LINE_GAP + (r.where:GetStringHeight() or 12) + 10
    if row.isChain and DG._open[r._openKey] then
        local sy = h - 4
        for _, st in ipairs(row.steps) do
            local s = acquire("step", function() return makeStep(ctx, card) end)
            s:SetParent(r)
            s:ClearAllPoints()
            s:SetPoint("TOPLEFT", r, "TOPLEFT", textLeft + 2, -sy)
            s:SetWidth(width - textLeft - right)
            stepColor(ctx, s, st.status)
            s.text:SetText(st.label or st.title)
            s.text:SetWidth(math.max(40, math.min(textWidth(s.text), (width - textLeft - right) * 0.6)))
            s.where:SetText(st.where or "")
            sy = sy + STEP_H
        end
        h = sy + 8
    end
    r:SetHeight(h)
    return y + h
end

local function contentWidth(f)
    local w = f._area and (f._area.scroll or f._area):GetWidth() or 0
    if w <= 1 then w = (f.body and f.body:GetWidth()) or DEFAULT_W - SIDEBAR_W end
    return w
end

function DG:Build()
    if self.frame then return end
    local Options = ns:GetSubsystem("Options")
    local ctx = Options.ui
    self._ctx = ctx
    self._open = {}

    local f = ctx:CreateWindow({
        name = "EQDungeonsFrame", title = L["Dungeons and Raids"],
        width = DEFAULT_W, height = DEFAULT_H, minWidth = MIN_W, minHeight = MIN_H,
        sidebarWidth = SIDEBAR_W, gripTip = L["Drag to resize"],
        getSize = function()
            local c = cfg()
            if c and c.width then return c.width, c.height end
        end,
        setSize = function(w, h)
            local c = cfg()
            if c then c.width, c.height = w, h end
        end,
        getMaximized = function()
            local c = cfg()
            return c and c.maximized or false
        end,
        setMaximized = function(on)
            local c = cfg()
            if c then c.maximized = on or nil end
        end,
        onResize = function() self:RenderPage() end,
    })
    self.frame = f

    local side = f.sidebar
    f._search = ctx:CreateSearchField(side, L["Search dungeons and quests"], function() self:RenderList() end,
        L["Search dungeons and quests"], L["Type part of a dungeon's name or of one of its quests."])
    f._search:SetPoint("TOPLEFT", side, "TOPLEFT", SIDE_PAD, -12)
    f._search:SetPoint("TOPRIGHT", side, "TOPRIGHT", -SIDE_PAD, -12)
    f._search.box:HookScript("OnTextChanged", function(_, userInput)
        if not userInput then return end
        local Events = ns:GetSubsystem("Events")
        if Events and Events.Debounce then
            Events:Debounce("eq.dungeons.search", 0.25, function() DG:RenderList() end)
        else
            DG:RenderList()
        end
    end)

    f._own = ctx:CreateCheckbox(side, L["Only quests this character can take"],
        function() local c = cfg(); return not c or c.ownOnly ~= false end,
        function(v) local c = cfg(); if c then c.ownOnly = v end; DG:Refresh() end,
        L["Leaves out quests this character can never take, such as the other faction's and other classes'."])
    f._own:SetPoint("TOPLEFT", f._search, "BOTTOMLEFT", 0, -CHECK_GAP)
    f._near = ctx:CreateCheckbox(side, L["Near my level only"],
        function() local c = cfg(); return c and c.nearOnly == true end,
        function(v) local c = cfg(); if c then c.nearOnly = v end; DG:RenderList() end,
        L["Lists only the dungeons and raids right for your level."])
    f._near:SetPoint("TOPLEFT", f._own, "BOTTOMLEFT", 0, -FIELD_GAP)

    f._list = ctx:CreateList(side, function(key)
        if type(key) == "number" then DG:Select(key) end
    end)
    f._list:SetPoint("TOPLEFT", f._near, "BOTTOMLEFT", -SIDE_PAD, -LIST_GAP)
    f._list:SetPoint("BOTTOMRIGHT", side, "BOTTOMRIGHT", 0, 0)

    local area = ctx:CreateScrollArea(f.body, { clearGrip = true })
    area:SetAllPoints(f.body)
    f._area = area
    local content = area.content
    content._controls = {}
    f._content = content

    f._title = ctx:CreateText(content, "", "figure")
    f._meta = ctx:CreateText(content, "", "label")
    f._directions = ctx:CreateButton(content, L["Get Directions"], nil, function() DG:Entrance() end,
        L["Sets an arrow at the dungeon's entrance, or opens the map there without one."], "primary")
    f._shareAll = ctx:CreateButton(content, L["Share all"], nil, function() DG:ShareAll(DG._page and DG._page.share or {}) end,
        L["Shares every quest of this dungeon in your log with your group, one a second."])
    f._prepare = ctx:CreateButton(content, L["Prepare for this run"], nil, function() DG:Prepare() end,
        L["Lists the quests you can still pick up for this dungeon in chat, with links, and points your arrow at the first."])
    f._trip = ctx:CreateButton(content, L["Plan pickup trip"], nil, function() DG:Trip() end,
        L["Plans one journey in Shortest Path Forever past each place where you can still pick up a quest for this dungeon, nearest first, then to the entrance. Quests that start from an item that drops, or whose place is not known, are left out. While it runs, Everything Quests does not change it when you focus a quest."])
    f._findGroup = ctx:CreateButton(content, L["Find a group"], nil, function() DG:FindGroup() end,
        L["Opens Looking For Group on this dungeon or raid and searches for groups."])
    f._ready = makeCard(ctx, content)
    f._readyText = ctx:CreateText(f._ready, "", "label")
    f._readyText:SetPoint("LEFT", f._ready, "LEFT", 14, 0)
    f._progText = ctx:CreateText(f._ready, "", "hint")
    f._bar = ctx:CreateProgressBar(f._ready, 140)
    f._bar:SetPoint("RIGHT", f._ready, "RIGHT", -14, 0)
    f._progText:SetPoint("RIGHT", f._bar, "LEFT", -10, 0)
    f._noEntrance = ctx:CreateText(content, L["Entrance not in the data yet"], "hint")
    f._foot = ctx:CreateText(content, "", "hint")
    f._foot:SetWordWrap(true)
    f._empty = ctx:CreateEmptyState(f.body, L["Pick a dungeon or raid on the left."])
    f._empty:SetPoint("TOP", f.body, "CENTER", 0, 8)

    local Events = ns:GetSubsystem("Events")
    if Events and Events.On then
        local function changed()
            if not (self.frame and self.frame:IsShown() and Events.Debounce) then return end
            Events:Debounce("eq.dungeons.refresh", 0.5, function() DG:Refresh() end)
        end
        for _, event in ipairs({ "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED", "QUEST_LOG_UPDATE", "PLAYER_LEVEL_UP",
                                 "PLAYER_LEVEL_CHANGED", "GROUP_ROSTER_UPDATE", "UPDATE_FACTION", "BAG_UPDATE_DELAYED",
                                 "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "LFG_LIST_AVAILABILITY_UPDATE" }) do
            Events:On(event, changed)
        end
        local function itemArrived(_, itemID)
            local D = data()
            if D and D._askedItems and D._askedItems[itemID] then changed() end
        end
        Events:On("GET_ITEM_INFO_RECEIVED", itemArrived)
        Events:On("ITEM_DATA_LOAD_RESULT", itemArrived)
    end
    -- Party progress arrives over addon messages, which change the store without an event of their own
    f:HookScript("OnShow", function()
        if self._ticker then self._ticker:Cancel() end
        self._ticker = C_Timer.NewTicker(2, function()
            local Group = ns:GetSubsystem("GroupData")
            if Group and Group.revision ~= self._groupRev then
                self._groupRev = Group.revision
                self:RenderPage()
            end
        end)
    end)
    f:HookScript("OnHide", function()
        if self._ticker then self._ticker:Cancel() end
        self._ticker = nil
    end)
end

local function playerLevel()
    return (UnitLevel and UnitLevel("player")) or 1
end

local function rightForLevel(d, level)
    if not d.min then return false end
    local top = d.max or (d.min + 8)
    return level >= d.min - 2 and level <= top
end

local function matchesSearch(D, id, text)
    if not text or text == "" then return true end
    local name = (D:Name(id) or ""):lower()
    if name:find(text, 1, true) then return true end
    local d = D:Info(id)
    for _, lane in ipairs(D.LANES) do
        for _, entry in ipairs(d[lane] or {}) do
            for _, q in ipairs(type(entry) == "table" and entry or { entry }) do
                if (D:Title(q) or ""):lower():find(text, 1, true) then return true end
            end
        end
    end
    return false
end

function DG:RenderList()
    local f = self.frame
    local D = data()
    if not (f and D) then return end
    local text = f._search.box:GetText():lower()
    local level = playerLevel()
    local c = cfg()
    local groups = { right = {}, dungeons = {}, raids = {} }
    for _, id in ipairs(D:Order()) do
        local d = D:Info(id)
        if matchesSearch(D, id, text) then
            local near = rightForLevel(d, level)
            if near and not d.raid then groups.right[#groups.right + 1] = id
            elseif not (c and c.nearOnly) or near then
                if d.raid then groups.raids[#groups.raids + 1] = id else groups.dungeons[#groups.dungeons + 1] = id end
            end
        end
    end
    local rows = {}
    local function heading(label) rows[#rows + 1] = { key = "h:" .. label, text = label, value = "", muted = true } end
    local function add(id)
        local done, total, ready = D:Summary(id)
        local name = D:Name(id)
        local levels = D:LevelText(id)
        local value = total > 0 and ("%d/%d"):format(done, total) or ""
        rows[#rows + 1] = {
            key = id, text = (ready and "|cffffd100!|r " or "") .. name, value = value, selected = id == self._sel,
            icons = (total > 0 and done == total) and { { name = "check", color = "muted" } } or nil,
            tip = { name, (levels and (levels .. "\n") or "") .. (L["%d of %d of its own quests done"]):format(done, total) },
        }
    end
    if #groups.right > 0 then heading(L["Right for your level"]); for _, id in ipairs(groups.right) do add(id) end end
    if #groups.dungeons > 0 then heading(L["Dungeons"]); for _, id in ipairs(groups.dungeons) do add(id) end end
    if #groups.raids > 0 then heading(L["Raids"]); for _, id in ipairs(groups.raids) do add(id) end end
    f._list:SetRows(rows)
    if self._scrollToSel then
        local waiting = false
        for i, row in ipairs(rows) do
            if row.key == self._sel and f._list.ScrollToRow then
                waiting = f._list:ScrollToRow(i) == false
                break
            end
        end
        -- Asked again only while the list has no height yet, once, a frame later, not when a filter hides the dungeon
        if not waiting or self._scrollRetried then
            self._scrollToSel, self._scrollRetried = nil, nil
        else
            self._scrollRetried = true
            C_Timer.After(0, function() if self._scrollToSel then self:RenderList() end end)
        end
    end
end

local function chips(page)
    local parts = {}
    local c = page.counts
    if c.pickup > 0 then parts[#parts + 1] = "|cffffd100!|r " .. (L["%d to pick up"]):format(c.pickup) end
    if c.log > 0 then parts[#parts + 1] = (L["%d in your log"]):format(c.log) end
    if c.locked > 0 then parts[#parts + 1] = (L["%d locked"]):format(c.locked) end
    if c.inside > 0 then parts[#parts + 1] = (L["%d start inside"]):format(c.inside) end
    if #parts == 0 then return L["Nothing left to do here."] end
    return table.concat(parts, "     ")
end

local function metaLine(D, id)
    local d = D:Info(id)
    local parts = {}
    local levels = D:LevelText(id)
    if levels then parts[#parts + 1] = levels end
    if d.size then parts[#parts + 1] = (L["%d players"]):format(d.size) end
    if d.entrance then
        local QBD = ns:GetSubsystem("QuestBrowserData")
        local zone = QBD and QBD:ZoneName(d.entrance[1])
        if zone then parts[#parts + 1] = (L["Entrance: %s"]):format(zone) end
    end
    return table.concat(parts, SEP)
end

function DG:RenderPage()
    local f = self.frame
    local D = data()
    if not (f and D) then return end
    local ctx = self._ctx
    release()
    local content = f._content
    local width = contentWidth(f)
    local parts = { f._title, f._meta, f._directions, f._shareAll, f._prepare, f._ready, f._foot, f._noEntrance, f._findGroup, f._trip }
    if not (self._sel and D:Info(self._sel)) then
        for _, p in ipairs(parts) do p:Hide() end
        f._empty:Show()
        f:SetSection(nil)
        f._area:SetContentSize(width, 1)
        return
    end
    f._empty:Hide()
    for _, p in ipairs(parts) do p:Show() end
    local id = self._sel
    local d = D:Info(id)
    local page = D:Page(id)
    self._page = page
    f:SetSection(D:Name(id))

    local y = PAD_TOP
    f._title:ClearAllPoints()
    f._title:SetPoint("TOPLEFT", content, "TOPLEFT", PAD_SIDE, -y)
    f._title:SetText(D:Name(id))
    f._prepare:ClearAllPoints()
    f._prepare:SetPoint("TOPRIGHT", content, "TOPRIGHT", -PAD_SIDE, -y)
    f._shareAll:ClearAllPoints()
    f._shareAll:SetPoint("RIGHT", f._prepare, "LEFT", -8, 0)
    f._shareAll:SetText((L["Share all (%d)"]):format(#page.share))
    f._shareAll:SetShown(#page.share > 0 and (GetNumGroupMembers and GetNumGroupMembers() or 0) > 1)
    local anchor = f._shareAll:IsShown() and f._shareAll or f._prepare
    f._findGroup:ClearAllPoints()
    f._findGroup:SetPoint("RIGHT", anchor, "LEFT", -8, 0)
    f._findGroup:SetShown(canFindGroup() and #D:Activities(id) > 0)
    if f._findGroup:IsShown() then anchor = f._findGroup end
    f._directions:ClearAllPoints()
    f._directions:SetPoint("RIGHT", anchor, "LEFT", -8, 0)
    f._directions:SetShown(d.entrance ~= nil)
    f._noEntrance:ClearAllPoints()
    f._noEntrance:SetPoint("RIGHT", anchor, "LEFT", -8, 0)
    f._noEntrance:SetShown(d.entrance == nil)
    y = y + (f._title:GetStringHeight() or 22) + META_GAP
    f._meta:ClearAllPoints()
    f._meta:SetPoint("TOPLEFT", content, "TOPLEFT", PAD_SIDE, -y)
    f._meta:SetText(metaLine(D, id))
    y = y + (f._meta:GetStringHeight() or 13) + BLOCK_GAP
    local J = ns:GetSubsystem("Journey")
    f._trip:ClearAllPoints()
    f._trip:SetPoint("TOPRIGHT", f._prepare, "BOTTOMRIGHT", 0, -META_GAP)
    f._trip:SetShown(J ~= nil and J:Present() and page.counts.pickup > 0)
    if f._trip:IsShown() then
        y = math.max(y, PAD_TOP + f._prepare:GetHeight() + META_GAP + f._trip:GetHeight() + BLOCK_GAP)
    end

    local keys = D:Keys(id)
    if #keys > 0 then
        local x, rowH = PAD_SIDE, 0
        for _, k in ipairs(keys) do
            local tag = acquire("keyTag", function() return makeKeyTag(ctx, content) end)
            tag:SetParent(content)
            tag:SetStyle(k.have and "outline" or "accent")
            local fmt
            if k.inLog then fmt = L["%s: in your quest log"]
            elseif k.quest then fmt = k.have and L["%s: done"] or L["%s: not done yet"]
            else fmt = k.have and L["%s: in your bags"] or L["%s: not in your bags"] end
            tag:SetText(fmt:format(k.name))
            tag._title, tag._body = k.name, #k.lines > 0 and table.concat(k.lines, "\n") or nil
            if x > PAD_SIDE and x + tag:GetWidth() > width - PAD_SIDE then x, y = PAD_SIDE, y + rowH + CHIP_GAP end
            tag:SetPoint("TOPLEFT", content, "TOPLEFT", x, -y)
            x = x + tag:GetWidth() + CHIP_GAP
            rowH = math.max(rowH, tag:GetHeight())
        end
        y = y + rowH + BLOCK_GAP
    end

    f._ready:ClearAllPoints()
    f._ready:SetPoint("TOPLEFT", content, "TOPLEFT", PAD_SIDE, -y)
    f._ready:SetSize(width - PAD_SIDE * 2, 40)
    f._readyText:SetText(chips(page))
    f._progText:SetText((L["%d of %d dungeon quests done"]):format(page.done, page.total))
    f._bar:SetProgress(page.total > 0 and page.done / page.total or 0)
    y = y + 40 + LANE_GAP

    local cardW = width - PAD_SIDE * 2
    for _, lane in ipairs(page.lanes) do
        local label = acquire("label", function() return ctx:CreateText(content, "", "groupLabel") end)
        label:SetPoint("TOPLEFT", content, "TOPLEFT", PAD_SIDE, -y)
        local hint = LANE_HINT[lane.key]()
        local count = #lane.rows > 0 and (SEP .. #lane.rows) or ""
        if lane.key == "attune" then
            local item = d.attuneItem and D:ItemName(d.attuneItem)
            count = (item and (SEP .. item) or "") .. SEP .. (L["%d of %d done"]):format(lane.done, lane.total)
            if d.attuneOtherClient then hint = L["Needed on Classic Era. WoW Forever may not need it."] end
        end
        label:SetText(LANE_TITLE[lane.key]() .. count .. (hint and (SEP .. hint) or ""))
        y = y + (label:GetStringHeight() or 12) + LABEL_GAP
        local card = acquire(lane.key == "inside" and "insideCard" or "card",
            function() return lane.key == "inside" and makeInsideCard(ctx, content) or makeCard(ctx, content) end)
        card:SetParent(content)
        card:SetPoint("TOPLEFT", content, "TOPLEFT", PAD_SIDE, -y)
        card:SetWidth(cardW)
        local cy = 0
        if #lane.rows == 0 then
            -- In a frame parented to the card, so the card does not draw over it
            local empty = acquire("emptyLine", function()
                local holder = CreateFrame("Frame", nil, content)
                holder:SetSize(1, 1)
                holder.text = ctx:CreateText(holder, "", "hint")
                holder.text:SetPoint("TOPLEFT", holder, "TOPLEFT", 0, 0)
                return holder
            end)
            empty:SetParent(card)
            empty:SetPoint("TOPLEFT", card, "TOPLEFT", 14, -12)
            empty.text:SetText(lane.key == "after" and L["No follow-ups for this dungeon."] or L["Nothing here for this character."])
            cy = 38
        end
        for _, row in ipairs(lane.rows) do cy = drawRow(ctx, card, row, lane.key, cy, cardW) end
        card:SetHeight(math.max(1, cy))
        y = y + cy + LANE_GAP
    end

    local bosses = page.bosses or {}
    if #bosses > 0 then
        local label = acquire("label", function() return ctx:CreateText(content, "", "groupLabel") end)
        label:SetPoint("TOPLEFT", content, "TOPLEFT", PAD_SIDE, -y)
        label:SetText(L["Bosses"] .. SEP .. #bosses)
        y = y + (label:GetStringHeight() or 12) + LABEL_GAP
        local card = acquire("card", function() return makeCard(ctx, content) end)
        card:SetParent(content)
        card:SetPoint("TOPLEFT", content, "TOPLEFT", PAD_SIDE, -y)
        card:SetWidth(cardW)
        local cy = 0
        for _, b in ipairs(bosses) do
            local r = acquire("bossRow", function() return makeBossRow(ctx, content) end)
            r:SetParent(card)
            r:SetPoint("TOPLEFT", card, "TOPLEFT", 0, -cy)
            r:SetWidth(cardW)
            r.div:SetShown(cy > 0)
            r.name:SetText(b.name)
            local titles = {}
            for _, q in ipairs(b.quests) do titles[#titles + 1] = D:Title(q) end
            r.tag:SetShown(#titles > 0)
            if #titles > 0 then
                r.tag:SetText(#titles > 1 and ("%s  +%d"):format(titles[1], #titles - 1) or titles[1])
            end
            r._body = #titles > 0 and table.concat(titles, "\n") or nil
            cy = cy + BOSS_H
        end
        card:SetHeight(cy)
        y = y + cy + LANE_GAP
    end

    local foot = {}
    if page.xp then
        local n = type(BreakUpLargeNumbers) == "function" and BreakUpLargeNumbers(page.xp) or tostring(page.xp)
        foot[#foot + 1] = (L["about %s XP at your level"]):format(n)
    end
    for _, r in ipairs(page.rep or {}) do foot[#foot + 1] = ("%s %+d"):format(r.name, r.amount) end
    f._foot:ClearAllPoints()
    f._foot:SetPoint("TOPLEFT", content, "TOPLEFT", PAD_SIDE, -y)
    f._foot:SetWidth(cardW)
    f._foot:SetText(#foot > 0 and ((L["If you do every quest here: %s"]):format(table.concat(foot, SEP))) or "")
    y = y + (f._foot:GetStringHeight() or 12)
    f._area:SetContentSize(width, y + PAD_BOTTOM)
end

function DG:Refresh()
    if not (self.frame and self.frame:IsShown()) then return end
    local c = cfg()
    if self.frame._own then self.frame._own:SetChecked(not c or c.ownOnly ~= false) end
    self:RenderList()
    self:RenderPage()
end

function DG:Select(id)
    self._sel = id
    if self.frame then self.frame._area:ScrollTo(0, 0) end
    self._scrollToSel = true
    self:RenderList()
    self:RenderPage()
end

function DG:Available()
    local D = data()
    return (D and D:Loaded()) == true and ns:GetSubsystem("Options") ~= nil
end

-- Opens on the dungeon you stand in, else the one you last looked at, else the first right for your level
function DG:Open(id)
    if not self:Available() then return end
    self:Build()
    local D = data()
    id = id or D:Here() or self._sel
    if not id then
        local level = playerLevel()
        for _, k in ipairs(D:Order()) do
            local d = D:Info(k)
            if not d.raid and rightForLevel(d, level) then id = k break end
        end
    end
    self.frame:Show()
    self.frame:Raise()
    self:Select(id)
end

function DG:Toggle()
    if self.frame and self.frame:IsShown() then
        self.frame:Hide()
        return
    end
    self:Open()
end

-- The reminder as you zone into a dungeon: the quests for it you could still have picked up
local _reminded = {}
function DG:Remind()
    local c = cfg()
    if c and c.reminder == false then return end
    local D = data()
    if not (D and D:Loaded()) then return end
    local id = D:Here()
    if not id or _reminded[id] then return end
    _reminded[id] = true
    local missed = D:Missed(id, {})
    if #missed == 0 then return end
    local QL = ns:GetSubsystem("QuestLink")
    local parts = {}
    for i = 1, math.min(3, #missed) do
        local q = missed[i]
        parts[#parts + 1] = (QL and QL.Link and QL:Link(q)) or D:Title(q)
    end
    local list = table.concat(parts, ", ")
    if #missed > 3 then list = list .. " " .. (L["and %d more"]):format(#missed - 3) end
    print((L["|cffEBB706EQ|r: you could still have picked up quests for %s: %s. Type /eqs dungeons to see them."])
        :format(D:Name(id), list))
end

function DG:OnEnable()
    local Events = ns:GetSubsystem("Events")
    if not (Events and Events.On and self:Available()) then return end
    local function zoned()
        local inInstance = type(IsInInstance) == "function" and IsInInstance()
        if not inInstance then
            wipe(_reminded)
            return
        end
        C_Timer.After(3, function() DG:Remind() end)
    end
    Events:On("PLAYER_ENTERING_WORLD", zoned)
    Events:On("ZONE_CHANGED_NEW_AREA", zoned)
end
