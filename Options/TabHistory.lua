local _, ns = ...
local L = ns.L

local Options = ns:GetSubsystem("Options")

local function historySetting(key)
    return
        function()
            local DB = ns:GetSubsystem("DB")
            return DB and DB.db.profile.history[key]
        end,
        function(value)
            local DB = ns:GetSubsystem("DB")
            if DB then DB.db.profile.history[key] = value end
        end
end

local function retentionGet()
    local DB = ns:GetSubsystem("DB")
    return (DB and DB.db.profile.history.retention) or 5000
end

local function retentionSet(value)
    local DB = ns:GetSubsystem("DB")
    if DB then DB.db.profile.history.retention = value end
end

local chars = { rows = {} }

local function renderHistory()
    local HF = ns:GetSubsystem("HistoryFrame")
    if HF and HF.Render then HF:Render() end
    if chars.render then chars.render() end
end

local function backfill()
    local R = ns:GetSubsystem("History")
    if not (R and R.Backfill) then return end
    local added = R:Backfill()
    local name = R.CurrentCharacter and R:CurrentCharacter() or L["this character"]
    print(L["|cffEBB706EQ History:|r added %d past completion%s for |cffffffff%s|r (no dates)."]:format(
        added, added == 1 and "" or "s", name))
end

local function rescan()
    local R = ns:GetSubsystem("History")
    if not R then return end
    local queued = R:RequestMissingTitles() or 0
    if queued > 0 then
        print(L["|cffEBB706EQ History:|r requested %d quest name%s from the server. Names will fill in over the next minute or two."]:format(
            queued, queued == 1 and "" or "s"))
    else
        print(L["|cffEBB706EQ History:|r nothing left to look up — every entry that can be resolved already is."])
    end
end

local function restore()
    local R = ns:GetSubsystem("History")
    if not (R and R.BackupInfo) then return end
    local info = R:BackupInfo()
    if not info then
        print(L["|cffEBB706EQ History:|r no backup yet — one is saved automatically each time you log out."])
        return
    end
    local Dialog = ns:GetSubsystem("Dialog")
    if not Dialog then return end
    Dialog:Show({
        title   = "Everything Quests",
        text    = L["Restore quest history from the backup taken %s (%d entries)? This replaces the current history."]:format(
                    date("%Y-%m-%d %H:%M", info.ts), info.count),
        button1 = L["Restore"],
        button2 = L["Cancel"],
        onAccept = function()
            local n = R:RestoreFromBackup()
            renderHistory()
            print(L["|cffEBB706EQ History:|r restored %d entr%s from backup."]:format(n, n == 1 and "y" or "ies"))
        end,
    })
end

local function wipeHistory()
    local Dialog = ns:GetSubsystem("Dialog")
    if not Dialog then return end
    Dialog:Show({
        title   = "Everything Quests",
        text    = L["Delete ALL recorded quest history (every character)? This cannot be undone."],
        button1 = L["Wipe"],
        button2 = L["Cancel"],
        onAccept = function()
            local R = ns:GetSubsystem("History")
            if R and R.Wipe then R:Wipe() end
            renderHistory()
            print(L["|cffEBB706EQ History:|r wiped."])
        end,
    })
end

local ROW_H, LIST_ROW_H, COUNT_W, DATE_W, ACTION_W, GAP = 30, 40, 60, 125, 120, 12

local function columns(ctx, content, nameStyle, style)
    local row = CreateFrame("Frame", nil, content)
    row:SetHeight(20)
    row.action = CreateFrame("Frame", nil, row)
    row.action:SetSize(ACTION_W, 20)
    row.action:SetPoint("RIGHT")
    row.date = ctx:CreateText(row, "", style)
    row.date:SetWidth(DATE_W)
    row.date:SetJustifyH("LEFT")
    row.date:SetWordWrap(false)
    row.date:SetPoint("RIGHT", row.action, "LEFT", -GAP, 0)
    row.count = ctx:CreateText(row, "", style)
    row.count:SetWidth(COUNT_W)
    row.count:SetJustifyH("RIGHT")
    row.count:SetWordWrap(false)
    row.count:SetPoint("RIGHT", row.date, "LEFT", -GAP, 0)
    row.name = ctx:CreateText(row, "", nameStyle)
    row.name:SetJustifyH("LEFT")
    row.name:SetWordWrap(false)
    row.name:SetPoint("LEFT")
    row.name:SetPoint("RIGHT", row.count, "LEFT", -GAP, 0)
    return row
end

local function deleteCharacter(key)
    local Dialog = ns:GetSubsystem("Dialog")
    if not Dialog then return end
    Dialog:Show({
        title   = "Everything Quests",
        text    = L["Delete all quest history for %s? This cannot be undone."]:format(key),
        button1 = L["Delete"],
        button2 = L["Cancel"],
        danger  = true,
        onAccept = function()
            local R = ns:GetSubsystem("History")
            if not (R and R.DeleteCharacter) or R:DeleteCharacter(key) == nil then return end
            local HF = ns:GetSubsystem("HistoryFrame")
            if HF and HF.CharacterDeleted then HF:CharacterDeleted(key) end
            renderHistory()
            print(L["|cffEBB706EQ History:|r deleted %s."]:format(key))
        end,
    })
