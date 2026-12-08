local _, ns = ...
local L = ns.L

EQChainPinMixin = CreateFromMixins(MapCanvasPinMixin)
local Pin = EQChainPinMixin

local ICON_QUEST  = "Interface\\GossipFrame\\AvailableQuestIcon"
local ICON_TURNIN = "Interface\\GossipFrame\\ActiveQuestIcon"
local ICON_DONE   = "Interface\\RaidFrame\\ReadyCheck-Ready"

local RING = {
    next     = { 1.00, 0.82, 0.00 },
    active   = { 0.30, 0.72, 1.00 },
    complete = { 0.27, 0.85, 0.27 },
    pending  = { 0.55, 0.55, 0.58 },
}
local STATUS_TEXT = {
    next     = L["Your next step"],
    active   = L["On this quest"],
    complete = L["Completed"],
    pending  = L["Comes later in the chain"],
}

-- Era and TBC define no QUEST_PING level and would draw these under the map, so the Classic TOCs share the quest pins' override, which defers wherever it is defined
if EQQuestPinMixin and EQQuestPinMixin.ApplyFrameLevel then
    Pin.ApplyFrameLevel = EQQuestPinMixin.ApplyFrameLevel
end

function Pin:OnLoad()
    self:UseFrameLevelType("PIN_FRAME_LEVEL_QUEST_PING")
    self:SetScalingLimits(1, 0.6, 1.4)
    self:RegisterForClicks("LeftButtonUp", "RightButtonUp")
end

function Pin:OnAcquired(questID, x, y, status, inLog)
    self.questID = questID
    self.status  = status
    self.inLog   = inLog
    self:SetPosition(x, y)

    local c = RING[status] or RING.pending
    if self.ring then
        self.ring:SetAtlas("worldquest-emissary-ring")
        -- Desaturated, because a vertex color only multiplies and the gold ring art has almost no blue, so a blue tint shows green
        self.ring:SetDesaturated(true)
        self.ring:SetVertexColor(c[1], c[2], c[3], 1)
    end
    if status == "complete" then
        self.icon:SetTexture(ICON_DONE)
    else
        self.icon:SetTexture(status == "active" and ICON_TURNIN or ICON_QUEST)
    end
    self.icon:SetVertexColor(1, 1, 1, status == "pending" and 0.7 or 1)
    self.numberText:SetText("")
    self:Show()
end

function Pin:OnReleased()
    self.questID, self.status, self.inLog = nil, nil, nil
    self.icon:SetTexture(nil)
    self.numberText:SetText("")
end

function Pin:OnMouseEnter()
    if not self.questID then return end
    local tip = ns.Util.PinTooltip()
    tip:SetOwner(self, "ANCHOR_RIGHT")
    local CS = ns:GetSubsystem("ChainGuideClassicSource")
    local title = CS and CS:Title(self.questID) or (ns.Util.QuestTitle and ns.Util.QuestTitle(self.questID, true))
    tip:SetText(title or ("Quest #" .. tostring(self.questID)), 1.0, 0.82, 0.0, 1, true)
    local txt = STATUS_TEXT[self.status]
    if txt then
        local c = RING[self.status] or RING.pending
        tip:AddLine(txt, c[1], c[2], c[3])
    end
    tip:Show()
end

function Pin:OnMouseLeave()
    ns.Util.PinTooltip():Hide()
end

-- Empty on purpose, because the retail client's inherited one calls the protected SetPassThroughButtons
function Pin:CheckMouseButtonPassthrough()
end

function Pin:OnClick(button)
    if not self.questID then return end
    if button == "RightButton" then
        -- A step not in your log has no quest log entry to open, so it opens its Quest Browser page, as the map's own "!" does
        local QB = not self.inLog and ns:GetSubsystem("QuestBrowser")
        if QB and QB.Available and QB:Available() then
            QB:Open(self.questID)
            return
        end
        -- On WoW Forever the details panel opened from addon code leaves its quest id tainted for Blizzard's own quest pins
        if ns.Compat.IsForever() then
            QB = ns:GetSubsystem("QuestBrowser")
            if QB and QB.HasPage and QB:HasPage(self.questID) then QB:Open(self.questID) end
            return
        end
        if C_AddOns and C_AddOns.LoadAddOn then C_AddOns.LoadAddOn("Blizzard_QuestLog") end
        if QuestMapFrame_OpenToQuestDetails then
            QuestMapFrame_OpenToQuestDetails(self.questID)
        elseif QuestLogFrame and ShowUIPanel then
            -- Era and TBC: the old quest log, opened on this quest when it is in the log
            ShowUIPanel(QuestLogFrame)
            local indexOf, pick, update = _G.GetQuestLogIndexByID, _G.QuestLog_SetSelection, _G.QuestLog_Update
            local index = indexOf and indexOf(self.questID)
            if index and index > 0 and pick then
                pick(index)
                if update then update() end
            end
        elseif ToggleQuestLog then
            ToggleQuestLog()
        end
    elseif self.inLog and C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID then
        C_SuperTrack.SetSuperTrackedQuestID(self.questID)
    elseif self.inLog then
        -- Era and TBC have no quest to follow, so the click sets TomTom's arrow as a card click does
        local W = ns:GetSubsystem("ChainGuideWaypoint")
        if W and W.GoTo then W:GoTo(self.questID) end
    end
end
