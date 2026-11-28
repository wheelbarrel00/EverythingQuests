local _, ns = ...
local L = ns.L
local QMB = ns:RegisterSubsystem("ChainGuideQuestMapButton", {})

local function findChainFor(questID)
    -- The Classic versions build their chains on first use, and ChainForQuest builds them first
    local Classic = ns:GetSubsystem("ChainGuideClassicSource")
    if Classic then return Classic:ChainForQuest(questID) end

    local Database = ns:GetSubsystem("ChainGuideDatabase")
    if not (Database and Database.chains and questID) then return nil end

    local QLS = ns:GetSubsystem("ChainGuideQuestLineSource")
    local CS  = ns:GetSubsystem("ChainGuideCampaignSource")

    if Database.categories then
        for catID in pairs(Database.categories) do
            if QLS and QLS.EnsureZoneChains    then QLS:EnsureZoneChains(catID)    end
            if CS  and CS.EnsureCampaignChains then CS:EnsureCampaignChains(catID) end
        end
    end
    if QLS and QLS.EnsureChainItems then
        for _, chain in pairs(Database.chains) do
            QLS:EnsureChainItems(chain)
        end
    end

    local CG = ns:GetSubsystem("ChainGuide")
    return Database:PickChainForQuest(questID, CG and CG.GetTrackedChainID and CG:GetTrackedChainID())
end

