-- Locales/enUS.lua
-- Default locale + source-of-truth phrase list for Everything Quests.
--
-- ns.L["English string"] returns the localized text for the player's client
-- (per GetLocale()), or the English string itself when no translation exists
-- (the metatable __index below). So EVERY wrapped string is safe to use even
-- with zero translations loaded -- untranslated text simply renders in English.
--
-- Translations are crowd-sourced on CurseForge. The keys listed below ARE the
-- base phrases: paste this list into the project's Localization page so the
-- frFR (and future) translators have something to translate. At build time the
-- packager injects their work via the --@localization@ token in the other
-- Locales/*.lua files (an inert comment in raw git checkouts).
--
-- Pattern: the English string IS the key (no semantic IDs). Keep keys in sync
-- with the code -- if you reword an English string, update it here too or the
-- existing translation orphans (and the new text falls back to English).
--
-- GENERATED FILE: produced by docs/_gen_enus.py from the L[...] usages in the
-- code. Do not hand-edit; re-run the generator after an extraction pass.


local _, ns = ...

ns.L = setmetatable({}, { __index = function(_, k) return k end })
local L = ns.L

-- ─── Options/TabGeneral.lua ───
L["Hold Shift to pause."] = true
L["Hold Ctrl to pause."] = true
L["Hold Alt to pause."] = true
L["Auto-questing"] = true
L["Let Immersion handle quest dialogs"] = true
L["Immersion replaces the quest and gossip windows so you can read them, so EQ leaves accepting and turning in to you while it is installed. Uncheck to accept and turn in automatically anyway."] = true
L["Immersion is handling quest windows, so this does nothing right now."] = true
L["A quest that would flag you for PvP is left for you to accept, so the game can ask you to confirm it first."] = true
L["Auto-accept quests"] = true
L["Leaves quests that the game also offers to the rest of your group when you take them, for you to accept by hand, so an escort does not start before you are ready. Besides escorts, they include some other quests, such as a hunter's Taming the Beast, some battleground quests and, on Burning Crusade Classic, some daily quests."] = true
L["Leaves quests the game marks as escorts for you to accept by hand, so an escort does not start before you are ready."] = true
L["On WoW Forever this covers the quests it shares with Classic Era, not the ones new to WoW Forever."] = true
L["Skip escort quests"] = true
L["Skip gray quests"] = true
L["Leaves quests the game has grayed out because they are below your level, for you to accept by hand."] = true
L["Skip repeatable quests"] = true
L["Leaves repeatable, daily and weekly quests for you to accept by hand."] = true
L["Skip PvP quests"] = true
L["Leaves PvP quests, such as battleground quests, for you to accept by hand."] = true
L["Auto-turn-in quests"] = true
L["Hands in finished quests for you. A quest that offers a choice of rewards is left for you to pick."] = true
L["Skip repeatable turn-ins"] = true
L["Leaves repeatable, daily and weekly quests for you to hand in yourself, so a stack of items, such as cloth for reputation, is not handed in for you one quest after another."] = true
L["Decline quests shared in battlegrounds"] = true
L["While you are in a battleground, declines a quest another player shares with you, and a line in your chat names it."] = true
L["Join group quests automatically"] = true
L["When someone in your group starts an escort or another quest the game asks you to join, EQ answers yes for you. Only for people actually in your group - a stranger starting one beside you is left alone."] = true
L["Pause key"] = true
L["While you hold this key, EQ does not accept, hand in, decline or join quests for you. Held as you start talking to someone, it keeps that whole conversation in your hands until its windows close."] = true
L["General"] = true
L["Warn when you skip a breadcrumb quest"] = true
L["A breadcrumb quest sends you to another quest giver, and the game stops offering it once you take the quest it leads to. If you take that quest while you could still have done the breadcrumb, a line in chat names the breadcrumb you skipped."] = true
L["Warn before accepting a quest that closes a breadcrumb"] = true
L["Before you accept a quest that would close a breadcrumb quest you can still pick up, a card beside the quest window names the breadcrumb and where to get it. While this is on, auto-accept and joining a group member's quest leave such a quest for you to accept."] = true
L["Show minimap button"] = true
L["Options Window Scale"] = true
L["Resizes this Everything Quests options window only. It does not change the quest tracker or anything shown in the game world. The new size applies when you let go of the slider."] = true
L["Popup window"] = true
L["Chat link"] = true
L["None"] = true
L["After an update"] = true
L["How Everything Quests tells you about new features: a Popup window, a quiet clickable Chat link in your chat frame, or None."] = true
L["Quest announcements"] = true
L["Nobody"] = true
L["Announce to"] = true
L["Which chat channel your quest updates are posted to. None sends nothing at all - the switches below then only decide what is printed to your own chat."] = true
L["Also print to your own chat"] = true
L["Prints each update to your own chat window as well. Nobody else sees these, so it is also how to watch what the switches below do before letting anything reach a group."] = true
L["Announce quests you accept"] = true
L["Posts a line as you pick each quest up, so the group can see what you are on."] = true
L["Announce objectives you finish"] = true
L["Posts a line the moment an objective fills, so the group knows you are done with that part and can stop helping."] = true
L["Announce quests you hand in"] = true
L["Posts a line as you turn each quest in."] = true
L["Announce quests you abandon"] = true
L["Posts a line when you drop a quest. Off to begin with, because it is the one people rarely want broadcast."] = true
L["Hide announcements from other players"] = true
L["Hides quest announcements other people in your group send, including the ones other quest addons post. Your own are always shown, so this does not silence anything you switched on above."] = true
L["Party quest progress"] = true
L["Share quest progress with your group"] = true
L["Your group sees how far along you are on each quest, and you see the same for them. This travels as hidden addon messages, so nothing is ever posted to anyone's chat. Switching it off stops both halves."] = true
L["Read other quest addons as well"] = true
L["Also reads the progress other quest addons share, so you see group members running them as well as the people running EQ. EQ asks their users for their quest logs when either of you joins the group. Group members running Questie also see your progress on their tooltips and map, in groups of five or fewer."] = true
L["Arrow"] = true
L["Everything Quests' arrow"] = true
L["Which arrow points the way when Everything Quests sets one, such as from Get Directions, the Chain Guide or the focused quest. TomTom uses TomTom when it is installed, as before. Everything Quests' arrow is drawn by Everything Quests itself, with a marker where it points on the map, and needs no other addon. None sets no arrow."] = true
L["Shortest Path Forever plans a journey to the place instead of setting an arrow, even with TomTom installed."] = true
L["Arrow to use"] = true
L["Arrow scale"] = true
L["Resizes Everything Quests' arrow. Drag the arrow to move it, and right-click it to lock it in place, put it back or clear it."] = true
L["Tracker"] = true
L["Turns off the EQ Objective Tracker window and brings back the game's own quest tracker. EQ Objective Tracker's other features, such as quest sounds, keep working. The interface reloads to switch."] = true
L["Blizzard's tracker is on now because EQ Objective Tracker's \"Use Blizzard's tracker while the Gamepad UI is on\" box is ticked and the Gamepad UI is on. Change that box in EQ Objective Tracker's options."] = true
L["Use Blizzard's quest tracker"] = true
L["Switch to Blizzard's quest tracker? The interface will reload."] = true
L["Switch back to the EQ Objective Tracker window? The interface will reload."] = true
L["Yes"] = true
L["Cancel"] = true
L["The interface did not reload. Type /reload to finish."] = true
L["Open Tracker Settings"] = true
L["The tracker is now EQ Objective Tracker, a separate addon that Everything Quests installs for you. Its own options panel holds everything: position and size, fonts, colors, sections, filters, sorting and visibility. You can also open it by typing /eqot."] = true
L["The tracker is now EQ Objective Tracker, a separate addon that Everything Quests installs for you. Its own options panel holds everything: position and size, fonts, colors, sections, filters, sorting and visibility. You can also open it by typing /eqot, or with the cogwheel at the top right of the tracker itself."] = true
L["Points your arrow at the focused quest each time it changes, including a quest the game focuses as you accept it. Untick to leave that to the game's own arrow: quests are still focused, and Get Directions, the Quest Browser, the Chain Guide and a tracked chain still set an arrow."] = true
L["Points your arrow at the quest or world quest you follow each time that changes, including a quest the game follows as you accept it, and moves it on as you finish objectives. Off by default, as the game's own arrow already shows the quest you follow. Get Directions, the Chain Guide and a tracked chain set an arrow either way."] = true
L["Needs an arrow picked under Arrow below."] = true
L["Needs TomTom installed, or Everything Quests' arrow picked under Arrow below."] = true
L["TomTom is not loaded, but another addon is standing in for it, so these arrows go to that addon instead. It may show them in its own way, such as a journey to follow."] = true
L["Arrow for the focused quest"] = true
L["Show Everything Quests icon on the tracker"] = true
L["Adds the Everything Quests logo at the top right of the tracker, which opens this options window. The tracker's own cogwheel opens the tracker's settings instead. You can also reach this window from the minimap button or by typing /eqs."] = true
L["Show Chain Guide icon on the tracker"] = true
L["Adds a small chain icon beside the cogwheel at the top right of the tracker, which opens the Chain Guide."] = true
L["Profiles"] = true
L["Switching profiles reloads the UI. Profiles are shared across characters; use them to keep different setups (e.g. raid vs solo). |cffEBB706New Profile|r prompts for a name and creates it on the spot."] = true
L["Active profile"] = true
L["New Profile"] = true
L["Profile name:"] = true
L["Create"] = true
L["Overwrite profile?"] = true
L["A profile named \"%s\" already exists. Overwrite it with a copy of your current settings?"] = true
L["Overwrite"] = true
L["Reset all settings"] = true
L["Reset every Everything Quests setting to defaults?"] = true
L["Reset"] = true

-- ─── Options/TabWorldQuests.lua ───
L["Gold"] = true
L["Gear / Items"] = true
L["Reputation tokens"] = true
L["Resources / Currencies"] = true
L["Artifact Power"] = true
L["Profession quests"] = true
L["PvP"] = true
L["Pet battles"] = true
L["Other / Uncategorized"] = true
L["Classic"] = true
L["The Burning Crusade"] = true
L["Wrath of the Lich King"] = true
L["Cataclysm"] = true
L["Mists of Pandaria"] = true
L["Warlords of Draenor"] = true
L["Legion"] = true
L["Battle for Azeroth"] = true
L["Shadowlands"] = true
L["Dragonflight"] = true
L["The War Within"] = true
L["Midnight"] = true
L["Time left"] = true
L["Reward"] = true
L["Faction"] = true
L["A-Z"] = true
L["Other"] = true
L["World Quests"] = true
L["Enable World Quests map features"] = true
L["Off: Everything Quests stops putting World Quests on the map - no world-map pins, no reward summary box, no zone quest list. The boxes below do nothing while this is off. This switch is ONLY for World Quests. It does NOT remove the red \"!\" / \"?\" quest rings - those are your normal quests, and you turn them off on the Map tab. It also does NOT change the World Quests list in your tracker (that's on EQ Objective Tracker's Tracker tab)."] = true
L["Show world quest pins on the world map"] = true
L["Show zone quest list on zone maps"] = true
L["Filters by reward type"] = true
L["Each icon sits inside the ring that world quests of this type wear on the world map. The quest you're following wears a larger yellow ring."] = true
L["Enable All"] = true
L["Disable All"] = true
L["Filter by faction"] = true
L["Uncheck a faction to hide its world quests on the map."] = true
L["No major factions unlocked on this character yet."] = true
L["%s  |cffaaaaaa(Renown %d)|r"] = true
L["Faction %d"] = true
L["Display"] = true
L["Filters apply immediately when the world map is open."] = true
L["Sort zone quest list by"] = true
L["World map pin scale"] = true

-- ─── Options/TabChainGuide.lua ───
L["Cached: |cffffffff%d|r characters, |cffffffff%d|r waypoint locations\n|cffffffff%d|r chains across |cffffffff%d|r categories"] = true
L["today"] = true
L["1 day ago"] = true
L["%d days ago"] = true
L["\n|cffaaaaaaLast pruned: %s|r"] = true
L["Chain Guide (Storylines)"] = true
L["Open Chain Guide"] = true
L["Open Chain Guide on login"] = true
L["Show unrouted questlines"] = true
L["API discoveries not in our routing table."] = true
L["Show tracked chain on the world map"] = true
L["Pin the quests of the chain you're following on the world map, with your next step highlighted. Track a chain from the Track button in the Chain Guide."] = true
L["Window scale"] = true
L["Character cache"] = true
L["Per-character chain progress is cached account-wide so alts can browse what your other characters have completed. Clearing the cache removes that cross-character data; live completions stay (Blizzard tracks those)."] = true
L["Prune stale entries now"] = true
L["|cffEBB706EQ|r: pruned |cffffffff%d|r stale character record(s) and |cffffffff%d|r waypoint(s)."] = true
L["Chain Guide"] = true
L["Clear chain cache"] = true
L["Clear all cached chain-completion data across every character?"] = true
L["Clear"] = true

-- ─── Options/TabHistory.lua ───
L["this character"] = true
L["|cffEBB706EQ History:|r added %d past completion%s for |cffffffff%s|r (no dates)."] = true
L["|cffEBB706EQ History:|r requested %d quest name%s from the server. Names will fill in over the next minute or two."] = true
L["|cffEBB706EQ History:|r nothing left to look up — every entry that can be resolved already is."] = true
L["|cffEBB706EQ History:|r no backup yet — one is saved automatically each time you log out."] = true
L["Restore quest history from the backup taken %s (%d entries)? This replaces the current history."] = true
L["Restore"] = true
L["|cffEBB706EQ History:|r restored %d entr%s from backup."] = true
L["Delete ALL recorded quest history (every character)? This cannot be undone."] = true
L["Wipe"] = true
L["|cffEBB706EQ History:|r wiped."] = true
L["Delete all quest history for %s? This cannot be undone."] = true
L["Delete"] = true
L["|cffEBB706EQ History:|r deleted %s."] = true
L["This character"] = true
L["Deletes this character's quest history and Chain Guide record, and removes it from the saved backups. Use it for a character you deleted or renamed, or an old copy of one."] = true
L["History"] = true
L["Wipe history"] = true
L["Quest History"] = true
L["Open Quest History"] = true
L["Record completed quests"] = true
L["When on, Everything Quests writes an entry to your account-wide quest history every time you turn in a quest. The data is shared across all of your characters; the history window can filter by character."] = true
L["Maximum entries kept"] = true
L["When the history grows past this many entries, the oldest ones are dropped. Set higher if you want a longer record, lower to save disk space. 5000 entries is enough for several months of heavy questing."] = true
L["Populate from past completions"] = true
L["One-time per character: walks the list of quests this character has completed (according to the game's own record) and adds any that aren't already in your history. Entries created this way have no date — the game doesn't tell us when they happened."] = true
L["Re-scan for quest names"] = true
L["Some quests in the backfilled history show up as \"Quest #12345\" because Blizzard hasn't sent the client their name yet. This button asks the server for every missing one. Quests the server flatly has no data for (retired or internal IDs) will keep their numeric placeholder."] = true
L["Restore history from backup"] = true
L["Everything Quests saves a rolling backup of your history when you log out, and automatically restores it if your history is ever found empty or missing a character on load. Use this button to restore manually."] = true
L["Characters"] = true
L["Character"] = true
L["Quests"] = true
L["Last turn-in"] = true

-- ─── Options/Frame.lua ───
L["Join our Discord!"] = true
L["Join our Discord"] = true
L["Click to copy the invite link."] = true
L["Search settings"] = true
L["No settings match"] = true
L["Search results"] = true
L["|cffEBB706EQ|r: the Quest Browser needs the Classic quest data, which this version of the game does not load."] = true
L["|cffEBB706EQ|r: the dungeon guide needs the Classic quest data, which this version of the game does not load."] = true
L["Version %s"] = true
L["Everything Quests opens its full options in a dedicated window. Click the button below, or type |cffEBB706/eqs|r in chat."] = true
L["Open Everything Quests Options"] = true
L["Target nearest quest mob"] = true
L["|cffEBB706EQ|r: that command is not available on this version of the game."] = true
L["|cffEBB706Everything Quests|r: couldn't open Options \226\128\148 %s"] = true

-- ─── Core/Compat.lua ───
L["While the Gamepad UI is on, open the map with your controller."] = true

-- ─── Core/Init.lua ───
L["Everything Quests Discord"] = true
L["Join the community for help, feedback, and updates.\nCopy the invite below (it's pre-selected — just press Ctrl+C):"] = true
L["Close"] = true
L["Copy the link below (it's pre-selected — just press Ctrl+C):"] = true

-- ─── Core/QuestRewards.lua ───
L["Equip — empty slot"] = true
L["Equipped: ilvl %d"] = true
L["+%d ilvl upgrade"] = true
L["%d ilvl lower"] = true
L["Same item level"] = true
L["ilvl %d"] = true
L["%d XP"] = true
L["Choose one:"] = true

-- ─── Core/Util.lua ───
L["Expired"] = true
L["Ready to turn in"] = true

-- ─── Modules/Announce.lua ───
L["Abandoned %s"] = true
L["Accepted %s"] = true
L["Completed %s"] = true
L["%1$s for %2$s"] = true

-- ─── Modules/ChainGuide/CampaignSource.lua ───
L["Campaign Map"] = true

-- ─── Modules/ChainGuide/ChainView.lua ───
L["Completed: "] = true
L["Completed (before tracking)"] = true
L["Completed"] = true
L["In your quest log"] = true
L["Skipped"] = true
L["A later quest in this chain has already passed this one."] = true
L["May be worth going back to pick up."] = true
L["Not started"] = true
L["Level %d"] = true
L["Shift-click to link in chat"] = true
L["Marked as completed by you"] = true
L["You can pick this up now."] = true
L["Requires level %d to %d"] = true
L["Requires level %d"] = true
L["Starts"] = true
L["Turn in"] = true
L["Right-click for more options"] = true
L["Level %d–%d"] = true
L["Click to open this chain"] = true
L["Quest details"] = true
L["Mark as completed"] = true
L["%d/%d done"] = true
L["%d active"] = true
L["|cffff9933%d skipped|r"] = true
L["Show the navigation panel to pick a chain."] = true
L["Pick a chain on the left to view its quests."] = true
L["Untrack"] = true
L["Track"] = true
L["(no quests defined for this chain yet)"] = true
L["(optional)"] = true
L["(repeatable)"] = true
L["ON QUEST"] = true
L["NEXT"] = true
L["Continue"] = true
L["Track this chain"] = true
L["Follow this chain — its quests pin on the world map (next step highlighted) and your waypoint auto-advances to the next step as you complete it. Works even with this window closed. Click again to stop."] = true

-- ─── Modules/ChainGuide/ClassicSource.lua ───
L["Not counted on the zone progress bar: a dungeon or raid quest."] = true
L["Not counted on the zone progress bar: a battleground quest."] = true
L["Not counted on the zone progress bar: a repeatable quest."] = true
L["Not counted on the zone progress bar: a profession quest."] = true
L["Not counted on the zone progress bar: a holiday quest."] = true
L["Not counted on the zone progress bar: part of the Ahn'Qiraj war effort."] = true
L["Not counted on the zone progress bar: only another race or class can take it."] = true
L["Not counted on the zone progress bar: it needs a quest only another race or class can take."] = true

-- ─── Modules/ChainGuide/Frame.lua ───
L["Drag to resize"] = true
L["Options"] = true
L["Find quest"] = true
L["Type a quest name or its ID to jump to the chain that contains it."] = true
L["Chains"] = true
L["Hide the navigation panel"] = true
L["Collapse the zone picker, search and chain list so the graph fills the whole window. Click again to bring them back."] = true
L["Show the navigation panel"] = true
L["Back"] = true
L["Forward"] = true
L["No chain quest matches \"%s\"."] = true
L["%d / %d quests done"] = true

-- ─── Modules/ChainGuide/MapPin.lua ───
L["Your next step"] = true
L["On this quest"] = true
L["Comes later in the chain"] = true

-- ─── Modules/ChainGuide/QuestMapButton.lua ───
L["|cffEBB706EQ Chain Guide:|r quest |cffffffff%d|r%s isn't in any chain I know about."] = true
L["Find this quest in EQ's Chain Guide"] = true
L["Falls back to a Wowhead link in chat if EQ doesn't have a chain for this quest yet."] = true
L["Chain"] = true

-- ─── Modules/Dungeons/Data.lua ───
L["Levels %d to %d"] = true
L["Level %d and up"] = true
L["An item that starts it drops in %s"] = true
L["Starts from %s"] = true
L["%s, in the dungeon"] = true
L["Starts inside the dungeon"] = true
L["%s, step %d of %d"] = true
L["From the quest %s"] = true
L["Drops from %s"] = true
L["Opens %s"] = true
L["Summons %s"] = true
L["Needed for Heroic difficulty"] = true

-- ─── Modules/Dungeons/Frame.lua ───
L["Attunement"] = true
L["Unlock first"] = true
L["Pick up before you go"] = true
L["Inside"] = true
L["Afterwards"] = true
L["Do these before the locked quests below open up"] = true
L["Picked up in the dungeon"] = true
L["Follow-ups you hand in outside"] = true
L["|cffEBB706EQ|r: quests cannot be shared during combat."] = true
L["|cffEBB706EQ|r: you need to be in a group to share a quest."] = true
L["|cffEBB706EQ|r: that quest is no longer in your quest log."] = true
L["|cffEBB706EQ|r: the game does not let that quest be shared."] = true
L["|cffEBB706EQ|r: this quest is not part of a chain in the Chain Guide."] = true
L["|cffEBB706EQ|r: Looking For Group cannot open during combat."] = true
L["|cffEBB706EQ|r: nothing left to pick up for %s."] = true
L["|cffEBB706EQ|r: to pick up for %s: %s"] = true
L["No place is known yet for the next step of %s."] = true
L["Shortest Path Forever did not take the journey. Its journeys may be turned off, or the game gives no position here."] = true
L["The journey starts when combat ends."] = true
L["Groupmates with this quest"] = true
L["Open in the Quest Browser"] = true
L["Open in the Chain Guide"] = true
L["Get Directions"] = true
L["Share"] = true
L["Shares this quest with your group, as the quest log's Share button does."] = true
L["Quests that need this boss"] = true
L["Needs an earlier quest first"] = true
L["Ready to hand in"] = true
L["Chain, %d of %d"] = true
L["%s attunement"] = true
L["Breadcrumb, optional"] = true
L["Repeatable"] = true
L["Dungeons and Raids"] = true
L["Search dungeons and quests"] = true
L["Type part of a dungeon's name or of one of its quests."] = true
L["Only quests this character can take"] = true
L["Leaves out quests this character can never take, such as the other faction's and other classes'."] = true
L["Near my level only"] = true
L["Lists only the dungeons and raids right for your level."] = true
L["Sets an arrow at the dungeon's entrance, or opens the map there without one."] = true
L["Share all"] = true
L["Shares every quest of this dungeon in your log with your group, one a second."] = true
L["Prepare for this run"] = true
L["Lists the quests you can still pick up for this dungeon in chat, with links, and points your arrow at the first."] = true
L["Plan pickup trip"] = true
L["Plans one journey in Shortest Path Forever past each place where you can still pick up a quest for this dungeon, nearest first, then to the entrance. Quests that start from an item that drops, or whose place is not known, are left out. While it runs, Everything Quests does not change it when you focus a quest."] = true
L["Find a group"] = true
L["Opens Looking For Group on this dungeon or raid and searches for groups."] = true
L["Entrance not in the data yet"] = true
L["Pick a dungeon or raid on the left."] = true
L["%d of %d of its own quests done"] = true
L["Right for your level"] = true
L["Dungeons"] = true
L["Raids"] = true
L["%d to pick up"] = true
L["%d in your log"] = true
L["%d locked"] = true
L["%d start inside"] = true
L["Nothing left to do here."] = true
L["%d players"] = true
L["Entrance: %s"] = true
L["Share all (%d)"] = true
L["%s: in your quest log"] = true
L["%s: done"] = true
L["%s: not done yet"] = true
L["%s: in your bags"] = true
L["%s: not in your bags"] = true
L["%d of %d dungeon quests done"] = true
L["%d of %d done"] = true
L["Needed on Classic Era. WoW Forever may not need it."] = true
L["No follow-ups for this dungeon."] = true
L["Nothing here for this character."] = true
L["Bosses"] = true
L["about %s XP at your level"] = true
L["If you do every quest here: %s"] = true
L["and %d more"] = true
L["|cffEBB706EQ|r: you could still have picked up quests for %s: %s. Type /eqs dungeons to see them."] = true

-- ─── Modules/EQArrow.lua ───
L["Lock position"] = true
L["Reset position"] = true
L["Clear arrow"] = true
L["%d yards"] = true

-- ─── Modules/History/Frame.lua ───
L["(before tracking)"] = true
L["%dg %ds %dc"] = true
L["%s XP"] = true
L["All time"] = true
L["Today"] = true
L["Past 7 days"] = true
L["Past 30 days"] = true
L["All types"] = true
L["Campaign"] = true
L["Questline"] = true
L["Calling"] = true
L["Recurring"] = true
L["World Quest"] = true
L["Dungeon or raid"] = true
L["World event"] = true
L["Class quest"] = true
L["Profession"] = true
L["Date"] = true
L["Name"] = true
L["Type"] = true
L["All characters"] = true
L["Hide undated  |cffaaaaaa(backfilled)|r"] = true
L["Sort:"] = true
L["Sort direction"] = true
L["Click to flip ascending / descending."] = true
L["(no matching quests)"] = true
L["Chain Timeline"] = true
L["Stats"] = true
L["Export"] = true
L["Re-scan names"] = true
L["Asks the server for the name of any \"Quest #12345\" entries. They'll fill in over the next minute or two as responses arrive."] = true
L["Chains where you have at least one completed quest. Click a chain to expand and see per-quest completion dates."] = true
L["(no chain quests recorded yet)"] = true
L["Accepted %1$s, held %2$s"] = true
L["Right-click to open in the Chain Guide"] = true
L["Right-click for quest details"] = true
L["|cffEBB706EQ History|r: |cffffffff%s|r isn't part of any chain in the Chain Guide."] = true
L["%d entries"] = true
L["held for %s"] = true
L["first"] = true
L["oldest"] = true
L["newest"] = true
L["%d entries (showing %s %d)"] = true
L["Click to expand"] = true
L["%d of %d quests recorded"] = true
L["Current daily streak"] = true
L["%d days"] = true
L["Best daily streak"] = true
L["Total quests recorded with a date"] = true
L["Streak counts consecutive days (local time) with at least one quest turn-in across any character on the account. Today or yesterday keeps the streak alive - you don't lose it until a whole day passes with no activity."] = true
L["%d quest%s turned in"] = true
L["Quest turn-ins per day over the last %d days. Brighter = busier. Hover a cell for the date and count. The bottom-right cell is today."] = true
L["Less"] = true
L["More"] = true
L["total turn-ins in the last %d days"] = true
L["Busiest day: %s (%d quests)"] = true
L["%1$s   |cffaaaaaa(%2$d quests)|r"] = true
L["Total quests with reward data"] = true
L["Total gold earned"] = true
L["Total XP earned"] = true
L["Total quests abandoned"] = true
L["Average time"] = true
L["By character"] = true
L["%d quests"] = true
L["Top single-quest rewards"] = true
L["Daily"] = true
L["Weekly"] = true
L["Show:"] = true
L["XP"] = true
L["This week"] = true
L["last week"] = true
L["yesterday"] = true
L["%s \226\128\148 %s"] = true
L["%s vs %s"] = true
L["Gold is all income (loot, vendor, rewards) tracked forward from when this version was installed \226\128\148 past periods may read 0. XP and quest counts come from quest turn-ins."] = true
L["Your quest activity this play session. A session starts when you log in and continues across /reload; it resets the next time you log in fresh."] = true
L["   |cffaaaaaa(%.1f / hour)|r"] = true
L["%d   |cffaaaaaa(%d to %d)|r"] = true
L["Played this session"] = true
L["Quests completed"] = true
L["Quest XP earned"] = true
L["Quest gold earned"] = true
L["Level-ups"] = true
L["Quests abandoned"] = true
L["Streak"] = true
L["Activity"] = true
L["Totals"] = true
L["Trends"] = true
L["This Session"] = true
L["Press Ctrl+A to select all, then Ctrl+C to copy."] = true

-- ─── Modules/History/Recorder.lua ───
L["first time seeing |cffffffff%s|r - added %d past completion%s (no dates; future turn-ins are dated)."] = true
L["Quest history loaded empty; restored a backup from %s (%d entries)."] = true
L["Quest history for %s was missing; restored a backup from %s (%d entries)."] = true

-- ─── Modules/MapCoords.lua ───
L["Cursor"] = true
L["Player"] = true

-- ─── Modules/MapPOI/Available.lua ───
L["|cffEBB706EQ|r: by accepting %s, you skipped its breadcrumb quest %s, which is no longer offered."] = true

-- ─── Modules/MapPOI/BreadcrumbCard.lua ───
L["%s, from %s in %s"] = true
L["%s, in %s"] = true
L["Everything Quests will not accept this quest for you."] = true
L["Breadcrumbs still open"] = true
L["Breadcrumb still open"] = true
L["Accepting %s closes breadcrumb quests you can still pick up:"] = true
L["Accepting %s closes a breadcrumb quest you can still pick up:"] = true

-- ─── Modules/MapPOI/Pin.lua ───
L["Dungeon entrance"] = true
L["Available quest"] = true
L["Repeatable quest"] = true
L["Starts from an item that drops here"] = true
L["Shift-click to pick quests to hide"] = true
L["Hide from the map"] = true

-- ─── Modules/Nameplates/QuestIcons.lua ───
L["Everything Quests can show quest icons on nameplates, with how many of each you still need.\n\n%s is installed and shows quest icons of its own, so the Everything Quests icons are off for now, to avoid showing two of each. Which would you like to use?"] = true

-- ─── Modules/QuestArrow.lua ───
L["Everything Quests has an arrow of its own, off by default: /eqs > General > Arrow."] = true

-- ─── Modules/QuestAuto.lua ───
L["|cffEBB706EQ|r: declined %s, which another player shared with you in a battleground."] = true
L["Immersion is installed. It replaces the quest and gossip windows so you can read them, and EQ's auto-accept and auto-turn-in would click straight past it. Which would you like?"] = true
L["Keep auto-questing"] = true
L["Let Immersion handle it"] = true

-- ─── Modules/QuestBrowser/Frame.lua ───
L["You have already completed this quest."] = true
L["This quest is already in your quest log."] = true
L["Part of a world event, so it is only offered while that event is running."] = true
L["Your race or class cannot take this quest."] = true
L["You do not meet the required level yet."] = true
L["You are past the highest level this quest is offered at."] = true
L["Too far below your level to be worth showing. Turn off the low level filter to see it."] = true
L["The game colors this quest red for you, so it is out of reach for now. Turn off the high level filter to see it."] = true
L["An earlier quest has to be finished first."] = true
L["A breadcrumb quest in your log sends you here. Hand it in first."] = true
L["A quest this breadcrumb leads to is already done or in your log."] = true
L["A later step of this chain is already done or in your log."] = true
L["A quest that ends this one is already done."] = true
L["You took a different branch of this quest line."] = true
L["Your reputation standing does not allow it."] = true
L["You do not have the skill this quest needs yet, or not at a high enough rank."] = true
L["Hidden by your dungeon and raid filter."] = true
L["Hidden by your repeatable quest filter."] = true
L["Hidden by your profession quest filter."] = true
L["Hidden by your item quest filter."] = true
L["This quest is no longer in the game, or never was."] = true
L["Part of a one-time world event that is not running here."] = true
L["Part of content that is not released on this version of the game yet."] = true
L["You have done this daily quest today. It is offered again after the daily reset."] = true
L["You can pick this up now, but you took it off your map. Uncheck \"Hide from the map\" to show it again."] = true
L["It needs an earlier quest your character can never take."] = true
L["A character here offers it"] = true
L["An object here offers it"] = true
L["An item that starts it drops here"] = true
L["All quests"] = true
L["Available to you"] = true
L["Hidden by you"] = true
L["Click to set an arrow here, or to open the map here without one"] = true
L["Click to open this quest"] = true
L["The reputation this quest gives, as the quest data lists it and before bonuses such as Diplomacy. Other related factions can gain or lose some too."] = true
L["Worked out from the gain, as the Aldor and the Scryers each lose a tenth more than the other gains."] = true
L["Quest Browser"] = true
L["Zones"] = true
L["Type part of a quest's name or its ID. Put the name in quotes to match the whole title."] = true
L["This zone only"] = true
L["Only list quests that can be picked up on the map you are standing in."] = true
L["Takes this quest's gold quest marker off your world map and minimap, and out of the \"Available to you\" list, for this character only. You can also Shift-click a gold quest marker on the world map, with no chat box open, to pick which of its quests to hide. Pick \"Hidden by you\" in the menu above the quest list to see the quests you hid."] = true
L["WoW Forever itself still marks the quest giver when you are near, and a chain you track in the Chain Guide still marks its next step."] = true
L["Use this for a quest you finished that Everything Quests does not see as done, such as a repeatable or daily quest the game does not record as done. For this character only, it counts as done everywhere in Everything Quests and unlocks the quests that follow it, as a hand-in would. Quest History is not changed."] = true
L["Pick a quest on the left."] = true
L["Counts the quests your character has done, has in its quest log or can still take. Repeatable quests, dailies and quests closed to you are left out."] = true
L["Pick a zone on the left."] = true
L["No quest data on this version of the game."] = true
L["%d quests (showing the first %d)"] = true
L["%d locations"] = true
L["faction %d"] = true
L["Failed, so you can take it again."] = true
L["You marked this quest as completed."] = true
L["You can take this quest, but the map has no place for where it starts, such as inside a dungeon or from an item that drops."] = true
L["Not available to you right now."] = true
L["Breadcrumb"] = true
L["Races: %s"] = true
L["Classes: %s"] = true
L["Requires %s"] = true
L["Requires %1$s at rank %2$d"] = true
L["Requires a profession at rank %d"] = true
L["Requires %s with %s"] = true
L["Only below %s with %s"] = true
L["Requirements"] = true
L["Reputation"] = true
L["Objectives"] = true
L["Finish all of these first"] = true
L["Finish one of these first"] = true
L["Part of"] = true
L["Leads to"] = true
L["Breadcrumb quests that lead here"] = true
L["Instead of"] = true
L["More from %s"] = true
L["Battlegrounds"] = true
L["Professions"] = true
L["World events"] = true
L["Dungeon and raid quests"] = true
L["Earlier quest first"] = true
L["Done today"] = true
L["Not yet"] = true
L["Not for you"] = true

-- ─── Modules/QuestTarget.lua ───
L["No quest mob nearby"] = true

-- ─── Modules/TrackerBridge.lua ───
L["EQ Objective Tracker is not loaded, so the tracker is unavailable."] = true
L["Open the Chain Guide"] = true
L["Open dungeon guide"] = true
L["Open the Everything Quests options"] = true
L["Next step for %1$s: %2$s in %3$s."] = true
L["Plan journey"] = true
L["Show on Map"] = true

-- ─── Modules/WhatsNew.lua ───
L["See what's new"] = true
L["updated to"] = true
L["Prefer quiet updates?"] = true
L["Switch these notices to a clickable chat link, or turn them off, under %1$s > %2$s > %3$s, or tick the %4$s box below."] = true
L["Don't show these again"] = true
L["Go to this setting"] = true
L["Thanks for using %s!"] = true
L["Found a bug or have an idea? Use the Discord button at the top of this window."] = true
L["Translated by %s. Thanks to them and to everyone who sends reports and suggestions."] = true
L["Type %s anytime to see this again."] = true
L["What's New"] = true
L["Stops What's New notices entirely. You can turn them back on in /eqs > General."] = true
L["Got it"] = true
L["Open Options"] = true

-- ─── Modules/WorldQuests/Pin.lua ───
L["World Quest #"] = true
L["Untrack Quest"] = true
L["Track Quest"] = true
L["Super-track (follow arrow)"] = true
L["Search on Wowhead"] = true

-- ─── Modules/WorldQuests/Summary.lua ───
L["Gear"] = true
L["Resources"] = true
L["Pet Battles"] = true

-- ─── Modules/WorldQuests/Tab.lua ───
L["Click to hide the World Quests list."] = true
L["Click to show the World Quests list."] = true

-- ─── Modules/WorldQuests/Tooltip.lua ───
L["Time Left: "] = true

-- ─── Modules/WorldQuests/ZoneMap.lua ───
L["%s — %d quests"] = true

-- ─── Options/TabAbout.lua ───
L["Open or close the options window"] = true
L["Open the Quest History window"] = true
L["Look up almost any quest in the game"] = true
L["Open the dungeon guide"] = true
L["Recap your current play session in chat"] = true
L["List the current zone's quest chains in chat"] = true
L["Show the What's New popup again"] = true
L["Open this About tab"] = true
L[" for the many features, fixes, and reports that keep shaping Everything Quests."] = true
L[" for the many hours spent translating Everything Quests into French."] = true
L[" for the many hours spent translating Everything Quests into Russian."] = true
L[" for the many hours spent translating Everything Quests into Korean."] = true
L[" for the many hours spent translating Everything Quests into Simplified Chinese."] = true
L[" for the many hours spent translating Everything Quests into Traditional Chinese."] = true
L[" for the many hours spent translating Everything Quests into German."] = true
L["Better questing across the whole game: markers for your quests on the world map, world quests with reward and faction filters, a guide to Midnight's quest chains, a history of every quest you turn in, and quest progress on nameplates."] = true
L["Better questing for WoW Forever: objective markers on the world map and minimap, every quest giver with something for you, a guide to the quest chains, a history of every quest you turn in, a browser for almost any quest you have not picked up yet, and quest progress on tooltips and nameplates."] = true
L["Better questing for Classic: objective markers on the world map and minimap, every quest giver with something for you, a guide to the quest chains, a history of every quest you turn in, a browser for almost any quest you have not picked up yet, and quest progress on tooltips and nameplates."] = true
L["Its objective tracker is EQ Objective Tracker, a separate addon that installs with it."] = true
L["by Wheelbarrel00"] = true
L["for WoW %s"] = true
L["CurseForge"] = true
L["GitHub"] = true
L["Report a Bug"] = true
L["Commands"] = true
L["Tip: right-click the minimap button to open Options."] = true
L["Tutorials"] = true
L["YouTube"] = true
L["More Add-ons by Wheelbarrel00"] = true
L["Thanks"] = true
L["Built with feedback, reports, and ideas from the community — especially "] = true
L[". Thank you!"] = true
L["Special thanks to "] = true
L["Changelog"] = true
L["Older versions are on CurseForge"] = true
L["About"] = true

-- ─── Options/TabDungeons.lua ───
L["Every dungeon and raid with its quests in the order you do them: what to unlock first, what to pick up before you go, what you get inside and what follows. Also on /eqs dungeons and from the tracker's right-click menu on a dungeon quest."] = true
L["Remind me of quests I missed when I enter a dungeon"] = true
L["As you enter a dungeon, one chat line names the quests for it you could still have picked up outside, with links."] = true

-- ─── Options/TabMap.lua ───
L["Show quest pins on the world map"] = true
L["These are the round red markers Everything Quests puts on the big world map for quests you've already picked up (the ones in your quest log). A red \"!\" means \"go here for this quest's next step.\" A red \"?\" means \"this quest is done \226\128\148 go here to turn it in.\" Uncheck this box and all of EQ's red markers go away. Quests you have not accepted yet are controlled separately."] = true
L["Quest pins are drawn at a fixed size no matter how far the map is zoomed, and this sets that size. Raise it if the pins are hard to pick out on a large or high-resolution display."] = true
L["Objective pins per quest"] = true
L["How many places to mark for a single quest on one map. The busiest locations are kept first, so a lower number still points you somewhere useful. Slide all the way right for no limit at all - a few gathering quests can then put hundreds of markers on one map."] = true
L["No limit"] = true
L["Show a ring around quest pins"] = true
L["Draws the red circle behind every world map marker for a quest in your log, both the ones you are still working on and the ones that are ready to turn in. Turn it off for plain icons and a much quieter map when a zone is busy."] = true
L["Only show markers for quests you are tracking"] = true
L["Leaves out the markers for any quest in your log that you have untracked, so a busy zone shows only what you are actually working on. Off by default. Quests you have not picked up yet are not affected, because there is nothing to have tracked."] = true
L["Fade markers that cover your position"] = true
L["Makes any marker sitting on top of your own arrow see-through, so you can still find yourself on a zone that is drawing hundreds of them. Off by default. The markers are still there and still answer the mouse, they are only dimmed while you are standing under them."] = true
L["Show quests you can pick up"] = true
L["Marks every quest giver who has something for you but is not in your quest log yet, with a gold ring around the exclamation mark so it reads apart from the quests you are already carrying. One marker covers a whole quest giver, and hovering it lists everything that giver offers. Quests are filtered by your level, race, class and the quests you have already finished, and holiday quests are shown only while their world event is running."] = true
L["Show a ring around quests you can pick up"] = true
L["Draws the gold circle behind the exclamation mark of every quest giver who has something for you. Off by default. The mark itself still tells these apart from the quests you are already carrying, because those use their own objective art or the turn-in mark instead."] = true
L["Hide quests below your level"] = true
L["Leaves out quests the game has already grayed out for you, using the game's own threshold rather than a fixed number of levels. On by default. Turn it off to see everything a quest giver has, including the quests you have outleveled."] = true
L["Hide holiday quests out of season"] = true
L["Leaves out quests belonging to a world event that is not running, such as the Lunar Festival in July. On by default. Turn it off to see every holiday quest all year, which is how the map behaved before."] = true
L["Hide quests above your level"] = true
L["Leaves out quests the game colors red for you, using its own threshold rather than a fixed number of levels. Off by default, because a red quest is still worth knowing about if you are coming back later."] = true
L["Map"] = true
L["Show objective pins on the minimap"] = true
L["Puts the same objective markers on the minimap as on the world map, for the zone you are standing in. They use the per-quest limit above. Hover one for the quest name and what it still needs."] = true
L["Keep each quest's nearest marker on the minimap's edge"] = true
L["Keeps one marker for each quest in your log at the nearest spot its markers would show, such as an objective, or where you hand it in once it is finished, from any zone on your continent. When that spot is out of the minimap's range, the marker stays on the edge, in the direction to go, and fades the farther away it is."] = true
L["Minimap pin scale"] = true
L["Sets the size of the quest pins on the minimap."] = true
L["Show where your group still needs something"] = true
L["Marks the places where someone in your group still needs something for a quest and you do not, for quests you do not have and for objectives you have already finished. These markers have a blue ring, and also show on the minimap while its objective pins are on. Hover one to see who needs what. It works in groups of five or fewer, with up to 20 places for each quest on a map, for members running Everything Quests or Questie who share their progress. It needs \"Share quest progress with your group\" ticked under General, and for members running Questie \"Read other quest addons as well\" too. Off by default."] = true
L["Hide these quests on the map"] = true
L["These only affect the markers for quests you have NOT picked up yet. A quest already in your log always keeps its markers, because hiding something you are carrying would make the map lie about what you still have to do."] = true
L["Leaves out quests that are sorted into a dungeon or a raid. Most are finished inside the instance, so they clutter the outdoor map without helping you while you are questing in the world."] = true
L["Repeatable quests"] = true
L["Leaves out the quests you can hand in over and over, usually a turn-in for reputation or a common trade good. They never stop being offered, so they stay on the map forever once you can see them."] = true
L["Leaves out quests that need a skill, such as Blacksmithing or Fishing, or Riding on Burning Crusade Classic. Even with this off, a quest that needs a skill you lack, or a higher rank of it, is left out, as long as Everything Quests can read your whole skill list, which a collapsed heading in your Skills tab stops."] = true
L["Quests that start from an item"] = true
L["Leaves out quests that start from an item, such as one an enemy drops. One quest like that can put up to four markers on a map, at places where you can get its item. A quest that an NPC or an object also gives keeps its marker at that giver."] = true
L["Coordinates"] = true
L["Puts a small readout in the bottom left of the world map with the position your mouse is pointing at, and your own position when you are looking at the zone you are standing in. Turn it off if another addon already shows coordinates there."] = true
L["The readout leaves out the mouse position and your position while the game's own map coordinates show them, set by its \"%1$s\" and \"%2$s\" options."] = true
L["Show coordinates on the world map"] = true
L["Puts your own position just below the minimap so it is readable without opening the map. Off by default, because many interface addons already put something there."] = true
L["The readout stays hidden while the game shows its own minimap coordinates, set by its \"%s\" option."] = true
L["Show coordinates under the minimap"] = true
L["Coordinate decimals"] = true
L["How precise the numbers are. Zero is whole numbers, which is enough to find a spot on the map. Two is what most quest guides quote."] = true
L["Tooltips"] = true
L["Show quest progress on tooltips"] = true
L["Adds the quest name and what it still needs to the tooltips you already see in the game. Hovering an item in your bags tells you which quest wants it and how many are still missing. On Classic, hovering an enemy also tells you which quest it counts toward, which the game itself never says there. Only quests already in your log are listed, and nothing is added to a tooltip that has nothing to say."] = true
L["Show an NPC's quests on its tooltip"] = true
L["Hovering an NPC lists the quests in your log that you hand in to it, then the quests it offers you, even ones your map's filters hide. Holiday quests are shown only while their world event is running. Up to five are listed."] = true
L["Nameplate Quest Icons"] = true
L["Quest icons on nameplates"] = true
L["Shows an icon on the nameplate of each mob or NPC your quests need, and how many are left when more than one: your kill icon, your loot icon on mobs that drop a quest item, a quest's own item to use, or a chat bubble on someone to talk to. The game hides friendly nameplates unless you turn them on in its options."] = true
L["Left"] = true
L["Right"] = true
L["Above"] = true
L["Below"] = true
L["Position"] = true
L["Where the quest icon and its count sit around the nameplate. The X and Y offsets below move them from there."] = true
L["Kill icon"] = true
L["Green skull"] = true
L["Red skull badge"] = true
L["Crossed swords"] = true
L["The icon on mobs you need to kill."] = true
L["Loot icon"] = true
L["Everything Quests logo"] = true
L["Orange sack badge"] = true
L["Backpack"] = true
L["The icon on mobs that drop an item one of your quests needs."] = true
L["Elite and boss marker"] = true
L["Crown"] = true
L["The icon on an elite or boss wears a gold crown."] = true
L["Gold ring"] = true
L["A gold ring around the icon on an elite or boss."] = true
L["Boss skull"] = true
L["The kill icon becomes a boss skull, and any other icon gets the gold ring."] = true
L["Elites and bosses look like any other quest mob."] = true
L["Marks a quest mob that is an elite or a boss. Inside a dungeon, raid or other instance only bosses are marked, since nearly every mob there is elite."] = true
L["Preview"] = true
L["Your kill icon and your loot icon, then your kill icon on an elite or a boss unless the marker is None."] = true
L["Icon size"] = true
L["Count text size"] = true
L["X offset"] = true
L["Nudges the icon and count together left or right from the Position above, so you can slide them right up against the health bar."] = true
L["Y offset"] = true
L["Nudges the icon and count together up or down from the Position above (positive moves them up)."] = true
L["Mark the target with a skull"] = true
L["Set a key for \"Target nearest quest mob\" in the game's Key Bindings, under Everything Quests. It targets the nearest creature you still need for a quest in your log. Nearest goes by Everything Quests' quest data, not by where creatures stand right now. With this ticked it also puts a skull over that creature. In a raid only the leader or an assistant can mark."] = true

-- ─── Options/TabQuestBrowser.lua ───
L["Open Quest Browser"] = true
L["Look up almost any quest in the game, including ones you have never picked up. Shows the level and race and class requirements, where it starts and turns in, what has to be finished first, and why you cannot take it yet. Also on /eqs quests, or right-click a gold quest marker on the map."] = true

-- Convert the `true` sentinels to their key (the self-keyed English default).
for k, v in pairs(L) do if v == true then L[k] = k end end