end

local function listRow(ctx, content)
    local row = columns(ctx, content, "value", "label")
    -- A name the library font cannot draw, such as a Cyrillic one on a Latin client, takes the game's font
    row.nameData = row:CreateFontString(nil, "OVERLAY")
    row.nameData:SetFontObject(GameFontHighlight)
    row.nameData:SetShadowOffset(0, 0)
    row.nameData:SetTextColor(ctx:Color("text"))
    row.nameData:SetJustifyH("LEFT")
    row.nameData:SetWordWrap(false)
    row.nameData:SetPoint("LEFT")
    row.nameData:SetPoint("RIGHT", row.count, "LEFT", -GAP, 0)
    row.you = ctx:CreateText(row.action, L["This character"], "hint")
    row.you:SetPoint("RIGHT")
    row.del = ctx:CreateButton(content, L["Delete"], nil, function(b) deleteCharacter(b.key) end,
        L["Deletes this character's quest history and Chain Guide record, and removes it from the saved backups. Use it for a character you deleted or renamed, or an old copy of one."],
        "danger")
    row.del:SetPoint("RIGHT", row.action, "RIGHT")
    return row
end

local function renderCharacters(ctx, content)
    local R = ns:GetSubsystem("History")
    if not (R and R.CharacterRecords and chars.card) then return end
    local list = R:CharacterRecords()
    for i, rec in ipairs(list) do
        local row = chars.rows[i]
        if not row then
            row = listRow(ctx, content)
            chars.rows[i] = row
            chars.card:Add(row, { fill = true, height = LIST_ROW_H })
        end
        local useData = ctx:NeedsClientFont(rec.key)
        row.name:SetText(rec.key)
        row.name:SetShown(not useData)
        row.nameData:SetText(rec.key)
        row.nameData:SetShown(useData)
        row.count:SetText(BreakUpLargeNumbers and BreakUpLargeNumbers(rec.quests) or tostring(rec.quests))
        row.date:SetText(rec.last > 0 and date("%Y-%m-%d", rec.last) or "-")
        row.you:SetShown(rec.current)
        row.del:SetShown(not rec.current)
        row.del.key = rec.key
        row:Show()
    end
    for i = #list + 1, #chars.rows do
        chars.rows[i]:Hide()
        chars.rows[i].del:Hide()
    end
    chars.card:Layout()
    ctx:MeasureContent(content)
end

Options:RegisterTab({
    id    = "history",
    title = L["History"],
    order = 50,
    footer = function(self, bar)
        local wipe = self:CreateButton(bar, L["Wipe history"], nil, wipeHistory, nil, "danger")
        wipe:SetPoint("RIGHT")
    end,
    build = function(self, content)
        local stack = Options.CardStack(self)
        local card = stack(self:CreateGroup(content, L["Quest History"]))

        card:Add(self:CreateButton(content, L["Open Quest History"], nil, function()
            local HF = ns:GetSubsystem("HistoryFrame")
            if HF and HF.Open then HF:Open() end
        end))

        local enaGet, enaSet = historySetting("enabled")
        card:Add(self:CreateCheckbox(content, L["Record completed quests"], enaGet, enaSet,
            L["When on, Everything Quests writes an entry to your account-wide quest history every time you turn in a quest. The data is shared across all of your characters; the history window can filter by character."]))

        -- Not dimmed under Record: the cap also limits what Populate from past completions may add
        card:Add(self:CreateSlider(content, L["Maximum entries kept"], 200, 10000, 200, retentionGet, retentionSet,
            L["When the history grows past this many entries, the oldest ones are dropped. Set higher if you want a longer record, lower to save disk space. 5000 entries is enough for several months of heavy questing."]))

        card:Add(self:CreateButton(content, L["Populate from past completions"], nil, backfill,
            L["One-time per character: walks the list of quests this character has completed (according to the game's own record) and adds any that aren't already in your history. Entries created this way have no date — the game doesn't tell us when they happened."]))
        if ns.Has.QuestDataRequest then
            card:Add(self:CreateButton(content, L["Re-scan for quest names"], nil, rescan,
                L["Some quests in the backfilled history show up as \"Quest #12345\" because Blizzard hasn't sent the client their name yet. This button asks the server for every missing one. Quests the server flatly has no data for (retired or internal IDs) will keep their numeric placeholder."]))
        end
        card:Add(self:CreateButton(content, L["Restore history from backup"], nil, restore,
            L["Everything Quests saves a rolling backup of your history when you log out, and automatically restores it if your history is ever found empty or missing a character on load. Use this button to restore manually."]))

        chars.card = stack(self:CreateGroup(content, L["Characters"]))
        local head = columns(self, content, "groupLabel", "groupLabel")
        head.name:SetText(L["Character"])
        head.count:SetText(L["Quests"])
        head.date:SetText(L["Last turn-in"])
        chars.card:Add(head, { fill = true, height = ROW_H })
        local ctx = self
        chars.render = function() renderCharacters(ctx, content) end
    end,
    refresh = function(self, content)
        renderCharacters(self, content)
    end,
})
