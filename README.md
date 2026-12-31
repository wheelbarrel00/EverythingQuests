<h1 align="center">Everything Quests</h1>
<p align="center">
  <strong>A unified replacement for the Blizzard quest experience — objective tracker, world-map overlays, nameplate quest icons, an account-wide quest history, and a quest chain guide. Runs on retail, Classic Era, Burning Crusade Classic and WoW Forever.</strong>
</p>
<p align="center">
  <a href="https://ko-fi.com/wheelbarrel00"><img src="https://img.shields.io/badge/Support-Ko--fi-FF5E5B?style=flat-square&logo=ko-fi" alt="Support on Ko-fi" /></a>
  <a href="https://www.paypal.biz/wheelbarrel00"><img src="https://img.shields.io/badge/Donate-PayPal-00457C?style=flat-square&logo=paypal" alt="Donate with PayPal" /></a>
  <a href="https://discord.gg/vm8K2WfQUE"><img src="https://img.shields.io/badge/Discord-Join-5865F2?style=flat-square&logo=discord&logoColor=white" alt="Join our Discord" /></a>
  <a href="https://github.com/wheelbarrel00/EverythingQuests/releases"><img src="https://img.shields.io/github/v/release/wheelbarrel00/EverythingQuests?color=6D0501&label=Version&style=flat-square" alt="Version" /></a>
  <img src="https://img.shields.io/badge/WoW-Midnight%2012.1.7-8B0000?style=flat-square" alt="WoW Retail" />
  <img src="https://img.shields.io/badge/WoW-Classic%20Era%201.15-C69B6D?style=flat-square" alt="WoW Classic Era" />
  <img src="https://img.shields.io/badge/WoW-Burning%20Crusade%202.5-A330C9?style=flat-square" alt="WoW Burning Crusade Classic" />
  <img src="https://img.shields.io/badge/WoW-Forever%201.60-3F7F5F?style=flat-square" alt="WoW Forever" />
  <img src="https://img.shields.io/badge/Interface-120107%20%7C%20120200%20%7C%2020506%20%7C%2016001%20%7C%2016002%20%7C%2011509-333333?style=flat-square" alt="Interface" />
  <a href="LICENSE"><img src="https://img.shields.io/github/license/wheelbarrel00/EverythingQuests?style=flat-square&color=333333" alt="License" /></a>
</p>
<p align="center">
  <a href="https://www.youtube.com/watch?v=1DSd7dnkj20"><img src="https://i.ytimg.com/vi/1DSd7dnkj20/hqdefault.jpg" width="480" alt="Everything Quests Tutorial on YouTube" /></a>
  <br />
  <a href="https://www.youtube.com/watch?v=1DSd7dnkj20"><strong>Watch the Everything Quests video tutorial</strong></a>
</p>

---

## Overview

Everything Quests replaces Blizzard's quest tracking and builds on the rest of its quest experience for **World of Warcraft: Midnight**, and also runs on **Classic Era**, **Burning Crusade Classic** and **WoW Forever** (see Classic support below).

