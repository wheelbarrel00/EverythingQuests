local _, ns = ...
local L = ns.L

local WN = ns:RegisterSubsystem("WhatsNew", {})

-- One entry per feature release and none for a patch, in English as the changelog is: each section a heading and its paragraph.
local RELEASES = {
    { version = "2.29.0", sections = {
        { "Craftsman's Writs and the Cozy Sleeping Bag", "WoW Forever's Craftsman's Writs are now in the Quest Browser for characters with the profession they ask for. In the Chain Guide, search for \"cozy\" to find the chain that ends in the Cozy Sleeping Bag, and hover it to see what the bag does.", forever = true },
        { "The Coreway Advance", "Patch 12.1.7's new campaign, The Coreway Advance, has its own entry in the Chain Guide.", retail = true },
    } },
    { version = "2.28.0", sections = {
        { "Quests that start where the map has no place", "The Quest Browser now includes quests you pick up from an item that drops or from someone inside a dungeon, such as The Glowing Shard, Grime-Encrusted Ring and the books of the Shen'dralar, and the Chain Guide shows them in their chains. They get no \"!\" on the map, and their page says so when you can take one.", classic = true },
        { "WoW Forever quest data, and the level 60 library books", "WoW Forever's quest data now comes from AllTheThings 5.4.20 and QuestieDB 1.1.8, with more quests and objective markers. Its eight level 60 library books, such as Undead Potatoes, are now in the Quest Browser and on the map.", forever = true },
    } },
    { version = "2.27.0", sections = {
        { "Dungeons and Raids guide: attunements, keys, bosses and Find a group", "The pages of raids that need an attunement now open with their attunement quests and how far along you are, and the dungeon pages where you do those quests mark them with the raid's name. A dungeon that needs a key shows it under its name, with whether you have it and where it comes from. Every page lists its bosses, with the quests that need each one, ends with about how much XP its quests would give you, and has a Find a group button that opens the game's Looking For Group window already searching for that dungeon. On WoW Forever its new dungeons now show their level ranges.", classic = true },
    } },
    { version = "2.26.0", sections = {
        { "Dungeons and Raids guide", "A new window lists every dungeon and raid and, for each one, its quests in the order you do them: what to unlock first, what to pick up before you go, what you get inside and what follows. Each quest shows whether you can take it now and why not, who gives it and where, and buttons for a TomTom arrow, the Chain Guide and the Quest Browser. In a group, Share and Share all hand your quests to your group, and each quest shows how many groupmates have it. As you enter a dungeon, a line in chat names the quests for it you could still have picked up. Open it from the new Dungeons and Raids tab of the settings, with /eqs dungeons, or by right-clicking a dungeon's quest on the tracker. It is a work in progress, so please let me know on Discord or in the CurseForge comments if anything looks off.", classic = true },
    } },
    { version = "2.25.0", sections = {
        { "Delete a character from Quest History", "The History tab of the settings has a new Characters card listing every character Everything Quests keeps quest history or a Chain Guide record for, with its number of quests and the date of its last dated turn-in. Delete removes a character's quest history and Chain Guide record, and removes it from the saved backups, after you confirm. It cannot be undone. Use it for a character you deleted or renamed, or, on Classic Era, Burning Crusade Classic and retail, one you moved to another realm. The character you are playing cannot be deleted." },
        { "Why the same character can be listed twice", "On WoW Forever, Quest History saved characters under their first name and realm before 2.13.0, and some of those older records are still listed. Log in once with each character you still play, and its older record usually joins it. A first-name record still listed after that, such as one for a character you deleted, is safe to delete, unless you used Clear chain cache in the Chain Guide tab, 180 days have passed since that character last logged in before 2.13.0, or another character with that first name, class and faction, even one you deleted, also left one.", forever = true },
    } },
    { version = "2.24.0", sections = {
        { "The Chain Guide", "The Chain Guide now comes to Classic Era and Burning Crusade Classic: the quest chains your race and class can follow, zone by zone, with what you have done, what you can take now and your next step. Click a quest for TomTom's arrow, or Track a chain to follow it on the map. Open it with /eqs chain or the Chain button in the quest log's title bar.", era = true },
    } },
    { version = "2.23.0", sections = {
        { "A TomTom arrow for the quest you follow", "Tick TomTom arrow for the focused quest in the General tab, and TomTom's arrow points at the quest or world quest you follow and moves along the game's route as you finish objectives. It needs EQ Objective Tracker 2.25.0 or later and TomTom.", retail = true },
        { "Directions that leave the map closed", "Get Directions no longer opens the world map when it sets TomTom's arrow. The map opens only when no arrow can be set." },
    } },
    { version = "2.22.0", sections = {
        { "Reputation and more from the quest giver", "A quest's page in the Quest Browser now shows the reputation it gives, and lists the other quests its quest giver offers or takes in, so you can see what else to pick up or hand in there.", classic = true },
        { "Get Directions and Show on Map", "Right-click a quest in EQ Objective Tracker for Get Directions, which points TomTom's arrow at the nearest objective you still need, or the hand-in, and opens the map there, or Show on Map, which opens the map and makes the quest's markers pulse.", era = true },
        { "The settings window stays put", "The settings window now opens where you last dragged it." },
    } },
    { version = "2.21.0", sections = {
        { "Quests by Zone", "The Quest Browser has a new Zones page. Pick Zones at the top of its side panel to see how many quests you have done in each zone, then pick a zone to see what is left, what is not open yet and why.", classic = true },
    } },
    { version = "2.20.0", sections = {
        { "More places to go", "Everything Quests now places many more quest objectives on the map from AllTheThings and, on Classic Era and WoW Forever, QuestieDB, and a new purple flag marks places to explore and where escorts end. The TomTom arrow follows them as you go.", classic = true },
        { "Hand-ins on WoW Forever", "Nearly every quest new to WoW Forever now has a marker where you hand it in, from QuestieDB's WoW Forever player traces.", forever = true },
    } },
    { version = "2.19.0", sections = {
        { "Pick your nameplate icons", "Under /eqs > Map, the Nameplate Quest Icons card now lets you pick the kill icon and the loot icon on quest mobs' nameplates, and marks elites and bosses with a crown, a gold ring or a boss skull, or not at all. A Preview row shows your picks. A friendly NPC one of your quests needs now gets a chat bubble whatever language your game is in, though the game hides friendly nameplates unless you turn them on in its options." },
        { "EllesmereUI's nameplates", "With EllesmereUI's nameplates, Everything Quests' icons now sit beside EllesmereUI's own health bar. Unless you have switched Everything Quests' nameplate icons on or off yourself, they start off while EllesmereUI's nameplates are loaded, and a question at login asks which addon's quest icons you want.", era = false },
    } },
    { version = "2.18.0", sections = {
        { "Hide a quest from your map", "Shift-click a gold \"!\" on the world map, with no chat box open, to pick which of its quests to hide, or tick \"Hide from the map\" on a quest's page in the Quest Browser. A hidden quest leaves your world map and minimap for that character, and \"Hidden by you\" in the Quest Browser lists what you hid, so you can bring it back.", classic = true },
        { "Choose which quests are accepted for you", "Auto-accept and auto-turn-in now have their own card under /eqs > General, with boxes to leave escort, gray, repeatable or PvP quests for you, to stop handing in repeatable quests, to decline quests shared in battlegrounds, and to pick the key that pauses them. Escort and gray quests and repeatable hand-ins are now left for you by default, and unticking their boxes brings back the old behavior. If a quest is accepted or left for you when it should not be, please let me know on Discord or in the CurseForge comments." },
    } },
    { version = "2.17.0", sections = {
        { "Quests you cannot take, left off the map", "Quests from world events that have ended, quests removed from the game and quests only the other faction's quest givers offer are no longer marked, and on Classic Era and Burning Crusade Classic neither are quests past the top of their level range. On WoW Forever, the later raids it has not opened, such as Ahn'Qiraj and Naxxramas, are left out too, and on Burning Crusade Classic a daily quest you hand in waits for the daily reset.", classic = true },
        { "Drag the options window partly off the screen", "You can now drag the /eqs options window past the left, right and bottom edges of the screen, so it covers less of the game while you change settings. Its title bar always stays in reach, and the window opens at the left edge again after a reload." },
    } },
    { version = "2.16.0", sections = {
        { "Breadcrumb quests", "A quest you can pick up without its breadcrumb quest is now marked for you, a breadcrumb's \"!\" goes once you take the quest it leads to, and a line in chat names a breadcrumb you skip. You can turn the line off in the General tab: \"Warn when you skip a breadcrumb quest\".", classic = true },
    } },
    { version = "2.15.0", sections = {
        { "Hover an NPC to see its quests", "An NPC's tooltip now lists the quests in your log that you hand in to it, then the quests it offers you, each with its level, ready quests first. You can turn it off in the Tooltips card of the Map tab: \"Show an NPC's quests on its tooltip\".", classic = true },
        { "281 more quests on WoW Forever", "Everything Quests now knows 1,283 quests new to WoW Forever, up from 1,002, most of the new ones for characters from level 51 to 60, among them 141 in Mount Hyjal, and 32 more in Azshara.", forever = true },
    } },
    { version = "2.14.0", sections = {
        { "Sort your quests by distance", "EQ Objective Tracker's Distance sort now works on this version of the game: Everything Quests measures how far away your quests are, so the nearest comes first and the list re-sorts as you move. It needs EQ Objective Tracker 2.18.0 or later: pick Distance as the Sort Order on its Tracker tab, or on the tracker's sort button.", sub = "QuestDistance" },
    } },
    { version = "2.13.0", sections = {
        { "Your quests point the way on the minimap", "Each quest in your log now keeps a marker at the nearest spot its markers would show, such as an objective, or its hand-in once it is finished, and when that spot is out of the minimap's range the marker stays on the edge, pointing the way and fading the farther away it is. Turn it off, or set the scale of minimap pins, in the Map tab under Show objective pins on the minimap.", classic = true },
        { "Quests for the professions you have", "Quests that need a profession are now marked only for characters who have it, at the rank it needs, and the Quest Browser names the skill.", classic = true },
    } },
    { version = "2.12.0", sections = {
        { "Turn off the TomTom arrow for the focused quest", "WoW Forever draws its own arrow to the quest you focus, and with TomTom installed Everything Quests points a TomTom arrow there too. To keep only the game's arrow, untick TomTom arrow for the focused quest in the Tracker card of the General tab. Quests are still focused as before, and Get Directions, the Quest Browser and the Chain Guide, a chain you track included, still set a TomTom arrow when you ask for directions.", forever = true },
    } },
    { version = "2.11.0", sections = {
        { "432 more quests on WoW Forever", "Everything Quests now knows 1,002 quests new to WoW Forever, up from 570, among them 163 in Riverglades and many more for characters from level 31 to 40. Tomb Weed is now marked for every Horde character, and the Bandarion Keep quests for Orcs too.", forever = true },
    } },
    { version = "2.10.0", sections = {
        { "A zone progress bar on WoW Forever", "With EQ Objective Tracker 2.13.0 or later, its zone progress bar now works on WoW Forever. Everything Quests counts how many of your zone's quests you have handed in, from the Chain Guide's chains for the zone and the other quests that start there. While the bar is on, the Chain Guide and the Quest Browser say why a quest is left out. Turn it on with Show zone progress bar in EQ Objective Tracker's Appearance tab.", forever = true },
    } },
    { version = "2.9.0", sections = {
        { "Level ranges on WoW Forever", "Battleground quests offered for one range of levels, such as the Warsong Gulch and Arathi Basin quests, are no longer marked once you are past the top of that range, and the Quest Browser shows the whole range. Everything Quests also knows 23 more Forever quests.", forever = true },
    } },
    { version = "2.8.0", sections = {
        { "Quest History on Classic", "Every quest you turn in is now recorded across your characters, with a Quests page to search and filter and a Stats page for your streak, totals and trends. Each character's past quests are added the first time it logs in after this update. Open it with /eqs history or from the History tab in the options window.", sub = "HistoryFrame", era = true },
        { "A video tutorial", "There is now a video tutorial for Everything Quests on YouTube. You can find its link in the options window's About tab, under Tutorials." },
    } },
    { version = "2.7.0", sections = {
        { "Search your settings", "Type in the box at the top of the options window's sidebar to find a setting by name, then pick a result to go straight to it." },
        { "Dungeon quests on WoW Forever", "Quests new to WoW Forever that belong to one of its dungeons and need no earlier quest now count as dungeon quests in the map's quest filters, the Quest Browser and Quest History's Type filter.", forever = true },
    } },
    { version = "2.6.0", sections = {
        { "211 more WoW Forever quests", "Everything Quests now knows 534 quests new to WoW Forever, up from 323, and marks 530 of them where you pick them up, with the most new ones in Tirisfal Glades, the Wetlands, Mulgore and Durotar. More of them also carry the level and faction they need, so fewer are marked before you can take them or for the wrong faction.", forever = true },
    } },
    { version = "2.5.0", sections = {
        { "Open the Chain Guide from the tracker", "Right-click a quest on the tracker and pick Open Chain Guide to see its chain, with the quest highlighted. The menu offers it only for quests the Chain Guide lists.", era = false },
    } },
    { version = "2.4.0", sections = {
        { "The Promise of Tomorrow", "Patch 12.1.5's campaign has its own place in the Chain Guide with its chapters in order, the quests that take you into the Labyrinth of Kindo'jan are listed under Eversong Woods, and the Catalyst's Voidcore and Venomstone quests under Voidstorm. Following a chain now pins each step that is not in your quest log wherever the game gives its starting point on the map you are looking at.", retail = true },
        { "The game's own coordinates come first", "Everything Quests' coordinates under the minimap and on the world map now leave out whatever the game's own coordinates already show. The game turns those on by default. To keep Everything Quests' readouts, for example for two decimals, turn the game's off in its options under Map Coordinates.", era = false },
    } },
    { version = "2.3.0", sections = {
        { "Quest History on WoW Forever", "Every turn-in across your characters, with the Quests, Chain Timeline and Stats pages, and each character's past quests added the first time it logs in. The Type filter uses the Quest Browser's groups, and hovering a quest in the Chain Guide shows the date this character finished it.", forever = true },
        { "A tab and a key for the Quest Browser", "The Quest Browser has its own tab in the options window, and a Toggle Quest Browser key you can set in the game's Key Bindings.", sub = "QuestBrowser" },
        { "History and the Chain Guide", "Hovering a quest in the Chain Guide shows the date this character finished it, History's reward total counts only quests that earned XP or gold, and its name and Type sorts are quicker on a long history.", retail = true, sub = "HistoryFrame" },
        { "Only what applies to your version", "What's New and the About tab's changelog now leave out what your version of the game does not have, a command or key your version lacks says so, and Everything Quests' keys sit together under one heading in Key Bindings. The scroll bars also stop short of the resize grip." },
    } },
}

