local _, ns = ...
local L = ns.L

local WN = ns:RegisterSubsystem("WhatsNew", {})

local TRANSLATORS = { "Zox", "Malevi4", "labrie75", "BNS333", "Keriaovo", "Stonetwist" }

local WIDTH, HEIGHT = 600, 560
local PAD_TOP, PAD_SIDE, PAD_BOTTOM = 20, 24, 24
local HEAD_GAP, SECTION_GAP, BLOCK_GAP = 6, 12, 20
local FOOTER_H, BAR_ROOM = 56, 10
local DELAY = 2
-- The last release before client tags, whose notes would read as news on every client. An older or empty marker counts as this.
local FLOOR = "2.2.0"
local MAX_LISTED = 6
-- A bare literal, because the changelog's heads are English on every client
local FEATURES = "New Features"
local NAME = "Everything Quests"
local LINK = "addon:EverythingQuests:whatsnew"

local function numbers(version)
    local out = {}
    for n in tostring(version or ""):gmatch("%d+") do out[#out + 1] = tonumber(n) end
    return out
end

local function newer(a, b)
    local x, y = numbers(a), numbers(b)
    for i = 1, math.max(#x, #y) do
        local p, q = x[i] or 0, y[i] or 0
        if p ~= q then return p > q end
    end
    return false
end

local function global()
    return ns.db and ns.db.global
end

local function saved(key)
    local g = global()
    return (g and g[key]) or ""
end

local function mode()
    local g = global()
    return (g and g.whatsNewMode) or "popup"
end

local function latest()
    local c = ns.Changelog
    return c and c[1] and c[1].version
end

-- A release as this client reads it: only the items it has, a section with none left out, nil when nothing is left
local function forThisClient(entry)
    local sections = {}
    for _, sec in ipairs(entry.sections or {}) do
        local items = {}
        for _, item in ipairs(sec.items or {}) do
            local text = type(item) == "table" and item[1] or item
            if type(text) == "string" and ns.Util.ForThisClient(item) then items[#items + 1] = text end
        end
        if #items > 0 then sections[#sections + 1] = { head = sec.head, items = items } end
    end
    if #sections == 0 then return nil end
    return { version = entry.version, date = entry.date, sections = sections }
end

local function since(marker)
    if not newer(marker, FLOOR) then marker = FLOOR end
    local out = {}
    for _, entry in ipairs(ns.Changelog or {}) do
        if entry.version and newer(entry.version, marker) then
            local release = forThisClient(entry)
            if release then out[#out + 1] = release end
            if #out == MAX_LISTED then break end
        end
    end
    return out
end

-- A release either notice covered counts as told, so a switch between popup and chat never repeats one
local function toldUpTo()
    local seen, said = saved("whatsNewSeen"), saved("whatsNewAnnounced")
    return newer(said, seen) and said or seen
end

-- What the window lists: the newest unread releases, so a chat link clicked later still shows them
local function toRead()
    local list = since(saved("whatsNewSeen"))
    if #list > 0 then return list end
    for _, entry in ipairs(ns.Changelog or {}) do
        local release = entry.version and forThisClient(entry)
        if release then return { release } end
    end
    return {}
end

local function hasFeatures(list)
    for _, release in ipairs(list) do
        for _, sec in ipairs(release.sections) do
            if sec.head == FEATURES then return true end
        end
    end
    return false
end

-- Never lowered, so a release read on a newer version is not shown again after a downgrade and upgrade
local function markSeen()
    local g = global()
    if g and latest() and newer(latest(), saved("whatsNewSeen")) then g.whatsNewSeen = latest() end
end

-- Only the notice at login counts as telling, so the link typed for by hand never stops a popup
local function announce(tell)
    local link = "|H" .. LINK .. "|h|cffEBB706[" .. L["See what's new"] .. "]|r|h"
    DEFAULT_CHAT_FRAME:AddMessage("|cffEBB706" .. NAME .. "|r " .. L["updated to"] .. " "
        .. latest() .. " \226\128\148 " .. link)
    local g = global()
    if g and tell then g.whatsNewAnnounced = latest() end
end

-- The default UI opens nothing for an addon link, and a raise at file scope would stop the rest of this file, hence the guard
if type(hooksecurefunc) == "function" and type(_G.SetItemRef) == "function" then
    hooksecurefunc("SetItemRef", function(link)
        if link == LINK then WN:Show() end
    end)
end

local function colorCode(ctx, name)
    local r, g, b = ctx:Color(name)
    return ("|cff%02x%02x%02x"):format(math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5),
                                       math.floor(b * 255 + 0.5))
end

local function fill(ctx, content, releases, goToSetting)
    local pieces = {}
    local function place(frame)
        local prev = pieces[#pieces]
        if prev then
            frame:SetPoint("TOPLEFT", prev, "BOTTOMLEFT", 0, -BLOCK_GAP)
            frame:SetPoint("TOPRIGHT", prev, "BOTTOMRIGHT", 0, -BLOCK_GAP)
        else
            frame:SetPoint("TOPLEFT", content, "TOPLEFT", PAD_SIDE, -PAD_TOP)
            frame:SetPoint("TOPRIGHT", content, "TOPRIGHT", -PAD_SIDE, -PAD_TOP)
        end
        pieces[#pieces + 1] = frame
        return frame
    end
    local bright, muted = colorCode(ctx, "text"), colorCode(ctx, "muted")
    local function lit(s) return bright .. s .. "|r" end

    local function quiet()
        local b = place(ctx:CreateTextBlock(content))
        b:AddLine(L["Prefer quiet updates?"], "title")
        b:AddLine(L["Switch these notices to a clickable chat link, or turn them off, under %1$s > %2$s > %3$s, or tick the %4$s box below."]
            :format(lit("/eqs"), lit(L["General"]), lit(L["After an update"]), lit(L["Don't show these again"])),
            "label", { gap = HEAD_GAP })
        local row = CreateFrame("Frame", nil, content)
        row:SetHeight(ctx:Spacing("buttonHeight"))
        place(row)
        local go = ctx:CreateButton(row, L["Go to this setting"], nil, goToSetting)
        go:SetPoint("LEFT", row, "LEFT")
        pieces.go = go
    end

    local several = #releases > 1
    for _, release in ipairs(releases) do
        local b = place(ctx:CreateTextBlock(content))
        -- One release that is not the version in the title still names itself
        local named = several or release.version ~= latest()
        if named then
            b:AddLine(release.version .. "   " .. muted .. (release.date or "") .. "|r", "title")
        end
        for i, sec in ipairs(release.sections) do
            local first = (i == 1) and not named
            b:AddLine(sec.head or "", "groupLabel", { gap = (not first) and SECTION_GAP or nil })
            for _, text in ipairs(sec.items) do
                b:AddLine(text, "label", { bullet = "-", gap = HEAD_GAP })
            end
        end
    end
    quiet()

    local closing = place(ctx:CreateTextBlock(content))
    closing:AddLine(L["Thanks for using %s!"]:format(NAME), "title")
    closing:AddLine(L["Found a bug or have an idea? Use the Discord button at the top of this window."], "label",
        { gap = HEAD_GAP })
    closing:AddLine(L["Translated by %s. Thanks to them and to everyone who sends reports and suggestions."]:format(
        lit(table.concat(TRANSLATORS, ", "))), "hint", { gap = HEAD_GAP })
    closing:AddLine(L["Type %s anytime to see this again."]:format(lit("/eqs whatsnew")), "hint", { gap = HEAD_GAP })
    return pieces
end

-- Built once a session, because a text block cannot be emptied, so a reopen shows the same notes
function WN:Build(releases)
    if self.frame then return self.frame end
    local Options = ns:GetSubsystem("Options")
    local ctx = Options.ui

    local f = ctx:CreateWindow({ name = "EQWhatsNewFrame", title = L["What's New"], width = WIDTH, height = HEIGHT })
    f:SetSection(NAME .. " " .. (latest() or ""))
    f:AddHeaderButton("icon-discord", L["Join our Discord"], L["Click to copy the invite link."],
        function() ns:ShowDiscord() end)
    local area = ctx:CreateScrollArea(f.body, {})
    area:SetPoint("TOPLEFT", f.body, "TOPLEFT")
    area:SetPoint("BOTTOMRIGHT", f.body, "BOTTOMRIGHT", 0, FOOTER_H)
    -- An ancestor hide (Alt-Z, a cinematic) fires OnHide with the window still shown, and is not a close
    f:HookScript("OnHide", function(win)
        if win:IsShown() then return end
        area:ScrollTo(0, 0)
        markSeen()
    end)
    local function goToSetting()
        f:Hide()
        Options:Show()
        if Options.ShowWhatsNewSetting then Options:ShowWhatsNewSetting() end
    end
    local parts = fill(ctx, area.content, releases or toRead(), goToSetting)
    f.parts = parts

    local footer = CreateFrame("Frame", nil, f.body)
    footer:SetPoint("BOTTOMLEFT")
    footer:SetPoint("BOTTOMRIGHT")
    footer:SetHeight(FOOTER_H)
    footer._controls = {}
    ctx:Paint(footer, "chrome", "divider", "T")

    f.dontShow = ctx:CreateCheckbox(footer, L["Don't show these again"],
        function() return mode() == "none" end,
        function(on)
            local gl = global()
            if not gl then return end
            -- Unticking puts back the mode in use before, kept across sessions, so a chat link user is not reset to the popup
            if on then
                if mode() ~= "none" then gl.whatsNewModeBeforeOff = mode() end
                gl.whatsNewMode = "none"
            else
                local before = gl.whatsNewModeBeforeOff
                gl.whatsNewMode = (before and before ~= "none") and before or "popup"
            end
        end,
        L["Stops What's New notices entirely. You can turn them back on in /eqs > General."])
    f.dontShow:SetPoint("LEFT", footer, "LEFT", PAD_SIDE, 0)

    f.gotIt = ctx:CreateButton(footer, L["Got it"], nil, function() f:Hide() end, nil, "primary")
    f.gotIt:SetPoint("RIGHT", footer, "RIGHT", -PAD_SIDE, 0)
    f.openOptions = ctx:CreateButton(footer, L["Open Options"], nil, function()
        f:Hide()
        Options:Show()
    end)
    f.openOptions:SetPoint("RIGHT", f.gotIt, "LEFT", -ctx:Spacing("buttonGap"), 0)

    -- Text measured while hidden can be short of the text as drawn, so it is measured again once shown
    local function layout()
        local w = area.scroll:GetWidth() or 0
        if w <= 0 then w = WIDTH - BAR_ROOM end
        -- Width only, as a wrapped line has a height only once it has a width, and a height of 1 here would reset the scroll
        area.content:SetWidth(w)
        local h = PAD_TOP + PAD_BOTTOM + BLOCK_GAP * (#parts - 1)
        for _, p in ipairs(parts) do
            h = h + (p.Measure and p:Measure() or p:GetHeight() or 0)
        end
        area:SetContentSize(w, h)
        f.gotIt:Fit()
        f.openOptions:Fit()
        if parts.go then parts.go:Fit() end
    end
    layout()
    f:HookScript("OnShow", function()
        f.dontShow:Refresh()
        C_Timer.After(0, layout)
    end)

    self.frame = f
    return f
end

function WN:Show()
    if not latest() then return end
    local Options = ns:GetSubsystem("Options")
    if not (Options and Options.ui) then return end
    self:Build()
    self.frame:Show()
    -- Above the options window, whose About tab opens it
    self.frame:Raise()
end

function WN:PrintChatLink()
    if latest() then announce(false) end
end

function WN:OnEnable()
    local v = latest()
    if not v then return end
    -- A first install opens nothing and counts every release so far as read
    if saved("whatsNewSeen") == "" and saved("whatsNewAnnounced") == "" then
        local g = global()
        if g then g.whatsNewSeen, g.whatsNewAnnounced = v, v end
        return
    end
    C_Timer.After(DELAY, function()
        local m = mode()
        -- A release with only fixes waits unmarked, so the next one with new features lists it too
        if m == "none" or not hasFeatures(since(toldUpTo())) then return end
        if m == "chat" then announce(true) else self:Show() end
    end)
end

function WN:DebugLine()
    return ("what's new: mode %s, seen %s, announced %s, %d untold (up to %d), %s"):format(
        mode(), saved("whatsNewSeen") ~= "" and saved("whatsNewSeen") or "-",
        saved("whatsNewAnnounced") ~= "" and saved("whatsNewAnnounced") or "-", #since(toldUpTo()), MAX_LISTED,
        self.frame and "window built" or "no window this session")
end