1. An on-screen **objective tracker** that replaces the default ObjectiveTrackerFrame, provided by [EQ Objective Tracker](https://www.curseforge.com/wow/addons/eq-objective-tracker) and installed automatically alongside this addon
2. **Nameplate Quest Icons** — a quest icon plus the remaining count or percent on objective mobs in the 3D world
3. Interactive **World Quest pins** on the world map and zone maps, plus a docked World Quests panel (retail)
4. A standalone **Chain Guide** window for browsing quest chains: Midnight's on retail, and on Classic Era, Burning Crusade Classic and WoW Forever every chain your character can take
5. An account-wide **Quest History** log with a backfill of past completions, on every version Everything Quests runs on
6. Branded **Quest POI** overlays on zone maps, and on Classic, objective spawn markers on both the world map and the minimap
7. A **Quest Browser** on Classic, for looking up almost any quest in the game before you accept it and counting the quests you have done in each zone, plus **shareable quest links** in chat on every flavor
8. **Quest progress on game tooltips** — a bag item names the quest that wants it, how many are still missing, and which group members still need it too
9. **Coordinate readouts** on the world map and under the minimap, for the cursor and for your own position
10. Optional **auto-accept / auto-turn-in** for quest dialogs, with rules for which quests they leave to you and a key of your choice to pause them
11. **Group quest features** — quest announcements in party or raid chat, escorts and other group quests joined for you, your group's quest progress on quest markers and tooltips, and on Classic, markers where your group still needs something
12. A **Dungeons and Raids** guide on Classic, listing every dungeon and raid with its quests in the order you do them, with Share buttons for your group
13. An on-screen **arrow of its own** for players who don't use TomTom, off until you pick it

Open Options with **`/eqs`**, from the minimap button, from the Everything Quests icon on the tracker, or via **Game Menu > Options > AddOns > Everything Quests**.

---

## Classic support

Everything Quests runs on **Classic Era (1.15)**, **Burning Crusade Classic (2.5)** and **WoW Forever (1.60)**. On Classic Era and Burning Crusade Classic, support is deliberately partial: what ships is what was measured working on a live client, not the whole addon. All three have a Chain Guide built from Everything Quests' own quest data. Elsewhere in this README, "Classic" covers all three unless a flavor is named.

Era and TBC were measured identical across every game API the addon reads, so one implementation covers both. They differ only in their generated dataset — TBC ships its own, because Era quest data has nothing for Outland or for the Blood Elf and Draenei starting zones. WoW Forever has its own dataset too: the Classic Era data adjusted to Forever's maps, plus quests gathered by playing Forever itself and the WoW Forever quest data of [AllTheThings](https://github.com/ATTWoWAddon/AllTheThings). Each flavor's TOC lists exactly one set. They define the same globals and are alternatives, never companions.

**Working on Classic Era and TBC**

- **Objective markers** on the world map and the minimap, drawn from a generated coordinate database rather than from the client, which exposes no quest coordinates at all
- **Objective kind icons** — a colored badge per kind, red for something to kill, amber for something to loot, teal for an object to use or click, on Classic Era and WoW Forever a green speech bubble for someone to speak with and a tan hand for something to use on a creature, and purple with a flag for a place to reach, such as an area to explore or where an escort ends, each with a dark outline so a busy zone stays readable. An objective inside a dungeon is marked at the dungeon entrance, with an archway of its own
- **Turn-in markers** at every location a finished quest can be handed in, and **markers for quests you can pick up**, gated on level, race, class, prerequisites, reputation, completion, the profession or skill rank a quest needs, and whether a holiday quest's world event is actually running. Quests no one can take are left off: quests from one-time world events that have ended, such as the Ahn'Qiraj war effort and the Scourge Invasion (which still runs on Season of Discovery, so its quests stay marked there), and quests no longer in the game
- **Level ranges** — quests offered only within a range of levels, such as the Arathi Basin quests, are no longer marked once you are past the top of that range, and the Quest Browser shows the whole range
- **The quest giver's faction** — a quest only the other faction's quest givers offer is not marked for you, and where some quest givers talk to only one faction, only the givers who will talk to you are shown
- **Daily quests on Burning Crusade Classic** — a daily quest you hand in is not marked again until the daily reset
- **Hide a quest from your map** — Shift-click a gold "!" on the world map with no chat box open, or tick "Hide from the map" in the Quest Browser, and that quest's marker leaves the world map, the minimap and the Quest Browser's "Available to you" list, for that character only. "Hidden by you" in the Quest Browser lists them to bring one back
- **Breadcrumb quests** — a quest you can pick up without the breadcrumb quest that sends you to it is marked for you, a breadcrumb's marker goes once a quest it leads to is in your log or handed in, and while you carry a breadcrumb the quest it leads to waits until you hand the breadcrumb in. When you take a quest while you could still have done its breadcrumb, a line in chat names the breadcrumb you skipped (a box in the General tab turns it off). Another box, off by default, shows a card beside the quest window (or near the top of the screen when a dialog addon such as Immersion replaces it) before you accept a quest that would close a breadcrumb you can still pick up, naming the breadcrumb and, where known, who gives it and in which zone, and while it is on, Everything Quests does not accept such a quest for you, through auto-accept or a group member's quest. Which quests are breadcrumbs comes from AllTheThings' quest data
- **Named quest givers and finishers** — a marker for a quest you can pick up names who is standing there, and a marker for one you have finished names who takes it back, on the world map, the minimap and in the Quest Browser
- **Nameplate quest icons**, resolved from the creature ID in the unit GUID, since a Classic Era or TBC unit tooltip carries no quest data
- **The Quest Browser** — look up almost any quest in the game, including ones never picked up, with its level, race and class requirements, start and turn-in locations, prerequisites, and the reason it is not available yet. Its own tab in `/eqs`, `/eqs quests`, a key you bind to it, or right-click a gold marker
- **Chain Guide** — every quest chain your character can take, built from Everything Quests' quest data (see "Chain Guide" below)
- **Dungeons and Raids** — every dungeon and raid with the quests that belong to it, in the order you do them, what you can take now and why not, each raid's attunement, the keys you need, the bosses with the quests that need them, a Find a group button, Share buttons for your group and a reminder in chat of quests you could still have picked up as you enter a dungeon (see "Dungeons and Raids" below)
- **Quest History** — every quest you turn in across your characters, on a Quests page, a Chain Timeline page and a Stats page, with each character's past quests added, without dates, the first time it logs in with Quest History (see "Quest History" below)
- **Shareable quest links** — shift-click a marker, a Quest Browser row or a Chain Guide quest with a chat box open and the quest goes into chat as readable text carrying its ID. Anyone else running Everything Quests sees a clickable link that opens their Quest Browser on that quest
- **Quest progress on tooltips** — a bag item names the quest that wants it and what is still missing, and on Classic Era and TBC an enemy names the quest it counts toward, which the client there never does. Group members who still need the same objective are listed under your own
- **An NPC's quests on its tooltip** — hovering an NPC lists the quests in your log you hand in to it, with a yellow "?" once one is ready and a gray icon while you are still working on it, then the quests it would give you now, with a gold "!", as far as Everything Quests' quest data knows, even ones your map's filters hide. Ready quests come first, then the ones you are working on, then the offers, each nearest your level first, with its level in the color of how hard it is for you, up to five. Enemies show none, and a box in the Map tab's Tooltips card turns it off
- **Coordinates** on the world map and under the minimap, with a slider for how many decimals to show. On retail and WoW Forever they leave out whatever the game's own coordinates already show
- **Two more ways to quiet a busy map** on top of the filters above, both off by default: leave out markers for quests you have untracked, and fade markers sitting on top of your own position
- **Quest announcements** and **party quest progress**, shown on quest markers and tooltips, which also reads the progress Questie shares and, in groups of five or fewer, shares yours with Questie users. **Joining group quests automatically** is included too, but has not been checked in game yet
- **Distance sorting for the tracker** — with EQ Objective Tracker 2.18.0 or later, its Distance sort works here: Everything Quests measures how far away your quests are, to the nearest spot of an objective you have not finished, or to where you hand the quest in once it is finished, or when it has no spot for any of the quest's objectives. Quests on another continent, quests it cannot place, and every quest while you are inside an instance, such as a dungeon, raid or battleground, go to the bottom
- **The tracker's current zone filter** (Classic Era and Burning Crusade Classic, since v2.39.0) — with EQ Objective Tracker 2.41.0 or later, its Show only quests in current zone box also shows quests with something left to do in the zone you are in and finished quests you turn in there, not only the quests your log lists under that zone. A dungeon quest counts in the zone its entrance is in, and a quest whose next step Everything Quests has no spot for shows only under its own zone, even when the Distance sort measures it to its hand-in
- **Target nearest quest mob** — a key you set in the game's Key Bindings targets the nearest creature you still need to kill, loot or buy something from for a quest in your log, from a list of up to six across your quests, ranked by where they appear in the quest data and kept up to date as your quests change and as you move (in combat it keeps the list from before the fight, and inside a dungeon or raid its own quests come first). With nothing near, "No quest mob nearby" shows in red and your previous target is kept. A box on the Map tab, off by default, also puts a skull over that creature when you can attack it
- **Chain steps for the tracker** — with EQ Objective Tracker 2.40.0 or later and its chain progress box ticked, a quest in a Chain Guide chain shows its step after its title, such as (2/8). Quests you can do side by side share a step, the total is the chain's longest path, and breadcrumbs, repeatable steps at the end of a chain and steps your character can no longer take are not counted
- **Auto-accept / auto-turn-in**, the **minimap button**, the **tracker bridge**, the **focus arrow**, and the **`/eqs`** options window (General, Map, Chain Guide, Quest Browser, Dungeons and Raids, History and About tabs)
- All bundled locales

**WoW Forever**

Forever runs 1.x content on the modern game client. Everything Quests loads its Classic Era feature set there, Chain Guide included (see "Chain Guide" below), without World Quests.

- **One marker per quest.** Forever draws quest markers of its own, so Everything Quests no longer draws a second one beside the game's own on the world map, or on the minimap for the quests you track and the quest NPCs near you. The kill, loot and object markers stay, because the game draws nothing like them
- **A quest database of its own.** It knows 1,721 quests new to Forever, most of them from the WoW Forever quest data of AllTheThings and the rest gathered by playing Forever. 1,530 of them have a marker where you pick them up and a Quest Browser entry, 170 of those in Riverglades, 150 on Zephras Isle, 154 in Mount Hyjal and the rest across the starting zones, the capitals and beyond. Each of them is marked where it is actually offered, rather than at every spot its giver stands. Nearly all of them also have a marker where you hand them in, from QuestieDB's WoW Forever player traces. They carry the level, races, classes and earlier quests they need where the data knows them, and a few may still be marked before you are high enough to take them. The 33 quests only the Skyborne can take, most of them on Zephras Isle, are marked for Skyborne characters alone. Quests new to Forever that belong to a dungeon count as dungeon quests in the map's filters, the Quest Browser and Quest History when the quest data names no earlier quest for them, or no start point. A quest new to Forever that asks for an item from the original game marks only the places in the zones where the quest is given or handed in that the item comes from, when it comes from any of them (otherwise it still marks every place, a known issue), and a few such quests reviewed by hand whose item is a world drop or something crafted get no markers for it
- **The later raids Forever has not opened.** The quests of the later raids, such as Blackwing Lair's last quests, Zul'Gurub, Ahn'Qiraj and Naxxramas, are not marked, nor are the Ahn'Qiraj war effort and the Scourge Invasion, and the Chain Guide leaves them out. The raid quests come back in a later update, once AllTheThings adds that content to its WoW Forever quest data. Since v2.29.0 the same goes for the other quests AllTheThings leaves out of WoW Forever, such as Molten Core's attunement and Hydraxis quests, the Thorium Brotherhood's and the Darkmoon Faire ticket quests: for most of them the Quest Browser says it is not released there yet. WoW Forever's own versions of the dungeon set quests, such as An Earnest Proposition from Deliana in Ironforge and Mokvar in Orgrimmar, take the place of the old ones
- **Four maps drawn over different ground.** Forever draws Stormwind City, Redridge Mountains, Mulgore and Eastern Plaguelands over different ground than Classic Era does, so the markers on those maps are converted to Forever's own. Stormwind and Redridge have been checked in game. Mulgore and Eastern Plaguelands are converted the same way but not yet checked
- **Skyborne characters** see the quests open to every race of their faction, the quests that are for the Skyborne only, and the ones they share with only some races, such as the aquatic form quests for druids and Mirror Lake for High Order mages. On the shared and the Skyborne-only quests, the Quest Browser names High Order Skyborne, Windshaper Skyborne or both. A few quests, such as Defending the Dead and Stronger than Steel, are marked for every race of their faction, though the quest data suggests some of those races cannot take them

**Not on every version**

The **World Quests** panel is retail-only, since Classic content has no world quests.

**Not yet on Classic Era and TBC**

The **Chain Guide** runs on every version. Retail's chains are Midnight content read through `C_QuestLine` and `C_CampaignInfo`, and Classic Era, Burning Crusade Classic and WoW Forever build their own from Everything Quests' quest data.

Each omission is declared by name in `EverythingQuests_Vanilla.toc`, `EverythingQuests_TBC.toc` and `EverythingQuests_Camelot.toc` (the WoW Forever manifest) with a `# check-toc: omit` directive, and `tools/check_toc.py` errors if one goes stale.

**`/eqsprobe`** prints what the addon actually found on the running client and is the single most useful thing to attach to a Classic or WoW Forever bug report.

---

## About the tracker

As of **v1.38.0** the objective tracker lives in its own addon, **[EQ Objective Tracker](https://www.curseforge.com/wow/addons/eq-objective-tracker)**. It is a required dependency and your addon manager installs it for you, so there is nothing extra to set up. It publishes for Classic Era, Burning Crusade Classic and WoW Forever as well.

Nothing was lost in the move. Existing users keep their position, size, fonts, colors, section order, filters and sorting, along with pinned quests, hidden quests, collapsed sections and saved world quest watches on every character — all carried across automatically on first login.

**Why it was split.** The tracker is useful on its own, and there is now one copy of that code instead of two, so a tracker fix reaches everyone at once.

**What this means day to day:**

| Want | Where |
|---|---|
| **Tracker settings** | The cogwheel at the top right of the tracker, or `/eqot` |
| **Everything Quests settings** | The Everything Quests logo beside the cogwheel, the minimap button, or `/eqs` |
| **Chain Guide** | The chain icon on the tracker, or `/eqs chain` |

The Everything Quests icon and the Chain Guide icon on the tracker can each be switched off under `/eqs` > General. On WoW Forever and retail a box there, **Arrow for the focused quest**, sets whether Everything Quests also points your arrow (TomTom's, or its own when you pick it) at the quest you focus, beside the game's own arrow: on by default on WoW Forever, off on retail. On retail it follows the quest or world quest you follow, however you follow it, and moves along the game's own route (with EQ Objective Tracker 2.25.0 or later). On Classic Era, Burning Crusade Classic and WoW Forever that arrow points at the nearest place of an objective you still need, moves on as you finish them, and points at the hand-in once the quest is ready (a quest done by exploring or a scripted event whose place is unknown gets no arrow until it is done on Classic Era, or until the game marks it on WoW Forever, and on Burning Crusade Classic its arrow still points at its hand-in). On every version Everything Quests adds **Open Chain Guide** to a quest's right-click menu on the tracker for a quest the Chain Guide lists, and on Classic Era, Burning Crusade Classic and WoW Forever **Open dungeon guide** for a quest that belongs to a dungeon or raid. On retail and WoW Forever it also adds **Get Directions**. On Classic Era and Burning Crusade Classic it adds **Get Directions**, which points TomTom's arrow at the nearest objective you still need, moves it on as you finish them and to the hand-in once the quest is ready (with no arrow to set, or when TomTom cannot set the waypoint, it says where in chat and opens the world map on that zone), and **Show on Map**, which opens the world map there and makes the quest's map markers pulse for a few seconds. Letting go of a focused quest, or handing it in, takes down only that quest's arrow, so an arrow from Get Directions or the Quest Browser for another quest stays. On WoW Forever, where the game has no questlines for the tracker's zone progress bar to count, Everything Quests counts the zone you are in for it, with EQ Objective Tracker 2.13.0 or later (see the Chain Guide below). On Classic Era and Burning Crusade Classic, which cannot tell an addon how far away a quest is, Everything Quests measures it for the tracker's Distance sort, with EQ Objective Tracker 2.18.0 or later. On Classic Era, Burning Crusade Classic and WoW Forever, where the game keeps no quest chains, Everything Quests gives the tracker each quest's step in its Chain Guide chain for its chain progress after titles, with EQ Objective Tracker 2.40.0 or later.

**Prefer Blizzard's own tracker?** Tick **Use Blizzard's quest tracker** in the Tracker section of `/eqs` > General, or the same checkbox on EQ Objective Tracker's General tab. The interface reloads, the tracker window is gone and the game's own quest tracker is back, while everything else in Everything Quests keeps working. The tracker icons, Get Directions, Show on Map, Open Chain Guide and Open dungeon guide go with the window, so open Everything Quests with `/eqs` or the minimap button. "Only show markers for quests you are tracking" then follows the game's own tracked quests. On Classic Era and Burning Crusade Classic the game's tracker starts with nothing watched, so shift-click quests in the quest log to watch them, up to the game's limit of five. Untick the box to get the tracker window back, again after a reload. On WoW Forever, with EQ Objective Tracker 2.27.0 or later, while its own **Use Blizzard's tracker while the Gamepad UI is on** box has turned the game's tracker on, the box in `/eqs` shows ticked and dimmed, and its tooltip says to change that box in EQ Objective Tracker's options instead.

**A new default look.** EQ Objective Tracker 2.27.0 gives the tracker a new default look, the one WoW Forever's own quest tracker has. A tracker whose look you changed keeps it, and the Old Default preset on EQ Objective Tracker's Profiles card brings back the previous look.

If the tracker is missing, check that EQ Objective Tracker is enabled in your AddOns list and that Use Blizzard's quest tracker is off. `/eqot status` prints what the tracker is doing and is the most useful thing to include in a bug report.

---

## Features

### Nameplate Quest Icons
The mobs and NPCs your quests need show an icon right on their nameplate, along with the remaining count or percent: your kill icon on mobs to kill (a green skull, a red skull badge or crossed swords), your loot icon on mobs that drop a quest item (EQ's logo, an orange sack badge or a backpack), the quest's own item icon for use-item objectives, and a chat bubble on friendly NPCs your quests need, whatever language your game is in. Elites and bosses get the marker you pick: a gold crown by default, a gold ring, a boss skull, or none. Inside an instance only bosses are marked. Classic Era and Burning Crusade Classic report most dungeon bosses as ordinary elites, so there Everything Quests knows them from its own list, made from the game's encounter list, AllTheThings and a few names of its own. Inside a dungeon or raid WoW Forever does not tell addons which mob a quest needs, so no quest icons show on nameplates there.

- **Detection on retail** — Two-source join: an `activeQuests` cache built from `C_QuestLog.GetQuestObjectives` (objectives keyed by display text -> `{value, type, isPercent, itemTexture}`, where `value` is the *remaining* amount) joined to each nameplate via a `C_TooltipInfo.GetUnit` line-type scan (`QuestTitle` + `QuestObjective` lines matched against the cache, with matched objectives de-duplicated by entry so a party-mate's identical line can't double-count one of yours). WoW Forever's client has the same tooltip API, so it takes this route too
- **Detection on Classic Era and TBC** — the tooltip route does not exist there, so the creature ID is read from the unit GUID and matched against a generated `questID -> creatures` table, inverted at runtime over the quest log only
- **Cached per GUID** — Tooltip scans only run when a new mob appears on a plate or quest log changes, never per frame
- **Midnight-safe** — Guards all game-returned strings/GUIDs with `issecretvalue` so restricted values can't throw
- **ElvUI- and EllesmereUI-aware** — Default is ON unless ElvUI or EllesmereUI's nameplates are loaded (both have quest icons of their own). A one-time custom dialog asks which to use so duplicates don't appear; preference is remembered. With EllesmereUI, the Left and Right positions sit beside its own health bar, clear of the border or level box it draws there
- **Pure visual frames** — No secure-template descendants, so nameplates stay taint-free

### World Quest Pins
Replaces Blizzard's world quest icons with custom pins on both the world map and zone maps. Retail only.

- **Reward-category rings** — Gold (yellow), Gear (blue), Reputation (purple), Resources (green), Artifact Power (orange), Profession (tan), PvP (red), Pet (cyan), Other (gray)
- **Time-urgency coloring** — Red (under 30m), orange (30m to 2h), yellow (2h to 12h), green (12h or more)
- **Hover tooltip** — Quest title, reward type, time remaining
- **Click to super-track** and watch the quest; right-click for a menu to track or untrack it, super-track it, or look it up on Wowhead
- **Docked panel** — A full-height World Quests list beside the world map, opened by a side tab styled to match Blizzard's or ElvUI's frame
- **Zone quest list** — On zone maps, a list of that zone's world quests, sorted by time left, reward, faction or name
- **Per-reward filters** — Toggle each reward category independently. In the options, each filter's icon sits inside a ring of its color, so the filters double as a legend for the rings (since v2.6.1)
- **Per-faction filters** — Grouped by expansion
- **Persistent watch list** — Manually watched world quests survive login
- **Account-wide completion cache** — Shared across characters

### Chain Guide
A standalone window for browsing quest chains, in the same style as the options window. On retail it shows hand-authored quest chains plus live campaign data straight from Blizzard's `C_CampaignInfo`, and Classic Era, Burning Crusade Classic and WoW Forever build chains of their own (see below). Items marked (retail) are retail only.

- **Layout** — a zone picker at the top left and that zone's chains listed below it, with the chain you pick on the right as quest cards. Each card marks a quest you can pick up, have in your log or have done, and NEXT marks your next step. The search field under the zone picker jumps to the quest it finds and highlights it
- **Lines between quests** — right-angle lines. Where quests that follow different quests meet in one row, each set gets a lane of its own and a lane breaks where another line crosses it, so a line no longer seems to join quests that are not linked (since v2.2.0). Hovering a card lights up its own lines
- **Browser navigation** — Back / Forward buttons with full history
- **Hand-authored overlays** (retail) — Prerequisite branching overrides Blizzard's API chains where the API is incomplete. Branching is authored only, never inferred from quest-type APIs
- **Cross-character completion** (retail) — Tracks completion of every chain across every character on your account
- **Completion-date tooltips** — Hover any quest in a chain to see when this character completed it, from Quest History
- **Live campaign chapters** (retail) — Campaigns render from `C_CampaignInfo` chapter by chapter, so a new patch chapter appears without a data update
- **Click-to-waypoint** — Click any quest in a chain to point you at it, or at a step it needs first. Uses [TomTom](https://www.curseforge.com/wow/addons/tomtom)'s arrow when installed (recommended). On retail and WoW Forever a quest in your log also becomes the quest the game follows. Without TomTom, or when TomTom cannot set the waypoint, the world map opens instead, on the place with its coordinates printed in chat. When no position is known, it opens on your own zone. Blizzard's own map waypoint is deliberately never written, because it taints shared map state
- **Lazy-built** — The window is constructed on first toggle to keep load times minimal
- **Resizable** — Drag the grip in the bottom right corner, or use the maximize button beside the close button to fill the screen and back. The window remembers which you chose, and at a large window scale it shrinks to fit your screen
- **Chain button** — The quest log's details pane has a Chain button that opens the quest's chain. On Classic Era and Burning Crusade Classic it sits in the quest log's title bar, beside the close button, and opens the chain of the quest you have selected
- **From the tracker** — Right-click a quest on the tracker and pick Open Chain Guide to open its chain with the quest highlighted (since v2.5.0, and on Classic Era and Burning Crusade Classic since v2.24.0)

Currently covers the Midnight expansion: **Eversong Woods**, **Zul'Aman**, **Harandar**, **Arator**, **Voidstorm**, **The Sunstrider Omnium**, **Void Acropolis** and **The Coiled Isle**, plus the live **Midnight Campaign**, **The War of Light and Shadow**, **The Curse of Ula'tek**, **The Promise of Tomorrow** and **The Coreway Advance** storylines.

**On Classic Era, Burning Crusade Classic and WoW Forever** the game has no quest line data for Classic quests, so the Chain Guide builds its chains from Everything Quests' own quest data the first time you open it:

- **Every chain your character can take** — quests joined to the quests that lead to them and follow them, each chain named after its first quest (its first quest that is not a breadcrumb, when it opens with one) and filed under the zone where its first quest that is not a breadcrumb starts. Zones are listed by level, with their level range, and the guide first opens on your current zone. On WoW Forever the chain that ends in the Cozy Sleeping Bag reads "Cozy Sleeping Bag (... and that note you found)", so a search for "cozy" finds it, and its tooltip in the chain list says what the bag does
- **Where you stand** — each quest shows whether you have done it, have it in your log, can pick it up now or cannot yet. A quest you skipped by finishing a later step, or closed off by taking another branch, is shown as such and left out of the chain's progress. A breadcrumb quest is marked "(optional)", left out of the chain's progress and never named your next step unless you carry it. A repeatable or daily quest that only repeatable quests follow, such as Onu is meditating in Darkshore, is marked "(repeatable)" and left out the same way (since v2.33.0), because the game does not record it as done. The same breadcrumb offered in several cities, such as A Call to Arms: The Plaguelands!, is one card, showing the one you are on or have done, else one you can take now, in your zone or on your continent first
- **Tooltips** — who gives a quest, who takes it back where Everything Quests knows it, and, when you cannot take it yet, why, in the Quest Browser's own words. Right-click a quest for a menu (since v2.33.0) with Quest details, which opens it in the Quest Browser, where its chain is named, and Mark as completed
- **Wide chains stay readable** — a quest with many follow-ups that lead nowhere else, such as the Camping 101 quests, shows them in a panel of their own rows
- **Track, Continue and search** — track a chain to see its quests on the world map, use Continue for a TomTom arrow to your next step, and search by quest name or ID. On Classic Era and Burning Crusade Classic a click on a chain's quest in your log on the world map sets TomTom's arrow, and a right-click opens the quest log on it. On Classic Era, Burning Crusade Classic and WoW Forever a right-click on a chain's quest not in your log opens the Quest Browser, and on WoW Forever so does a right-click on one in your log, where the Quest Browser has a page for it
- **The tracker's zone progress bar** (WoW Forever only, since v2.10.0) — with EQ Objective Tracker 2.13.0 or later, its zone progress bar shows how many of your zone's quests you have handed in: the quests of the chains filed under the zone and the other quests that start there, only those your character can take. Dungeon and raid, battleground, repeatable, profession and holiday quests are left out, as are quests no one can take now, such as the Ahn'Qiraj war effort and the later raids Forever has not opened, quests whose only quest giver in that zone will not talk to you, and quests whose only way in is a quest another race or class must do, and while the bar is on, a quest's tooltip in the guide and its Quest Browser page say why most of these are left out. Most quests the game will no longer offer you leave the total, as they leave a chain's progress. A cave or building counts toward the zone around it, each capital city is a zone of its own, and a quest counts in every zone where it starts and in the zone its chain is filed under. Turn it on with Show zone progress bar in EQ Objective Tracker's Appearance tab

### Dungeons and Raids

Classic Era, Burning Crusade Classic and WoW Forever. A window of its own that lists every dungeon and raid, and for each one the quests that belong to it in the order you do them.

- **Entry points** — the **Open the dungeon guide** button on the Dungeons and Raids tab of `/eqs`, `/eqs dungeons`, a Toggle Dungeons and Raids key, or **Open dungeon guide** on a dungeon quest's right-click menu on the tracker, which opens that dungeon's page
- **The list** — the dungeons right for your level first, then the other dungeons, then the raids (Classic Era 19 dungeons and 7 raids, Burning Crusade Classic 35 and 14, WoW Forever 28 and 4, its new dungeons such as The Hall of Thanes and City of Dalaran among them, and not the raids it has not opened yet). A gold "!" marks one with a quest to pick up before you go that you can take now, a count shows how many of its own quests you have done, and a check marks one you have finished. Search finds a dungeon by its name or by the name of one of its quests, **Only quests this character can take** (on by default) leaves out quests this character can never take, such as the other faction's and other classes', and **Near my level only** keeps just the ones right for your level
- **A dungeon's page** — its levels, group size and the zone of its entrance, **Get Directions** to the entrance, **Prepare for this run**, which lists in chat the quests you can still pick up for it with links and points your arrow at the first (or opens the map there without TomTom), and a line counting what is left to pick up, what is in your log, what is locked and what starts inside, with a bar of its quests done
- **Four parts** — **Unlock first** (quests to do before its locked quests open up), **Pick up before you go**, **Inside** (quests you get in the dungeon) and **Afterwards** (follow-ups you hand in outside). Each quest shows whether you can take it now, have it in your log, have done it or cannot take it yet and why, its level in the color of how hard it is for you, and who gives it and where. A chain of quests is one row that opens to its steps, and quests in a run that share one name are numbered across the whole run, so the first of the five Hidden Enemies quests before Ragefire Chasm reads Hidden Enemies, step 1 of 5. Buttons on each quest set a TomTom arrow to it (or open the map there without TomTom), open its chain in the Chain Guide or open it in the Quest Browser, and a click on the row opens it in the Quest Browser
- **Attunement** — a raid that needs an attunement opens with an **Attunement** part: the quests that lead to it for your character, with the item they give, such as the Drakefire Amulet for Onyxia's Lair, and how many you have done, a chain in it named after the step you are on. Classic Era has them for Onyxia's Lair, Molten Core, Blackwing Lair and Naxxramas, Burning Crusade Classic adds Karazhan, Serpentshrine Cavern, Tempest Keep, The Battle for Mount Hyjal and Black Temple, and WoW Forever has Onyxia's Lair. Those quests also stay on the page of the dungeon where you do them, marked with the raid's name, such as "Onyxia's Lair attunement"
- **Keys** — a dungeon that needs a key AllTheThings' data knows of shows it under its name, with whether you carry it ("Crescent Key: not in your bags") or, for a quest that opens the way such as The Black Morass, whether it is in your quest log or done, and on hover, where the data knows them, where it comes from and the parts of the dungeon it opens, such as Dire Maul's North and West wings, and whether it is only for Heroic difficulty or summons a boss, such as the Brazier of Invocation that summons a hidden boss in Blackrock Spire, Dire Maul, Scholomance and Stratholme. A key that lets you in comes first
- **Bosses** — every page lists its bosses in the game's own encounter order, a boss with the page's quests you have not done that need it, to kill it or loot it, such as Edwin VanCleef for The Defias Brotherhood. Boss names are in English on every client
- **Find a group** — beside Get Directions, it opens the game's Looking For Group window set to that dungeon or raid, with each of its parts the window lists for your level, and searching for groups. It shows while the game's window lists it for your level, outside combat, on Classic Era, Burning Crusade Classic and WoW Forever
- **Your group** — in a group, **Share** and **Share all** hand the quests in your log to your group, one a second, where the game lets that quest be shared, and each quest shows how many of your groupmates have it, for groupmates whose quest progress Everything Quests can read (see Group Quest Features), with their names on hover
- **Plan pickup trip** (WoW Forever, with Shortest Path Forever installed, while there is a quest you can pick up for the dungeon) — plans one journey past a place to pick up each of those quests, nearest first, then to the entrance. Quests that start from an item that drops, or whose place is not known, are left out
- **Reputation and XP** — the page ends with the reputation its quests you have not done yet would earn you and about how much XP they would give you at your level, less for quests well below it as the game reduces them, and none at the level cap. On WoW Forever the XP leaves out quests the XP data does not know yet, which is most quests in its new dungeons
- **A reminder as you enter** — as you enter a dungeon, one line in chat names the quests for it you could still have picked up outside, up to three, with links. The Dungeons and Raids tab turns it off
- **Where it comes from** — which quests belong to which dungeon comes from AllTheThings' quest data, the game's own quest log headings and, for a quest given elsewhere whose objective is inside, such as the paladin quest The Test of Righteousness in the Deadmines, Everything Quests' own objective data, the levels and group sizes from the game's own dungeon list (for WoW Forever's new dungeons, the highest level from its Group Finder), the bosses from the game's own encounter list (in AllTheThings' order where the game's is only alphabetical or not set, as for Burning Crusade Classic's own dungeons and WoW Forever's new ones), the attunements and keys from AllTheThings, the XP from QuestieDB's quest XP data, and the rest from Everything Quests' quest data

### Quest History
An account-wide log of every quest turn-in across every character. Open with `/eqs history` or the History tab in Options, on every version Everything Quests runs on. In the same style as the options window: a page list in the side panel, a window that resizes and maximizes and remembers its size, and Escape to close it. On Classic Era, Burning Crusade Classic and WoW Forever a backfilled quest takes its name from the game where it has one, else from Everything Quests' own quest data, and the type filter and sort use the Quest Browser's groups: dungeon or raid, world event, class, profession and repeatable.

- **Three pages**:
  - **Quests** — a searchable list in two-line rows (character, zone and how long you held the quest), filtered by character, date range or quest type and sorted by date, name or type. Right-click any row to open the Chain Guide on that quest, or, on the Classic versions for a quest in no chain, its Quest Browser page where it has one
  - **Chain Timeline** — every chain you've made progress in, with per-quest dates; click a chain to expand it; a check on a fully completed chain
  - **Stats** — five cards on one page: **Streak** (current and best daily turn-in streaks across the account), **Activity** (a 13-week heatmap of daily turn-ins), **Totals** (gold and XP per character, the biggest single rewards, quests abandoned and the average time a quest spends in your log), **Trends** (quests, XP or gold charted daily or weekly, account-wide or per character, each change against the period before signed rather than colored) and **This Session** (quests, XP, gold, time played, quests per hour and level-ups). It refreshes while it is showing as you turn in quests and earn gold
- **How long you held each quest** — a quest accepted and later turned in shows its held time on its row, and the row tooltip names when you accepted it. Quests you were already carrying when this shipped have no accept time to measure from, so they show nothing rather than a guess. The average prints the number of quests behind it, because it covers only quests accepted since the feature shipped and would otherwise read as a lifetime figure beside lifetime totals. With recording switched off both figures show a dash rather than a zero
- **One-time backfill** — `Populate from past completions` walks the game's record of completed quests and adds them to history as `(before tracking)` entries
- **Async title fill** — Backfilled entries that show as `Quest #12345` are filled in by server lookups: on retail in bursts of ten every 0.3 s, and on WoW Forever one a second, only for quests Everything Quests' own data cannot name. A sweep runs after the queue drains, and `Re-scan names` asks again. Classic Era and TBC cannot ask the server, so there a quest that neither the game nor that data names keeps its number, and the window has no `Re-scan names` button
- **Export** — the page you are on as plain text in a window to copy from, the whole Stats page included
- **Compact storage** — Saved-variables use short field names (`q,t,n,c,z,k,xp,m`) to keep the file small at 5000+ entries
- **Backups** — History is snapshotted on logout so an empty or missing log can be restored automatically
- **Delete a character** — the History tab's **Characters** card lists every character Everything Quests keeps quest history or a Chain Guide record for, with its number of quests and the date of its last dated turn-in, the character you are playing first. **Delete** removes a character's quest history and Chain Guide record, and removes it from the saved backups, after you confirm. It cannot be undone, and if that character logs in again with Quest History recording, it starts over with its past quests undated. The character you are playing cannot be deleted. Use it for a character you deleted or renamed, or, on Classic Era, Burning Crusade Classic and retail, one you moved to another realm
- **The same character listed twice on WoW Forever** — Quest History saved WoW Forever characters under their first name and realm before 2.13.0, and some of those older records are still listed. Log in once with each character you still play, and its older record joins it, as long as its Chain Guide record is still kept and no other record under that first name has the same class and faction. A first-name record still listed after that, such as one for a character you deleted, is safe to delete, unless you used Clear chain cache in the Chain Guide tab, 180 days have passed since that character last logged in before 2.13.0, or another character with that first name, class and faction, even one you deleted, also left one

### Map POI Overlays
Custom quest pins on zone maps. On retail the icon sits in a red ring; on Classic the ring starts off, because a zone there can draw hundreds of pins. Clicks super-track, or set a TomTom waypoint where the game has no super-track, which for a quest in your log then moves on as you finish its objectives, and on WoW Forever the quest you focus gets a TomTom arrow as well, unless you switch that off under `/eqs` > General (on retail you can switch it on there); right-click opens the quest log (on WoW Forever, the quest's Quest Browser page where it has one), or the Quest Browser for a quest you have not picked up.

- **Aggregated tooltips** — hovering lists every quest whose nearest pin is within reach, nearest first, so overlapping pins stop hiding each other. The reach is measured in pin widths, so it stays a constant on-screen distance at any zoom. The tooltip carries the quest level, its objectives and its experience reward
- **Your group on the marker** — for a quest in your own log, the tooltip lists the group members on the quest under the cursor, with their progress (see Group Quest Features)
- **Fixed size at every zoom** — `SetScalingLimits(1, s, s)` collapses Blizzard's zoom lerp to a constant, with a per-map-type factor so continent and world maps draw smaller. A scale slider and a per-quest pin limit live under `/eqs` > Map
- **On Classic** — in-progress pins come from `Data/QuestSpawns_*.lua` and carry objective art rather than a `!`, marking every clustered location a quest can be advanced, with a per-quest minimum separation applied at read time so a low limit still spreads across the zone
- **Turn-in pins on Classic** — a finished quest is placed from `Data/QuestTurnIn_*.lua`, at every map where it can be handed in. That table is authoritative once it knows a quest, because on Classic Era alone 552 quests hand in on a different map from their objective
- **Available quest pins on Classic** — gold `!` markers for quests you can pick up but have not accepted, from `Data/QuestAvailable_*.lua`, gated on level, race, class, prerequisites, reputation, completion and the profession or skill rank a quest needs. Pins merge by location rather than by quest
- **Source names on start and turn-in pins** — the creature or object each of those points belongs to is packed alongside its coordinate, and named from `Data/QuestSources_*.lua`. Creature and object IDs overlap numerically, so the point's *kind* decides which of the two name tables to read; nothing infers it from the ID. A quest that starts from a looted item stores no source, because its dropper could be either
- **Holiday quests follow their season** — a Lunar Festival or Brewfest quest is pinned only while that world event is running, from `Data/QuestHolidays_*.lua`. On by default. The one date that moves each year fails open, so a year the table does not list shows those quests rather than hiding them
- **Filters for a busy map**, all under `/eqs` > Map — leave out dungeon and raid quests (those the game's quest log files under a dungeon or raid, never battleground quests), repeatable quests, profession quests or quests that start from an item (such as one an enemy drops), hide quests below your level using the game's own gray threshold, or hide the ones it colors red for you. That last one is off by default, because a red quest is still worth knowing about if you mean to come back for it

### Minimap Objective Pins
The same objective markers on the minimap, for the zone you are standing in, powered by HereBeDragons-Pins. Classic only, and keyed on `C_Map.GetBestMapForUnit` rather than the open world map. Pins are hover-only so clicks pass through to the minimap underneath, and hovering one also lists the quests on the pins beside it, as on the world map.

Each quest in your log also keeps one marker at the nearest spot its markers would show, such as an objective, or its hand-in once it is finished, from any zone on your continent. Out of the minimap's range, the marker stays on the edge in the direction to go and fades the farther away it is. A **Minimap pin scale** slider sets the size of the pins, and **Fade markers that cover your position** fades the minimap's pins too.

### Everything Quests' Arrow
An on-screen arrow for players who don't use TomTom, on every version. It is off by default, so nothing changes until you pick it. Under `/eqs` > General > Arrow, set **Arrow to use** to **Everything Quests' arrow**. From then on, wherever this README says Everything Quests sets TomTom's arrow, its own arrow is set instead. It points the way with the quest's name (or the dungeon's) and how many yards away it is underneath, and a marker shows where it points on the world map (on Classic Era, Burning Crusade Classic and WoW Forever on the minimap too). When the place is on another continent it names the zone instead of pointing, and when you get within about 10 yards it shows a check mark, then goes. Drag it to move it, right-click it to lock it in place, put it back or clear it, and size it with **Arrow scale**. It hides where the game gives no position, such as inside a dungeon, and during a pet battle. **TomTom** stays the default, and **None** sets no arrow at all. On WoW Forever with Shortest Path Forever installed, **Shortest Path Forever** is in the list too, and Everything Quests then plans a journey there wherever it would set an arrow, even with TomTom installed. A journey you pick in Shortest Path Forever yourself is left alone until you focus a quest or ask Everything Quests for directions. Once it is over, Everything Quests plans the next one when your focused quest moves on, such as when you finish an objective. Whichever arrow you use, **Plan journey** on a quest's right-click menu in the tracker plans a journey to that quest. Without TomTom, the first time in a session you ask for directions (the Chain Guide, Get Directions, the Quest Browser and the Dungeons and Raids guide, and on Classic Era and Burning Crusade Classic a map marker), a line in chat says where to find Everything Quests' own arrow. On WoW Forever, while the Gamepad UI is on, wherever Everything Quests would open the map it leaves that to your controller and says so in chat.

### Quest Browser
Classic only (Classic Era, Burning Crusade Classic and WoW Forever). A search-and-details window over EQ's own generated quest tables, answering the one thing a Classic client cannot: what a quest is before you have ever accepted it.

- **Search** by name substring, by quest ID, or `"quoted"` for a whole-title match. The scan runs against the shipped English titles, because the client can only name a quest it has already seen; the row you see uses the client's own wording where it knows it
- **Details** — quest level, required level, race and class gates, category, every map it starts / has objectives / turns in on, prerequisites (any-of vs all-of), follow-ups, exclusions, breadcrumbs (tagged, with the quests they lead to and the breadcrumbs that lead to a quest), and skill and reputation gates
- **The reason it is unavailable** comes from `AvailableQuests:Explain`, the *same* gate that decides which gold markers are drawn. There is deliberately one implementation — a second copy would let the window and the map disagree while both looked right
- **Clickable throughout** — a location sets a TomTom waypoint there, or opens the world map there without TomTom or when TomTom cannot set it; a prerequisite or follow-up navigates to that quest. References the data cannot describe render as plain text rather than a dead link
- **Reputation** — a Reputation card lists the reputation the quest gives, as the quest data states it, before bonuses such as Diplomacy, and on Burning Crusade Classic the reputation you lose with the Aldor or the Scryers when it gives the other. A quest for one side shows only that side's factions, and a quest both sides can take shows you none of the other side's. On WoW Forever, 732 of the 1,530 quests new to it on the map have the card too, from QuestieDB's WoW Forever data
- **More from the same quest giver** — at the end of the page, a More from list for each of the quest's givers, and for a different finisher, names the other quests that giver offers or takes in on the same map, by level, with a check on the ones you have done and whether they start it, take it in or both. Quests your character can never take, quests not in the game or not released on your version, and givers who only talk to the other faction are left out
- **Who to talk to** — the Starts and Turn in rows name the giver and the finisher. A row is merged per map while a map pin is merged per coordinate, so a row covering several different people names all of them rather than picking one
- **The window** — in the same style as the options window since v2.2.0, the quest list in the side panel and the quest you pick in cards on the right. It resizes and maximizes, remembers its size and closes with Escape. In the list, quests you can pick up now (by the same rules and filters as the map's gold markers) and quests in your log stand out, the others are dimmed, and quests you have done carry a check, and the title bar names your zone while "This zone only" is ticked
- **Get Directions** — points TomTom's arrow at the quest, or opens the map there without TomTom or when TomTom cannot set it: for one in your log at the nearest place of an objective you still need, or at the hand-in once it is ready, with the arrow then following the quest (a quest in your log whose next place is unknown gets no Get Directions); otherwise where it starts or is handed in, on your own map when it can be
- **Quests by Zone** — Zones at the top of the side panel shows a menu of continents, then Dungeon and raid quests, Battlegrounds and Other (your class's quests, profession and world event quests, and a few more such as fishing and cooking quests), and under it the picked entry's zones by level, each with how many of its quests your character has done and a check once that is all of them. A zone's page shows its levels and a bar, then its quests in groups: in your quest log, available to you, not yet (with what each still needs), completed, and not for you. A click opens a quest's page, with Back to the zone. A quest is filed under the zone the game's quest log puts it under, and one the log files under a place with no map of its own, such as a starting area, under the zone where it starts; on WoW Forever, quests new to it are filed where they start, apart from class and profession quests under Other and its battleground quests under Battlegrounds. The count leaves out quests your character can never take, quests a choice you made has closed (the other branch and what follows it), repeatable quests and dailies
- **Entry points** — its own tab in `/eqs`, `/eqs quests [text]`, a Toggle Quest Browser key, or right-clicking a gold available-quest marker
- **Hide from the map** — a box on a quest's page takes its gold marker off your world map and minimap for that character, and "Hidden by you" in the menu above the list shows every quest you hid. Hiding is the map gate's last rule and applies only to the map's own answer, so NPC tooltips and the browser's other lists still show the quest
- **Mark as completed** (since v2.33.0) — for a quest you finished that Everything Quests does not see as done, such as a repeatable or daily quest the game does not record as done, tick Mark as completed on its page or pick it from its card's right-click menu in the Chain Guide. For that character Everything Quests then counts it as done everywhere (the map, the Chain Guide and its progress, the Quest Browser, NPC tooltips, the Dungeons and Raids guide and, on WoW Forever, the tracker's zone progress bar) and the quests after it unlock, as a hand-in would. The mark stays until you untick it, and Quest History is not changed. A marked quest you take again reads as in your log until you hand it in
- **Quests that start where the map has no place** — since v2.28.0 the browser also lists quests you pick up where the map has no spot, such as from someone inside a dungeon or from an item that drops there, like The Glowing Shard from Wailing Caverns, whenever the quest data knows who takes them in. They get no gold marker and no Get Directions until they are in your log, and when you can take one its page says the map has no place for where it starts. Holiday quests among them count as available only while their holiday runs. On WoW Forever its 150 Craftsman's Writs are listed since v2.29.0, each open to any character at its level since v2.34.0. Classic Era's and Burning Crusade Classic's writs come at random from a Sealed Craftsman's Writ and are left out
- **Coverage is not total.** It reads the `names`/`gates` tables (4,140 Era / 6,089 TBC) while the coordinate tables cover a little more, so about 50 Era and 110 TBC quests EQ can mark on the map once they are in your log are not in the browser, most of them Craftsman's Writs and quests the data names no one to take in. WoW Forever's tables are the Era set plus 1,530 Forever quests with a place to start, from AllTheThings, QuestieDB and playing Forever, with a gap of about 50
- `/eqsprobe questbrowser` reports the data, a live query, the player's zone and how the Zones page counts it, one full decoded record, and whether the browser and the map pins agree

### Shareable Quest Links
Shift-click a quest marker on the map, a row or a detail line in the Quest Browser, or a Chain Guide node with a chat box open (retail has no Quest Browser), and the quest drops into chat as `[[18] The Defias Brotherhood (155)]`. On Classic, a reader running Everything Quests sees a colored, clickable link that opens their Quest Browser on that quest.

- **The wire form is plain text on purpose.** The client refuses to send a hyperlink type it does not know, so a custom link arrives empty for every recipient, and the one type it does know cannot name a quest that is not already in your log. Plain text reads correctly with no addon at all and carries the ID, which is what lets a receiver rebuild a real link locally
- **Byte-compatible with the established Classic quest addon's format**, so its users get rich links from Everything Quests and Everything Quests users get rich links from them, with no addon-to-addon channel on either side
- **A click is only taken when a chat box is already open.** Shift-clicking a marker with chat closed still sets a waypoint as before, except on a gold "!", where it opens a menu to hide that marker's quests from the map. All four producers ask the same question, so the behavior cannot drift between two quest lists in the same addon
- **A reference inside somebody else's hyperlink is never rewritten** — an item called `[Bundle (155)]` stays an item
- **Only a quest the Quest Browser can describe is made clickable**, since that is where the click lands. The rest stay readable plain text rather than becoming dead links
- On retail the client's own quest link is preferred, falling back to plain text when the client cannot name the quest

### Group Quest Features
Everything Quests can tell your group what you are doing, and keep track of what they are doing, without anyone typing.

- **Quest announcements** — posts a line to party or raid chat when you accept a quest, finish one of its objectives, hand it in or abandon it. Nothing is sent until you pick a channel under `/eqs` > General > Quest announcements, each kind of line has its own switch, and abandoned quests stay quiet unless you turn them on. **Also print to your own chat** shows what would go out before anyone else sees it. Each line carries the quest the same way a shared quest link does, and anyone else running Everything Quests sees it marked with the Everything Quests logo. On retail, world quests and bonus objectives are not announced as accepted or abandoned just because you passed through their area
- **Hide announcements from other players** — hides the quest updates other people in your group post, including the ones other quest addons send. Your own lines are always shown. Off by default
- **Party quest progress** — shares how far along you are on each quest with group members running it, and keeps what they share with you. It travels as hidden addon messages, so nothing is ever posted to anyone's chat, and it pauses in battlegrounds and in groups larger than 15. On Classic it also reads the progress Questie users share, and asks them for their quest log when you join. In groups of five or fewer it also sends your progress to group members running Questie, so their Questie marks what you still need on its map and adds your progress to its tooltips on the creatures, items and objects your quests need. When you run Questie yourself, Everything Quests leaves that to your own Questie. Both switches are under `/eqs` > General > Party quest progress and are on by default, and both must be on for Questie users to see your quests. Switching sharing off takes back what your group was holding for you, and switching reading off takes it back from Questie users
- **Where your group still needs something** (Classic) — tick **Show where your group still needs something** under `/eqs` > Map, and the world map, and the minimap while its objective pins are on, mark the places where someone in your group still needs something for a quest and you do not, for quests you do not have and for objectives you have already finished. These markers have a blue ring. Hover one to see who needs what, left-click it on the world map to point your arrow there, or right-click it to open the quest in the Quest Browser. It works in groups of five or fewer, with members running Everything Quests or Questie who share their progress. A quest that is ready to hand in, or that only asks for a delivery, gets no marker. Off by default
- **Your group on markers and tooltips** — for the quests in your own quest log. Hover an item and the group members who still need it appear under your own objective, with their counts. Hover an Everything Quests marker on the world map, or on the minimap on Classic, and the group members on that quest are listed in their class color: a kill, loot or object marker lists the members who still need that objective, and any other marker lists everyone on the quest with their progress, or "Ready to turn in" once they have finished. On Classic Era and TBC a mob lists the group members who still need it too, even for an objective you have already finished. At most four members are listed under any one line, and the rest are counted. On retail and WoW Forever, mob tooltips are left to the game, which shows your own quest progress there, and on Forever your group's as well
- **Join group quests automatically** — see Auto-Quest Dialogs below

### Auto-Quest Dialogs
Optional, opt-in handlers for quest gossip and detail screens, under `/eqs` > General > Auto-questing. Auto-accept, auto-turn-in, joining group quests and the battleground decline all default OFF.

- **Auto-accept** — accepts on `QUEST_DETAIL`; picks the first quest it may take from gossip menus and the old multi-quest greeting frame
- **Which quests it takes** — four boxes leave quests for you to accept by hand: escorts (on), gray quests (on), repeatable, daily and weekly quests (off) and PvP quests (off). On Classic Era and Burning Crusade Classic, and on WoW Forever for the quests it shares with Classic Era, the escort box covers every quest the game also offers to the rest of your group when you take it, read from the quest data, which besides escorts includes a hunter's Taming the Beast, some class, holiday, dungeon and battleground quests and, on Burning Crusade Classic, some daily quests. On retail it reads the game's escort tag. On retail and WoW Forever a quest whose accept window flags you for PvP is always left to you, so the game can ask you to confirm it
- **Repeatable hand-ins** — repeatable, daily and weekly quests are left for you to hand in (on by default), so a stack of cloth meant for reputation is not handed in one quest after another
- **Decline quests shared in battlegrounds** — while you are in a battleground, a quest another player shares with you is declined, and a line in your chat names it (off by default)
- **Auto-turn-in** — continues on `QUEST_PROGRESS`, finishes on `QUEST_COMPLETE` *only* when there's at most one reward choice (multi-choice screens are left open so the player picks)
- **Join group quests automatically** — when someone in your group starts an escort or another quest the game asks you to join, Everything Quests answers yes for you and closes the question. It only answers for people actually in your group, holding the pause key pauses it, and it keeps working with Immersion installed
- **Pause gates** — hold the pause key (**Alt** by default, or Shift or Ctrl, or no key at all) and nothing is accepted, handed in, declined or joined for you. Held as you start talking to someone, it keeps that whole conversation in your hands until its windows close. Declining a quest arms a 10-second lockout so the next gossip doesn't immediately re-offer it
- **Immersion is left alone** — Immersion replaces the quest and gossip windows so you can read them, and auto-accept and auto-turn-in would click straight past it. With Immersion installed, Everything Quests stands aside. If you had auto-questing switched on it asks once which you would rather have, and a checkbox under `/eqs` > General changes the answer later. Detection keys on the addon being loaded rather than on its frame being visible, because Immersion deliberately leaves that frame hidden for some events it handles. With Immersion not installed nothing changes at all
- **Insecure-only APIs** — all touchpoints (`C_GossipInfo.*`, `AcceptQuest`, `CompleteQuest`, `GetQuestReward`, `ConfirmAcceptQuest`) are non-protected, so no taint

### Minimap Launcher
LibDataBroker-powered launcher compatible with Titan Panel, Arcana (formerly ChocolateBar), ElvUI's data-broker bar, and any other LibDataBroker display.

| Click | Action |
|---|---|
| **Left-click** | Open the Blizzard quest log |
| **Shift+Left-click** | Open the Chain Guide |
| **Right-click** | Open Options |
| **Drag** | Reposition around the minimap |

---

## Slash Commands

| Command | Action |
|---|---|
| `/eqs` | Toggle Options |
| `/everythingquests` | Toggle Options (alias) |
| `/eqs chain` | Toggle the Chain Guide window |
| `/eqs quests [text]` | Open the Quest Browser, optionally with a search. Classic Era, TBC and WoW Forever only |
| `/eqs dungeons` | Toggle the Dungeons and Raids guide (also `/eqs raids`). Classic Era, TBC and WoW Forever only |
| `/eqs history` | Toggle the Quest History window |
| `/eqs about` | Open Options on the About tab |
| `/eqs session` | Show a recap of your current play session (quests, XP, gold, time) |
| `/eqs whatsnew` | Show What's New: the updates for your version of the game you have not read yet (up to the six newest), with all their notes, or else the latest one (also `/eqs changes`) |
| `/eqs whatsnew chat` | Print the What's New link in your chat window instead of opening the popup |
| `/eqs discover [zone]` | Print quest-line discovery info for the current zone (optional hint) |
| `/eqsprobe [section]` | Print what EQ found on the running client (also `/eqs flavorprobe`). Ships on every flavor |

On Classic Era, Burning Crusade Classic and WoW Forever the discover command says it is not available, since retail's quest line source is not loaded there. `/eqs quests` is the reverse: it is Classic-only, because retail already opens any quest in Blizzard's own quest log, and says so on retail.

Tracker settings have their own panel and commands — see `/eqot` and `/eqot status`.

### Developer diagnostics

| Command | Action |
|---|---|
| `/eqs scenario` | Dump current scenario/instance API returns |
| `/eqs questobj` | Dump every watched quest's objectives, including fallback sources for empty objective lists |
| `/eqs questzone` | Dump every quest's header, on-map state and zone IDs, to diagnose "only current zone" filtering |
| `/eqs autopopup` | Probe the auto-quest popup API surface (`GetNumAutoQuestPopUps` etc.) |
| `/eqs wqdebug` | Dump every data source the World Quests code consults |
| `/eqs dir` | Diagnose "Get Directions": every waypoint coordinate source for the super-tracked quest, in yards, plus the one the resolver picks |
| `/eqs chaindump` | Dump the loaded Chain Guide categories and chains |
| `/eqs campdump` | Dump Blizzard's campaign data as EQ reads it, with quest IDs per chapter |
| `/eqs campfind [filter]` | Find a campaign by ID or name, with no filter to list them all. Prints a paste-ready `_Index.lua` line for anything unregistered |
| `/eqs zonedump [zone]` | Dump the zone-progress routing table and its live counts |
| `/eqs profile [show \| reset \| mem on \| mem off \| memhog \| auto on \| auto off \| auto list]` | Built-in profiler with hot-path auto-instrument |

These are mostly retail tools. On Classic Era, Burning Crusade Classic and WoW Forever, `/eqs profile`, `/eqs wqdebug`, `/eqs campdump`, `/eqs campfind` and `/eqs zonedump` say they are not available. The rest print what the client has, often that an API is unavailable.

`/eqsprobe` sections: `media`, `map`, `poi`, `pins`, `minimap`, `distance`, `available`, `questbrowser`, `chainguide`, `group`, `mappoi`, `flare`, `quest`, `port`, `tooltip`, `xp`, `events`, `ui`, `misc`. No argument runs all except `tooltip`, `mappoi`, `flare` and `xp`, each of which needs something set up first — and `flare` and `xp` both mutate state, so `/reload` after using `flare`.

---

## Keybindings

Bindable in the game's Key Bindings settings, under the **Everything Quests** heading:

| Action | Default |
|---|---|
| Toggle Options | (unbound) |
| Toggle Chain Guide | (unbound) |
| Toggle Quest Browser (Classic Era, TBC and WoW Forever) | (unbound) |
| Toggle Dungeons and Raids (Classic Era, TBC and WoW Forever) | (unbound) |
| Target nearest quest mob (Classic Era, TBC and WoW Forever) | (unbound) |

---

## Options

The options window shares EQ Objective Tracker's look: a sidebar of tabs, settings grouped into cards with their descriptions in tooltips, some settings dimmed while the setting they depend on is off or the addon they need is missing, and Reset all settings, Clear chain cache and Wipe history, which cannot be undone, in red at the bottom of their tabs. The search box at the top of the sidebar finds a setting or card by name on any tab, and a result takes you to it. You can drag the window partly past the left, right and bottom edges of the screen, and it opens at the left edge again after a reload.

| Tab | Settings |
|---|---|
| **General** | Auto-accept / auto-turn-in / join group quests, which quests they leave to you, declining quests shared in battlegrounds and the pause key, the Immersion hand-off (when Immersion is installed), a warning when you skip a breadcrumb quest and one before you accept a quest that would close one (Classic), show / hide minimap button, options window scale, update notice style, **quest announcements**, **party quest progress**, Use Blizzard's quest tracker, Open Tracker Settings, the arrow for the focused quest (retail and WoW Forever) and the tracker icons, which arrow to use (TomTom, Everything Quests' own, Shortest Path Forever on WoW Forever when it is installed, or none) and its scale, profile management, reset to defaults |
| **Map** | World-map quest pins, pin scale, objective pins per quest, pin rings, markers for tracked quests only, fading markers under your position, minimap objective pins with their edge markers and pin scale (Classic), quests you can pick up with their level and holiday filters (Classic), dungeon / repeatable / profession / item-started quest filters (Classic), **coordinates**, quest progress on tooltips, an NPC's quests on its tooltip (Classic), the skull for the target key (Classic), markers where your group still needs something (Classic), **quest icons on nameplates** with their kill and loot icons, elite and boss marker, position, size and offsets |
| **World Quests** | Master switch, world map pins, zone quest list and its sort order, per-reward filters (each icon inside its colored ring), per-faction filters by expansion, pin scale |
| **Chain Guide** | Open on login, window scale, unrouted questlines (retail), the tracked chain on the world map, cross-character chain cache stats and reset, prune stale entries |
| **Quest Browser** | Open Quest Browser (Classic Era, TBC and WoW Forever) |
| **Dungeons and Raids** | Open the dungeon guide, the reminder of quests you missed as you enter a dungeon, and only quests this character can take (Classic Era, TBC and WoW Forever) |
| **History** | Record completed quests, maximum entries kept, backfill from past completions, re-scan missing names (retail and WoW Forever), restore from backup, delete one character's records, wipe history |
| **About** | Version, what Everything Quests does on your version of the game, commands, the video tutorial, my other addons, credits, links, and the changelog of recent versions |

The window opens where you last dragged it, on every character, and **Reset all settings** puts it back at the left edge. Each version of the game lists only the tabs it loads, so on Classic Era, Burning Crusade Classic and WoW Forever General, Map, Chain Guide, Quest Browser, Dungeons and Raids, History and About appear. Inside a tab, every section gates on the subsystem it drives rather than on a flavor check. Tracker and appearance settings live in EQ Objective Tracker's own panel — the Open Tracker Settings button on the General tab opens it, or type `/eqot`.

---

## Installation

### From CurseForge
1. Install via the [CurseForge app](https://www.curseforge.com/) or download manually
2. **EQ Objective Tracker is pulled down automatically** as a required dependency

### Manual Install
1. Download the latest release from the [Releases](https://github.com/wheelbarrel00/EverythingQuests/releases) page
2. Download **[EQ Objective Tracker](https://github.com/wheelbarrel00/EQObjectiveTracker/releases)** as well — Everything Quests will not load without it
3. Extract both folders into your client's AddOns directory, for example:
   ```
   World of Warcraft/_retail_/Interface/AddOns/
   World of Warcraft/_classic_era_/Interface/AddOns/
   World of Warcraft/_anniversary_/Interface/AddOns/
   World of Warcraft/_forever_/Interface/AddOns/
   ```
   The last two are Burning Crusade Classic and WoW Forever
4. Restart WoW or type `/reload` if already in-game
5. Enable **Everything Quests** and **EQ Objective Tracker** at the character select screen

---

## Dependencies

**Required:** **[EQ Objective Tracker](https://www.curseforge.com/wow/addons/eq-objective-tracker)** — provides the objective tracker. Addon managers install it automatically; a manual install needs both folders. All other libraries are bundled.

**Optional:**
- **[TomTom](https://www.curseforge.com/wow/addons/tomtom)** — recommended on retail and WoW Forever for the Chain Guide and the arrow for the quest you focus, and on Classic Era and Burning Crusade Classic, which have no built-in waypoint system, the way to get an arrow when you click a quest, a Chain Guide card or an objective marker, unless you pick Everything Quests' own arrow under `/eqs` > General > Arrow. On WoW Forever a marker click uses the game's own super-tracking, and with TomTom installed the quest you focus also gets TomTom's arrow (with EQ Objective Tracker 1.27.0 or later), unless you switch that off under `/eqs` > General. TomTom also serves the Quest Browser's location links there
- [TitanClassic](https://www.curseforge.com/wow/addons/titan-panel-classic), Arcana (formerly ChocolateBar), or [ElvUI](https://www.tukui.org/) — display the minimap button on a data-broker bar instead of around the minimap
- **[ElvUI](https://www.tukui.org/)** — ElvUI ships its own nameplate quest icons. When detected, EQ's version defaults off and a one-time dialog asks which to use; choose either, and your pick is remembered. No conflict either way
- **EllesmereUI** (retail and WoW Forever) — its nameplates show quest icons of their own, so EQ's version defaults off while they are loaded and the same one-time dialog asks which to use. With EQ's icons on, they sit beside EllesmereUI's own health bar

### Bundled Libraries

LibStub, CallbackHandler-1.0, AceDB-3.0, AceComm-3.0 with ChatThrottleLib, AceEvent-3.0, AceTimer-3.0, LibSharedMedia-3.0, LibDataBroker-1.1, LibDBIcon-1.0, LibMapPinHandler, HereBeDragons-2.0 / HereBeDragons-Pins-2.0, and EverythingUI-1.0, the settings window, prompts and menus shared with EQ Objective Tracker.

HereBeDragons-Pins is listed by the three Classic TOCs only (retail lists HereBeDragons-2.0 alone, for Everything Quests' arrow). HBD-Pins calls `WorldMapFrame:AddDataProvider` at file scope on the real map canvas, which is precisely what LibMapPinHandler's shadow canvas exists to keep EQ away from on retail, where the AreaPOI taint crash is live. Retail safety rests on the file not being listed, not on `LibStub` returning nil.

---

## Technical Details

| Metric | Value |
|---|---|
| Interface version | 120107, 120200 (Midnight 12.1.7 and 12.2.0), 20506 (Burning Crusade Classic 2.5), 16001 and 16002 (WoW Forever 1.60.1 and 1.60.2) and 11509 (Classic Era 1.15) |
| SavedVariables | `EverythingQuestsDB` (account), `EverythingQuestsCharDB` (character), `EverythingQuestsChainCache` (account), `EverythingQuestsHistory` (account), `EverythingQuestsHistoryBackups` (account) |
| API compliance | No protected actions and no taint. Auto-accept, auto-turn-in and joining group quests are opt-in and use insecure-only APIs (`C_GossipInfo`, `AcceptQuest`, `CompleteQuest`, `GetQuestReward`, `ConfirmAcceptQuest`, `DeclineQuest`); a key of your choice pauses them. Chat announcements stay off until you choose a channel, and party quest progress travels as hidden addon messages |

### Architecture
```
EverythingQuests/
├── EverythingQuests.toc              # Retail manifest, module load order
├── EverythingQuests_Vanilla.toc      # Classic Era manifest, omissions declared inline
├── EverythingQuests_TBC.toc          # Burning Crusade Classic manifest, same shape
├── EverythingQuests_Camelot.toc      # WoW Forever manifest, the Classic Era file set
│                                     #   with Forever's own data files
├── Bindings.xml                      # Keybinding declarations
├── Core/                             # Init, Compat, DB, Events, Profiler, Cache, Util,
│                                     #   Media, Dialog, QuestRewards, Changelog, FlavorProbe
├── Locales/                          # enUS plus the bundled translations (generated)
├── Libs/                             # Bundled libraries
├── Modules/
│   ├── Minimap/                      # LibDataBroker launcher + Classic objective pins
│   ├── Nameplates/                   # Nameplate quest icons (QuestIcons.lua)
│   ├── WorldQuests/                  # World/zone map pins, docked panel
│   ├── ChainGuide/                   # Chain browser window, campaign source and
│   │                                 #   the Classic chain builder
│   ├── MapPOI/                       # Quest POI overlays, Classic spawn markers,
│   │                                 #   available-quest pins, the holiday season gate
│   ├── QuestBrowser/                 # Classic quest lookup window (Data + Frame)
│   ├── Dungeons/                     # Classic Dungeons and Raids guide (Data + Frame)
│   ├── Tooltips/                     # Quest progress on item and unit tooltips, and an NPC's quests
│   ├── History/                      # Quest History (Recorder + Frame + Session)
│   ├── Group/                        # Party quest progress over hidden addon messages
│   ├── Announce.lua                  # Quest announcements in party and raid chat
│   ├── MapCoords.lua                 # Coordinates on the world map and minimap
│   ├── EQArrow.lua                   # Everything Quests' own on-screen arrow
│   ├── QuestArrow.lua                # Shared waypoint slot (TomTom or EQ's own arrow)
│   ├── QuestAuto.lua                 # Auto-accept / auto-turn-in handlers, joining
│   │                                 #   group quests, and standing aside for Immersion
│   ├── QuestDistance.lua             # Yards to each quest and the zones its next step is in, for the tracker
│   ├── QuestLink.lua                 # Shareable quest links in chat
│   ├── QuestTarget.lua               # The key that targets the nearest quest mob (Classic)
│   ├── TrackerBridge.lua             # Puts EQ's icons and menu entry onto
│   │                                 #   EQ Objective Tracker via its public API
│   └── WhatsNew.lua                  # What's New, the updates you have not read
├── Data/
│   ├── QuestChains/                  # Hand-authored Midnight chain data
│   ├── QuestCoords_*.lua             # Generated: questID -> single waypoint
│   ├── QuestSpawns_*.lua             # Generated: questID -> every objective location
│   ├── QuestNPCs_*.lua               # Generated: questID -> creatures that advance it, and on Classic Era and TBC the dungeon boss list
│   ├── QuestTurnIn_*.lua             # Generated: questID -> every hand-in location
│   ├── QuestAvailable_*.lua          # Generated: where a quest starts, plus its gates
│   ├── QuestCategory_*.lua           # Generated: dungeon / repeatable / class / profession, and the quest log zone each quest is filed under
│   ├── QuestHolidays_*.lua           # Generated: questID -> its world event
│   ├── Dungeons_*.lua                # Generated: each dungeon and raid, its levels,
│   │                                 #   entrance and quests in the order you do them
│   ├── SkillNames_*.lua              # Generated: skill names in every client
│   │                                 #   language, for the profession gate
│   └── QuestSources_*.lua            # Generated: creature and object names for the
│                                     #   points that start and finish a quest
│                                     #   Each has a _Classic, a _TBC and a _Forever
│                                     #   variant, except QuestHolidays and SkillNames,
│                                     #   which Forever shares with Classic Era. A TOC lists exactly
│                                     #   one set; they define the same globals
├── tools/                            # TOC and locale-format gates, plus their own
│                                     #   self-tests, and the quest data generators
└── Options/                          # General, Map, World Quests, Chain Guide,
                                      #   Quest Browser, Dungeons and Raids, History,
                                      #   About tabs
```

Modules register into Core subsystems at load time and listen for events through a shared callback dispatcher, so multiple modules can safely react to the same WoW event without stepping on each other. `Core/Events.lua` wraps `RegisterEvent` in a `pcall` and records refused event names, because `RegisterEvent` raises rather than no-ops on an event the client does not know — several events EQ uses do exactly that on Classic Era and TBC. `Core/Dialog.lua` hands every EQ-defined dialog to EverythingUI's own prompt frame instead of Blizzard's `StaticPopupDialogs`, so EQ can't taint Blizzard's shared Quit/Logout popups.

`Core/Compat.lua` is the capability layer. It defines exactly two `ns.Has` flags, because a flag is only legitimate where existence and behavior agree — many quest APIs are present on Classic and return nothing, so their gate is the TOC rather than a runtime check.

`Modules/TrackerBridge.lua` is the seam to EQ Objective Tracker. It reaches the tracker only through that addon's documented API and guards every call, so a mismatched version degrades quietly instead of erroring.

### The TOC gate

`tools/check_toc.py` runs in CI before packaging and enforces that every authored file is listed by a TOC, that a flavor TOC lists everything the retail TOC lists, and that the `## Version:` line agrees across every TOC on disk. Holes are declared, never waived:

- `# check-toc: omit <path>` — a legitimate omission from a flavor TOC. A stale directive is an error
- `# check-toc: flavor-only <path>` — a file no retail TOC lists. Must be declared in the retail TOC, which is the declaration of record
- `# check-toc: scaffold` — exempts a whole TOC, and still reports the size of the gap on every run

`tools/test_check_toc.py` is its self-test.

---

## Localization

Everything Quests ships bundled translations — on a matching game client the interface displays in that language automatically, and anything untranslated falls back to English:

- **French (frFR)** — by **Zox**
- **Russian (ruRU)** — by **Malevi4**
- **Korean (koKR)** — by **labrie75**
- **Simplified Chinese (zhCN)** — by **Keriaovo**
- **Traditional Chinese (zhTW)** — by **BNS333**
- **German (deDE)** — by **Stonetwist**

Translations for Everything Quests, EQ Objective Tracker, Cooldown Master and Everything Delves are maintained together in **[EverythingLocales](https://github.com/wheelbarrel00/EverythingLocales)**. The `Locales/` files in this repo are generated from it, so translation pull requests belong there rather than here. Contributions for more languages are very welcome.

---

## Contributing

Contributions are welcome! If you'd like to help:

1. **Fork** the repo
2. **Create a branch** for your feature (`git checkout -b feature/my-feature`)
3. **Commit** your changes (`git commit -m "Add my feature"`)
4. **Push** to your branch (`git push origin feature/my-feature`)
5. Open a **Pull Request**

Translations are the exception — those go to [EverythingLocales](https://github.com/wheelbarrel00/EverythingLocales), which feeds all four addons.

### Reporting Bugs

Please use the [GitHub Issues](https://github.com/wheelbarrel00/EverythingQuests/issues) tab. Include:
- Your WoW client version and region
- Steps to reproduce
- Any error messages from `/console scriptErrors 1`
- Screenshot if applicable
- For anything involving the tracker, the output of `/eqot status`
- On Classic Era, Burning Crusade Classic or WoW Forever, the output of `/eqsprobe`

---

## Roadmap

- [ ] Mists of Pandaria Classic, which needs its own generated dataset exactly as Burning Crusade Classic did
- [ ] Keep growing the WoW Forever quest data as more of Forever is played, and check the Mulgore and Eastern Plaguelands markers in game
- [ ] Close the gap on the Classic Era objectives that still have no marker, which need hand-authored corrections because the upstream data has no location for them at all
- [ ] Full chain coverage beyond Midnight (TWW, Dragonflight, older expansions)
- [ ] WoWInterface and Wago publishing

---

## License

This project is licensed under the [MIT License](LICENSE), except the quest data and quest XP figures taken from QuestieDB, whose license notice ships in `Data/QuestieDB LICENSE.txt`.

---

## Acknowledgments

- Built by Wheelbarrel00
- Packaged and deployed with **[BigWigsMods/packager](https://github.com/BigWigsMods/packager)**
- Minimap button powered by **[LibDBIcon](https://www.curseforge.com/wow/addons/libdbicon-1-0)** and **[LibDataBroker](https://www.curseforge.com/wow/addons/libdatabroker-1-1)**
- Fonts and textures shared with other addons through **[LibSharedMedia](https://www.curseforge.com/wow/addons/libsharedmedia-3-0)**
- Minimap pin placement powered by **[HereBeDragons](https://www.curseforge.com/wow/addons/herebedragons)**
- The options window's font is **[Barlow](https://github.com/jpt/barlow)**, used under the SIL Open Font License (its notice ships in `Libs/EverythingUI/Media/Fonts/OFL.txt`)
- WoW Forever quest data, objective places, which quests belong to which dungeon or raid, which quests are breadcrumbs, offered only within a range of levels, ended or gone from the game on Classic Era, Burning Crusade Classic and WoW Forever, the Dungeons and Raids guide's attunements, keys and boss order, and most of Burning Crusade Classic's dailies, from **[AllTheThings](https://github.com/ATTWoWAddon/AllTheThings)**, used under the MIT License (its notice ships in `Data/AllTheThings MIT LICENSE.txt`)
- Quest corrections, WoW Forever quest locations, reputation and quest XP from **[QuestieDB](https://github.com/Questie/QuestieDB)** (its license notice ships in `Data/QuestieDB LICENSE.txt`)
- WoW API references from **[Warcraft Wiki](https://warcraft.wiki.gg)**

---

<p align="center">
  <sub>Made for the Midnight expansion · 2026</sub>
</p>