local MAX_LISTED = 3

local TRANSLATORS = { "Zox", "Malevi4", "labrie75", "BNS333", "Keriaovo", "Stonetwist" }

local WIDTH, HEIGHT = 600, 560
local PAD_TOP, PAD_SIDE, PAD_BOTTOM = 20, 24, 24
local HEAD_GAP, SECTION_GAP, CLOSING_GAP, CLOSING_PAD = 4, 16, 20, 14
local VERSION_GAP, RELEASE_GAP = 8, 24
local FOOTER_H, BUTTON_GAP, BAR_ROOM = 56, 10, 10

local function parts(version)
    local out = {}
    for n in tostring(version or ""):gmatch("%d+") do out[#out + 1] = tonumber(n) end
    return out
end

local function newer(a, b)
    local x, y = parts(a), parts(b)
    for i = 1, math.max(#x, #y) do
        local p, q = x[i] or 0, y[i] or 0
        if p ~= q then return p > q end
    end
    return false
end

table.sort(RELEASES, function(a, b) return newer(a.version, b.version) end)

local function global()
    return ns.db and ns.db.global
end

local function saved(key)
    local g = global()
    return (g and g[key]) or ""
end

local function currentMode()
    local g = global()
    return (g and g.whatsNewMode) or "popup"
end

local function markSeen()
    local g = global()
    if g then g.whatsNewSeen = RELEASES[1].version end
end

local function markAnnounced()
    local g = global()
    if g then g.whatsNewAnnounced = RELEASES[1].version end
end

local function sectionsHere(release)
    local out = {}
    for _, s in ipairs(release.sections) do
        if ns.Util.ForThisClient(s) then out[#out + 1] = s end
    end
    return out
end

local function missedSince(since)
    local out = {}
    for _, r in ipairs(RELEASES) do
        if #out == MAX_LISTED or not newer(r.version, since) then break end
        local sections = sectionsHere(r)
        if #sections > 0 then out[#out + 1] = { version = r.version, sections = sections } end
    end
    return out
end

local function releasesToShow()
    local list = missedSince(saved("whatsNewSeen"))
    if #list > 0 then return list end
    for _, r in ipairs(RELEASES) do
        local sections = sectionsHere(r)
        if #sections > 0 then return { { version = r.version, sections = sections } } end
    end
    -- With nothing in any release for this client, the newest is shown whole rather than an empty window
    return { RELEASES[1] }
end

-- A chat line is owed only for a release newer than both the last one read and the last one announced
local function unannounced()
    local seen, announced = saved("whatsNewSeen"), saved("whatsNewAnnounced")
    return missedSince(newer(seen, announced) and seen or announced)
end

local function announceChat(version)
    local link = "|Haddon:EverythingQuests:whatsnew|h|cffEBB706[" .. L["See what's new"] .. "]|r|h"
    DEFAULT_CHAT_FRAME:AddMessage(
        "|cffEBB706Everything Quests|r " .. L["updated to"] .. " "
        .. version .. " \226\128\148 " .. link)
end

-- The default UI opens nothing for an addon link, and a raise at file scope would stop the rest of this file, hence the guard
if type(hooksecurefunc) == "function" and type(_G.SetItemRef) == "function" then
    hooksecurefunc("SetItemRef", function(link)
        if link == "addon:EverythingQuests:whatsnew" then
            WN:Show()
        end
    end)
end

local function colorCode(ctx, name)
    local r, g, b = ctx:Color(name)
    return ("|cff%02x%02x%02x"):format(math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5),
                                       math.floor(b * 255 + 0.5))
end

local function dateOf(version)
    for _, entry in ipairs(ns.Changelog or {}) do
        if entry.version == version then return entry.date or "" end
    end
    return ""
end

local function buildNotes(ctx, content, releases)
    local notes = ctx:CreateTextBlock(content)
    notes:SetPoint("TOPLEFT", content, "TOPLEFT", PAD_SIDE, -PAD_TOP)
    notes:SetPoint("TOPRIGHT", content, "TOPRIGHT", -PAD_SIDE, -PAD_TOP)
    local several = #releases > 1
    local muted = colorCode(ctx, "muted")
    for r, release in ipairs(releases) do
        if several then
            notes:AddLine(release.version .. "   " .. muted .. dateOf(release.version) .. "|r", "value",
                { gap = (r > 1) and RELEASE_GAP or nil })
        end
        for i, s in ipairs(release.sections) do
            notes:AddLine(s[1], "title", { gap = (i > 1) and SECTION_GAP or (several and VERSION_GAP) or nil })
            notes:AddLine(s[2], "label", { gap = HEAD_GAP })
        end
    end

    local closing = CreateFrame("Frame", nil, content)
    closing:SetPoint("TOPLEFT", notes, "BOTTOMLEFT", 0, -CLOSING_GAP)
    closing:SetPoint("TOPRIGHT", notes, "BOTTOMRIGHT", 0, -CLOSING_GAP)
    closing:SetHeight(1)
    ctx:Paint(closing, nil, "divider", "T")
    local lines = ctx:CreateTextBlock(closing)
    lines:SetPoint("TOPLEFT", closing, "TOPLEFT", 0, -CLOSING_PAD)
    lines:SetPoint("TOPRIGHT", closing, "TOPRIGHT", 0, -CLOSING_PAD)
    local bright = colorCode(ctx, "text")
    lines:AddLine(L["Translated by %s. Thanks to them and to everyone who sends reports and suggestions."]:format(
        bright .. table.concat(TRANSLATORS, ", ") .. "|r"), "hint")
    lines:AddLine(L["Type %s anytime to see this again."]:format(bright .. "/eqs whatsnew|r"), "hint")
    return notes, lines
end

function WN:Build()
    if self.frame then return self.frame end
    local Options = ns:GetSubsystem("Options")
    local ctx = Options.ui
    -- Decided once, because a text block cannot be emptied, so a reopen in the same session shows the same notes
    local releases = releasesToShow()

    local f = ctx:CreateWindow({ name = "EQWhatsNewFrame", title = L["What's New"], width = WIDTH, height = HEIGHT })
    f:SetSection("Everything Quests" .. (#releases == 1 and (" " .. releases[1].version) or ""))
    f:AddHeaderButton("icon-discord", L["Join our Discord"], L["Click to copy the invite link."],
        function() ns:ShowDiscord() end)
    f:HookScript("OnHide", markSeen)

    local area = ctx:CreateScrollArea(f.body, {})
    area:SetPoint("TOPLEFT", f.body, "TOPLEFT")
    area:SetPoint("BOTTOMRIGHT", f.body, "BOTTOMRIGHT", 0, FOOTER_H)
    local notes, lines = buildNotes(ctx, area.content, releases)

    local footer = CreateFrame("Frame", nil, f.body)
    footer:SetPoint("BOTTOMLEFT")
    footer:SetPoint("BOTTOMRIGHT")
    footer:SetHeight(FOOTER_H)
    footer._controls = {}
    ctx:Paint(footer, "chrome", "divider", "T")

    f.dontShow = ctx:CreateCheckbox(footer, L["Don't show these again"],
        function() return currentMode() == "none" end,
        function(on)
            local g = global()
            if not g then return end
            -- Unticking puts back the mode in use before, kept across sessions, so a chat link user is not reset to the popup
            if on then
                if currentMode() ~= "none" then g.whatsNewModeBeforeOff = currentMode() end
                g.whatsNewMode = "none"
            else
                local before = g.whatsNewModeBeforeOff
                g.whatsNewMode = (before and before ~= "none") and before or "popup"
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
    f.openOptions:SetPoint("RIGHT", f.gotIt, "LEFT", -BUTTON_GAP, 0)

    -- Text measured while hidden can be short of the text as drawn, so it is measured again once shown.
    local function layout()
        local h = PAD_TOP + notes:Measure() + CLOSING_GAP + CLOSING_PAD + lines:Measure() + PAD_BOTTOM
        -- The scroll frame's own width, which leaves room for the bars, so the notes never scroll sideways
        local w = area.scroll:GetWidth() or 0
        if w <= 0 then w = WIDTH - BAR_ROOM end
        area:SetContentSize(w, h)
        f.gotIt:Fit()
        f.openOptions:Fit()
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
    local Options = ns:GetSubsystem("Options")
    if not (Options and Options.ui) then return end
    self:Build()
    self.frame:Show()
    -- Above the options window, whose About tab opens it
    self.frame:Raise()
end

function WN:PrintChatLink()
    announceChat(releasesToShow()[1].version)
end

function WN:OnEnable()
    -- A first install opens nothing and counts every release so far as read
    if saved("whatsNewSeen") == "" and saved("whatsNewAnnounced") == "" then
        markSeen()
        markAnnounced()
        return
    end
    local mode = currentMode()
    if mode == "none" then return end
    local isChat = (mode == "chat")
    if #(isChat and unannounced() or missedSince(saved("whatsNewSeen"))) == 0 then return end
    C_Timer.After(2, function()
        local cur = currentMode()
        if cur == "none" then return end
        if cur == "chat" then
            local missed = unannounced()
            if #missed > 0 then
                announceChat(missed[1].version)
                markAnnounced()
            end
        elseif #missedSince(saved("whatsNewSeen")) > 0 then
            self:Show()
        end
    end)
end
