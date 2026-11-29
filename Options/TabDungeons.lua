local _, ns = ...
local L = ns.L

local Options = ns:GetSubsystem("Options")

local function cfg()
    local DB = ns:GetSubsystem("DB")
    return DB and DB.db and DB.db.profile and DB.db.profile.dungeons
end

Options:RegisterTab({
    id    = "dungeons",
    title = L["Dungeons and Raids"],
    order = 46,
    build = function(self, content)
        local card = Options.CardStack(self)(self:CreateGroup(content, L["Dungeons and Raids"]))
        local open = self:CreateButton(content, L["Open the dungeon guide"], nil, function()
            local DG = Options:Dungeons()
            if DG then DG:Open() end
        end)
        self:AttachTooltip(open, L["Dungeons and Raids"],
            L["Every dungeon and raid with its quests in the order you do them: what to unlock first, what to pick up before you go, what you get inside and what follows. Also on /eqs dungeons and from the tracker's right-click menu on a dungeon quest."])
        card:Add(open)
        card:Add(self:CreateCheckbox(content, L["Remind me of quests I missed when I enter a dungeon"],
            function() local c = cfg(); return not c or c.reminder ~= false end,
            function(v) local c = cfg(); if c then c.reminder = v end end,
            L["As you enter a dungeon, one chat line names the quests for it you could still have picked up outside, with links."]))
        card:Add(self:CreateCheckbox(content, L["Only quests this character can take"],
            function() local c = cfg(); return not c or c.ownOnly ~= false end,
            function(v)
                local c = cfg()
                if c then c.ownOnly = v end
                local DG = ns:GetSubsystem("Dungeons")
                if DG and DG.Refresh then DG:Refresh() end
            end,
            L["Leaves out quests this character can never take, such as the other faction's and other classes'."]))
    end,
})