-- Era and TBC: the quest selected in the old quest log, read by its log index (questID is GetQuestLogTitle's 8th return)
local function selectedLogQuestID()
    local selection, titleOf = _G.GetQuestLogSelection, _G.GetQuestLogTitle
    if not (selection and titleOf) then return nil end
    local index = selection()
    if not index or index < 1 then return nil end
    local _, _, _, isHeader, _, _, _, questID = titleOf(index)
    if isHeader or not questID or questID < 1 then return nil end
    return questID
end

local function currentDetailQuestID()
    if not QuestMapFrame then return selectedLogQuestID() end
    if QuestMapFrame and QuestMapFrame.DetailsFrame then
        local df = QuestMapFrame.DetailsFrame
        if df.GetCurrentQuestID then
            local q = df:GetCurrentQuestID()
            if q and q > 0 then return q end
        end
        if df.questID and df.questID > 0 then return df.questID end
    end
    if QuestMapFrame_GetDetailQuestID then
        local q = QuestMapFrame_GetDetailQuestID()
        if q and q > 0 then return q end
    end
    if GetQuestID then
        local q = GetQuestID()
        if q and q > 0 then return q end
    end
    return nil
end

local function onClick()
    local qid = currentDetailQuestID()
    if not qid then
        DEFAULT_CHAT_FRAME:AddMessage(
            "|cffEBB706EQ Chain:|r couldn't read the displayed quest. Try clicking the quest in the list again.")
        return
    end

    local chainID = findChainFor(qid)
    local Classic = ns:GetSubsystem("ChainGuideClassicSource")
    if chainID then
        local CG = ns:GetSubsystem("ChainGuide")
        if CG then
            if CG.Open          then CG:Open()                end
            -- A generated chain opens at its top, so it is given the quest to scroll to, as a search hit is
            if CG.NavigateChain then CG:NavigateChain(chainID, Classic and qid or nil) end
        end
        return
    end

    -- The link below opens Wowhead's retail quest page, so the Classic versions answer as the guide's own search does
    if Classic then
        DEFAULT_CHAT_FRAME:AddMessage((L["|cffEBB706EQ Chain Guide:|r quest |cffffffff%d|r%s isn't in any chain I know about."])
            :format(qid, " (" .. Classic:Title(qid) .. ")"))
        return
    end

    local title = ns.Util.QuestTitle(qid, true)
    local url = "https://www.wowhead.com/quest=" .. tostring(qid)
    DEFAULT_CHAT_FRAME:AddMessage(
        ("|cffEBB706EQ:|r no chain yet for |cffffffff%s|r — |cffaaccff%s|r")
        :format(title, url))
end

local function showTip(self)
    local tip = ns.Util.PinTooltip()
    tip:SetOwner(self, "ANCHOR_TOPLEFT")
    tip:SetText(L["Find this quest in EQ's Chain Guide"], 1, 1, 1)
    if not ns:GetSubsystem("ChainGuideClassicSource") then
        tip:AddLine(
            L["Falls back to a Wowhead link in chat if EQ doesn't have a chain for this quest yet."],
            0.7, 0.7, 0.7, true)
    end
    tip:Show()
end

local _logButton
local function refreshLogButton()
    if not _logButton then return end
    if selectedLogQuestID() then _logButton:Enable() else _logButton:Disable() end
end

-- Era and TBC: the old quest log's bottom row is full and its strip under the title holds Track Quest, so the button sits in the title bar
local function ensureLogButton()
    if _logButton then return _logButton end
    if not (QuestLogFrame and CreateFrame) then return nil end
    local close = _G.QuestLogFrameCloseButton
    local b = CreateFrame("Button", nil, QuestLogFrame, "UIPanelButtonTemplate")
    if b.SetNormalFontObject then
        b:SetNormalFontObject("GameFontNormalSmall")
        b:SetHighlightFontObject("GameFontHighlightSmall")
        b:SetDisabledFontObject("GameFontDisableSmall")
    end
    b:SetText(L["Chain"])
    local fs = b.GetFontString and b:GetFontString()
    local want = math.max(48, math.ceil((fs and fs:GetStringWidth() or 0) + 20))
    b:SetSize(want, 20)
    -- Measured once the log is on screen: the room between the title's text and the close button, so a long label such as French's shortens rather than covers the title
    local function fit()
        local title = _G.QuestLogTitleText
        local left, right = title and title.GetLeft and title:GetLeft(), title and title.GetRight and title:GetRight()
        local edge = close and close.GetLeft and close:GetLeft()
        if not (left and right and edge and title.GetStringWidth) then return end
        local room = math.floor(edge - ((left + right) / 2 + title:GetStringWidth() / 2) - 6)
        local width = math.max(32, math.min(want, room))
        b:SetWidth(width)
        if fs and fs.SetWidth then
            if fs.SetWordWrap then fs:SetWordWrap(false) end
            fs:SetWidth(width < want and (width - 10) or 0)
        end
    end
    if QuestLogFrame.HookScript then QuestLogFrame:HookScript("OnShow", fit) end
    if close then
        b:SetPoint("RIGHT", close, "LEFT", 0, 0)
    else
        b:SetPoint("TOPRIGHT", QuestLogFrame, "TOPRIGHT", -62, -14)
    end
    b:SetScript("OnClick", onClick)
    b:SetScript("OnEnter", showTip)
    b:SetScript("OnLeave", function() ns.Util.PinTooltip():Hide() end)
    _logButton = b
    if hooksecurefunc and _G.QuestLog_Update then hooksecurefunc("QuestLog_Update", refreshLogButton) end
    if hooksecurefunc and _G.QuestLog_SetSelection then hooksecurefunc("QuestLog_SetSelection", refreshLogButton) end
    refreshLogButton()
    return b
end

local _button
local function ensureButton()
    if _button then return _button end
    if not QuestMapFrame then return ensureLogButton() end
    if not QuestMapFrame.DetailsFrame then return nil end

    local parent = QuestMapFrame.DetailsFrame
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(54, 20)
    local abandon = parent.AbandonButton
    if abandon then
        b:SetPoint("RIGHT", abandon, "LEFT", -4, 0)
    else
        b:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -10, -36)
    end
    b:SetFrameLevel((parent.GetFrameLevel and parent:GetFrameLevel() or 0) + 20)

    local bg = b:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(0, 0, 0, 0.55)

    local border = b:CreateTexture(nil, "BORDER")
    border:SetPoint("TOPLEFT", -1, 1)
    border:SetPoint("BOTTOMRIGHT", 1, -1)
    border:SetColorTexture(0.635, 0.0, 0.039, 1)

    local hl = b:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints()
    hl:SetColorTexture(1, 1, 1, 0.10)

    b.text = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    b.text:SetPoint("CENTER")
    b.text:SetText(L["Chain"])
    b.text:SetTextColor(0.92, 0.72, 0.02)

    b:SetScript("OnClick", onClick)
    -- Hovering from the map's DetailsFrame can leave taint on the shared GameTooltip and trip the next AreaPOI tooltip, so use the private tooltip
    b:SetScript("OnEnter", showTip)
    b:SetScript("OnLeave", function() ns.Util.PinTooltip():Hide() end)

    _button = b
    return b
end

function QMB:OnEnable()
    if ensureButton() then return end
    if WorldMapFrame and WorldMapFrame.HookScript then
        WorldMapFrame:HookScript("OnShow", ensureButton)
    end
end
