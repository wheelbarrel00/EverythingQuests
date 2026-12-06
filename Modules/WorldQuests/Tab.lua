local _, ns = ...
local L = ns.L

local T = ns:RegisterSubsystem("WQTab", {})

-- Starting size only: anchorTab takes the size of the first tab in the column once it stacks
local TAB_W, TAB_H = 43, 55
-- Fallback spot beside the map's right edge, used only when no side tab is shown
local TAB_Y = -110
local PANEL_EDGE_X = 28
local TABS_PER_COLUMN = 8

local official
local function isOfficial(mode)
    if not official then
        official = {}
        for _, v in pairs(QuestLogDisplayMode or {}) do official[v] = true end
    end
    return official[mode]
end

local kids, ahead, hooked = {}, {}, {}

local function gather(...)
    wipe(kids)
    for i = 1, select("#", ...) do kids[i] = (select(i, ...)) end
end

-- What LibWorldMapTabs stacks: a shown QuestMapFrame child with a displayMode and an OnEnter method
local function isSideTab(c)
    return c.displayMode and c.OnEnter and c:IsShown()
end

-- Last in LibWorldMapTabs' column, 3 px apart and 8 to a column, so no other addon's tab ever has to move for this one
local function anchorTab(f)
    f:ClearAllPoints()
    wipe(ahead)
    if QuestMapFrame then
        gather(QuestMapFrame:GetChildren())
        for _, c in ipairs(kids) do
            if isSideTab(c) and isOfficial(c.displayMode) then ahead[#ahead + 1] = c end
        end
        -- A library places nothing until the quest log shows, so its tabs only count while it is on screen
        if QuestMapFrame:IsVisible() then
            for _, c in ipairs(kids) do
                if isSideTab(c) and not isOfficial(c.displayMode) then ahead[#ahead + 1] = c end
            end
        end
        wipe(kids)
    end
    local n = #ahead
    local above, point, y = ahead[n], "BOTTOMLEFT", -3
    if n > 0 and n % TABS_PER_COLUMN == 0 then
        above, point, y = ahead[n + 1 - TABS_PER_COLUMN], "TOPRIGHT", 0
    end
    if above then
        f:SetPoint("TOPLEFT", above, point, 0, y)
        local w, h = ahead[1]:GetSize()
        if w and w > 0 and h and h > 0 then f:SetSize(w, h) end
    else
        f:SetPoint("RIGHT", WorldMapFrame, "RIGHT", PANEL_EDGE_X, TAB_Y)
    end
    wipe(ahead)
end

local function reanchor()
    if T.tab and T.tab:IsShown() then anchorTab(T.tab) end
end

-- Follow every placement, so a tab another addon shows again never sits on this one; a library upgrade replaces PlaceTabs, so the hook is checked by identity
local function followPlacement(internal)
    if type(internal) ~= "table" or type(internal.PlaceTabs) ~= "function" then return end
    if hooked[internal] == internal.PlaceTabs then return end
    hooksecurefunc(internal, "PlaceTabs", reanchor)
    hooked[internal] = internal.PlaceTabs
end

-- EnhanceQoL keeps its own copy of LibWorldMapTabs, outside LibStub
local function followTabLibraries()
    local shared = LibStub and LibStub("LibWorldMapTabs", true)
    if type(shared) == "table" then followPlacement(shared.internal) end
    local eqol = type(_G.EnhanceQoL) == "table" and _G.EnhanceQoL.TeleportWorldMapTabs
    if type(eqol) == "table" then followPlacement(eqol.internal) end
end

-- Gate on the native tab's actual backdrop, not just the reskin addon being loaded, so we stay Blizzard-styled when its quest skin is off
local function applyElvUISkin(f)
    if f._elvui then return true end
    local mlt = QuestMapFrame and QuestMapFrame.MapLegendTab
    if not (_G.ElvUI and mlt and mlt.backdrop and f.CreateBackdrop) then return false end

    if f.bg       then f.bg:Hide()       end
    if f.selected then f.selected:Hide() end
    if f.hl       then f.hl:Hide()       end

    local ok = pcall(function() if not f.backdrop then f:CreateBackdrop() end end)
    if not (ok and f.backdrop) then return false end

    f.icon:ClearAllPoints()
    f.icon:SetPoint("TOPLEFT",     f, "TOPLEFT",      4, -4)
    f.icon:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -4,  4)

    f._elvui = true
    return true
end

function T:Build()
    if self.tab then return end
    if not WorldMapFrame then return end

    local f = CreateFrame("Button", "EQWorldQuestTab", WorldMapFrame)
    f:SetSize(TAB_W, TAB_H)
    anchorTab(f)
    f:SetFrameStrata("HIGH")
    if WorldMapFrame.GetFrameLevel then
        f:SetFrameLevel(WorldMapFrame:GetFrameLevel() + 100)
    end

    f.bg = f:CreateTexture(nil, "BACKGROUND")
    f.bg:SetAtlas("questlog-tab-side", true)
    f.bg:SetPoint("CENTER")

    f.selected = f:CreateTexture(nil, "OVERLAY")
    f.selected:SetAtlas("QuestLog-Tab-side-Glow-select", true)
    f.selected:SetPoint("CENTER")
    f.selected:Hide()

    f.icon = f:CreateTexture(nil, "ARTWORK")
    f.icon:SetSize(26, 26)
    f.icon:SetAtlas("Worldquest-icon")
    f.icon:SetPoint("CENTER", -2, 0)

    f.hl = f:CreateTexture(nil, "HIGHLIGHT")
    f.hl:SetAtlas("QuestLog-Tab-side-Glow-hover", true)
    f.hl:SetPoint("CENTER")

    applyElvUISkin(f)

    f:SetScript("OnClick", function() T:Toggle() end)
    -- Private tooltip, not the shared GameTooltip: drawing on the singleton from a frame on the world map leaves taint that trips the next AreaPOI hover
    f:SetScript("OnEnter", function(s)
        local tip = ns.Util.PinTooltip()
        tip:SetOwner(s, "ANCHOR_LEFT")
        local DB = ns:GetSubsystem("DB")
        local open = DB and DB.db.profile.worldQuests.popoutOpen
        tip:SetText(L["World Quests"], 1, 0.82, 0)
        tip:AddLine(open and L["Click to hide the World Quests list."]
                          or L["Click to show the World Quests list."], 0.82, 0.82, 0.82, true)
        tip:Show()
    end)
    f:SetScript("OnLeave", function() ns.Util.PinTooltip():Hide() end)

    self.tab = f
    self:UpdateVisual()
end

function T:UpdateVisual()
    local f = self.tab
    if not f then return end
    local DB = ns:GetSubsystem("DB")
    local open = DB and DB.db.profile.worldQuests.popoutOpen
    if f._elvui and f.backdrop then
        if open then
            f.backdrop:SetBackdropBorderColor(0.92, 0.72, 0.02)
        else
            local E = _G.ElvUI and _G.ElvUI[1]
            local bc = E and E.media and E.media.bordercolor
            if bc then
                f.backdrop:SetBackdropBorderColor(bc[1], bc[2], bc[3], bc[4] or 1)
            else
                f.backdrop:SetBackdropBorderColor(0, 0, 0, 1)
            end
        end
    elseif f.selected then
        f.selected:SetShown(open and true or false)
    end
end

function T:Toggle()
    local DB = ns:GetSubsystem("DB")
    if not DB then return end
    local wq = DB.db.profile.worldQuests
    wq.popoutOpen = not wq.popoutOpen

    local Panel = ns:GetSubsystem("WQPanel")
    if Panel and Panel.Refresh then Panel:Refresh() end
    self:UpdateVisual()
end

function T:Refresh()
    self:Build()
    if not self.tab then return end

    local DB = ns:GetSubsystem("DB")
    local wq = DB and DB.db.profile.worldQuests
    local mapOpen = WorldMapFrame and WorldMapFrame:IsShown()
    local Panel = ns:GetSubsystem("WQPanel")
    local hasContent = Panel and Panel.HasContent and Panel:HasContent()
    local show = (wq and wq.enabled ~= false and mapOpen and hasContent) and true or false
    self.tab:SetShown(show)
    if not show then return end
    followTabLibraries()
    anchorTab(self.tab)
    applyElvUISkin(self.tab)
    self:UpdateVisual()
end
