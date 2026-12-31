local _, ns = ...

ns.Changelog = {
    {
        version = "2.43.0", date = "2026-12-31",
        sections = {
            { head = "New Features", items = {
                { "Skyborne-only quests. 33 quests only the Skyborne can take are no longer marked for characters of other races. Among them are the welcome quests in Stormwind, Orgrimmar, Alterac Mountains and Mulgore, the riding quests on Zephras Isle and the Skyborne's own class quests. Those characters also no longer find them in the Chain Guide, the zone progress bar or the Quest Browser's \"Available to you\" list. The Quest Browser now names High Order Skyborne, Windshaper Skyborne or both on each of these quests, and on quests the Skyborne share with only some other races.", forever = true },
                { "Class quests for Skyborne characters. Skyborne druids now see the quests for Aquatic Form and for curing poison. High Order mages see Mirror Lake in Stormwind and the quests for the Manaweave Robe and the Astral Knot Garment, and Windshaper shamans see With Wind Beneath Your Wings, which Troll shamans now see too. Windshaper characters of any class also see Compendium of the Fallen. All of these were hidden from the Skyborne before.", forever = true },
            } },
            { head = "Improvements", items = {
                { "Call of Fire for Windshaper shamans. The quest that sends them to Zephras Isle is now marked in Orgrimmar, Durotar and Mulgore too, not only in Thunder Bluff.", forever = true },
                { "New quests. Field of Honor: Week 8 and A Winter Veil Gift are now in Everything Quests. The gift is under the tree in Ironforge and Orgrimmar from December 25 to January 2. In Feralas, the Brawl at the Maul quest that starts from Razza's Heart now has a marker too. Without the four quests from the beta listed below, WoW Forever now has 1,721 quests of its own in Everything Quests, 1,530 of them on the map.", forever = true },
                { "Enchanted Thorium Platemail. Its three volumes are back on Dire Maul's page in the Dungeons and Raids guide, as the quest data now lists them for WoW Forever.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "Quests from the beta. Hearts of the Lost, Accessories of the Lost, Sentiments of the Lost and Of Mice and Milk were removed after the WoW Forever beta. They are no longer marked, and the Quest Browser says they are not in the game. Thanks to synthosomatic for the report.", forever = true },
                { "Lifted by Legacy and Wake Memories. Each race has one of these two quests, but Undead characters saw both, and so did Night Elves. Undead characters now see only Wake Memories, and Night Elves only Lifted by Legacy.", forever = true },
                { "Dawn's Gambit. On Classic Era and WoW Forever, it is now marked once you have finished Leonid Barthalomew. Before, it waited for Betina Bigglezink.", classic = true },
            } },
            { head = "Known Issues", items = {
                { "A few quests, such as Defending the Dead and Stronger than Steel, are marked for every race of their faction, though the quest data suggests some of those races cannot take them.", forever = true },
            } },
        },
    },
    {
        version = "2.42.0", date = "2026-12-28",
        sections = {
            { head = "New Features", items = {
                { "Hide quests that start from an item. Tick Quests that start from an item, under Hide these quests on the map in the Map tab, and the gold markers for quests that start from an item, such as one an enemy drops, leave your world map and minimap. A quest that an NPC or an object also gives keeps its marker at that giver. The hidden quests also leave the Quest Browser's list while the menu above it is set to \"Available to you\", and a search under \"All quests\" still finds them. It is off by default. Requested by Metafuel.", classic = true },
            } },
        },
    },
    {
        version = "2.41.0", date = "2026-12-26",
        sections = {
            { head = "New Features", items = {
                { "See where your group still needs something. Tick Show where your group still needs something in the Map tab, and the world map and minimap mark the places where someone in your group still needs something for a quest and you do not, for quests you do not have and for objectives you have already finished. These markers have a blue ring. Hover one to see who needs what, left-click it on the world map to point your arrow there, or right-click it to open the quest in the Quest Browser. It works in groups of five or fewer, with members running Everything Quests or Questie who share their progress, and is off by default.", classic = true },
                { "Journeys in Shortest Path Forever. With Shortest Path Forever installed, you can pick it under Arrow to use in the General tab, even with TomTom installed. Everything Quests then plans a journey there wherever it would set an arrow. A journey you pick in Shortest Path Forever yourself is left alone until you focus a quest or ask Everything Quests for directions. Once it is over, Everything Quests plans the next one when your focused quest moves on, such as when you finish an objective. Whichever arrow you use, a quest's right-click menu in EQ Objective Tracker has a Plan journey row.", forever = true },
                { "Plan a pickup trip. With Shortest Path Forever installed, a dungeon's page in the Dungeons and Raids guide has a Plan pickup trip button while there is a quest you can pick up for it. It plans one journey past a place to pick up each of those quests, nearest first, then to the entrance. Quests that start from an item that drops, or whose place is not known, are left out.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "Journeys that started over. With Shortest Path Forever installed and TomTom not, a journey to the quest you focus could end and start over again and again as you walked. The journey now keeps going, and the quest stays focused in EQ Objective Tracker.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "A group member's quest that is ready to hand in, or that only asks for a delivery, gets no marker for your group.", classic = true },
                { "A group member's quest marks at most 20 places on a map, whatever Objective pins per quest is set to.", classic = true },
                { "A place to explore can keep its marker for your group after that member has been there, while the quest still needs something else.", classic = true },
            } },
        },
    },
    {
        version = "2.40.0", date = "2026-12-25",
        sections = {
            { head = "New Features", items = {
                { "The way into WoW Forever's own dungeons. 57 quests with something to do inside the Ruins of Lordaeron, The Drowned City, Blackmaw Hold, Alcaz Prison, Hyjal Summit and WoW Forever's other new dungeons and raids had no objective marker. They now mark the dungeon's entrance on the map and minimap, A Frightened Request, Important Heirlooms and The Grave Knight among them. 12 quests you hand in inside one of them, such as The Man in the Iron Chains and Opportunistic Education, mark the entrance once they are ready to turn in.", forever = true },
            } },
            { head = "Improvements", items = {
                { "Directions to four more dungeons. The Dungeons and Raids guide now has the entrance of The Hall of Thanes, Krol'dok Stronghold, Alcaz Prison and Blackmaw Hold.", forever = true },
                { "Honorable Mentions. This level 60 quest in Mount Hyjal is now marked at Aisarra Nightmeadow once you have finished Friendly Advice. WoW Forever now has 1,723 quests of its own in Everything Quests, 1,531 of them on the map.", forever = true },
                { "A second giver for Call of Fire. The Skyborne shaman quest on Zephras Isle is now also marked at Aarnor Galestrike.", forever = true },
                { "What \"nearest\" means for the target key. The tooltip of Mark the target with a skull, in the Map tab, now says that Target nearest quest mob goes by Everything Quests' quest data, not by where creatures stand right now.", classic = true },
            } },
            { head = "Bug Fixes", items = {
                { "Quests for the Guardians of Hyjal. Friendly Advice, Skill Issue, A Useful Concoction, Choice Ammunition and Dust to Dust in Mount Hyjal are no longer marked while you are below Friendly with the Guardians of Hyjal. Friendly Advice also waits until you have finished Skill Issue.", forever = true },
                { "Brought to Heel. This Blasted Lands quest was marked only for hunters and druids. It is now marked for every class.", forever = true },
                { "Horde shaman quests the Skyborne cannot take. Skyborne shamans of the Horde no longer see Mulgore's Call of Earth quests, or the Call of Fire quests that belong to orcs, tauren and trolls. They have quests of their own for both on Zephras Isle.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "Until the Guardians of Hyjal appear in your reputation list, their quests are still marked.", forever = true },
                { "Skill Issue needs 300 skill in Blacksmithing, Leatherworking or Tailoring to hand in, which Everything Quests cannot check yet, so it is marked for characters without it too.", forever = true },
                { "Honorable Mentions has no objective or hand-in marker yet.", forever = true },
                { "The Call of Fire quest that sends Skyborne shamans from Thunder Bluff to Zephras Isle is also marked for the Horde's other shamans, who cannot take it.", forever = true },
            } },
        },
    },
    {
        version = "2.39.0", date = "2026-12-24",
        sections = {
            { head = "New Features", items = {
                { "The tracker's current zone filter knows where your quests are. With EQ Objective Tracker 2.41.0 or later and its Show only quests in current zone box ticked, the tracker also shows quests with something left to do in the zone you are in and finished quests you turn in there. Until now it could only show the quests your log lists under that zone, so a Westfall quest whose hand-in is in Stormwind disappeared once you got there. A dungeon quest counts in the zone its entrance is in, and a quest Everything Quests cannot place shows only under its own zone. EQ Objective Tracker's To-Do Mode counts and its Current zone first order use this too.", sub = "QuestDistance" },
                { "More WoW Forever quests. Field of Honor: Week 7 in Tanaris, First One's Free in Winterspring and the library book A Ludite's Guide to Caring for Your Demonic Pet in the Swamp of Sorrows are now marked where you pick them up. Hyjal Summit's page in the Dungeons and Raids guide lists The Darkness Below between The Gods of the Summit and The Wild King Must Die. WoW Forever now has 1,722 quests of its own in Everything Quests, 1,530 of them on the map.", forever = true },
            } },
            { head = "Improvements", items = {
                { "More hand-in markers. Friendly Advice, Skill Issue, A Useful Concoction, Choice Ammunition and Dust to Dust in Mount Hyjal, and Secret of the Barrow Deeps in Winterspring, now show where you hand them in.", forever = true },
                { "Closer objective markers. Rift Away now marks the machine itself, in Tirisfal Glades and in Westfall, and shows both as places to hand it in. The Legashi Threat, Master Feardred, Ley of the Land and Seals of the Sin'dorei in Azshara, and Brought to Heel in the Blasted Lands, mark far fewer places, closer to where you complete them. The rogue quests The Horn of Xelthos, The Eye of Bhossca and The Talisman of Kazdor now mark the entrance of the dungeon they send you into, and the Dungeons and Raids guide lists them on that dungeon's page.", forever = true },
                { "More objective markers on Burning Crusade Classic. The first errand of the Horde shaman quest Call of Water, for Brine in the Barrens, and Ethereum Secrets and Stasis Chambers of Bash'ir in Outland, now show where you complete them.", era = true },
            } },
            { head = "Bug Fixes", items = {
                { "Quests that start from an item only another quest lets you find. On Classic Era and WoW Forever, Parts of the Swarm, The Befouled Element, Guarding Secrets and Allegiance to the Old Gods were marked before you could get the item that starts them. They are now marked once you have taken the quest that lets you find it, such as Moktar Krin's The Swarm Grows in Thousand Needles for Parts of the Swarm. The Quest Browser shows that quest on the page, and the Chain Guide joins the two.", classic = true },
                { "Quests offered only once you have taken another. Warlord's Command in the Badlands is now marked once you have taken Blood and Thunder, The Windshapers and The High Order on Zephras Isle once you have taken Welcome to Shen'dar Village, and Sin'dorei Tome of Summoning in Azshara once you have taken An Explosive Gambit. The Dungeons and Raids guide lists Blood and Thunder first in the Horde's attunement for Onyxia's Lair.", forever = true },
                { "The Key to Scholomance. On Classic Era and WoW Forever, the Horde quest is now marked at Apothecary Dithers at the Bulwark, who gives it and takes it, instead of at High Executor Derrington.", classic = true },
                { "Kibler's Exotic Pets. On Classic Era and WoW Forever, it now marks the entrance to Blackrock Spire.", classic = true },
                { "Silithus quests WoW Forever does not have. 16 more Silithus quests, such as the Abyssal Council's Abyssal Contacts and Lords of the Council and the four about Silithyst, are no longer marked, as AllTheThings lists them as not in WoW Forever.", forever = true },
                { "Quests both factions can take. Skill Issue and A Useful Concoction in Mount Hyjal were marked only for the Horde, and the second Secret of the Barrow Deeps in Winterspring only for the Alliance. They are now marked for both.", forever = true },
                { "Timbermaw Hold's newer quests. 19 quests in Azshara and Felwood, such as Report to Rageroar and Master Feardred, are no longer marked while you are below Neutral with Timbermaw Hold.", forever = true },
                { "Barkskin Burrow's later quests. Shatter the Stonewatchers, Deeproar Down, Mystic Mix and the second Water of Hyjal are now marked once you are Friendly with Barkskin Burrow, instead of Neutral.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "Until Timbermaw Hold or Barkskin Burrow appears in your reputation list, its quests are still marked.", forever = true },
                { "The Silithus quests above read in the Quest Browser as no longer in the game. If WoW Forever adds them later, they will come back with a data update.", forever = true },
                { "First One's Free has no hand-in marker yet.", forever = true },
                { "Rift Away's marker in Westfall shows the skull for a creature to kill, though you use a machine there.", forever = true },
            } },
        },
    },
    {
        version = "2.38.0", date = "2026-12-20",
        sections = {
            { head = "New Features", items = {
                { "Target nearest quest mob. A new key in the game's Key Bindings, under Everything Quests, targets the nearest creature you still need to kill, loot or buy something from for a quest in your log. Everything Quests keeps a list of up to six such creatures across your quests, nearest first by where they appear in its quest data, and brings it up to date as your quests change and as you move. Inside a dungeon or raid, where the game gives no position, its own quests come first. In combat the key uses the list from before the fight. When none of them is near, \"No quest mob nearby\" shows in the red error text and your previous target is kept. A box on the Map tab's new Target nearest quest mob card also puts a skull over the creature the key targets, when you can attack it. The box is off by default, and in a raid only the leader or an assistant can mark.", classic = true },
                { "Chain steps after quest titles. With EQ Objective Tracker 2.40.0 or later and its Show chain progress after quest titles box ticked, a quest in one of the Chain Guide's chains shows its step and the number of steps in the chain's longest path after its title, such as (2/8). Quests you can do side by side share a step. Breadcrumb quests, repeatable steps at the end of a chain and steps your character can no longer take are not counted and show no step. Requested by Vrgasek.", classic = true },
            } },
            { head = "Improvements", items = {
                { "Ready for WoW Forever 1.60.2. The WoW Forever TOC now also lists the upcoming 1.60.2 patch, so Everything Quests does not show as out of date when it arrives.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "The target key ranks creatures by where they appear in Everything Quests' quest data, not where they stand, so a creature right beside you can be passed over for one whose places in the data are nearer. Only the six nearest creatures across your quests are in the list, and with long names fewer fit.", classic = true },
            } },
        },
    },
    {
        version = "2.37.0", date = "2026-12-18",
        sections = {
            { head = "New Features", items = {
                { "More WoW Forever quests. Five level 60 quests in Mount Hyjal are now in Everything Quests. Aisarra Nightmeadow offers Friendly Advice, Choice Ammunition for engineers, Dust to Dust for enchanters and, for the Horde, A Useful Concoction for alchemists, and Rhylin Stonethorn beside her offers Skill Issue to the Horde. WoW Forever now has 1,717 quests of its own in Everything Quests, 1,527 of them on the map.", forever = true },
            } },
            { head = "Improvements", items = {
                { "More objective markers in Mount Hyjal. Siegecraft and A Thorny Solution now show where you complete them.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "Blackthorne Blackout waits for the quests before it. Rhylin Stonethorn's Blackthorne Blackout in Mount Hyjal was marked before you could take it. It is now marked once Summit Sentries and Memory Mist are done.", forever = true },
                { "The Barkskin Burrow quests in Mount Hyjal, such as Herbs of the Hollow, Burrow Beetles and Burrow Bonding, are no longer marked while Barkskin Burrow is below Neutral in your reputation list.", forever = true },
                { "Open Season and Barkskin Breakout now mark both places the Barkskin Matriarch stands.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "Friendly Advice needs 300 skill in Blacksmithing, Leatherworking or Tailoring, which Everything Quests cannot check yet, so it is marked for every level 60 character. Choice Ammunition, Dust to Dust and A Useful Concoction (Horde only) are each marked for any level 60 character with Engineering, Enchanting or Alchemy respectively, at any skill level.", forever = true },
                { "Until Barkskin Burrow appears in your reputation list, its quests are still marked.", forever = true },
                { "Siegecraft's marker, where you connect the battery cables and adjust the gears, shows the skull for a creature to kill.", forever = true },
            } },
        },
    },
    {
        version = "2.36.0", date = "2026-12-16",
        sections = {
            { head = "New Features", items = {
                { "A warning before a quest closes a breadcrumb. On Classic Era, Burning Crusade Classic and WoW Forever, a new box in the General tab, \"Warn before accepting a quest that closes a breadcrumb\", shows a card when the quest you are about to accept would close a breadcrumb quest you can still pick up. The card sits beside the quest window, or near the top of the screen when a dialog addon such as Immersion replaces that window, and names each breadcrumb and, where Everything Quests knows it, who gives it and in which zone. While the box is on, Everything Quests does not accept such a quest for you, through auto-accept or a group member's quest, and the chat line after you accept no longer repeats a breadcrumb the card already named. The box is off by default. Requested by DracoChronicler.", classic = true },
            } },
            { head = "Bug Fixes", items = {
                { "Speak-to and use objectives have markers of their own. On Classic Era and WoW Forever, an objective you complete by speaking with someone now shows a speech bubble on the map and minimap, and one you complete by using an item or an ability on a creature shows a hand, where they showed the skull for a creature to kill or the sack for an item to loot. Eitrigg's Wisdom and What the Wind Carries now show the speech bubble at Eitrigg and Thrall, and on WoW Forever You're Hired! and Special Deliveries show it at their givers. Triage, Taming the Beast, Lazy Peons and Kodo Roundup show the hand.", classic = true },
                { "A Fine Egg on Classic Era now shows Thunder Bluff +10 to a Horde character, as WoW Forever already did, instead of Darkspear Trolls. Burning Crusade Classic's own quest data is unchanged.", era = true },
            } },
            { head = "Known Issues", items = {
                { "On Classic Era and WoW Forever, a few quests, such as Rift Away on WoW Forever, still mark the creatures they involve as creatures to kill, though the quest asks you to do something else with them.", classic = true },
                { "On Burning Crusade Classic, objectives where you speak with someone or use something still show the skull for a creature to kill.", era = true },
            } },
        },
    },
    {
        version = "2.35.0", date = "2026-12-15",
        sections = {
            { head = "New Features", items = {
                { "More WoW Forever quests. You're Hired! and Special Deliveries, added with the December 8 hotfix's Craftsman's Writs, are now in Everything Quests, from Marcy Baker in Redridge Mountains for the Alliance and Dokimi at the Crossroads for the Horde. Many quests you start from an item you loot, such as Croaky's Head, Ukor's Lost Pack, Fang of Githyiss and Baron Marinous, now show where that item drops. WoW Forever now has 1,711 quests of its own in Everything Quests, 1,522 of them on the map.", forever = true },
            } },
            { head = "Improvements", items = {
                { "Hyjal Summit in the Dungeons and Raids guide now shows its level, its bosses and Find a group, and A Lost Memento is listed under Pick up before you go on Blackmaw Hold's page.", forever = true },
                { "Quest corrections from QuestieDB 1.1.15. On Classic Era and WoW Forever, Treats for Greatfather Winter and Treats for Great-father Winter no longer mark thousands of creatures for their Ice Cold Milk, which you buy, and mark the vendors who sell it. Metzen the Reindeer now shows only Metzen himself instead of also marking creatures scattered across the world. Rexxar has moved in Desolace, so The Champion of the Horde and the quests after it point to where he stands now. The three Lorekeeper Lydros librams now need level 54.", classic = true },
            } },
            { head = "Bug Fixes", items = {
                { "The Reputation card shows only your own side's factions. A quest both sides can take showed you the other side's factions when it named only one side's, so on Classic Era and WoW Forever a Horde character saw Darnassus +150 on In Search of Thaelrid, and on WoW Forever Stormwind +75 on Overseas Delivery, which only the Alliance can gain. A faction of the other side is now left out once the game knows your faction. This reaches 7 quests on Classic Era, 7 on Burning Crusade Classic and 11 on WoW Forever.", classic = true },
                { "Soldier's Solace and the level 59 Water of Hyjal in Mount Hyjal now show a purple flag where you complete them, instead of marking the creatures there to kill.", forever = true },
                { "The Grave Knight no longer marks Image of Archmage Modera as the creature to kill. Its objective is inside the City of Dalaran, so it has no marker on the map.", forever = true },
                { "Craftsman's Writ: Potion of Demonslaying now starts from its writ, as every other writ does, so Archmage Xylem in Azshara no longer shows a \"!\" for it.", forever = true },
                { "Red Bag Blues now names Red Bag at its hand-in marker in Burning Steppes.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "On Classic Era and WoW Forever, Eitrigg's Wisdom and What the Wind Carries now mark Eitrigg and Thrall, whom you speak with, as a creature to kill, and Metzen the Reindeer marks Metzen the same way. On WoW Forever, You're Hired! and Special Deliveries show the same at their givers.", classic = true },
            } },
        },
    },
    {
        version = "2.34.0", date = "2026-12-13",
        sections = {
            { head = "New Features", items = {
                { "More WoW Forever quests. WoW Forever's own Anthion's Parting Words for the Alliance warlock and Saving the Best for Last for the Horde warlock are now in Everything Quests in place of the original quests, so every class has its own, and Field of Honor: Week 6 follows Weeks 1 to 5 in Tanaris. More quests now have a marker where you pick them up, such as Secret of the Barrow Deeps, A Ring of Gems, Karolek, A Quick Craft, Conquering the Island and Legacy of Valor. WoW Forever now has 1,705 quests of its own in Everything Quests, 1,491 of them on the map.", forever = true },
                { "Hyjal Summit in the Dungeons and Raids guide. WoW Forever's Hyjal Summit is now listed under Raids, with its entrance in Mount Hyjal, and Ruins of Lordaeron now has its entrance and Get Directions.", forever = true },
            } },
            { head = "Improvements", items = {
                { "Craftsman's Writs follow the December 8 hotfix. Writs are one-time quests now, not dailies, and AllTheThings lists none of them as needing its profession, so every writ in the Quest Browser, six more of them now and 149 in all, is open to any character at its level: 10 for a Journeyman writ, 20 for an Expert writ and 35 for an Artisan writ. Their Reputation card shows 175, 225 or 300 with the Azeroth Commerce Authority for the Alliance or Durotar Supply and Logistics for the Horde. They still count as profession quests, so the map's Profession quests filter hides them and the zone progress bar leaves them out, as before, but as one-time quests the Repeatable quests filter no longer hides them. Potion of Demonslaying, the one WoW Forever writ you pick up from someone, now shows its \"!\" at Archmage Xylem in Azshara to every character from level 35, not only to alchemists.", forever = true },
                { "Quests that end once another quest is done. On Classic Era and WoW Forever, about 20 quests the quest data offers only until another quest is done now close once that quest is done, and most of them stay open while it is only in your quest log, such as Water Sapta, Earth Sapta and Fire Sapta, Fine Gold Thread, Signal for Pickup and Onu is meditating. Their Quest Browser page says \"A quest that ends this one is already done.\" Another Power Source? used to close while Tanaris Field Sampling was in your quest log, and now stays open until Tanaris Field Sampling is done.", classic = true },
                { "More hand-in and objective markers. QuestieDB's WoW Forever player traces more than doubled, so 16 more quests show where to hand them in, 22 more show their objectives, and many more objective markers sit where players found them.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "Saving the Best for Last on Blackrock Spire's page. WoW Forever's own Saving the Best for Last quests are now listed on Blackrock Spire's page in the Dungeons and Raids guide.", forever = true },
                { "Field of Honor: Week 5 now waits for Week 4, as the other weeks wait for the week before, and has a hand-in marker.", forever = true },
                { "The Darkmoon deck quests. Darkmoon Beast Deck, Darkmoon Portals Deck, Darkmoon Warlords Deck and Darkmoon Elementals Deck no longer read as not released, as WoW Forever opened them on December 9.", forever = true },
                { "Ancient Sinew Wrapped Lamina, A Proper String and Stave of the Ancients now read as not released, as the quest before them, The Ancient Leaf, is not released on WoW Forever.", forever = true },
                { "Quest corrections from QuestieDB 1.1.14. On Classic Era and WoW Forever, quest data corrections reach quests such as Triage for the Horde, which now shows where to do it at Hammerfall, and Show Your Work and the Dragonscale, Elemental and Tribal Leatherworking quests no longer show a Reputation card for reputation they don't give.", classic = true },
            } },
            { head = "Known Issues", items = {
                { "You're Hired! and Special Deliveries, the writ quests added by the December 8 hotfix, aren't in Everything Quests yet, as this version of the game's quest table doesn't list them.", forever = true },
                { "A few quests, such as Rift Away on WoW Forever and Triage, now mark the creatures they involve as creatures to kill, though the quest asks you to do something else with them.", classic = true },
            } },
        },
    },
    {
        version = "2.33.0", date = "2026-12-10",
        sections = {
            { head = "New Features", items = {
                { "Mark a quest as completed. For a quest you finished that Everything Quests does not see as done, such as a repeatable or daily quest the game does not record as done, right-click its card in the Chain Guide and pick Mark as completed, or tick Mark as completed on its Quest Browser page. For that character, Everything Quests then counts it as done everywhere: the map's markers, the Chain Guide and its progress, the Quest Browser, NPC tooltips, the Dungeons and Raids guide and, on WoW Forever, the zone progress bar of EQ Objective Tracker. It also unlocks the quests that follow it, as a hand-in would. The mark stays until you untick it, on a daily quest too, and Quest History is not changed. If you take a marked quest again, it reads as in your quest log until you hand it in. Requested by synthosomatic.", classic = true },
                { "More WoW Forever quests. The rest of WoW Forever's own Anthion's Parting Words, so every class but the Alliance warlock has its own, the Horde priest's and warrior's Saving the Best for Last, the mage quest Scalebeard in Azshara, which takes the place of Warlord Krellian, and Field of Honor: Week 4 and Week 5 in Tanaris are now in Everything Quests. WoW Forever now has 1,696 quests of its own in Everything Quests, 1,478 of them on the map.", forever = true },
            } },
            { head = "Improvements", items = {
                { "A menu on Chain Guide cards. A right-click on a quest card in the Chain Guide now opens a small menu with Quest details, which opens the quest's Quest Browser page as the right-click did before, and, for a quest you haven't handed in, Mark as completed.", classic = true },
                { "Anthion's Parting Words for the Horde paladin and the Alliance shaman now start at Anthion in the Eastern Plaguelands instead of in a capital city.", forever = true },
                { "Every Saving the Best for Last has a hand-in. The quests that had none, the Horde hunter's among them, now show where to hand them in.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "A repeatable quest kept a chain from being finished. The game does not record a repeatable or daily quest as done, so in the Chain Guide a chain that ends in one, such as Onu is meditating in Darkshore's Cave Mushrooms chain, could never read as finished. Such a step now reads \"(repeatable)\", is left out of the chain's count, is never named its next step unless you are on it, and the Chain Guide's map pins show it only while it is in your quest log. A repeatable step followed by a quest that is not repeatable still counts.", classic = true },
                { "Lord Valthalak's amulet quests for every class. On Classic Era and WoW Forever, each class version of Components of Importance, More Components of Importance and The Left and The Right Piece of Lord Valthalak's Amulet was open to every class, so the Quest Browser, the Chain Guide and the Dungeons and Raids guide showed a character all four. Each is now open only to the classes it is for, as on Burning Crusade Classic, and leads to their own next step.", classic = true },
                { "Silithus quests WoW Forever does not have. 55 Silithus quests, such as Allegiance to Cenarion Circle and The Perfect Poison, are now left out on WoW Forever, as AllTheThings 5.5.2 lists them as not in WoW Forever, so the 13 of them that had a marker in Silithus, most at Cenarion Hold, no longer show one.", forever = true },
                { "Bodley's Unfortunate Fate is now marked for the Horde as well as the Alliance, and the separate Horde version that WoW Forever does not offer is no longer marked.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "Lifted by Legacy and one of the two Praise quests are marked for the Horde races and Night Elves, and Wake Memories and the other Praise for the Alliance races and the Undead, so a character of one of those two races may see a version meant for the other side. Before this update every character saw all four.", forever = true },
                { "The Silithus quests above read in the Quest Browser as no longer in the game. If WoW Forever adds them later, they will come back with a data update.", forever = true },
                { "The Alliance warlock's Anthion's Parting Words and the Horde warlock's Saving the Best for Last still read as the original quests, and WoW Forever's own Saving the Best for Last quests aren't on Blackrock Spire's page in the Dungeons and Raids guide.", forever = true },
                { "Field of Honor: Week 5 waits for no earlier week, as neither source says which comes before it, so it is marked from the start beside Week 1, and it has no hand-in marker.", forever = true },
            } },
        },
    },
    {
        version = "2.32.2", date = "2026-12-07",
        sections = {
            { head = "Bug Fixes", items = {
                { "Two tooltips at once on map markers inside a quest's shaded area. On retail and WoW Forever, the game shades the area of the quest you follow, or of one you hover or open in the quest log, and shows its own quest tooltip while the mouse is over that area. Hovering one of Everything Quests' markers inside it could show both tooltips at once, the game's under Everything Quests', overlapping. Now only Everything Quests' tooltip shows while you hover its marker, and the game's comes back as soon as you move off the marker.", era = false },
                { "Opening the map from Everything Quests could leave it in a state that may block an action. On retail and WoW Forever, when no arrow was set, a click on a Chain Guide step, its Continue button or Get Directions on EQ Objective Tracker's right-click menu, and on WoW Forever a location or Get Directions in the Quest Browser or the Dungeons and Raids guide, opened the world map on another zone from Everything Quests' own code. The game then treated the map's zone, and on WoW Forever its quest markers, as set by an addon. That is the same kind of state Everything Quests 2.32.1 fixed for a right-click on a map marker on WoW Forever, and it can lead to a blocked-action error naming the addon ('Button:SetPassThroughButtons()' in BugSack). Everything Quests now asks the game to open the map, as EQ Objective Tracker does on WoW Forever. On WoW Forever, while the Gamepad UI is on, it leaves the map to your controller and says so in chat. The minimap button's left-click was checked on WoW Forever and needed no change. Classic Era and Burning Crusade Classic are unchanged.", era = false },
            } },
        },
    },
    {
        version = "2.32.1", date = "2026-12-07",
        sections = {
            { head = "Improvements", items = {
                { "Retail TOC update for the upcoming 12.2.0 patch. The retail .toc now lists 12.1.7 and the upcoming 12.2.0, so Everything Quests does not show as out of date when that patch arrives.", retail = true },
            } },
            { head = "Bug Fixes", items = {
                { "On WoW Forever, a right-click on a map marker could leave the world map in a state that may block an action. Right-clicking an Everything Quests marker on the world map, or a Chain Guide marker, for a quest in your log opened the quest's details beside the map from Everything Quests' own code. Until the quest's details or the map closed, the game then treated that quest as one an addon had set, the likeliest cause of a blocked-action error naming the addon ('Button:SetPassThroughButtons()' in BugSack) when the map's quest markers redraw during a fight, such as when a kill finishes an objective. It is the same state EQ Objective Tracker 2.32.1 fixed. The right-click now opens the quest's Quest Browser page instead, as it already did for a quest you haven't picked up, and does nothing for a quest the Quest Browser has no page for. Where there is a page, hovering the world map marker (not a Chain Guide marker) now says to right-click for quest details. Retail, Classic Era and Burning Crusade Classic are unchanged.", forever = true },
            } },
        },
    },
    {
        version = "2.32.0", date = "2026-12-06",
        sections = {
            { head = "New Features", items = {
                { "Questie users in your group see your quests. Everything Quests already showed you the progress of group members running Questie on the quests you share. Now it works both ways: their Questie marks what you still need on its map and adds your progress to its tooltips on the creatures, items and objects your quests need, as it does for other Questie users. This works in groups of five or fewer, and needs both boxes in the Party quest progress card of the General tab, \"Share quest progress with your group\" and \"Read other quest addons as well\". Both are on by default, so if you switched either off, switch it back on for Questie users to see your quests. If you run Questie yourself, your own Questie already shares the quests it knows, so Everything Quests leaves that to it. Thanks to Chonaki for the report.", classic = true },
                { "More of your progress in Questie on WoW Forever. Questie already listed your progress on creature and object tooltips from the game's own lines. Now it also shows it on the items your quests need and marks what you still need on its map.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "On a Questie user's tooltips, a kill objective that counts several kinds of creature shows no line for your progress.", classic = true },
                { "Questie draws map markers only for quests its own data knows, so for some quests new to WoW Forever your group members running Questie may see your progress on their tooltips but no markers.", forever = true },
            } },
        },
    },
    {
        version = "2.31.1", date = "2026-12-06",
        sections = {
            { head = "Bug Fixes", items = {
                { "The World Quests tab no longer covers other addons' map tabs. On retail, the World Quests tab beside the world map's quest log sat in the first place under Map Legend, on top of any side tab another addon put there, such as EnhanceQoL's Teleport Compendium tab. It now sits after other addons' tabs. Thanks to Tyrial for the report.", retail = true },
            } },
        },
    },
    {
        version = "2.31.0", date = "2026-12-04",
        sections = {
            { head = "New Features", items = {
                { "More WoW Forever quests. More of the quests players are known to have taken are now in Everything Quests, among them the paladin quests that follow Oh No Ye Don't! (A Wee Bit O' Necromancy, Send Me On Me Way and A Thane's Gratitude, in that order), By The Light's Grace, the Divine Grace quest from Maxan Anvol, Rotgath Stonebeard, Hearts of the Lost and the two quests after it, Of Mice and Milk, Contingency Plan and A Taste of Darkness. WoW Forever now has 1,676 quests of its own in Everything Quests, 1,458 of them on the map.", forever = true },
            } },
            { head = "Improvements", items = {
                "What's New keeps a catch-up short. When you have missed more than six updates for your version of the game, What's New now lists only the six newest. It opens by itself when one of those six has a new feature. Older notes are still in the About tab's changelog.",
            } },
            { head = "Bug Fixes", items = {
                { "A paladin quest chain had a gap. Aeonas the Vindicated needs By The Light's Grace first, which the Quest Browser and the Chain Guide did not know, so the chain from A Brother In Need broke there.", forever = true },
                { "Quests with no hand-in. Red Bag Blues, Legacy Reward: Spectral Bear Cub and the Alliance hunter, rogue and warrior versions of Saving the Best for Last now show where to hand them in.", forever = true },
                { "Saving the Best for Last for Horde hunters and shamans now reads as WoW Forever's own quest instead of the original one.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "The Horde priest, warlock and warrior versions of Saving the Best for Last still read as the original quests. The Horde hunter's has no hand-in place yet, and the WoW Forever versions of the quest aren't on Blackrock Spire's page in the Dungeons and Raids guide.", forever = true },
                { "Two of the gnome priest's Confounding Flash quests and the Theramore Basic Care Package can't be shown yet, as nothing says who gives them or where they're handed in.", forever = true },
            } },
        },
    },
    {
        version = "2.30.0", date = "2026-12-03",
        sections = {
            { head = "New Features", items = {
                "Everything Quests' own arrow. For players who don't use TomTom, Everything Quests now has an on-screen arrow of its own. It is off by default, so nothing changes until you pick it, apart from one line in chat for players without TomTom, the first time in a session Get Directions, the Chain Guide, the Quest Browser, the Dungeons and Raids guide or, on Classic Era and Burning Crusade Classic, a map marker can't set an arrow for them, saying where to find it. Under /eqs > General > Arrow, set Arrow to use to Everything Quests' arrow. It then points the way wherever Everything Quests would set a TomTom arrow, with the quest's name (or the dungeon's) and how many yards away it is underneath, and a marker where it points on the world map (on Classic Era, Burning Crusade Classic and WoW Forever on the minimap too). When the place is on another continent it names the zone instead of pointing, and when you get there it shows a check mark, then goes. Drag it to move it, right-click it to lock it in place, put it back or clear it, and size it with Arrow scale. It hides where the game gives no position, such as inside a dungeon, and during a pet battle. TomTom stays the default, and None sets no arrow at all. Requested by Far2ke.",
                "What's New catches you up. What's New now lists every update you haven't read, with its improvements, fixes and known issues as well as its new features, so after missing a few updates you can scroll back through all of them, each under its version and date. An update with no new features for your version of the game doesn't open it, and is listed with the next one that has some. After the notes it says how to switch it to a chat link or turn it off, with a button that takes you to that setting.",
            } },
            { head = "Improvements", items = {
                { "Arrow for the focused quest. On retail and WoW Forever the General tab's TomTom arrow for the focused quest box is now Arrow for the focused quest, and points Everything Quests' arrow instead when Arrow to use is set to it.", era = false },
            } },
        },
    },
    {
        version = "2.29.0", date = "2026-12-02",
        sections = {
            { head = "New Features", items = {
                { "Craftsman's Writs. WoW Forever's 143 Craftsman's Writs are now in the Quest Browser, each open only to characters with the profession it asks for: Alchemy, Blacksmithing, Engineering, Leatherworking or Tailoring. A writ's page says which profession it needs, such as \"Requires Alchemy\", and where you hand it in. As they are daily quests, one you have handed in reads as done until the daily reset. All but one start from a writ you carry, so they get no \"!\" on the map, while Potion of Demonslaying, offered by Archmage Xylem in Azshara, gets one for alchemists.", forever = true },
                { "The Cozy Sleeping Bag. The chain that ends in the Cozy Sleeping Bag now reads \"Cozy Sleeping Bag (... and that note you found)\" in the Chain Guide, so a search for \"cozy\" or \"sleeping bag\" finds it. Hover it in the chain list to see what the bag does.", forever = true },
                { "The Coreway Advance. Patch 12.1.7's new campaign, The Coreway Advance, has its own entry in the Chain Guide, after The Promise of Tomorrow.", retail = true },
            } },
            { head = "Improvements", items = {
                { "WoW Forever's quest data from AllTheThings 5.5.0a and QuestieDB 1.1.10. Everything Quests now knows 1,657 quests new to WoW Forever (1,597 before), 1,443 of them marked on the map (1,385 before).", forever = true },
                { "WoW Forever's own dungeon set quests. On WoW Forever the dungeon set quests An Earnest Proposition, Just Compensation and Saving the Best for Last now follow WoW Forever's own versions, given by Deliana in Ironforge and Mokvar in Orgrimmar, and the old ones are closed there. A Supernatural Device and In Search of Anthion open once you finish the new ones, and Anthion's Parting Words stays as it was. The Horde hunter, priest, shaman, warlock and warrior versions of Saving the Best for Last stay as the original quests, as the game's server would not name WoW Forever's own.", forever = true },
                { "Quests WoW Forever has not released. On WoW Forever the quests AllTheThings leaves out of WoW Forever are now closed there, such as Molten Core's attunement and Hydraxis quests, the Thorium Brotherhood's quests for Lokhtos Darkbargainer and Master Smith Burninate, the Darkmoon Faire ticket quests and the Light's Hope quests from the Naxxramas patch. The Quest Browser says \"Part of content that is not released on this version of the game yet.\" With their quests closed, the Molten Core and Blackwing Lair pages of the Dungeons and Raids guide no longer have an Attunement part on WoW Forever, and Blackhand's Command, which AllTheThings counts as not in WoW Forever, reads as no longer in the game.", forever = true },
                { "More items in the Dungeons and Raids guide. The guide now lists the Brazier of Invocation on the pages of Blackrock Spire, Dire Maul, Scholomance and Stratholme and the Banner of Provocation on Blackrock Depths', each with the quest that gives it and the boss it summons, and the Scepter of Celebras on Maraudon's with the quest that gives it. Where a dungeon also has a key you need to get in, the key comes first.", classic = true },
            } },
            { head = "Bug Fixes", items = {
                { "On WoW Forever Molten Core's attunement and Hydraxis quests stayed marked on the map, though AllTheThings counts them out of WoW Forever.", forever = true },
                { "On WoW Forever Compendium of the Fallen was marked for Undead characters, who cannot take it.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "On WoW Forever the Horde hunter, priest, shaman, warlock and warrior versions of Saving the Best for Last show as the original quests, with the original quest's id and data, as the game's server would not name WoW Forever's own versions.", forever = true },
            } },
        },
    },
    {
        version = "2.28.0", date = "2026-12-01",
        sections = {
            { head = "New Features", items = {
                { "Quests that start where the map has no place. The Quest Browser now includes quests you pick up from an item that drops or from someone inside a dungeon, whenever the quest data knows who takes them in: 291 more on Classic Era, 437 on Burning Crusade Classic and 350 on WoW Forever, such as The Glowing Shard from Wailing Caverns, Grime-Encrusted Ring from Gnomeregan and the books of the Shen'dralar in Dire Maul. They get no \"!\" on the map and no Get Directions until they are in your quest log, and when you can take one its page says \"You can take this quest, but the map has no place for where it starts, such as inside a dungeon or from an item that drops.\" Those that belong to a chain now sit in it in the Chain Guide, and they count in the Quest Browser's Quests by Zone. Holiday quests among them are offered only while their holiday runs.", classic = true },
                { "The level 60 library books. WoW Forever's eight level 60 library books, such as Undead Potatoes, Magma or Lava? and Ka-Boom!, are now in the Quest Browser and on the map, with each book marked where it lies and the quest given and taken in by Jennea Cannon in Stormwind for the Alliance and Oran Snakewrithe in the Undercity for the Horde. Before, they were missing.", forever = true },
            } },
            { head = "Improvements", items = {
                { "WoW Forever's quest data from AllTheThings 5.4.20 and QuestieDB 1.1.8. Everything Quests now knows 1,597 quests new to WoW Forever (1,579 before), 1,385 of them marked on the map (1,362 before), among them With Wind Beneath Your Wings, Rocket Gnomes, Hail the Dragonslayer, A Lesson in Literacy and Mirage Mirror. Objective markers for 196 quests are fewer, following QuestieDB's thinner spawn data, and 107 quests have objective markers for the first time.", forever = true },
                { "An icon for the Dungeons and Raids tab. The Dungeons and Raids tab in the settings sidebar now has its own icon, a dungeon gate, like every other tab.", classic = true },
            } },
            { head = "Bug Fixes", items = {
                { "On WoW Forever 26 quests, most of them class quests such as Call of Water and An Underrated Talent, were marked for every race of a faction, from player data that lists every race seen with a quest. They now follow AllTheThings' races again, such as Dwarf for Call of Water.", forever = true },
                { "On WoW Forever the four Khan quests in Desolace (Khan Jehn, Khan Shaka and both Khan Hratha) were marked though AllTheThings counts them as no longer in the game.", forever = true },
                { "The Dungeons and Raids guide held Blackfathom Villainy back until In Search of Thaelrid was done, though that quest is a breadcrumb you can skip.", classic = true },
                { "The Dungeons and Raids guide listed two quests named The Treasure of the Shen'dralar, one of them a copy AllTheThings counts as no longer in the game, and on WoW Forever it listed The Lord of Blackrock, Rise, Thunderfury! and the Enchanted Thorium Platemail volumes, which AllTheThings counts as not released there.", classic = true },
            } },
            { head = "Known Issues", items = {
                { "On WoW Forever, Red Bag Blues has no hand-in marker. It is handed in to the Red Bag in Burning Steppes, which the data Everything Quests reads does not place yet.", forever = true },
                { "On Burning Crusade Classic, the Seal of Ascension quests, given and handed in inside Blackrock Spire, are in the Quest Browser but not in the Chain Guide, as the quest data places no one for them.", era = true },
            } },
        },
    },
    {
        version = "2.27.0", date = "2026-11-29",
        sections = {
            { head = "New Features", items = {
                { "Raid attunements. A raid that needs an attunement opens with an Attunement part above its other quests: the quests that lead to it for your character, with the item they give, such as the Drakefire Amulet for Onyxia's Lair, and how many of them you have done. A chain in it is named after the step you are on. On Classic Era that is Onyxia's Lair, Molten Core, Blackwing Lair and Naxxramas, Burning Crusade Classic adds Karazhan, Serpentshrine Cavern, Tempest Keep, The Battle for Mount Hyjal and Black Temple, and on WoW Forever it is Onyxia's Lair, Molten Core and Blackwing Lair. Those quests stay on the page of the dungeon where you do them too, such as Blackrock Spire, marked with the raid's name, for example \"Onyxia's Lair attunement\".", classic = true },
                { "Keys. A dungeon that needs a key AllTheThings' data knows of shows it under its name: whether you carry it, such as \"Crescent Key: not in your bags\", or, for a quest that opens the way, whether it is in your quest log or done, such as The Black Morass. Hover the key to see, where the data knows them, where it comes from (the quest that gives it or what drops it) and the parts of the dungeon it opens, such as Dire Maul's North and West wings, and whether it is only for Heroic difficulty or summons a boss. On Burning Crusade Classic that includes the Heroic keys.", classic = true },
                { "Bosses. Each dungeon and raid page lists its bosses in the game's own encounter order. A boss that one of the page's quests you have not done needs, to kill it or loot it, shows that quest's name, and hovering it lists every such quest, such as Edwin VanCleef for The Defias Brotherhood.", classic = true },
                { "Find a group. A button beside Get Directions opens the game's Looking For Group window already set to that dungeon or raid, with each of its parts the window lists for your level, such as Scarlet Monastery's wings, and searching for groups. It shows while the game's window lists that dungeon or raid for your level, outside combat. On WoW Forever, which has no dungeon queue, this is the quickest way to find a group for a dungeon.", classic = true },
            } },
            { head = "Improvements", items = {
                { "XP for a dungeon's quests. The last line of a dungeon's page now also says about how much XP its quests you have not done yet would give you at your level, beside the reputation they would earn you. Quests well below your level give less, as the game reduces them, and at the level cap the line shows no XP.", classic = true },
                { "Level ranges for WoW Forever's new dungeons. Their pages now show their highest level too, from the game's Group Finder, such as \"Levels 13 to 20\" for The Hall of Thanes, instead of \"Level N and up\", and they count as right for your level only within that range.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "An empty part of a dungeon's page, such as Afterwards on a dungeon with no follow-ups, showed a blank box instead of saying \"Nothing here for this character.\" or \"No follow-ups for this dungeon.\"", classic = true },
            } },
            { head = "Known Issues", items = {
                { "Boss names are in English on every client, as Everything Quests ships them from the game's English tables.", classic = true },
                { "On WoW Forever, Molten Core's and Blackwing Lair's attunements come from Classic Era's data, and their pages say so. WoW Forever may not need them.", forever = true },
                { "On WoW Forever, the XP line leaves out quests the quest XP data does not know yet, which is most quests in its new dungeons, so those pages show less XP than you would get, or none.", forever = true },
                { "Naxxramas's attunement is three quests, one each for Honored, Revered and Exalted with the Argent Dawn, and until you have done one, its part counts each of them you could still take, so it can read \"0 of 3 done\".", era = true },
                { "On Burning Crusade Classic, The Mechanar lists its two Gatewatchers after its other bosses, and Gruul's Lair and Sunwell Plateau are not in the guide, as no quests belong to them.", era = true },
            } },
            { head = "Notes", items = {
                { "The XP figures come from QuestieDB's quest XP data.", classic = true },
            } },
        },
    },
    {
        version = "2.26.0", date = "2026-11-29",
        sections = {
            { head = "New Features", items = {
                { "Dungeons and Raids guide. A window of its own that lists every dungeon and raid, and for each one the quests that belong to it in the order you do them. Open it with the Open the dungeon guide button on the new Dungeons and Raids tab of the settings, with /eqs dungeons, with a key you bind to Toggle Dungeons and Raids, or by right-clicking a dungeon's quest on the tracker and picking Open dungeon guide. The list on the left puts the dungeons right for your level first, then the other dungeons, then the raids, with a gold \"!\" where there is a quest to pick up before you go that you can take now, how many of the dungeon's own quests you have done, and a check once you have done them all. Search finds a dungeon by its name or by the name of one of its quests. Each dungeon's page shows its levels where the game lists them, its group size and the zone of its entrance, then its quests in four parts: Unlock first, Pick up before you go, Inside and Afterwards. Each quest shows whether you can take it now, have it in your log, have done it or cannot take it yet, and why, its level in the color of how hard it is for you, and who gives it and where. A chain of quests is one row that opens to its steps, and quests in a run that share one name are numbered across the whole run, so the first of the five Hidden Enemies quests before Ragefire Chasm reads Hidden Enemies, step 1 of 5. Buttons on each quest set a TomTom arrow to it (or open the map there without TomTom), open its chain in the Chain Guide or open it in the Quest Browser. Get Directions points you at the dungeon's entrance, and Prepare for this run lists in chat the quests you can still pick up for it, with links, and points your arrow at the first (or opens the map there without TomTom). In a group, Share and Share all hand the quests in your log to your group, one a second, where the game lets that quest be shared, and each quest shows how many of your groupmates have it, for groupmates whose quest progress Everything Quests can read (see Party quest progress). The page ends with the reputation its quests you have not done yet would earn you. As you enter a dungeon, one line in chat names the quests for it you could still have picked up outside, up to three, with links. The Dungeons and Raids tab turns that line off, and its Only quests this character can take box, on by default, leaves out quests this character can never take, such as the other faction's and other classes'. Which quests belong to which dungeon comes from AllTheThings' quest data and the game's own quest log headings, and a quest given elsewhere whose objective is inside, such as the paladin quest The Test of Righteousness in the Deadmines, is listed under Pick up before you go. The guide is a work in progress, so if a dungeon's quests look wrong or anything else seems off, please let me know on Discord or in the CurseForge comments.", classic = true },
            } },
            { head = "Improvements", items = {
                { "Use Blizzard's quest tracker and the Gamepad UI. On WoW Forever, with EQ Objective Tracker 2.27.0 or later, when its Use Blizzard's tracker while the Gamepad UI is on box has turned the game's own quest tracker on, the Use Blizzard's quest tracker box on the General tab now shows ticked and dimmed, and its tooltip says why and where to change it. Before, it read unticked while the game's tracker was showing.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "Five of WoW Forever's new dungeons, The Hall of Thanes, Ruins of Lordaeron, Krol'dok Stronghold, Alcaz Prison and Blackmaw Hold, have no entrance in the quest data yet, so their pages have no Get Directions button.", forever = true },
                { "The game's dungeon list gives only the lowest level of WoW Forever's new dungeons, so their pages read \"Level N and up\", and each counts as right for your level up to eight levels above that.", forever = true },
            } },
            { head = "Notes", items = {
                "Special thanks to Agaman for all his help.",
                "EQ Objective Tracker 2.27.0 gives the tracker a new default look, the one WoW Forever's own quest tracker has. A tracker whose look you changed keeps it, and the Old Default preset on EQ Objective Tracker's Profiles card brings back the previous look.",
            } },
        },
    },
    {
        version = "2.25.0", date = "2026-11-28",
        sections = {
            { head = "New Features", items = {
                "Delete a character from Quest History. The History tab of the settings has a new Characters card. It lists every character Everything Quests keeps quest history or a Chain Guide record for, with its number of quests and the date of its last dated turn-in, the character you are playing first. Delete removes that character's quest history and its Chain Guide record, and removes it from the saved backups, after you confirm. It cannot be undone, and if that character logs in again with Quest History recording, it starts over with its past quests undated. The character you are playing has no Delete button, since its records would come straight back with its next quest. Use it for a character you deleted or renamed, whose history stays under its old name, or, on Classic Era, Burning Crusade Classic and retail, one you moved to another realm, whose history stays under its old realm.",
            } },
            { head = "Notes", items = {
                { "Why a WoW Forever character can be listed more than once. If a WoW Forever character is listed more than once in the Characters card, log in once with each character you still play before you delete anything. Quest History keeps each character's records under a key made from its name, and on WoW Forever that key has changed three times. Through 2.12.0 it was the first name and realm, such as \"Name-CAMWOW US1 Realm 4 PvP\". From 2.13.0 it was the full name, surname included, and realm. Then, from about November 20, WoW Forever stopped giving a realm name (character names there are unique across the whole region), so Quest History began a second record under the full name with an empty realm, until 2.24.1 joined each character's full-name records under its full name alone. A record still listed under a first name without a surname is from before 2.13.0, and the first character with that first name, class and faction to log in takes it. Once you have logged in with each character, a first-name record still listed belongs to a character you no longer have, such as one you deleted in game or one from the October stress test, with two exceptions. Everything Quests finds the owner through the Chain Guide's record under that old name, so if that record is gone, because you used Clear chain cache in the Chain Guide tab or 180 days passed since that character last logged in before 2.13.0, the first-name record cannot join. And if another first-name record has the same first name, class and faction, even one left by a character you no longer have, neither joins. In either case the record may hold a current character's history from before 2.13.0.", forever = true },
            } },
        },
    },
    {
        version = "2.24.1", date = "2026-11-28",
        sections = {
            { head = "Bug Fixes", items = {
                { "Quest History showed each character twice. Since about November 20, WoW Forever no longer gives a realm name (character names there are unique across the whole region), so Quest History began a second record for each character beside its old one and added its past completions a second time. The next time you log in, every character's records are joined into one under its full name, keeping every dated turn-in and dropping the doubled past completions, and the Chain Guide's record of each character is joined the same way. A record kept under a character's first name alone, from before 2.13.0, joins that character when it logs in, if it is the only such record with that character's class and faction.", forever = true },
                { "Chains named after an optional quest. In the Chain Guide, a chain that opens with a breadcrumb quest was named after that breadcrumb. It is now named after its first quest that is not one, so the Western Plaguelands chain that opened with A Call to Arms: The Plaguelands! is now Clear the Way for the Alliance and Scarlet Diversions for the Horde.", classic = true },
                { "One card for the same breadcrumb from several cities. Breadcrumb quests that share a title and lead to the same quest, such as A Call to Arms: The Plaguelands! from each of your faction's capitals, each had a card of their own across the top of a chain. They are now one \"(optional)\" card that shows the one you are on or have done, else one you can take now, in your zone or on your continent first, and its tooltip lists where each of them starts. Quest History's Chain Timeline counts whichever of them you handed in.", classic = true },
            } },
            { head = "Known Issues", items = {
                { "Old characters in Quest History's character list. A character kept under its first name alone from before 2.13.0 stays in the list under that name until it logs in, or after that when another character with the same first name has the same class and faction, and one that no longer exists stays there. There is no way to remove a character's history yet.", forever = true },
            } },
        },
    },
    {
        version = "2.24.0", date = "2026-11-28",
        sections = {
            { head = "New Features", items = {
                { "The Chain Guide on Classic Era and Burning Crusade Classic. The Chain Guide now comes to Classic Era and Burning Crusade Classic: about 300 quest chains on Classic Era and 500 on Burning Crusade Classic, built from Everything Quests' quest data for your race and class, filed under the zone where each starts and listed by level. Each quest is a card that shows whether you have done it, are on it or can take it now, with your next step marked. Click a card to point TomTom's arrow at where you pick the quest up, or for a quest in your quest log at the nearest objective you still need, or its hand-in once it is ready (a quest you cannot take now points you at your next step instead), Continue to set it to your next step, and Track to follow a chain with markers on the world map and, with TomTom, the arrow moving on as you hand each quest in. Without TomTom, a click puts the coordinates in chat and opens the world map there. Hover a card for who gives and takes the quest and why you cannot take it yet, and right-click it for its Quest Browser page where it has one. Open it with /eqs chain, Shift-click on the minimap button, a key you can bind, the chain icon on EQ Objective Tracker, Open Chain Guide on a tracked quest's right-click menu, or the new Chain button in the quest log's title bar, beside the close button, which opens the chain of the quest you have selected.", era = true },
            } },
            { head = "Improvements", items = {
                { "Quest History's Chain Timeline on Classic Era and Burning Crusade Classic. Quest History now has its Chain Timeline page there too, and right-clicking a quest opens it in the Chain Guide, or its Quest Browser page where it has one when it is in no chain.", era = true },
                { "More of WoW Forever from AllTheThings and QuestieDB. Everything Quests now marks 1,362 of the 1,579 quests new to WoW Forever, up from 1,358, among them Tattered Journal, whose \"!\" sits at the places its item drops most in Desolace and Shen'dralas, and more of the riding quests Swift as the Wind and An Epic Ride. 1,341 of the marked quests now have a hand-in marker, up from 1,329, and some objective markers were added or moved.", forever = true },
                { "The Quest Browser opens for a quest in no chain. On WoW Forever, right-clicking a quest in Quest History that is in no Chain Guide chain now opens its Quest Browser page where it has one, instead of only saying it is in no chain, and right-clicking a tracked chain's world map marker for a quest not in your log opens its Quest Browser page instead of the quest log.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "Each starting zone has its own chain again. Since 2.20.0 the Chain Guide on WoW Forever joined your faction's starting zones into one long chain, A Threat Within under Elwynn Forest for the Alliance and The Damned under Tirisfal Glades for the Horde, with dozens of Camping 101 quests side by side in one row. Each starting zone has its own chain again, with its Camping 101 quests folded into one panel, and EQ Objective Tracker's zone progress bar no longer counts other starting zones' quests in Elwynn Forest and Tirisfal Glades, so its totals there are lower.", forever = true },
                { "Your First Riding Ram and Your First Mechanostrider. On WoW Forever these were marked for every Alliance race. Your First Riding Ram is now marked only for Dwarves, and Your First Mechanostrider only for Gnomes.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "A few chains show some steps side by side. On Classic Era and Burning Crusade Classic a chain is built from the earlier quests the quest data names, so where the data does not name the quest before a step, steps that follow one another in the game sit side by side.", era = true },
                { "The Chain button needs the game's own quest log. An addon that replaces the game's quest log window hides the Chain button with it. The Chain Guide's other ways in still work.", era = true },
                { "Two Zephras Isle riding quests for everyone. On WoW Forever, Swift as the Wind and An Epic Ride from the same quest giver on Zephras Isle are most likely for Skyborne characters only, but are marked for every character at level 60 there.", forever = true },
                { "A wide chain for mages. On WoW Forever, a mage's Nar'thalas Almanac chain shows its 30 books side by side in one row.", forever = true },
            } },
        },
    },
    {
        version = "2.23.0", date = "2026-11-27",
        sections = {
            { head = "New Features", items = {
                { "TomTom's arrow can follow the quest you follow. On retail, tick TomTom arrow for the focused quest in the Tracker section of the General tab (it starts off), and TomTom's arrow points at the quest or world quest you follow, however you follow it: from EQ Objective Tracker, the world map, the game's quest log, or the game following a quest as you accept it. The arrow moves along the game's own route as you finish objectives, is not taken down by Everything Quests when a world quest or bonus objective leaves your quest log as you leave its area, and goes when you hand the quest in or stop following it. Needs EQ Objective Tracker 2.25.0 or later, which the box waits for, and TomTom. Requested by Lokir and Tyrial.", retail = true },
            } },
            { head = "Improvements", items = {
                "Directions no longer open the world map when they set an arrow. Get Directions on EQ Objective Tracker's right-click menu on every version of the game, the Chain Guide's Continue button and quest cards on retail and WoW Forever, and the Quest Browser's Get Directions and places on Classic Era, Burning Crusade Classic and WoW Forever now set TomTom's arrow and leave the world map closed. The map still opens when no arrow can be set: without TomTom, or when TomTom turns the waypoint down, and on retail and WoW Forever, Get Directions and the Chain Guide also open it on your own zone when no position is known. On Classic Era and Burning Crusade Classic, Show on Map still opens it.",
                { "One TomTom arrow from Everything Quests on retail. Get Directions and the Chain Guide on retail added a new TomTom waypoint at every click and left the older ones behind. Each now replaces the last arrow Everything Quests set, as on the other versions of the game, and an arrow for a quest in your log moves on as you finish objectives. Waypoints Everything Quests left from earlier sessions are removed the next time it sets or clears its arrow, or when the quest you follow changes.", retail = true },
            } },
        },
    },
    {
        version = "2.22.0", date = "2026-11-27",
        sections = {
            { head = "New Features", items = {
                { "Reputation rewards in the Quest Browser. A quest's page has a Reputation card listing the reputation the quest gives, as the quest data states it, before bonuses such as Diplomacy. On Burning Crusade Classic it also shows the reputation you lose with the Aldor or the Scryers when a quest gives it to the other. A quest that names factions of both sides, such as the Alliance and the Horde, shows only the ones its takers can earn, your own side's when both sides can take it. On WoW Forever 694 of the 1,358 quests new to it have the card too, from QuestieDB's WoW Forever data, and 22 quests from the original game show what WoW Forever gives instead, most of them Warsong Gulch and Arathi Basin quests.", classic = true },
                { "More from the same quest giver. At the end of a quest's page, a card titled More from and the giver's name lists the other quests that giver offers or takes in on the same map, each with its level where the data has one, a check when you have done it, and whether that giver starts it, takes it in or both. When someone else takes the quest in, they get a list of their own. Click a quest to open its page. Quests your character can never take, quests that are not in the game or not released on your version, and givers who only talk to the other faction are left out.", classic = true },
                { "Get Directions and Show on Map in the tracker. On Classic Era and Burning Crusade Classic, EQ Objective Tracker's right-click menu on a quest has Get Directions, which points TomTom's arrow at the nearest objective you still need, moves it on as you finish them and to the hand-in once the quest is ready, and opens the world map on that zone (without TomTom, or when TomTom cannot set the waypoint, it says where in chat), and Show on Map, which opens the world map there and makes the quest's map markers pulse for a few seconds.", era = true },
            } },
            { head = "Improvements", items = {
                "The settings window stays where you drag it. The Everything Quests settings window now opens where you last dragged it, after a reload or on another character too. Reset all settings puts it back at the left edge.",
            } },
            { head = "Bug Fixes", items = {
                { "The Dungeon and raid quests filter hid battleground quests. Ticking Dungeon and raid quests on the Map tab also hid battleground quests. It now hides the quests the game's quest log files under a dungeon or raid, as the Quest Browser's Zones page does, which also catches some it missed: Blackrock Mountain quests such as Overmaster Pyron, and on Burning Crusade Classic quests for Zul'Gurub, the Caverns of Time, Karazhan, Hellfire Citadel, Auchindoun and more. The Quest Browser's Dungeon or raid tag and Quest History's quest type follow the same rule.", classic = true },
                { "World event quests marked all year. On Classic Era and WoW Forever, eight world event quests were marked as available all year: Mistwalker the Elder for the Lunar Festival, one of the Great-father Winter is Here! quests for the Feast of Winter Veil, and the six quests to steal a capital city's flame for the Midsummer Fire Festival. They are now marked only while their event runs. On Classic Era and WoW Forever, the twelve Children's Week quests that follow the first now count as Children's Week quests too, so the Quest Browser tags them as event quests and the map marks them only while Children's Week runs.", classic = true },
                { "WoW Forever quest markers on faraway maps. On WoW Forever, some quests new to it ask for an item from the original game and put objective markers wherever that item comes from anywhere in the world. They now mark only the zones where the quest is given or handed in, as Wild Eyes now marks only Silverpine Forest. Restocking the Larders, the first of the three dwarf shaman Call of Fire quests in Loch Modan, Keeping the Light On and one of the two Harvesting the Harvesters quests now mark where their item really comes from, and quests reviewed by hand whose item is a world drop or something crafted, such as most Craftsman's Writs and the Mageweave cloth donations, no longer get markers for it. 31 quests changed.", forever = true },
                { "The zone progress bar on WoW Forever. EQ Objective Tracker's zone progress bar still leaves battleground quests out, the Darkspear Islands quests now too, and the Chain Guide and Quest Browser now give the reason as \"a battleground quest\". Four quests the quest log files under Blackrock Mountain, Disharmony of Flame, Overmaster Pyron and the two Bodley's Unfortunate Fate quests, now count as dungeon quests and leave the bars they were counted on.", forever = true },
                { "Letting go of a focused quest took down other arrows. On Classic Era, Burning Crusade Classic and WoW Forever, when you unfocused a quest in EQ Objective Tracker or handed it in, any TomTom arrow Everything Quests had set went too, even one from Get Directions or the Quest Browser for another quest. Now only the arrow for the quest you let go of is taken down.", classic = true },
            } },
            { head = "Known Issues", items = {
                { "Some WoW Forever quests still mark faraway places. A quest new to WoW Forever whose item from the original game comes from nowhere in the zones where the quest is given or handed in keeps every place that item comes from.", forever = true },
            } },
        },
    },
    {
        version = "2.21.0", date = "2026-11-26",
        sections = {
            { head = "New Features", items = {
                { "Quests by Zone. The Quest Browser has a Zones page. Pick Zones at the top of its side panel to see a continent's zones, ordered by level, each with how many of its quests your character has done, and a check on a zone you have finished. Dungeons and raids share a menu entry, battlegrounds have one of their own, and Other holds your class's quests, profession quests, world event quests and a few more under headings of their own, such as fishing and cooking quests. Pick a zone to see its quests in groups: in your quest log, available to you, not yet (with what each still needs), completed, and not for you. A click on a quest opens its page, and Back returns to the zone. A quest is filed under the zone the game's quest log puts it under, and a quest the log files under a place with no map of its own, such as a starting area, under the zone where it starts. The count is only of the quests your character can still take or has taken: it leaves out quests closed to your character, such as another race's or class's, and the other branch of a choice you made with the quests that follow it, as well as repeatable quests and dailies.", classic = true },
                { "Quests by Zone on WoW Forever. The quests new to WoW Forever carry no quest log heading in Everything Quests' data, so they are filed under the zone where they start, except class and profession quests, which are listed under Other, and its Darkspear Islands battleground quests, which are filed under Battlegrounds.", forever = true },
            } },
            { head = "Improvements", items = {
                "Clearer option tooltips. The nameplate Position tooltip no longer calls it the enemy nameplate, since the icons also show on friendly NPCs. The Elite and boss marker tooltip no longer says that inside an instance only the mobs the game reports as bosses are marked, since on Classic Era and Burning Crusade Classic Everything Quests now knows the dungeon bosses itself. The Auto-turn-in tooltip now says what it does: it hands in finished quests for you and leaves a quest with a choice of rewards for you to pick.",
            } },
            { head = "Bug Fixes", items = {
                { "Dungeon bosses marked. On Classic Era and Burning Crusade Classic, the elite and boss marker on nameplate quest icons now marks dungeon bosses. These versions report most of them as ordinary elites, so Everything Quests now carries its own list of them, from the game's own encounter list, AllTheThings and a few names of its own.", era = true },
                "Quest links in chat. Shift-clicking a quest into chat did nothing when the game was set not to load its older chat functions, which it says it will remove. It now uses the game's current ones, and the older ones only where those are missing.",
                { "/eqsprobe tooltip inside a dungeon. On WoW Forever, /eqsprobe tooltip no longer stops with an error when you target a mob inside a dungeon.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "Some zones on the Zones page stay short of 100%. A few quests wait on an earlier quest the Quest Browser has no page for, so they stay under Not yet until you happen to do that quest, which the zone does not list. A few others can be taken only while another quest is in your log, so they stay under Not yet once that quest is handed in.", classic = true },
                { "No nameplate quest icons inside dungeons on WoW Forever. Inside a dungeon or raid, WoW Forever does not tell addons which mob a quest needs, so Everything Quests shows no quest icons on nameplates there.", forever = true },
                { "Two counts for a zone on WoW Forever. EQ Objective Tracker's zone progress bar counts a zone's quest chains and the quests that start there, while the Quest Browser's Zones page counts the quests the quest log files under the zone, so the two can show different numbers.", forever = true },
            } },
        },
    },
    {
        version = "2.20.0", date = "2026-11-25",
        sections = {
            { head = "New Features", items = {
                { "A flag for places to reach. A quest done by exploring a place or by bringing an escort to the end of its road now shows a purple flag on the world map and the minimap where that happens, such as the Fargodeep Mine for the Elwynn Forest quest of that name, and the TomTom arrow points there until the quest is done. Most of these places had no Everything Quests marker before. 117 Classic Era quests, 48 Burning Crusade Classic quests and 138 WoW Forever quests have one, and on Classic Era and WoW Forever five more whose place is inside a dungeon are marked at the dungeon entrance. On WoW Forever, where the game's own marker for a quest in your log sits at the place to explore, it stands in for the flag.", classic = true },
                { "Many more objective markers. Everything Quests now takes the places of objectives its own data had none for from AllTheThings and, on Classic Era and WoW Forever, QuestieDB, so more quests get objective markers and a TomTom arrow that follows them: 2,170 Classic Era quests have objective markers (1,777 before), 2,912 on Burning Crusade Classic (2,736 before) and 2,895 on WoW Forever (1,875 before). This gives the Darkshore quests WANTED: Murkdeep! and The Blackwood Corrupted their places, so their arrow points at Murkdeep's camp and at the bonfire where you summon the satyr. Thanks to wanderer361 for the report.", classic = true },
                { "Hand-ins for WoW Forever's own quests. Of the 1,358 quests new to WoW Forever that Everything Quests now marks with AllTheThings 5.4.18 (1,251 before), 1,329 now have a marker where you hand them in (173 before) and 692 have objective markers (97 before). The new hand-ins come from QuestieDB's WoW Forever player traces, so the \"?\" and the arrow can take you there, and the creatures and objects that give or take quests new to WoW Forever now have names from QuestieDB too (295 had none before, 2 still have none).", forever = true },
            } },
            { head = "Improvements", items = {
                { "Quest data corrected from QuestieDB. On Classic Era and WoW Forever, where QuestieDB's corrected data differs from Everything Quests' own, Everything Quests now follows it: who gives and takes a quest, required levels, races and classes, prerequisites, and where creatures and objects stand. QuestieDB's corrections are not applied on Burning Crusade Classic.", classic = true },
                { "No markers on every creature for items that drop anywhere. On Classic Era and WoW Forever, items that drop at random from many creatures, such as the gems Star Ruby and Jade, and cloth, leather and fish from fishing pools no longer put objective markers on every creature or pool they come from. Herbs keep their herb nodes.", classic = true },
                { "No arrow to the hand-in before you explore. On Classic Era and WoW Forever, a quest done by exploring a place, an escort or another scripted event whose place Everything Quests does not know now gets no TomTom arrow until it is done, rather than one pointing at where you hand it in. On WoW Forever the game's own marker for the quest is used first when there is one.", classic = true },
            } },
            { head = "Bug Fixes", items = {
                { "The two A Lesson to Learn druid quests. On Classic Era and WoW Forever, the Tauren and Night Elf versions had each other's quest numbers, so a druid's \"!\" for it could stay on the map after the quest was done. Each now has its own.", classic = true },
                { "Liquid Stone and A New Plague. On Classic Era and WoW Forever, Liquid Stone in the Badlands no longer asks for Alchemy, and three of the A New Plague quests in Tirisfal Glades are now marked for every Horde race, not only the Undead.", classic = true },
            } },
            { head = "Known Issues", items = {
                { "Some places are still unknown. A quest done by exploring or a scripted event whose place neither Everything Quests' data nor AllTheThings or QuestieDB knows still shows no flag. On Classic Era it gets no arrow until it is done, and on WoW Forever none unless the game marks it. On Burning Crusade Classic its arrow still points where you hand it in.", classic = true },
            } },
        },
    },
    {
        version = "2.19.1", date = "2026-11-24",
        sections = {
            { head = "Bug Fixes", items = {
                { "The TomTom arrow pointed at the wrong place for many quests. When you focused a quest in EQ Objective Tracker (on WoW Forever, the quest the game follows) or picked Get Directions for it in the Quest Browser, Everything Quests pointed TomTom's arrow at one place it had picked for the whole quest and never moved it. For many quests that place was where you hand the quest in, even before you had done anything, and for others it stayed on an objective you had already finished. An arrow set by clicking a quest's marker on the world map on Classic Era and Burning Crusade Classic also stayed on that marker after its objective was done. The arrow now points at the nearest place on your continent of an objective you still need, or at the marker you clicked, and stays there while that place still serves the quest, so it does not jump about as you walk. Once that place serves no objective you still need, it moves on a moment later to the nearest place that does, and once every objective is done it points at where you hand the quest in. If TomTom takes the arrow down when you arrive, it comes back the next time you finish an objective, unless you are still near that place and it is still the nearest one you need. When you focus a quest and Everything Quests knows no place for what is left of it, such as Murkdeep himself for the Darkshore quest WANTED: Murkdeep!, there is now no arrow rather than a wrong one. On WoW Forever the game's own map marker for the quest is used when there is one. The arrow comes once finishing an objective gives it a place, such as when the quest is ready to hand in. The Quest Browser no longer offers Get Directions for a quest in your log whose next place is unknown, where it used to send you to the quest's giver or its hand-in. Thanks to wanderer361 for the report.", classic = true },
                { "The Chain Guide's directions on WoW Forever follow the same places. For a quest in your log, clicking its card, Continue and Get Directions on the tracker's right-click menu now point the arrow at the nearest place of an objective you still need, or at the hand-in once the quest is ready, and the arrow then follows the quest as above. In a chain you track, the quest's pin on the world map sits at the nearest such place, and a quest in your log with no place known gets no pin rather than one at its quest giver or its hand-in.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "The arrow for quests done by exploring or an event still points at the hand-in. On Classic Era and Burning Crusade Classic, the arrow for a quest done by exploring a place, an escort or another scripted event, such as The Fargodeep Mine in Elwynn Forest, still points at where you hand it in before you have done it, as Everything Quests knows no place for those objectives yet.", era = true },
                { "The arrow stops following its quest after a reload. After a reload or at your next login, an arrow Everything Quests set no longer moves on as you finish objectives until you focus the quest or set its arrow again. TomTom may also bring back the old arrow, even after you hand the quest in, until Everything Quests next sets or clears its arrow. On WoW Forever the quest the game follows is picked up again, so its arrow follows it again, while on Classic Era and Burning Crusade Classic EQ Objective Tracker starts each login and reload with no quest focused.", classic = true },
            } },
        },
    },
    {
        version = "2.19.0", date = "2026-11-24",
        sections = {
            { head = "New Features", items = {
                "Pick your nameplate icons. The Nameplate Quest Icons card in the Map tab has two new menus. Kill icon sets the icon on mobs you need to kill: the green skull as before, a red skull badge or crossed swords. Loot icon sets the icon on mobs that drop an item one of your quests needs: the Everything Quests logo as before, an orange sack badge or a backpack. A Preview row under them shows your picks.",
                "Elites and bosses stand out. A quest mob you can attack that is an elite, a rare elite or a boss now gets a marker on its nameplate icons, on by default: they wear a gold crown. The new Elite and boss marker menu also offers a gold ring around the icons, a boss skull in place of the kill icon with a gold ring around any other icon, or None. The marker goes on kill icons, loot icons and a quest's own item alike, and a quest's own item inside the gold ring is cropped round. Inside a dungeon, raid or other instance only mobs the game reports as bosses are marked, since nearly every mob there is elite.",
                { "EllesmereUI's nameplates. With EllesmereUI's nameplates, Everything Quests' icons now sit beside EllesmereUI's own health bar for the Left and Right positions, clear of the border or level box it draws there, and move with it when it grows or shrinks. As with ElvUI, if you have never switched Everything Quests' nameplate icons on or off yourself, they start off while EllesmereUI's nameplates are loaded, and a question at login asks which addon's quest icons you want. If you moved Everything Quests' icons with the X offset to line them up with EllesmereUI's bar, you may want to set it back to 0.", era = false },
            } },
            { head = "Improvements", items = {
                "A chat bubble on friendly NPCs your quests need. A friendly NPC one of your quests needs now gets a chat bubble on its nameplate whatever language your game is in, with how many are left when more than one. Before, the bubble needed an objective written in English with \"speak\" or \"talk\" in it, and other friendly NPCs showed the Everything Quests logo or a skull. Objectives to loot an item and a quest's own item keep their icons. The game hides friendly nameplates unless you turn them on in its options.",
            } },
            { head = "Bug Fixes", items = {
                "Icons that change with a mob's side. When a quest NPC turns from friendly to hostile, or back, while its nameplate is showing, its icon now changes right away instead of at the next quest update.",
                "Texts that promised a \"!\". The tooltip of the \"Quest icons on nameplates\" box and the ElvUI question at login described a \"!\" that Everything Quests never draws on nameplates. The tooltip now names the icons it does draw, the login question no longer mentions a \"!\", and the question is now translated.",
            } },
            { head = "Known Issues", items = {
                { "Dungeon bosses may not be marked on Classic Era, Burning Crusade Classic and WoW Forever. Inside an instance only mobs the game reports as bosses are marked, and it is not yet checked which bosses these versions report that way, so a dungeon boss may go unmarked there.", classic = true },
                { "EllesmereUI's crowd control icons and Everything Quests' icons can overlap. EllesmereUI shows a mob's crowd control effects just right of its health bar by default, where Everything Quests' icons now sit with the default Right position. Moving EllesmereUI's crowd control icons elsewhere in its options keeps them apart.", era = false },
            } },
        },
    },
    {
        version = "2.18.0", date = "2026-11-22",
        sections = {
            { head = "New Features", items = {
                { "Hide a quest from your map. On the world map, Shift-click a gold \"!\" with no chat box open to pick which of the quests waiting there to hide, or tick \"Hide from the map\" on a quest's page in the Quest Browser. A hidden quest leaves the world map, the minimap and the Quest Browser's \"Available to you\" list, for that character only. NPC tooltips still list it, and the Quest Browser still finds it. To bring a quest back, pick \"Hidden by you\" in the menu above the Quest Browser's list, open the quest and untick \"Hide from the map\".", classic = true },
                "Choose which quests are accepted for you. Auto-accept and auto-turn-in now have their own Auto-questing card under /eqs > General, and auto-accept has four new boxes. Skip escort quests and Skip gray quests are on, and Skip repeatable quests and Skip PvP quests are off. Each one leaves those quests for you to accept by hand. With Skip gray quests on, a gray quest is no longer accepted even when it is the only one on offer. On Classic Era and Burning Crusade Classic, and on WoW Forever for the quests it shares with Classic Era, Skip escort quests covers every quest the game also offers to the rest of your group when you take it. Besides escorts, these include a hunter's Taming the Beast, some class, holiday, dungeon and battleground quests and, on Burning Crusade Classic, some daily quests, such as the Call to Arms battleground dailies and Blast the Gateway. Untick it to have those accepted for you again. If a quest is accepted for you that should have been left for you, or left for you when it should have been accepted, please let me know on Discord or in the CurseForge comments.",
                "Decline quests shared in battlegrounds. A new box, off by default. While you are in a battleground, a quest another player shares with you is declined, and a line in your chat names it.",
                "Pick the key that pauses auto-questing. Alt still pauses auto-accept, auto-turn-in and joining group quests, as well as the new battleground decline, and a new Pause key menu sets Shift, Ctrl or no key instead. Holding the key as you start talking to someone now keeps that whole conversation in your hands until its windows close, not only the window that was open when you pressed it.",
            } },
            { head = "Improvements", items = {
                "Repeatable quests are no longer handed in for you. A new box under auto-turn-in, Skip repeatable turn-ins, is on, so repeatable, daily and weekly quests are left for you to hand in, and a stack of cloth meant for reputation is not handed in one quest after another. Untick it to have them handed in for you as before.",
            } },
            { head = "Bug Fixes", items = {
                { "The game's PvP warning is no longer skipped. On retail and WoW Forever, auto-accept took quests that flag you for PvP without the warning the game shows first. Such a quest is now always left for you to accept, whatever Skip PvP quests says, so the game can ask you to confirm it.", era = false },
                "A tooltip that was no longer true. The tooltip of the General tab's \"After an update\" setting said new features always ship switched off, which stopped being true when some started shipping on.",
            } },
            { head = "Known Issues", items = {
                { "WoW Forever's own escorts can still be accepted for you. On WoW Forever, Skip escort quests knows the quests WoW Forever shares with Classic Era, not the ones new to it, so its own new escorts and Taming the Beast quests may still be accepted for you.", forever = true },
                { "A hidden quest can still show on WoW Forever. WoW Forever marks a quest giver itself when you are near, and a chain you track in the Chain Guide still marks its next step, even for a quest you hid.", forever = true },
            } },
        },
    },
    {
        version = "2.17.0", date = "2026-11-21",
        sections = {
            { head = "New Features", items = {
                { "Quests no one can take are no longer marked. Quests from one-time world events that have ended, such as the Ahn'Qiraj war effort and the Scourge Invasion, and quests no longer in the game, such as Horns of Nez'ra and the old mount swap quests on Classic Era and Losing Gracefully on Burning Crusade Classic, lose their \"!\" on the map, in the Quest Browser and on NPC tooltips. This hides 155 quests on Classic Era and 144 on Burning Crusade Classic. On Season of Discovery the Scourge Invasion still runs, so its quests stay marked there. The Quest Browser still finds these quests and says why they are not offered. Which quests these are comes from the AllTheThings addon's quest data, and I checked each quest it lists as no longer in the game against Wowhead.", classic = true },
                { "The later raids WoW Forever has not opened are no longer marked. On WoW Forever, the quests of the later raids, such as Blackwing Lair's last quests, Zul'Gurub, Ahn'Qiraj and Naxxramas, along with the Ahn'Qiraj war effort, the Scourge Invasion and quests no longer in the game, lose their \"!\" and leave the Chain Guide: 398 quests in all. The raid quests come back in a later update, once AllTheThings adds that content to its WoW Forever quest data.", forever = true },
                { "Daily quests on Burning Crusade Classic. From this update on, a daily quest you hand in loses its \"!\" until the daily reset, and the Quest Browser says you did it today. This covers 106 daily quests, among them the Netherwing, Ogri'la and Sha'tari Skyguard dailies.", era = true },
            } },
            { head = "Improvements", items = {
                "The options window can be dragged partly off the screen. You can now drag the /eqs options window past the left, right and bottom edges of the screen, so it covers less of the game. Its title bar always stays in reach. The window opens at the left edge again after a reload.",
                { "Level ranges on Classic Era and Burning Crusade Classic. Quests offered only within a range of levels are no longer marked once you are past the top of that range, and the Quest Browser shows the whole range: on Classic Era the Warsong Gulch and Arathi Basin quests and the Basic and Standard care packages, 50 quests, and on Burning Crusade Classic The Battle for Arathi Basin! and the Basic and Standard care packages, 14 quests.", era = true },
                { "No more ranges past the level cap. On WoW Forever, a level range that ends at or above level 60 turns no one away, so the Quest Browser no longer shows one: the level 60 battleground quests read \"Requires level 60\" rather than \"Requires level 60 to 69\", and the level 50 versions of The Battle for Darkspear Islands! read \"Requires level 50\" rather than \"Requires level 50 to 60\".", forever = true },
                { "More of WoW Forever from playing it. 34 quests gained markers for their objectives or where they are handed in: 23 on Zephras Isle, among them The Strange Hermit, Free the Hollows, Crab Season and Al'Aketh Assassins, and the rest in Orgrimmar, Tirisfal Glades and Undercity. Welcome to Azeroth, which a character was offered without first doing The Earthen Ring, no longer waits for it, so in the Chain Guide it and Exploring the Horde now form a chain of their own under Mulgore rather than sitting in the Tower Defense chain under Zephras Isle. Ten quest givers and finishers that had no name are now named on their markers, among them the Strange Hermit and Fendaal Windstone on Zephras Isle.", forever = true },
                { "The zone progress bar counts what you can do. On WoW Forever, EQ Objective Tracker's zone progress bar now also leaves out the Scourge Invasion, the later raids WoW Forever has not opened, quests no longer in the game and quests whose only quest giver in that zone will not talk to you, so some capitals count fewer quests: for a new Human warrior, Stormwind goes from 150 to 147, and for a new Orc warrior, Undercity from 61 to 59.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "Quests only the other faction can take are no longer marked for you. Everything Quests' quest data marked some quests for both factions though only one faction's quest givers offer them. This affected 20 quests on Classic Era and WoW Forever, among them the Alterac Valley quest Rise and Be Recognized and Honoring a Hero at the Harvest Festival, and 112 on Burning Crusade Classic, among them the Honor the Flame and Hallow's End quests.", classic = true },
                { "Only the quest givers who will talk to you are shown. For quests both factions can take where some quest givers talk to only one faction, such as Theldurin the Lost and Journey to the Marsh, the map, the Quest Browser, its zone list and NPC tooltips now show only the givers who will talk to you: 17 quests on Classic Era and WoW Forever, 20 on Burning Crusade Classic.", classic = true },
                { "Warlock quests for the right faction. Some versions of Knowledge of the Orb of Orahil, and on Classic Era and WoW Forever also of In Search of Menara Voidrender, were marked for the other faction's warlocks, and on WoW Forever the Chain Guide listed the other faction's trainer for them.", classic = true },
                { "The Valley of Trials chain under Durotar. On WoW Forever, the Chain Guide filed the Valley of Trials quests, such as Your Place In The World and Cutting Teeth, under Orgrimmar, because the chain began with The New Horde, a quest given in Orgrimmar that is no longer in the game. They are now filed under Durotar.", forever = true },
                { "Could I get a Fishing Flier? in the right capital. The Alliance and Horde versions of this quest were each marked, and handed in, in the other faction's capital. The Horde version is now in Orgrimmar and the Alliance version in Ironforge.", classic = true },
                { "Membership Card Renewal for the right faction. The Horde and Alliance versions of this Gnomish Engineering quest had each other's quest giver and the quest that comes before it, so the Horde version was never marked. The Horde version is now marked at Oglethorpe Obnoticus in Booty Bay and the Alliance version at Tinkmaster Overspark in Ironforge.", classic = true },
            } },
            { head = "Known Issues", items = {
                { "The Isle of Quel'Danas is still marked. On Burning Crusade Classic, most of the Sunwell Plateau and Isle of Quel'Danas quests stay marked before that content opens on your realm.", era = true },
                { "Some quests that may be gone stay marked. On Burning Crusade Classic, 15 quests AllTheThings lists as no longer in the game, such as Hex of Weakness, The Tome of Nobility and the care packages, stay marked, because I could not confirm they are gone.", era = true },
                { "A daily done before this update keeps its \"!\". On Burning Crusade Classic, a daily quest you handed in before this update, or while Everything Quests was turned off, stays marked until the next daily reset.", era = true },
                { "A world event run again is not marked. Ended events stay hidden even on a realm that runs one again, such as a new realm working through the content. The one exception is the Scourge Invasion on Season of Discovery.", classic = true },
                { "Molten Core is still marked on WoW Forever. Only the later raids are left out, so quests such as The Molten Core stay marked whether or not WoW Forever has opened that raid.", forever = true },
                { "Two WoW Forever quests keep their Classic Era details. The Darnassus Elune's Grace is marked at Astarii Starseeker, though WoW Forever moved it to Nara Meideros in Stormwind, and Mastering the Elements keeps its Classic Era faction, which WoW Forever may have changed.", forever = true },
            } },
        },
    },
    {
        version = "2.16.0", date = "2026-11-20",
        sections = {
            { head = "New Features", items = {
                { "Breadcrumb quests. A breadcrumb quest sends you to another quest giver. Deputy Willem's quest Eagan Peltskinner, for example, sends you to Eagan Peltskinner himself for Wolves Across the Border. On Classic Era, Burning Crusade Classic and WoW Forever, Everything Quests now does what the game does with them: a breadcrumb's \"!\" goes once a quest it leads to is in your quest log or handed in, and while you carry a breadcrumb, the quest it leads to is not marked until you hand the breadcrumb in. Which quests are breadcrumbs comes from the AllTheThings addon's quest data.", classic = true },
                { "A line in chat when you skip a breadcrumb. When you accept a quest while you could still have done the breadcrumb quest that leads to it, a line in chat names that breadcrumb, as the game stops offering it. Nothing is said for a breadcrumb you could not have taken, or when you came by another breadcrumb. Click a quest in the line to open it in the Quest Browser. It is on by default: \"Warn when you skip a breadcrumb quest\", in the General card of the General tab.", classic = true },
            } },
            { head = "Improvements", items = {
                { "The Quest Browser knows breadcrumbs. A breadcrumb quest is tagged \"Breadcrumb\", its \"Leads to\" card names the quests it leads to, and a quest it leads to lists it under \"Breadcrumb quests that lead here\". The reason a quest is not on offer now says when a breadcrumb in your log comes first, or when a quest a breadcrumb leads to is already in your log or done.", classic = true },
                { "Breadcrumbs in the Chain Guide. On WoW Forever, a breadcrumb quest now sits in the chain of the quest it leads to, marked \"(optional)\". It is left out of the chain's progress, the chain's next step never points at a breadcrumb you have not taken, and one you carry keeps its map pin.", forever = true },
                { "Breadcrumbs no longer decide a chain's zone. On WoW Forever, a chain is now filed under the zone where its first quest that is not a breadcrumb starts, rather than where its breadcrumb is handed out, so some chains moved: Journey to Stonetalon Peak is now under Stonetalon Mountains instead of Ashenvale, and Elmore's Task under Stormwind City instead of Elwynn Forest. EQ Objective Tracker's zone progress bar counts each chain in its new zone.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "Quests you can pick up without their breadcrumb are now marked. Everything Quests' quest data listed many breadcrumbs as something you had to finish first, so if you skipped one, the quest it leads to never got its \"!\" and the Quest Browser said an earlier quest had to be finished first. This affected 87 quests on Classic Era, 136 on Burning Crusade Classic and 86 on WoW Forever, among them Wolves Across the Border in Elwynn Forest, Jitters' Growling Gut in Duskwood and Wild Hearts in Silverpine Forest.", classic = true },
                { "Securing the Supply Lines is marked after Taking Back Silithus. On Classic Era and WoW Forever, Everything Quests' quest data treated Taking Back Silithus and the quest it leads to, Securing the Supply Lines in Silithus, as two ways to go, so once you handed the breadcrumb in, Securing the Supply Lines was no longer marked.", classic = true },
                { "Breadcrumbs no longer keep their \"!\" forever. 34 breadcrumb quests on Classic Era, 69 on Burning Crusade Classic and 52 on WoW Forever stayed marked after you took a quest they lead to, among them The Ashenvale Hunt from Orgrimmar and from Thunder Bluff, Kingly Shakedown in Ironforge and The Quartermaster in Alterac Valley.", classic = true },
            } },
            { head = "Known Issues", items = {
                { "Breadcrumbs are only as complete as the quest data. A breadcrumb the AllTheThings quest data does not mark as one still keeps its \"!\" after you take the quest it leads to.", classic = true },
            } },
        },
    },
    {
        version = "2.15.0", date = "2026-11-20",
        sections = {
            { head = "New Features", items = {
                { "Hover an NPC to see its quests. On Classic Era, Burning Crusade Classic and WoW Forever, an NPC's tooltip now lists the quests in your log that you hand in to it, with a yellow \"?\" once a quest is ready to hand in and a grey icon while you are still working on it, then the quests it offers you, with a gold \"!\". Ready quests come first, then the ones you are working on, then the offers, each nearest your level first, with its level in the color of how hard it is for you, and a quest on offer that you can repeat says \"Repeatable quest\" on the right. The offers are the quests the NPC would give you now, as far as Everything Quests' quest data knows, even ones your map's filters hide, such as low-level or dungeon quests, and holiday quests only while their world event is running. Up to five are listed, then how many more. Enemies show none. It is on by default: \"Show an NPC's quests on its tooltip\", in the Tooltips card of the Map tab.", classic = true },
                { "281 more WoW Forever quests, 141 of them in Mount Hyjal. Everything Quests now knows 1,283 quests new to WoW Forever, up from 1,002, the new ones from the newest WoW Forever quest data of the AllTheThings addon. 1,251 of them have a marker where you pick them up and a Quest Browser entry, every one of them named, and 1,216 of those carry the level they need. Most of the new ones are for characters from level 51 to 60, among them 141 in Mount Hyjal, and 32 more are in Azshara, most of them for levels 44 to 50.", forever = true },
            } },
            { head = "Improvements", items = {
                { "More markers from playing Forever. 46 quests new to WoW Forever now have a marker where you hand them in, and 30 have markers for their objectives, most of them on Zephras Isle, among them The Cirrusfly Queen, Havoc in the Highlands and Blood Tithe. The Grave Knight now has a hand-in marker at Melisara in Hillsbrad Foothills.", forever = true },
                { "More Forever quests wait for the quest before them. An Acquaintance in Southshore now waits for Troll Witchery, Take Two With Water and Magics of the Drowned City wait for An Acquaintance in Southshore, and the second The Eye of Bhossca, a rogue quest in Silverpine Forest, waits for the first.", forever = true },
                { "Important Heirlooms, in Ironforge, is now marked for Horde characters too, as the newest quest data has it.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "Some NPCs do not list every quest. A quest you hand in to an object, or to someone inside a dungeon, and a quest given out inside a dungeon, get no line.", classic = true },
                { "Most quests new to WoW Forever have no hand-in yet, so the NPC who takes one in does not list it on its tooltip.", forever = true },
                { "Battleground quest givers list earlier level brackets. On Classic Era and Burning Crusade Classic, the quest data has no top level for battleground quests, so their givers, such as Field Marshal Oslight and Deathmaster Dwire in the Arathi Highlands, list every bracket you have reached, and early in a bracket the earlier bracket's quests can come first.", era = true },
                { "Some daily quests all show at once. On Burning Crusade Classic, the daily quests the game picks one of each day, such as the dungeon and cooking dailies in Shattrath City and the fishing dailies in Terokkar Forest, are all listed.", era = true },
                { "Some quests show as ready to hand in too early. On Classic Era and Burning Crusade Classic, the game does not mark a quest you only deliver as complete, so Everything Quests shows a quest with no objectives in your log as ready to hand in. A quest you finish by doing something your quest log does not count, such as using a quest item, looks the same until it is done, so it can show the yellow \"?\" early. Any quest can also show it for a moment right after you accept it, until the game sends its objectives. Escorts and quests finished by exploring show as in progress until they are done.", era = true },
                { "On WoW Forever, a quest's level color on an NPC's tooltip can differ from your quest log's, and a quest you failed is not listed by the NPC who gave it.", forever = true },
                { "Two dungeon quests no longer count as dungeon quests. Take Two With Water and Magics of the Drowned City are picked up outside their dungeon, and the newest quest data now names a quest that comes before them. Everything Quests counts a quest new to Forever that belongs to a dungeon as a dungeon quest only when the quest data names no earlier quest for it, or no start point, so these two no longer count: the \"Dungeon and raid quests\" filter no longer hides them, the Quest Browser and Quest History no longer say \"Dungeon or raid\" for them, and EQ Objective Tracker's zone progress bar can now count them.", forever = true },
                { "The new quests have no hand-in or objective markers of their own yet. Everything Quests marks the quests added in this update only where you pick them up: the quest data they come from has no hand-ins for them, and Everything Quests does not read its objectives yet. Once one is in your log, the game's own map markers still show where to go, and with TomTom so does the tracker's arrow.", forever = true },
            } },
        },
    },
    {
        version = "2.14.0", date = "2026-11-19",
        sections = {
            { head = "New Features", items = {
                { "The tracker's Distance sort works on Classic Era and Burning Crusade Classic. These versions of the game cannot tell an addon how far away a quest is, so EQ Objective Tracker's Distance sort did nothing there. Everything Quests now measures it from its own quest data: from you to the nearest spot of an objective you have not finished, or to where you hand the quest in once it is finished, or when Everything Quests has no spot for any of its objectives. The nearest quest comes first and the list re-sorts as you move. Quests on another continent, quests Everything Quests cannot place, such as one whose objectives it can place are done while one it cannot place is left, and every quest while you are inside an instance, such as a dungeon, raid or battleground, go to the bottom. It needs EQ Objective Tracker 2.18.0 or later: pick Distance as the Sort Order on its Tracker tab, or on the tracker's sort button.", sub = "QuestDistance" },
            } },
        },
    },
    {
        version = "2.13.0", date = "2026-11-19",
        sections = {
            { head = "New Features", items = {
                { "Your quests point the way from the edge of the minimap. Each quest in your log now keeps one marker at the nearest spot its markers would show, such as an objective, or where you hand it in once it is finished, from any zone on your continent. When that spot is out of the minimap's range, the marker stays on the edge of the minimap, in the direction to go, and fades the farther away it is. In range in your own zone, it gives way to the quest's usual minimap pins. Quests you can pick up get no marker. Turn it off with Keep each quest's nearest marker on the minimap's edge, in the Map tab under Show objective pins on the minimap.", classic = true },
            } },
            { head = "Improvements", items = {
                { "Quests that need a profession are marked only for characters who have it. A quest that asks for a profession or another skill, such as Riding on Burning Crusade Classic, is no longer marked as one you can pick up until your character has that skill at the rank it needs. Skill bonuses, such as a racial one, count toward the rank. The Quest Browser now names the skill, such as Requires Alchemy at rank 20, and says when you do not have it yet.", classic = true },
                { "A scale for minimap pins. A new Minimap pin scale slider in the Map tab sets the size of the quest pins on the minimap.", classic = true },
                { "Minimap pins fade under your arrow, and their tooltip lists the pins beside them. With Fade markers that cover your position ticked, minimap pins on top of your arrow fade too, as the world map's do. Hovering a minimap pin now also lists the quests whose pins sit beside it, as the world map's tooltip does.", classic = true },
            } },
            { head = "Bug Fixes", items = {
                { "Party progress and announcements on WoW Forever recognize your own character again. Every WoW Forever character now has a surname, and Everything Quests compared your group's messages with your first name only. Your own quest progress could be listed as a party member's, and with Hide announcements from other players ticked, your own announcements were hidden as well.", forever = true },
                { "Quest History keeps each WoW Forever character apart. It kept each character's records under its first name and realm, so two characters with the same first name on one realm shared them. It now uses the full name. Each character's records move to it the first time it logs in, and where two characters shared them, the first of the two to log in keeps them.", forever = true },
                "Objective announcements in some languages can now be sent. In some languages, a finished objective's text carries a code the game uses to pick the right form of a word, such as singular or plural, and group chat refuses a line containing one, so those announcements were never sent. Everything Quests now writes out the right word before sending.",
            } },
            { head = "Known Issues", items = {
                { "While any heading in your Skills tab is collapsed, quests that need a profession are marked whether or not you have it, because Everything Quests cannot read the whole list. Open the headings and they are checked again.", classic = true },
            } },
        },
    },
    {
        version = "2.12.0", date = "2026-11-18",
        sections = {
            { head = "New Features", items = {
                { "The TomTom arrow for the focused quest can be turned off on WoW Forever. WoW Forever draws its own arrow to the quest you focus, and with TomTom installed Everything Quests points a TomTom arrow there too. A new box in the Tracker card of the General tab, TomTom arrow for the focused quest, lets you leave that to the game's arrow. It starts ticked, so nothing changes unless you untick it. Unticked, focusing a quest no longer sets a TomTom arrow, whatever focused it: a click on a quest in the tracker, a click on a quest marker on the map, a quest you just accepted, or the quest focused again when you log in. Quests are still focused as before, and the game's own arrow and the tracker's highlight stay. You still get a TomTom arrow when you ask for directions: Get Directions on the tracker's right-click menu, Get Directions or a click on a location in the Quest Browser, a click on a quest or on Continue in the Chain Guide, and a chain you track in the Chain Guide, which moves the arrow to its next step each time you hand in one of its quests. While the box is unticked, such an arrow stays when you focus another quest, until TomTom clears it as you arrive or you set another, and after you reload or log out it goes the next time a quest is focused. Unticking the box takes down a TomTom arrow set by focusing a quest, and ticking it again points the TomTom arrow at the quest focused now, as focusing it would. Without TomTom the box is dimmed, unless another addon is standing in for TomTom, in which case the TomTom arrows Everything Quests sets go to that addon, and the box's tooltip says so. Requested by Chonaki.", forever = true },
            } },
        },
    },
    {
        version = "2.11.0", date = "2026-11-15",
        sections = {
            { head = "New Features", items = {
                { "432 more WoW Forever quests, 163 of them in Riverglades. Everything Quests now knows 1,002 quests new to WoW Forever, up from 570, the new ones from the newest WoW Forever quest data of the AllTheThings addon. 977 of them have a marker where you pick them up and a Quest Browser entry, every one of them named, and 942 of those carry the level they need. Most of the new ones are for characters from level 31 to 40, among them 163 in Riverglades for both factions. Many others are in Desolace, Stranglethorn Vale, Shen'dralas, Alterac Mountains, Arathi Highlands and Azshara.", forever = true },
            } },
            { head = "Improvements", items = {
                { "More markers from playing Forever. 27 quests new to WoW Forever now have a marker where you hand them in, and 14 have markers for their objectives, among them Tomb Weed, Remnants of War and Wild Eyes.", forever = true },
                { "More Forever quests wait for the quest before them. 15 quests new to WoW Forever are now marked only once you have done the quest that comes before them, among them A Curious Pair after Diplomatic Incident, An Underrated Talent after A Moon-Kissed Blade, Bandarion Keep after Remnants of War, The Hermit Tanner after Vrang's Game, Trouble in the Valley after The Hermit Tanner, Watching the Roads after Dalaran's Intentions and Highland Hides after Young Crocolisk Skins. The second Stalk With The Earthmother in Thunder Bluff now waits for the first, and is marked only for the classes that can take the first.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "Tomb Weed was marked only for Undead characters. It is now marked for every Horde character once Doom Weed is done.", forever = true },
                { "The Bandarion Keep quests were hidden from Orcs. A Righteous Cause, Leonid's Letter, As Above, So Below and The One That Got Away were marked only for Undead characters. Like Bandarion Keep itself, they are now marked for Orcs too, and As Above, So Below and The One That Got Away wait for A Righteous Cause.", forever = true },
                { "One of the dwarf shamans' Call of Earth quests needed level 10. The one offered in Ironforge and Dun Morogh is now marked from level 4, like their other Call of Earth quests.", forever = true },
                { "A Scribbled Letter in Northshire was marked for night elf warriors. The letter from Marshal McBride is now marked for human hunters.", forever = true },
                { "Thunderhorn's Report was marked for Undead characters. It is now marked only for Tauren, once Wildmane Cleansing is done.", forever = true },
                { "One Secure the Mountain in Dun Morogh waited for an optional quest. The one from Senir Whitebeard in Kharanos is now marked without the optional quest that leads to it.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "The new quests have no hand-in or objective markers of their own yet. Everything Quests marks the quests added in this update only where you pick them up: the quest data they come from has no hand-ins for them, and Everything Quests does not read its objectives yet. Once one is in your log, the game's own map markers still show where to go, and with TomTom so does the tracker's arrow. Everything Quests' own markers will come from playing Forever.", forever = true },
                { "Three dungeon quests no longer count as dungeon quests. The Wrath of Rath'mael, The New Plague and Highland Hides are picked up outside their dungeons, and the newest quest data now names a quest that comes before each of them. Everything Quests counts a quest new to Forever that belongs to a dungeon as a dungeon quest only when the quest data names no earlier quest for it, or no start point, so these three no longer count: the \"Dungeon and raid quests\" filter no longer hides them, the Quest Browser and Quest History no longer say \"Dungeon or raid\" for them, and EQ Objective Tracker's zone progress bar counts them.", forever = true },
                { "Some Skyborne quests are marked for other characters. Many Zephras Isle quests can only be taken by Skyborne characters, but Everything Quests cannot yet record \"Skyborne only\" in its quest data, so they are marked for other characters, a character who is not Skyborne can see a Zephras Isle zone in the Chain Guide, and the Quest Browser can say \"Races: Alliance\" for a quest only the High Order can take. The same goes for the two druid quests named Moonglade that are new to Forever: the one from Sheldras Moontree in Stormwind and the one from Turak Runetotem in Thunder Bluff are for Skyborne druids only, but they are marked for every druid of their faction, so a Tauren druid can see two Moonglade quests at Turak Runetotem. The new Call of Fire from Beram Skychaser in Thunder Bluff is for Windshaper shamans only, but it is marked for every Horde shaman, beside the Call of Fire he already gives.", forever = true },
                { "A few quest chains new to Forever still show more than one step at once. Where the quest data does not say which step a quest comes after, or says it only for some characters, Everything Quests marks that quest as soon as you can take it. This affects the third Stalk With The Earthmother in Thunder Bluff, the first steps of A Lesson in Divinity in Undercity and Tirisfal Glades, the druids' The Great Cat Spirit in Darnassus, Thunder Bluff and Moonglade, and Call of Water steps in Ironforge, Loch Modan and Silverpine Forest, so a later step can be marked before an earlier one, and a quest giver can show two or three quests with the same name.", forever = true },
            } },
        },
    },
    {
        version = "2.10.0", date = "2026-11-07",
        sections = {
            { head = "New Features", items = {
                { "A zone progress bar on WoW Forever. EQ Objective Tracker's zone progress bar counts the game's questlines, which WoW Forever does not have, so on its own it shows nothing there. Everything Quests now counts the zone for it: the quests of the Chain Guide's chains for the zone you are in and the other quests that start there, only those your character can take, your own class quests included. Left out are dungeon and raid, repeatable, profession and holiday quests, the quests of the Ahn'Qiraj war effort, which WoW Forever may never run, and quests whose only way in is a quest another race or class must do. A quest counts as done once you have handed it in. Most quests the game will no longer offer you leave the total, as they leave a chain's progress in the Chain Guide: the other half of an either-or pair, an earlier step you skipped by taking a later one, or a quest whose level range you are past. So in most zones the bar can reach 100%, and its total can drop as you play. A cave or building counts toward the zone around it, and each capital city is a zone of its own, where many chains start, so a capital's total is large. A quest counts in every zone where it starts and in the zone its chain is filed under. While the bar is on, the Chain Guide's quest tooltips and the Quest Browser say why a quest is left out. This needs EQ Objective Tracker 2.13.0 or later, with Show zone progress bar turned on in its Appearance tab.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "The zone progress bar can stop short of 100% where a quest is for Skyborne characters only. Everything Quests cannot yet record \"Skyborne only\" in its quest data, so for a character who is not Skyborne such a quest counts toward the total but can never be handed in. Among them are the Skyborne welcome quests in Stormwind, Orgrimmar, Alterac Mountains and Mulgore, some Zephras Isle quests and a few druid quests, such as one in Moonglade.", forever = true },
                { "A few quests never read as handed in. The game does not record some quests as done, such as Digging Through the Dirt in Duskwood, so once handed in they stay in the zone progress bar's total and that zone's bar stops short of 100%. Onu is meditating in Darkshore has no hand-in at all in the quest data, so it holds the Alliance's Darkshore bar short too.", forever = true },
                { "Quests offered only below a reputation stay in the zone progress bar's total. Once your standing is past such a quest's limit the game no longer offers it, but it still counts, so that zone's bar stops short of 100%. This is mostly the two Avast Ye quests in Stranglethorn Vale, which most characters are never offered, and a few Argent Dawn quests in Eastern Plaguelands.", forever = true },
                { "Some dungeon and raid quests still count toward the zone progress bar. Where the quest data files one under a zone instead of its dungeon, such as some Scholomance quests in Western Plaguelands and some dungeon quests new to WoW Forever, it counts like any other quest there and can still be handed in.", forever = true },
            } },
        },
    },
    {
        version = "2.9.2", date = "2026-11-06",
        sections = {
            { head = "Bug Fixes", items = {
                { "Some followed quests got no TomTom arrow on WoW Forever. When you followed a quest, for example by clicking it in EQ Objective Tracker, Everything Quests pointed TomTom's arrow at places in its own quest data. For most quests new to WoW Forever, that data has no place yet for their objectives or hand-in, such as That Shadowvale Green Elixir and Tomb Weed in Tirisfal Glades, so following one gave it no arrow unless the Chain Guide had already set one for it, and clicking again did not help. For such a quest Everything Quests now asks the game where it is leading you for the quest, or else where it marks the quest on the map of the zone you are in or of the quest's own zone, and points the arrow there when the game has an answer. Quests its own data places keep the arrow they had. For such a quest in your log, clicking it in a Chain Guide chain, pressing Continue there, or picking Get Directions on the tracker's right-click menu now finds it from another zone too and opens the map on its zone, and without TomTom its coordinates are printed in chat. In a chain you track, its pin on the world map now sits at the game's marker where there is one, as it already did while you were in its zone, rather than where the quest starts.", forever = true },
                { "An old Everything Quests arrow could be left behind in TomTom. TomTom saves its waypoints and brings them back after a reload or at your next login, unless you turned that off in its options, but by then Everything Quests had lost track of its own arrow. So when it next pointed its arrow at another place or quest, or cleared it, the old one stayed behind. Everything Quests now removes its own leftover arrows whenever it sets or clears its arrow. The cleanup leaves your own waypoints and those of other addons alone.", classic = true },
            } },
        },
    },
    {
        version = "2.9.1", date = "2026-11-05",
        sections = {
            { head = "Bug Fixes", items = {
                { "Nameplate quest icons could cause an error on WoW Forever. In 2.8.1 and 2.9.0, with the Position set to Right, the default, Everything Quests measured where a nameplate's level badge sat. The game refuses that in some situations, such as combat, and then Everything Quests caused a Lua error (\"Can't measure restricted regions\"), so that nameplate showed no quest icons. It no longer measures the badge: on WoW Forever the badge always sits right of the health bar, so on the game's own nameplates the icons start right after it, in combat too. Thanks to lanjian625 for the report.", forever = true },
            } },
        },
    },
    {
        version = "2.9.0", date = "2026-11-05",
        sections = {
            { head = "New Features", items = {
                { "Level ranges on WoW Forever. Some quests are offered only within a range of levels, such as the Warsong Gulch and Arathi Basin quests, each for one ten-level bracket, and the Basic and Standard battleground care packages. Everything Quests now knows the top of each range, from the WoW Forever quest data of the AllTheThings addon. Once you are past it, the quest is no longer marked on the map, the Quest Browser says \"You are past the highest level this quest is offered at.\", and the Chain Guide dims it and leaves it out of the chain's progress. The Quest Browser and the Chain Guide's tooltip show the whole range, such as \"Requires level 30 to 39\". 59 quests have a range so far.", forever = true },
            } },
            { head = "Improvements", items = {
                { "23 more WoW Forever quests. Everything Quests now knows 570 quests new to WoW Forever, up from 547, all of the new ones from the newest WoW Forever quest data of the AllTheThings addon. 552 of them have a marker where you pick them up and a Quest Browser entry, every one of them named, and 522 of those carry the level they need. Most of the new ones are class quests or quests in the capitals, five of them in Orgrimmar.", forever = true },
                { "More markers from playing Forever. 21 quests new to WoW Forever now have a marker where you hand them in, and 11 have markers for their objectives, among them Sticks and Bones, The Great Outdoors and Discipline.", forever = true },
                { "The dwarf shamans' Call of Water and Call of Fire come one step at a time. On WoW Forever, the quest data now gives the order of the steps in these two chains, so a step is marked only once you have done the one before it. The one exception is the Call of Water step at the Minor Manifestation of Water in Silverpine Forest, which is still marked as soon as you can take it. Before, every Call of Water step and the first two Call of Fire steps were marked at once. Both chains are now marked only for dwarf shamans, rather than for any Alliance shaman. The Horde chains of the same names, the Call of Fire on Zephras Isle among them, are unchanged.", forever = true },
                { "More Forever quests wait for the quest before them. Wild Eyes, Return to Quinn (Again), Her Name Is Olgra and A Difficult Path are now marked only once you have done the quest that comes before them. So are the fifth Arugal's Folly at Dalar Dawnweaver, once you have done the fourth, the second of the two night elf druid quests named The Great Cat Spirit, once you have done the first, and the later steps of A Lesson in Divinity, each once you have done the one before it.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "Elemental Unrest waited for Harmony in Balance. On Zephras Isle it was marked only once you had done Harmony in Balance, but the game offers it without that, so it is now marked either way.", forever = true },
                { "Rascally Rodents marked kobolds in Echo Ridge Mine. In Elwynn Forest on WoW Forever, Everything Quests had taken the item this quest needs to be Melted Candle, so it marked every kobold that drops one, including the Kobold Laborers in Echo Ridge Mine. What has been gathered by playing Forever no longer settles which item the quest needs, so for now Everything Quests marks no kobolds for it.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "Some Skyborne quests are marked for other characters. Many Zephras Isle quests can only be taken by Skyborne characters, but Everything Quests cannot yet record \"Skyborne only\" in its quest data, so they are marked for other characters, a character who is not Skyborne can see a Zephras Isle zone in the Chain Guide, and the Quest Browser can say \"Races: Alliance\" for a quest only the High Order can take. The same goes for the two new druid quests named Moonglade: the one from Sheldras Moontree in Stormwind is for Skyborne druids only, and the one from Turak Runetotem in Thunder Bluff very likely is, but they are marked for every druid of their faction, so a Tauren druid can see two Moonglade quests at Turak Runetotem.", forever = true },
                { "A few quest chains new to Forever still show more than one step at once. Where the quest data does not say which step a quest comes after, or says it only for some characters, Everything Quests marks that quest as soon as you can take it. This affects Stalk With The Earthmother in Thunder Bluff, the first steps of A Lesson in Divinity in Undercity and Tirisfal Glades, the Tauren druids' The Great Cat Spirit in Moonglade and one Call of Water step in Silverpine Forest, so a later step can be marked before an earlier one, and a quest giver can show two or three quests with the same name.", forever = true },
            } },
        },
    },
    {
        version = "2.8.1", date = "2026-11-03",
        sections = {
            { head = "Bug Fixes", items = {
                { "Nameplate quest icons covered the level on WoW Forever. Forever shows a nameplate's level in a small badge just right of the health bar, where the quest icon and its count started, so they covered it. With the Position set to Right, the default, they now start just after the level badge, level with the health bar. With a nameplate addon that replaces the game's own nameplates, such as ElvUI, they sit where they did before. The X offset now counts from the end of the badge, so if you had changed it, setting it back to 0 puts the icons just after the badge.", forever = true },
            } },
            { head = "Notes", items = {
                { "Patch 12.1.7. On retail Everything Quests is now marked up to date for patch 12.1.7, so the game will not treat it as out of date once 12.1.7 is out.", retail = true },
                { "A new description in the AddOns list. On Classic Era, Burning Crusade Classic and WoW Forever, Everything Quests' description in the game's AddOns list now names more of what it does there, such as the Quest Browser and Quest History, and no longer says \"limited and growing\" or \"a work in progress\".", classic = true },
            } },
        },
    },
    {
        version = "2.8.0", date = "2026-10-25",
        sections = {
            { head = "New Features", items = {
                { "Quest History on Classic Era and Burning Crusade Classic. Every quest you turn in is recorded across your characters, with what it paid and, for a quest you accept from this update on, how long you held it. The Quests page lists them to search, filter by character, date or type, and sort, and the Stats page shows your streak, your activity day by day, your totals, trends over time and this session. Each character's past quests are added the first time it logs in after this update, without dates. The Type filter uses the Quest Browser's groups, and right-clicking a quest opens its Quest Browser page where it has one. Open it with /eqs history or from the History tab in the options window. There is no Chain Timeline page, because it lists the Chain Guide's chains.", sub = "HistoryFrame", era = true },
            } },
            { head = "Improvements", items = {
                "A video tutorial. There is now a video tutorial for Everything Quests on YouTube. The About tab's Tutorials card lists it: click YouTube to copy its link.",
                "Updated Korean. Some of the Korean wording is updated. Translated by labrie75.",
            } },
            { head = "Known Issues", items = {
                { "Some past quests in Quest History show as \"Quest #12345\" on Classic Era and Burning Crusade Classic. A past quest added the first time a character logs in after this update takes its name from the game or from Everything Quests' quest data. When neither has it, the quest keeps its number, because these versions of the game cannot be asked for a quest's name.", sub = "HistoryFrame", era = true },
            } },
        },
    },
    {
        version = "2.7.0", date = "2026-10-18",
        sections = {
            { head = "New Features", items = {
                "Search your settings. The options window has a search box at the top of its sidebar. Type a word and it lists the settings and cards that match it, by name or by the card or tab they sit on, each with where it sits, such as Map > Coordinates. Click a result, or press Enter for the first one, to open its tab, scroll to it and light it up for a moment. It searches names, not tooltips.",
            } },
            { head = "Improvements", items = {
                { "Two more hand-in markers. Crocs of the Sky and From the Ashes, in the Wetlands on WoW Forever, now have a marker where you hand them in.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "Dungeon quests new to WoW Forever count as dungeon quests. A quest new to Forever that belongs to one of its dungeons and needs no earlier quest now counts as a dungeon quest: \"Dungeon and raid quests\" under \"Hide these quests on the map\" hides it, the Quest Browser tags it \"Dungeon or raid\", and Quest History's Type filter lists it as one. That is about half of the dungeon quests new to Forever that are marked on the map. Before, none of them did.", forever = true },
                { "The Great Windborne Cat Spirit is for druids. On WoW Forever it was marked for every class at level 20. It is the Skyborne druids' version of The Great Cat Spirit, so it is now marked only for druids.", forever = true },
                { "No \"Races: Alliance, Horde\" on Skyborne quests. For ten quests only Skyborne characters can take, nine of them on Zephras Isle, the Quest Browser said \"Races: Alliance, Horde\", which reads as open to everyone. It now shows no race line for them, as for any quest the data does not limit by race.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "About half of the dungeon quests new to WoW Forever that are marked on the map still do not count as dungeon quests. One that follows an earlier quest and starts outside the dungeon, such as Unending Torment in Undercity or Destruction in Deadmines, is left out, because many quests like that are handed in somewhere else.", forever = true },
                { "Some Skyborne quests are marked for other characters. Many Zephras Isle quests can only be taken by Skyborne characters, but Everything Quests cannot yet record \"Skyborne only\" in its quest data, so they are marked for other characters, a character who is not Skyborne can see a Zephras Isle zone in the Chain Guide, and the Quest Browser can say \"Races: Alliance\" for a quest only the High Order can take.", forever = true },
            } },
        },
    },
    {
        version = "2.6.1", date = "2026-10-17",
        sections = {
            { head = "Improvements", items = {
                { "A legend for the world quest ring colors. In the World Quests tab, each reward filter's icon is now round and sits inside the ring that world quests of that type wear on the world map, so the list of filters is also a guide to the ring colors. Hover the \"Filters by reward type\" title to read what the rings mean, including the larger yellow ring of the world quest you are following.", retail = true },
            } },
            { head = "Bug Fixes", items = {
                { "PvP and Pet battles icons. The PvP and Pet battles reward filters in the World Quests tab, and their rows in the reward summary of the World Quests panel beside the world map, showed no icon, because they pointed at icons the game does not have. They now show a PvP icon and a pet battle icon.", retail = true },
            } },
        },
    },
    {
        version = "2.6.0", date = "2026-10-17",
        sections = {
            { head = "New Features", items = {
                { "211 more WoW Forever quests. Everything Quests now knows 534 quests new to WoW Forever, up from 323. Most of them come from the WoW Forever quest data of the AllTheThings addon, which it publishes under the MIT License, and the rest were gathered by playing Forever. 530 of them have a marker where you pick them up and a Quest Browser entry, every one of them named, and 501 of those carry the level they need. Tirisfal Glades, the Wetlands, Mulgore, Durotar, Teldrassil, the Barrens, Silverpine Forest and Stormwind City gain the most, and quests for Forever's new dungeons are among them.", forever = true },
            } },
            { head = "Improvements", items = {
                { "More Forever quests know what they need. 26 Forever quests that were marked with no level requirement now carry one, so Show of Force and the others are no longer marked before you are high enough to take them. 23 quests that were marked for both factions, most of them on Zephras Isle, are now marked only for the faction that can take them.", forever = true },
            } },
            { head = "Bug Fixes", items = {
                { "The second Destruction in Deadmines quest was marked at the wrong quest giver. On WoW Forever it was marked at Sentinel Hill, on the Alba Fairmoon who gives the first Destruction in Deadmines, rather than at the Alba Fairmoon who offers it in the south of Westfall. It is now marked where she was seen.", forever = true },
            } },
            { head = "Known Issues", items = {
                { "Some Skyborne quests are marked for other characters. Many Zephras Isle quests can only be taken by Skyborne characters, but Everything Quests cannot yet record \"Skyborne only\" in its quest data, so they are marked for other characters, a character who is not Skyborne can see a Zephras Isle zone in the Chain Guide, and the Quest Browser can say \"Races: Alliance\" for a quest only the High Order can take, or \"Races: Alliance, Horde\" for one only Skyborne characters can take.", forever = true },
                { "Dungeon quests new to Forever do not count as dungeon quests. This includes every quest for Forever's new dungeons. \"Dungeon and raid quests\" under \"Hide these quests on the map\" does not hide them, and the Quest Browser and Quest History do not list them as \"Dungeon or raid\".", forever = true },
                { "A few quest chains new to Forever show every step at once. Where the quest data does not say which step comes first, or says it only for some characters, Everything Quests marks them all, so a few quest givers, such as one in Thunder Bluff and one in the Wetlands, show two to four quests with the same name.", forever = true },
                { "Some Chain Guide zones belong to the other faction. On WoW Forever, Alliance characters see an Orgrimmar zone holding the Horde's Ahn'Qiraj war effort quests, and Horde characters an Ironforge zone holding the Alliance's, because those quests carry no faction in the quest data. Warlock class chains also list the other faction's warlock trainer, because the quest data gives a few of their quests to the wrong faction.", forever = true },
                { "Many quest givers new to Forever have no name yet. Their markers still show where to go, but the tooltip, the Quest Browser and the Chain Guide cannot say who is standing there.", forever = true },
            } },
        },
    },
    {
        version = "2.5.0", date = "2026-10-17",
        sections = {
            { head = "New Features", items = {
                { "Open the Chain Guide from the tracker. On retail and WoW Forever, the right-click menu of a quest on EQ Objective Tracker now has Open Chain Guide, below Open in Map & Quest Log. It opens the Chain Guide on that quest's chain with the quest highlighted, and it is there only for a quest the Chain Guide lists. A quest that sits in two chains opens the one you are following, as the quest log's Chain button does. Thanks to user_2igf1k3nab5s7rpa for the request.", era = false },
            } },
            { head = "Improvements", items = {
                "Copy boxes keep their link. Every box in Everything Quests that shows a link to copy, such as the Discord invite or the links on the About tab, now puts the link back if you type over it, so a stray key can no longer change it before you copy it.",
            } },
            { head = "Bug Fixes", items = {
                "Scroll bars drag the right way. In Everything Quests' windows, pressing a scroll bar's thumb made the view jump to the far end, so dragging seemed to run backwards. The thumb now stays where you pressed it and follows the cursor, and a press on the bar away from the thumb moves the thumb there.",
                { "The Quest Browser's search box lets go of the keyboard. On Classic Era and Burning Crusade Classic, the search box kept the keyboard after you clicked somewhere else, so the keys you pressed to move typed into it instead. It now lets go as soon as you left-click outside it.", classic = true, sub = "QuestBrowser" },
            } },
        },
    },
    {
        version = "2.4.0", date = "2026-10-15",
        sections = {
            { head = "New Features", items = {
                { "The Promise of Tomorrow in the Chain Guide. Patch 12.1.5's campaign has its own place after The Curse of Ula'tek, with its chapters in order: What Slept Below, Sins of the Past and To the Faithful. The Chain Guide reads the chapters and their quests from the game, so a chapter added later appears on its own.", retail = true },
                { "Into the Labyrinth. The five quests that take you into the Labyrinth of Kindo'jan are listed under Eversong Woods, where its entrance is. The game also lists them under Sins of the Past, so they show there too, beside the chapter's own first step, since they need nothing from the campaign. The quest log's Chain button, a search and History open the one you are following, or else Sins of the Past.", retail = true },
                { "The Catalyst's Voidcore and Venomstone quests. The five quests from In the Catalyst's Shadow to Ascending with Venomstones are listed under Voidstorm as one chain named after the first, with A Nebulous Endeavour branching off after Umbral Blessings of the Catalyst. The game files these quests under no questline, so their order comes from the quests each one requires.", retail = true },
            } },
            { head = "Improvements", items = {
                { "Chain Guide map pins. Following a chain now pins each step that is not in your quest log wherever the game gives its starting point on the map you are looking at. Before, each such step was pinned on one map only: its stored point's, or the first the Chain Guide found it on, and it looked only on the map you stood on and the maps it lists for the chain's zone.", retail = true },
                { "The Chain Guide's next step. When a quest from a chain is in your quest log, the Chain Guide now takes it as your next step in that chain, as WoW Forever's Chain Guide already did: Continue, the arrow set after you hand in a step, the map pin that reads Your next step, and where the chain opens all go to it. Before, they went to the first unfinished quest in the chain's order even then, which could be one you had passed over or one on a branch you were not doing. Clicking the card of a quest you have not picked up now sends you to a step before it only when the quest needs that step, following the lines between the cards, and otherwise gives the quest's own directions. Before, such a click went to the chain's first unfinished quest whenever one came earlier, even on a branch the quest does not need.", retail = true },
                { "Coordinates make way for the game's own. On retail and WoW Forever, Everything Quests' coordinates under the minimap stay hidden while the game shows its own there, from its Player Minimap Coordinates option. The world map readout leaves out the mouse position while the game shows it, from Cursor Map Coordinates, and your position while the game shows that, from Player Map Coordinates. The game turns all three on by default, so unless you have changed them you now see only the game's readouts. If an interface addon hides or fades out the game's readouts, Everything Quests' show as before. To keep Everything Quests' instead, for example for two decimals, turn the game's off in its options under Map Coordinates.", era = false },
            } },
            { head = "Bug Fixes", items = {
                { "Campaigns missing from the Chain Guide. If the game had not loaded its campaign data when the Chain Guide first looked for a campaign's chapters, they could stay missing from the Chain Guide. It now asks again each time it looks, until the game has them.", retail = true },
                { "Theft Tracking's first quest is optional. In the Theft Tracking chain in Eversong Woods, the first quest only sends you on to the next two, so it now reads as optional and no longer counts toward the chain's progress. NEXT, Continue and a click on a later card no longer send you to it, and it is no longer pinned on the map.", retail = true },
            } },
            { head = "Notes", items = {
                { "Translations. The two new option tooltip lines are in all six languages.", era = false },
            } },
        },
    },
    {
        version = "2.3.1", date = "2026-10-11",
        sections = {
            { head = "Improvements", items = {
                "What's New catches you up. From this update on, if you skip an update or two, What's New shows each one you missed that brought something new for your version of the game, up to the last three, each under its version and date when there are several. Before, it showed only the newest. A fresh install no longer opens it, and the chat link option follows the same rule.",
            } },
            { head = "Bug Fixes", items = {
                { "World quest pin icons. The reward icon on each world quest pin is now round and sits inside its colored ring, where the corners of a square icon used to cover it. Thanks to Lorade for the report.", retail = true },
                { "World quest ring colors. Gear rings are now blue, reputation purple and pet battles cyan, as intended. Before, the gold ring art turned them green, orange and yellow-green.", retail = true },
                { "World quest pin scale. The World Quests tab's pin scale slider now keeps world quest pins at the size you set. Before, the map put them back to the default size as soon as they appeared.", retail = true },
                { "Chain Guide map pins. On the world map, the ring of a quest you are on is now blue and the ring of one that comes later gray, as intended. Before, the gold ring art made a quest you are on as green as a finished one, and one that comes later olive.", era = false },
            } },
        },
    },
    {
        version = "2.3.0", date = "2026-10-09",
        sections = {
            { head = "New Features", items = {
                { "Quest History on WoW Forever. Every turn-in across your characters, with the Quests, Chain Timeline and Stats pages from retail. The first time each character logs in, History adds the quests that character has already done, named from Everything Quests' own quest data, and any quest the data cannot name is asked of the server one at a time. The Type filter and sort use the Quest Browser's groups: dungeon or raid, world event, class, profession and repeatable. The Chain Timeline shows the Forever Chain Guide's chains you have made progress in, right-clicking a quest opens its chain, and hovering a quest in the Chain Guide shows the date this character finished it.", forever = true },
                { "A tab and a key for the Quest Browser. On Classic Era, Burning Crusade Classic and WoW Forever the options window has a Quest Browser tab in place of the button on the General tab, and the game's Key Bindings have a Toggle Quest Browser key you can set.", sub = "QuestBrowser" },
                "Only what applies to your version. From this update on, What's New and the About tab's changelog leave out what your version of the game does not have, and the About tab lists Everything Delves only on retail, where it runs. A /eqs command or a key your version does not have now says so, where most did nothing before.",
            } },
            { head = "Improvements", items = {
                { "Chain Guide dates for this character. Hovering a quest in the Chain Guide shows the date this character finished it, no longer the date another of your characters did.", retail = true },
                { "Quicker name and Type sorts in History when your history is long.", retail = true, sub = "HistoryFrame" },
            } },
            { head = "Bug Fixes", items = {
                "Key Bindings. Everything Quests' section is now headed Everything Quests instead of EVERYTHINGQUESTS, with Toggle Options, Toggle Chain Guide and Toggle Quest Browser together under it.",
                "Scroll bars clear of the resize grip. In the Chain Guide, the Quest Browser and History, the scroll bars now end before the corner grip, so dragging from the end of a scroll bar scrolls instead of resizing the window.",
                { "History's \"Total quests with reward data\" now counts only the quests that earned XP or gold.", retail = true, sub = "HistoryFrame" },
                { "History's filter bar in German no longer runs past the window's edge at its smallest size.", retail = true, sub = "HistoryFrame" },
            } },
            { head = "Notes", items = {
                "Translations. The new and reworded lines are in all six languages, and a French line in History's entry count was corrected.",
            } },
        },
    },
    {
        version = "2.2.0", date = "2026-10-06",
        sections = {
            { head = "New Features", items = {
                "A new look for the Quest Browser. On Classic Era, Burning Crusade Classic and WoW Forever the Quest Browser now has the same style as the options window and the Chain Guide, in a larger window you can resize and maximize, which remembers its size and closes with Escape. The search field, the menu of all quests, the ones available to you, the ones in your log or the ones you have done, and This zone only sit above the list, and while This zone only is ticked the title bar names your zone. In the list, quests you can pick up now, by the same rules and filters as the map's gold markers, and quests in your log stand out, the others are dimmed, and quests you have done carry a check. The quest you pick fills the right side: a line saying where you stand, marked with the game's own \"!\" and \"?\" or a check, then its requirements, where it starts, its objectives, where it is handed in and what it is part of, leads to or rules out, each in a card of its own. A new Get Directions button opens the map and points you at the quest: for a quest in your log where its arrow points, and otherwise where it starts or is handed in, on your own map when it can be. The search field's tooltip now explains quotes and quest IDs.",
                "A new look for Quest History. On retail the History window now has the same style, in a larger window you can resize and maximize, which remembers its size and closes with Escape. Its six tabs become three pages in a side panel: Quests, Chain Timeline and Stats. Quests lists your turn-ins in two-line rows with the character, the zone and how long you held each quest, with search, character, date and type filters and a sort by date, name or type. Chain Timeline lists every chain you have made progress in, and a click on one shows the date of each of its quests. Stats gathers Streak, Activity, Totals, Trends and This Session as cards on one page, with large figures, the activity heatmap and the trend bars in the accent color, and each change against the day or week before keeps its plus or minus sign, no longer colored green or red. The whole Stats page now updates as you turn in quests and earn gold while it is showing. Re-scan names and Export sit at the foot of the side panel, and Export opens the page's text in a window to copy it from, the Stats page with every card in it.",
                "A new look for What's New. The notice after an update now has the same style, with the Discord button beside the close button. Escape now closes it too, and counts as having read it.",
            } },
            { head = "Improvements", items = {
                "Chain Guide lines that no longer seem to join unlinked quests. Where the lines into a row of quests would have shared one run, so that a quest seemed to lead to one it does not, each set of quests with the same quests before them now gets a lane of its own, a few pixels apart, and a lane breaks where another line crosses it. Hovering a quest card lights up its own lines in the accent color, in every chain.",
                "Long labels in the options window. The Discord button in German, French and Russian and the Chain Guide tab in French now wrap onto a second line instead of being cut off. With this version installed, EQ Objective Tracker's settings window gets the same fix.",
                "Windows that come to the front. A click on the Chain Guide, the Quest Browser, History or What's New brings it in front of the others, the Chain Guide opened from History comes to the front, and EQ Objective Tracker's settings window opens in front of them. A window opened during combat closes with Escape once combat ends.",
                "What's New keeps your choice. Unticking \"Don't show these again\" now brings back the way you had the notice shown, Popup or Chat, even after a reload.",
            } },
            { head = "Bug Fixes", items = {
                "The options window's scale readout now shows the scale in use when your screen cannot fit the one you picked, instead of the old figure until you changed tab.",
                "Chain Guide lines are now a whole number of screen pixels wide, where some drew 2 pixels wide and others 3.",
                "The Chain Guide's \"Drag to resize\" hint is no longer covered by the sideways scroll bar.",
                "A Chain Guide search in another alphabet that finds nothing now shows what you typed under the field, where Cyrillic or Chinese text could come out as empty boxes on a client in English or another language written in the Latin alphabet.",
                "One Zul'Aman chain drew its leftmost quest card cut off at the window's left edge.",
                "Right-clicking a History row now opens the Chain Guide scrolled to that quest, and finds a quest that is one of a step's alternatives, which it used to say was not part of any chain.",
            } },
            { head = "Notes", items = {
                "One look across the windows. The options window, the Chain Guide, the Quest Browser, History and What's New now share one look.",
                "Patch 12.1.5. On retail Everything Quests now loads on patch 12.1.5 without the out-of-date warning, and no longer lists 12.0.5.",
            } },
        },
    },
    {
        version = "2.1.0", date = "2026-10-05",
        sections = {
            { head = "New Features", items = {
                "A new look for the Chain Guide. On retail and WoW Forever the Chain Guide window now has the same style as the options window and EQ Objective Tracker 2.0. A zone picker at the top of the left panel lists every zone that has chains, on WoW Forever with its level range, and the chains of the zone you pick sit in one list below it, each with how many of its quests you have done, a map pin on the chain you track and a check on a finished one. Each quest is a card with its name and, on a second line, its level, and on WoW Forever who gives it. The game's own \"!\" and \"?\" mark a quest you can pick up or have in your log, a check marks a quest you have done, a NEXT tag and an accent edge mark your next step, and an ON QUEST tag marks a quest you are on. The lines between quests run at right angles, and on WoW Forever a quest with many follow-ups shows them in a panel of their own. A chain narrower than the window is centered in it. Above the chain sit its name, its level range, how much of it you have done and a progress bar, with the Track and Continue buttons, and the buttons to hide or show the left panel and to go back and forward. The title bar names the zone you are looking at, beside the options, maximize and close buttons. Tooltips, dragging to pan, the mouse wheel, Shift-click to link a quest in chat and, on WoW Forever, right-click to open the Quest Browser work as before.",
            } },
            { head = "Improvements", items = {
                "Search answers in the window. Type a quest's name or ID in the field under the zone picker and the Chain Guide jumps to that quest and highlights it, even in the chain already shown. A search that finds nothing says so under the field instead of in chat.",
                "The Chain Guide stays on your screen. Escape now closes the window outside combat, and at a large window scale it shrinks to fit your screen instead of running off the top of it, coming back to its own size when the scale goes down.",
            } },
            { head = "Notes", items = {
                "Coming next. The What's New window, the Quest Browser on Classic Era, Burning Crusade Classic and WoW Forever, and History on retail get the same new look in coming updates.",
            } },
        },
    },
    {
        version = "2.0.0", date = "2026-10-03",
        sections = {
            { head = "New Features", items = {
                "A new options window. /eqs opens a redesigned options window in the same style as EQ Objective Tracker 2.0: a sidebar with an icon for each tab, and every setting grouped into cards, with its description in the tooltip as before. Map settings have a Map tab of their own (quest pins, pin size and limit, quests you can pick up and their filters on Classic, coordinates, tooltips and nameplate icons), and the General tab keeps auto-questing, announcements, party progress, the Quest Browser on Classic, the tracker and profiles. Some settings, such as the nameplate icon's position and size or the coordinate decimals, are dimmed while the setting they depend on is off. On retail the World Quests reward and faction filters sit in two columns, with every faction in one card under its expansion. Reset all settings, Clear chain cache and Wipe history, which cannot be undone, sit in red at the bottom of their tab. The About tab has a new description of what Everything Quests does on your version of the game, and lists EQ Objective Tracker first among my other addons. Every setting keeps its saved value.",
            } },
            { head = "Improvements", items = {
                "Prompts and menus in the same style. Everything Quests' prompts, such as switching trackers, resetting settings, naming a new profile or copying a link, use the new look, and so does the right-click menu of a world quest pin or of a quest in the zone list on retail.",
            } },
            { head = "Bug Fixes", items = {
                "The zone quest list showed nothing with world map pins off. On retail the list of world quests beside a zone map was built from the world map pins, so with \"Show world quest pins on the world map\" off it stayed empty. It now lists the zone's world quests whether the pins are shown or not.",
                "The zone list menu could act on another quest. A menu opened from the zone list could track or follow a different world quest if the list refreshed while it was open. It now always acts on the quest you right-clicked.",
                "A Russian word in the changelog showed as empty boxes. On English, German, French and other clients whose main font has no Cyrillic letters, the About tab now draws that line in a font that has them.",
            } },
            { head = "Notes", items = {
                "Everything Quests' other windows, the Chain Guide, the Quest Browser, History and What's New, keep their current look for now and get the same new look in a future update, starting with the Chain Guide.",
            } },
        },
    },
    {
        version = "1.55.0", date = "2026-10-03",
        sections = {
            { head = "New Features", items = {
                "The Chain Guide on WoW Forever. The Chain Guide window now opens on WoW Forever too. Forever has no quest line data of its own for Classic quests, so the guide builds its chains from Everything Quests' own quest data the first time you open it: every quest your character can take, joined to the quests that lead to it and follow it. A chain is named after its first quest, and chains are grouped by the zone where they start, with zones listed by level and the guide first opening on your current zone. Each quest shows whether you have done it, have it in your log, can pick it up now or cannot yet, and hovering it names who gives it and, where Everything Quests knows it, who takes it back and, when you cannot take it yet, why. Quests you skipped by finishing a later step, or closed off by taking another branch, are shown as such and left out of the chain's progress. A quest with many follow-ups that lead nowhere else, such as the Camping 101 quests, shows them in a gold frame of their own rows rather than one very wide row. Right-click a quest to open it in the Quest Browser, which now names the chain a quest belongs to. Track a chain to see its quests on the world map, use Continue for a TomTom arrow to your next step, and search by quest name or ID. The quest log's details now have a Chain button that opens the quest's chain, and EQ Objective Tracker's Chain Guide icon, its Get Directions menu entry, Shift-click on the minimap button and the Chain Guide key binding all work on Forever now, along with the Chain Guide tab in /eqs.",
            } },
            { head = "Improvements", items = {
                "Quests new to Forever are marked where they are offered. Such a quest used to be marked at every spot its giver stands, so a giver who moves during a storyline marked each of its quests at all of those spots. Each quest new to Forever is now marked where it is actually offered, so those extra markers are gone, and one of the Dwarf shaman quests named Call of Earth is now marked in Dun Morogh instead of Durotar and Mulgore.",
                "More WoW Forever quests. Everything Quests now knows 323 quests new to WoW Forever, up from 312: six more gathered by playing Forever, and five that had no place to pick them up until now. 319 of them have a marker where you pick them up and a Quest Browser entry, all of them named, and 280 of those carry the level they need.",
                "A maximize button for the Chain Guide. A button beside the close button fills your screen with the Chain Guide window and puts it back the way it was, and the window remembers which you chose. This applies on retail too.",
            } },
            { head = "Bug Fixes", items = {
                "The Chain Guide's resize grip never showed. The grip in the window's bottom right corner never drew, so nothing told you the window could be resized. It now shows in gold, with \"Drag to resize\" beside it until you first resize or maximize the window, on retail and WoW Forever.",
            } },
            { head = "Known Issues", items = {
                "Some Skyborne quests are marked for other characters. Many Zephras Isle quests can only be taken by Skyborne characters, but Everything Quests cannot yet record \"Skyborne only\" in its quest data, so they are marked for other characters, a character who is not Skyborne can see a Zephras Isle zone in the Chain Guide, and the Quest Browser can say \"Races: Alliance\" for a quest only the High Order can take.",
                "Some Chain Guide zones belong to the other faction. Alliance characters see an Orgrimmar zone holding the Horde's Ahn'Qiraj war effort quests, and Horde characters an Ironforge zone holding the Alliance's, because those quests carry no faction in the quest data. Warlock class chains also list the other faction's warlock trainer, because the quest data gives a few of their quests to the wrong faction.",
                "Many quest givers new to Forever have no name yet. Their markers still show where to go, but the tooltip, the Quest Browser and the Chain Guide cannot say who is standing there.",
            } },
        },
    },
    {
        version = "1.54.0", date = "2026-09-30",
        sections = {
            { head = "New Features", items = {
                "Use Blizzard's quest tracker. A new checkbox in the Tracker section of the General tab turns off the EQ Objective Tracker window and brings back the game's own quest tracker, for players who prefer its look. The interface reloads to switch, in either direction, and EQ Objective Tracker has the same checkbox at the top of its own General tab. Everything Quests' map markers, tooltips and nameplate icons keep working, and so do EQ Objective Tracker's quest sounds, zone progress bar and, on retail, flight point highlight. The Everything Quests icon on the tracker, and on retail the Chain Guide icon and Get Directions, belong to the tracker window and go with it, so open Everything Quests with /eqs or the minimap button. On Classic Era and Burning Crusade Classic, clicking a quest's map marker still sets a TomTom arrow. \"Only show markers for quests you are tracking\" then follows the quests the game's tracker is watching. On Classic Era and Burning Crusade Classic the game's tracker starts with nothing watched, so shift-click quests in the quest log to watch them, up to the game's limit of five. On WoW Forever the quest you follow in the game's tracker still gets a TomTom arrow. The checkbox appears once EQ Objective Tracker is updated to 1.28.0, released alongside this version. Thanks to diana_winter for the request.",
            } },
        },
    },
    {
        version = "1.53.0", date = "2026-09-29",
        sections = {
            { head = "New Features", items = {
                "Hundreds more WoW Forever quests. Everything Quests now knows 312 quests new to WoW Forever, up from 36. Most of them come from the WoW Forever quest data of the AllTheThings addon, which it publishes under the MIT License, and the rest were gathered by playing Forever. 309 of them now have a gold marker where you pick them up and an entry in the Quest Browser: 142 on Zephras Isle, The Great Outdoors and the Camping 101 profession quests in the starting zones of every race, and new quests in Dun Morogh, Elwynn Forest, Westfall, Stormwind City, Ironforge, Orgrimmar and the Undercity, among others. Every one of them is named. Most quests gathered by playing Forever also show where to hand them in.",
            } },
            { head = "Improvements", items = {
                "Forever quests know what they need. Quests gathered on Forever used to carry no level requirement, so a few were marked before you could take them. Now 275 of the 309 Forever quests with markers carry the level they need, 192 are limited by race, and 152 wait until you have finished the quests that lead up to them. A few, such as Show of Force, still carry neither a level nor an earlier quest, so they can still be marked before you are high enough to take them. Class quests are limited to their class, and most of the Camping 101 quests count as profession quests, so \"Profession quests\" under \"Hide these quests on the map\" hides them too.",
            } },
            { head = "Known Issues", items = {
                "Some Skyborne quests are marked for other characters. Many Zephras Isle quests can only be taken by Skyborne characters, but Everything Quests cannot yet record \"Skyborne only\" in its quest data. Most of those quests are marked for every character, and the rest for every character of the same faction, and the Quest Browser can say \"Races: Alliance\" for a quest only the High Order can take.",
                "A few quests are marked in more than one place. Everything Quests marks a quest at every spot its giver stands, so a giver who moves during a storyline shows each of its quests at all of those spots. One of the Dwarf shaman quests named Call of Earth is marked in Durotar and Mulgore instead of Dun Morogh, because its giver is the one the Horde shaman quests of that name use there.",
                "Many quest givers new to Forever have no name yet. Their markers still show where to go, but the tooltip and the Quest Browser cannot say who is standing there.",
            } },
        },
    },
    {
        version = "1.52.0", date = "2026-09-28",
        sections = {
            { head = "Improvements", items = {
                "A loot icon on nameplates. An enemy that drops an item one of your quests needs now shows the Everything Quests logo over its nameplate. It used to show the skull, the same as an enemy you need to kill, so the two looked alike. Enemies you need to kill keep the skull, and a quest with an item of its own to use still shows that item.",
                "Whole factions in the Quest Browser. A quest open to every race of a faction now reads \"Races: Alliance\" or \"Races: Horde\" instead of listing each race. On WoW Forever the old list left out the Skyborne, who can take those quests too. A quest open to only some races of a faction still names them, so on Burning Crusade Classic a quest for the four original Alliance races still lists those four.",
                "Three more WoW Forever quests. Ingredients for the Forge in Loch Modan and Expanding Horizons in Darkshore now show where they start, and WANTED: Jai'vhanel in Darkshore shows where it starts and where to hand it in.",
            } },
            { head = "Bug Fixes", items = {
                "Your quest listed twice on WoW Forever mob tooltips. Forever lists your quest and its objectives on a mob's tooltip itself, and Everything Quests added a second copy under it. Everything Quests now leaves mob tooltips on Forever to the game, as it always has on retail. The game also lists your group's progress there, including for objectives you have already finished, so the group lines Everything Quests added to Forever mob tooltips in 1.51.0 are gone as well.",
                "No Everything Quests lines on WoW Forever item tooltips. Forever writes an objective with its count first, as in \"3/6 Fine Crab Chunks\", where Classic Era writes it last, as in \"Okra: 0/14\". Everything Quests only understood the second form, so it never recognized a Forever quest item. Hover a quest item you still need on Forever and your objective now appears under the game's own \"Quest Item\" line, with the group members who still need it.",
                "No Everything Quests lines on any Burning Crusade Classic tooltip. The quest lines Everything Quests adds to mob and item tooltips have never appeared on Burning Crusade Classic since they arrived in 1.43.0, and neither have the group lines 1.51.0 added to those tooltips. That client carries part of the newer tooltip system but never runs it on its tooltips, and Everything Quests was waiting on it. It now uses the same tooltip hooks as Classic Era.",
            } },
        },
    },
    {
        version = "1.51.0", date = "2026-09-27",
        sections = {
            { head = "New Features", items = {
                "See how far along your group is. Since 1.47.0, Everything Quests has shared quest progress with your group in the background, but nothing showed it. Now it does, for the quests in your own quest log. Hover an item and the group members who still need it appear under your own objective, with their counts. Hover one of the Everything Quests markers on the world map, or on the minimap on Classic Era, Burning Crusade Classic and WoW Forever, and the group members on that quest are listed in their class color. A kill, loot or object marker lists the members who still need that objective, and any other marker lists everyone on the quest with their progress, or \"Ready to turn in\" once they have finished. Hover a mob on Classic Era or Burning Crusade Classic and the group members who still need it appear under your own objective. On those flavors and on WoW Forever, a mob also lists the group members who still need an objective you have already finished. At most four members are listed under any one line, and the rest are counted. Progress comes from group members running Everything Quests and, where \"Read other quest addons as well\" is available and on, from members running other quest addons. It needs \"Share quest progress with your group\", which is on by default. On retail, mob tooltips are left to the game, so there the new lines appear on item tooltips and on the Everything Quests markers of the world map.",
            } },
            { head = "Improvements", items = {
                "More WoW Forever quest data, gathered by playing Forever. Eight more Forever quests now have markers. In Westfall, Testing the Wells, Murloc Gills and Harvesting the Harvesters show where they start, where their objectives are and where to hand them in, and The State of the Mines shows where it starts and where one of its two objectives is. In Northshire Valley, Rascally Rodents shows all three, Book Inventory shows where it starts and where to hand it in, Mining Consultant shows where it starts, and Nibbled-On Book shows where to hand it in. The Forever quest Good Steel in Elwynn Forest now has markers for where to find its item.",
                "The General options in two columns. The General tab of the options window now lays its settings out side by side instead of in one long list: the map, tooltip and nameplate settings on the right, and everything else on the left. There is about half as much to scroll through.",
            } },
            { head = "Bug Fixes", items = {
                "Two markers for one quest on WoW Forever. Forever draws its own marker for every quest in your log, and Everything Quests drew a second one beside it. On the world map, wherever the game draws its marker for a quest, Everything Quests now leaves it to the game, and that includes the hand-in mark of a finished quest. The kill, loot and object markers stay, because the game draws nothing like them. On the minimap, the same happens for the quests you are tracking. If the game's quest objectives are switched off on the world map, Everything Quests draws its own markers again on both maps, and switching quest markers off in the minimap tracking menu brings them back on the minimap. On the minimap, Everything Quests still leaves a quest NPC near you to the game either way, as the next fix describes. If you turned on the red ring around your quest markers, Everything Quests keeps drawing its own ringed marker at the game's markers on the world map, as on retail.",
                "Two marks over one quest NPC on the WoW Forever minimap. Forever marks the quest NPCs near you on the minimap itself: a \"!\" over someone with a quest you can pick up, and a \"?\" over someone you can hand a finished quest to, whether you track that quest or not. Everything Quests drew its own gold \"!\" under the first, and its own hand-in mark beside the second for a quest you had untracked. Near you, Everything Quests now leaves both to the game. Farther out, it still marks quest givers, and the hand-ins of quests you are not tracking. If you show low-level quests on the map, a giver offering only those keeps the Everything Quests \"!\" unless you also track low-level quests in the minimap tracking menu. Everything Quests also keeps its own mark for a quest started by an object or an item, or handed in at an object or inside a dungeon.",
            } },
        },
    },
    {
        version = "1.50.0", date = "2026-09-22",
        sections = {
            { head = "Improvements", items = {
                "New markers for quest objectives. On Classic Era, Burning Crusade Classic and WoW Forever, the markers Everything Quests draws on the world map and the minimap have been redrawn. The old ones were pale grey on a parchment map, so a zone with a lot of quests in it turned into a field of identical shapes. Each kind of objective now has its own color: red for something to kill, amber for something to loot, and green for something to use or pick up. Every marker carries a dark outline so it reads against the map, and the symbol inside is simpler. The markers are the same size as before, and the skull over a quest enemy's nameplate has not changed.",
                "Dungeon entrance markers have a symbol of their own. When a quest objective sits inside a dungeon, Everything Quests marks the way in rather than a spot you cannot reach. That marker used to be the objective's own symbol tinted blue, which was easy to read as \"the thing is right here\". It is now a blue archway, so an entrance looks like an entrance. A quest you have already finished that hands in inside a dungeon still shows the hand-in mark tinted blue.",
            } },
            { head = "Known Issues", items = {
                "Two markers for one quest on Forever. A quest in your quest log can show the game's own marker beside the Everything Quests one, on the world map and the minimap. A fix is planned.",
                "The Forever beta may still forget every addon's settings when the game restarts. That is a bug in the beta client itself, reported to Blizzard. While it lasts, Everything Quests starts from its default settings on each launch.",
            } },
        },
    },
    {
        version = "1.49.0", date = "2026-09-21",
        sections = {
            { head = "New Features", items = {
                "A quest database for WoW Forever. Until now Everything Quests used the Classic Era quest data on Forever, which knows none of the quests new to Forever. Forever now has data of its own: the Classic Era data adjusted to Forever's maps, plus quests gathered by playing Forever itself. That adds 25 Forever quests so far, most of them on Zephras Isle and in Elwynn Forest. Most of them now have a marker where you pick them up, a marker where you hand them in and a Quest Browser entry, and more will follow as they are gathered. Quests gathered on Forever do not carry a level requirement yet, so a few may be marked before you are high enough to take them.",
            } },
            { head = "Bug Fixes", items = {
                "Quest markers in Stormwind City and Redridge Mountains were in the wrong place on Forever. Forever draws four maps over different ground than Classic Era does: Stormwind City, Redridge Mountains, Mulgore and Eastern Plaguelands. Markers from the Classic Era data landed off target on all four, far off in Stormwind and about 110 yards east of the right spot in Redridge. The markers on those maps are now converted to Forever's own. Stormwind and Redridge have been checked in game, and Mulgore and Eastern Plaguelands are converted the same way but not yet checked. Classic Era and Burning Crusade Classic are unaffected.",
                "Skyborne characters got no markers for quests they could pick up. The Skyborne races are new to Forever and have no place in the quest data's race lists, so Everything Quests could not tell which quests a Skyborne character can take. It showed none, and the Quest Browser could not answer either. A Skyborne character is now treated as their faction: a quest open to every race of the Alliance, or of the Horde, is marked for them. A few quests limited to particular races, such as some Stormwind mage quests, stay hidden for Skyborne characters until we can confirm that Forever offers them.",
            } },
            { head = "Known Issues", items = {
                "Two markers for one quest on Forever. A quest in your quest log can show the game's own marker beside the Everything Quests one, on the world map and the minimap. A fix is planned.",
                "The Forever beta still forgets every addon's settings when the game restarts. That is a bug in the beta client itself, reported to Blizzard, and until it is fixed Everything Quests starts from its default settings on each launch.",
            } },
        },
    },
    {
        version = "1.48.0", date = "2026-09-18",
        sections = {
            { head = "New Features", items = {
                "WoW Forever support, as a work in progress. Everything Quests now loads on WoW Forever with its Classic Era set of features, without the retail-only Chain Guide, World Quests and Quest History. So far the world map markers have been checked there, both for the quests in your log and for quests you can pick up. For a quest Forever shares with Classic Era, the world map shows the kill, loot and hand-in spots from the Classic Era data. The other features, including the minimap markers, the Quest Browser, nameplate icons, auto-accept and auto-turn-in, quest links and the group features, are included but not yet tested on Forever. Quests that are new to Forever are not in the Classic Era data yet. While one of those is in your quest log, the world map still marks it using the game's own quest data, but it has no marker before you pick it up and no Quest Browser entry. A Forever quest database is planned. Right now the Forever beta forgets every addon's settings when the game restarts. That is a bug in the beta client itself, reported to Blizzard, and until it is fixed Everything Quests starts from its default settings on each launch. Forever is still in beta, so reports are very welcome.",
            } },
        },
    },
    {
        version = "1.47.0", date = "2026-09-16",
        sections = {
            { head = "New Features", items = {
                "Quest announcements in party and raid chat. Everything Quests can post a line to your group when you accept a quest, finish one of its objectives, hand it in or abandon it. Choose where the lines go under /eqs > General > Quest announcements: nobody, your party, your raid, or both. Each kind of line has its own switch, and abandoned quests stay quiet unless you turn them on. Nothing is sent until you pick a channel, and Also print to your own chat lets you see what would go out before anyone else does. Each line carries the quest the same way a shared quest link does, and anyone else running Everything Quests sees it marked with the Everything Quests logo. On retail, world quests and bonus objectives are not announced as accepted or abandoned just because you passed through their area.",
                "Hide quest announcements from other players. A new checkbox, Hide announcements from other players, hides the quest updates other people in your group post, including the ones other quest addons send. Your own lines are always shown. It is off by default.",
                "Join group quests automatically. When someone in your group starts an escort or another quest the game asks you to join, Everything Quests can answer yes for you and close the question. It only answers for people actually in your group, holding Alt pauses it, and it keeps working with Immersion installed. The checkbox sits with the other auto-quest options under /eqs > General and is off by default.",
                "The groundwork for seeing your group's quest progress. Everything Quests now shares how far along you are on each quest with group members running it, and keeps what they share with you. It travels as hidden addon messages, so nothing is ever posted to anyone's chat, and it pauses in battlegrounds and in groups larger than 15. On Classic Era and Burning Crusade Classic it also reads the progress shared by the established Classic quest addon, and asks group members running it for their quest log when you join. Nothing in the interface shows this yet: this release puts the sharing in place so a display can build on it later. Both switches are under /eqs > General > Party quest progress and are on by default, and switching sharing off takes back what your group was holding for you.",
            } },
            { head = "Improvements", items = {
                "Every new option reads in German, French, Korean, Russian, Simplified Chinese and Traditional Chinese. Thanks as always to Stonetwist, Zox, labrie75, Malevi4, Keriaovo and BNS333, and corrections are always welcome.",
            } },
        },
    },
    {
        version = "1.46.0", date = "2026-09-01",
        sections = {
            { head = "New Features", items = {
                "Shareable quest links on Classic Era and Burning Crusade Classic. Shift-click a quest marker on the map, or a row in the Quest Browser, with a chat box open, and the quest drops into chat as text anyone can read. Someone else running Everything Quests sees a colored, clickable link that opens their Quest Browser on that quest. It is plain text on purpose: the game refuses to send a link type it does not recognize, so a custom link would arrive empty for everyone, and the game cannot name a quest that is not already in your log. Shift-clicking with no chat box open still sets a waypoint exactly as before.",
                "Quest History records how long you held each quest, and what you abandoned. On retail, a quest you accept and later turn in now shows the time you held it on its row, and hovering that row tells you when you accepted it. The Stats tab gains a total of quests abandoned and the average time a quest spends in your log. Quests you were already carrying have no accept time to measure from, so they show nothing rather than a guess, and the average prints the number of quests behind it so it cannot be mistaken for a lifetime figure.",
            } },
            { head = "Improvements", items = {
                "Immersion is left to handle the quest windows. Immersion replaces the quest and gossip windows so you can read them, and Everything Quests' auto-accept and auto-turn-in would click straight past it. With both installed, Everything Quests now stands aside. If you had auto-questing switched on it asks once which you would rather have, and a checkbox under /eqs > General changes your mind later. With Immersion not installed, nothing changes at all.",
            } },
        },
    },
    {
        version = "1.45.1", date = "2026-08-30",
        sections = {
            { head = "Improvements", items = {
                "German, French, Korean, Russian, Simplified Chinese and Traditional Chinese are back to 100 percent. Version 1.44.0 added the two new map filters and reworded one of the map explanations, and those six phrases had been rendering in English ever since. They are translated now, so the Hide holiday quests out of season and Hide quests above your level checkboxes, both of their explanations, the explanation on Show quests you can pick up, and the Quest Browser's reason for hiding a quest that is above your level all read in your own language. Thanks as always to Stonetwist, Zox, labrie75, Malevi4, Keriaovo and BNS333, and corrections are always welcome.",
            } },
            { head = "Bug Fixes", items = {
                "Everything Quests no longer resets Arcana's bar layout. On retail, our TOC named ChocolateBar as an optional dependency, left over from when ChocolateBar was the data-broker display addon that showed our minimap launcher. Arcana, which replaced it, ships a load-on-demand stub folder still called ChocolateBar so it can import old ChocolateBar profiles, and naming a load-on-demand addon as an optional dependency force-loads it. So every login, Everything Quests was quietly triggering that import: Arcana re-ran its migration, replaced its own live settings with the result, and re-initialized, which moved bar tiles back and undid display settings. The entry is gone, along with the TitanClassic and ElvUI entries beside it. None of the three bought anything: our launcher is not registered until everything has finished loading at login, so load order could never have mattered, and everything Everything Quests reads from ElvUI it reads later still. Nothing else changes. The Classic Era and Burning Crusade Classic builds never carried the entry and were never affected. Thanks to RoadBlock for the report that turned this up.",
            } },
        },
    },
    {
        version = "1.45.0", date = "2026-08-26",
        sections = {
            { head = "New Features", items = {
                "Quest markers now name the person who gives the quest, and the one who takes it back. Hovering a marker for a quest you can pick up tells you who is standing there, and hovering a marker for a quest you have finished tells you who to hand it in to. The same names appear in the Quest Browser under Starts and Turn in. This covers about 1,700 quest givers and finishers on Classic Era and 2,700 on Burning Crusade Classic, including the ones that are not people: a noticeboard, a sealed crate or a scrap of parchment is named too. A quest that starts from an item you loot has nobody to name.",
            } },
            { head = "Bug Fixes", items = {
                "The What's New window in 1.44.0 showed the previous release's notes. It was headed 1.44.0 but described the 1.43.0 features, so the holiday season gate and the level filter it was meant to announce were not mentioned anywhere in it. The window now matches the release again.",
            } },
        },
    },
    {
        version = "1.44.0", date = "2026-08-24",
        sections = {
            { head = "Bug Fixes", items = {
                "About 190 quests on Classic Era and 310 on Burning Crusade Classic were hidden from the map by mistake, and they are back. A flag in the quest data was being read as \"this belongs to a world event\" when what it actually marks is \"this quest is finished by exploring somewhere, or by a scripted event\". That covers a great many ordinary quests, and none of them drew a marker: The Defias Brotherhood, The Missing Diplomat, The Fargodeep Mine and essentially every escort quest in the game. Nearly all of them draw one again, the exception being the few that really are holiday quests and now follow the season.",
            } },
            { head = "New Features", items = {
                "Holiday quests are now only shown while their world event is actually running. The Lunar Festival, Winter Veil, Hallow's End, Midsummer, Brewfest, the Darkmoon Faire and the rest used to put markers on the map every day of the year, which is how you could find Brewfest quests sitting there in August. A new checkbox under the map options, Hide holiday quests out of season, is on by default. Turning it off puts every holiday quest back on the map all year, the way it behaved before. Thanks to JonnyN for reporting it.",
                "A new option leaves out quests the game considers out of reach. Hide quests above your level removes anything the game colors red for you, which is roughly five levels above you and higher. It is off by default, because a red quest is still worth knowing about if you mean to come back for it later. It reads the game's own difficulty color rather than counting a fixed number of levels, the same way the existing low level filter works at the other end of the scale.",
            } },
        },
    },
    {
        version = "1.43.2", date = "2026-08-23",
        sections = {
            { head = "Bug Fixes", items = {
                "Fixed some incorrect info on the About tab. It now reads the game version from the game itself, and on Classic Era and Burning Crusade Classic it describes the map and minimap markers, the nameplate icons and the Quest Browser.",
            } },
            { head = "Improvements", items = {
                "The addon finishes loading sooner on Classic Era and Burning Crusade Classic. The objective location database is the largest thing Everything Quests carries, and it was being read in full every login. It is now left packed until something needs it, which takes about 110ms off the load on Classic Era and about 150ms on Burning Crusade Classic. It is unpacked the first time markers are drawn, usually a moment after you enter the world, so the work moves off the loading screen rather than disappearing. Nothing about the markers changes, and retail is unaffected because it never loaded that database in the first place.",
                "Cooldown Master has been added to the add-on list on the About tab, alongside Everything Delves and Loot Pro.",
            } },
        },
    },
    {
        version = "1.43.1", date = "2026-08-19",
        sections = {
            { head = "New Features", items = {
                "German, contributed by Stonetwist. The addon now ships deDE translations alongside French, Russian, Korean, Simplified Chinese and Traditional Chinese.",
            } },
            { head = "Improvements", items = {
                "Every bundled language now covers the whole addon. French, Russian, Korean, Simplified Chinese, Traditional Chinese and German are all complete, so nothing falls back to English on a matching client any more.",
                "If something in your language reads oddly or is not formatted properly, let me know and I will fix it.",
            } },
        },
    },
    {
        version = "1.43.0", date = "2026-08-17",
        sections = {
            { head = "New Features", items = {
                "Quest progress on tooltips. Hovering an item in your bags tells you which quest wants it and how many you still need. On Classic, hovering an enemy tells you which quest it counts toward and what is left, which the game there never says. Nothing is added to a tooltip that has nothing to say. Note: the bag item half has been tested on Classic but not on retail, so if it looks wrong there please let me know.",
                "Coordinates on the world map, showing the spot your mouse is pointing at and your own position when you are looking at the zone you are standing in. There is a matching readout under the minimap, off by default, and a slider for how many decimals to show.",
                "Only show markers for quests you are tracking. Leaves out the map markers for any quest in your log you have untracked, so a busy zone shows only what you are working on. Off by default.",
                "Fade markers that cover your position. Markers sitting on top of your own arrow become see-through so you can still find yourself on a crowded zone. Off by default, and the markers still answer the mouse.",
                "Traditional Chinese, contributed by BNS333. The addon now ships zhTW translations alongside French, Russian, Korean and Simplified Chinese.",
            } },
            { head = "Improvements", items = {
                "Auto-accept picks the right quest at a busy quest giver. It takes the first quest it can actually accept rather than whatever sits at the top of the list, and passes over a trivial grey quest when a real one is on offer. A trivial quest is still accepted when it is the only thing there.",
            } },
            { head = "Bug Fixes", items = {
                "\"Get Directions\" looked like it did nothing on a quest already in your log. It set a waypoint only when TomTom was installed and the game knew where your next objective was, and said nothing in either other case. It now prints the coordinates when you have no TomTom, and otherwise tells you the quest is super-tracked but the game has given no position to point at. Reported by AIR.",
            } },
        },
    },
    {
        version = "1.42.0", date = "2026-08-15",
        sections = {
            { head = "New Features", items = {
                "The Quest Browser, on Classic Era and Burning Crusade Classic. Look up almost any quest in the game, including the ones you have never picked up, which is the one thing the game itself cannot tell you there. Search by name or by quest number, or put quotes around a name for an exact match. Each quest shows its level, its race and class requirements, where it starts, where its objectives are and where it is handed in, what has to be finished before it, and if you cannot take it yet, the reason why. Open it with /eqs quests, from the button under /eqs > General, or by right-clicking a gold quest marker on the map.",
                "The browser is clickable throughout. Clicking a location opens the map there and drops a waypoint on it, and clicking a listed prerequisite or follow-up jumps to that quest, so most chains can be walked without typing anything.",
                "Simplified Chinese. The addon now ships zhCN translations alongside French, Russian and Korean.",
            } },
            { head = "Improvements", items = {
                "French and Russian are complete again. Both cover every phrase in the addon, including everything added in this release.",
            } },
            { head = "Bug Fixes", items = {
                "The \"Don't show these again\" checkbox on this window overlapped the last line of text. The text area and the checkbox were positioned independently, so a long enough release note ran underneath it.",
            } },
        },
    },
    {
        version = "1.41.0", date = "2026-08-13",
        sections = {
            { head = "New Features", items = {
                "Burning Crusade Classic support. Everything that works on Classic Era now works on TBC as well, with its own quest database covering Outland and the Blood Elf and Draenei starting zones as well as the old world. The two game versions read identically to the addon, so they share one implementation and differ only in their data. The Chain Guide, the World Quests panel and Quest History stay retail-only, exactly as on Era.",
                "Markers for quests you can pick up, on Classic Era and Burning Crusade Classic. Every quest giver holding something for you is marked with a gold exclamation mark, filtered by your level, race, class and the quests you have already finished. One marker covers a whole quest giver, and hovering it lists everything that giver offers. There are checkboxes for it, and for hiding quests you have outleveled, under /eqs > General.",
                "Turn-in markers on Classic Era and Burning Crusade Classic. A finished quest now points at the person who takes it instead of the field you farmed it in, on every map where it can be handed in. 475 quests hand in somewhere other than where their objective is, and every one of them used to be marked in the wrong place.",
                "Items you buy are marked at the merchants who sell them, on Classic Era and Burning Crusade Classic. An objective item with no drop source used to produce no markers at all, so the quest fell back to a single point. 21 quests gain their first useful marker.",
                "Hide quests by category, on Classic Era and Burning Crusade Classic. Dungeon and raid quests, repeatable quests and profession quests each get a checkbox that leaves them off the map. These only affect quests you have not picked up yet, because hiding something already in your log would make the map lie about what you still have to do.",
                "A Map section in the options, holding the two marker ring toggles and the category filters.",
                "The tracker's focused quest gets an arrow, on Classic Era and Burning Crusade Classic. Clicking a quest's icon in EQ Objective Tracker drops a TomTom arrow on it, and clicking it again clears it. Classic has no in-game waypoint, so the tracker announces the focus and Everything Quests places the arrow from its own database. Map markers and the tracker share one arrow, so using both retargets instead of leaving two behind.",
                "Quest level and reward experience in the marker tooltip. The level goes in front of the title the way the quest log writes it, and the experience reward is listed underneath.",
            } },
            { head = "Improvements", items = {
                "Countdown timers use your own language's abbreviations. The day, hour and minute suffixes now come from the game client instead of being hardcoded English, so Korean shows its own words and German shows T, Std and Min. English is unchanged.",
                "The options window opens at the left edge of the screen. It is the same size as the tracker's own options window, and both used to open dead center and land exactly on top of each other.",
                "Markers are smaller on continent and world maps, matching how the map itself scales down.",
                "The world map timer text has an outline and a shadow, so it stays readable over bright terrain.",
                "Two option descriptions were rewritten. The pin scale and quest pin tooltips had both stopped describing what the addon does.",
            } },
            { head = "Bug Fixes", items = {
                "A finished quest was marked where you farmed it. The table it read holds the objective location for any quest that has one, so \"Ready to turn in\" appeared on farming grounds. The Tome of Divinity hands in at Stormwind and drew its turn-in marker on the Elwynn field it was farmed in.",
                "Reward gold and experience read the wrong quest on the Classic versions. The game ignores the quest ID there and answers about whatever quest log entry is selected, so a tooltip could confidently report another quest's rewards.",
            } },
            { head = "Notes", items = {
                "On Classic Era and Burning Crusade Classic the red ring behind quest markers now starts switched off. A zone there can draw hundreds of objective markers and the rings crowd each other, and the icons still tell the states apart on their own. Retail is unchanged. The checkbox is under /eqs > General > Map.",
            } },
        },
    },
    {
        version = "1.40.0", date = "2026-08-11",
        sections = {
            { head = "New Features", items = {
                "The Coiled Isle in the Chain Guide. Patch 12.1's new zone has its own category, covering all seven of its questlines: Bone Deep, Renown of Midnight, A Fiery Blast from the Past, Something Vile This Way Comes, Strange Friends in Odd Places, Ancient Anthropology, and Living Legend.",
            } },
            { head = "Bug Fixes", items = {
                "Four Curse of Ula'tek chapters were listing the wrong quests. An Island of Fangs, Ghosts of the Past, Original Sin and The Battle for Atal'Utek each showed a handful of quests that belong to The War of Light and Shadow instead of their own. The game reported no quests for those chapters when they were added in v1.37.0, and the stand-in list used in their place was wrong. The game supplies real data for them now, so they show their actual contents: 17, 6, 10 and 8 quests.",
                "Legacy of the Amani was missing its opening quest. The chapter gained a new first quest in patch 12.1, and it drew off to the side of the chain instead of at the top of it.",
            } },
            { head = "Notes", items = {
                "The Call of the Void, patch 12.1's new chapter of The Curse of Ula'tek, appears on its own. The Chain Guide reads campaign chapters live from the game, so it needed no update to pick the new one up.",
            } },
        },
    },
    {
        version = "1.39.0", date = "2026-08-10",
        sections = {
            { head = "New Features", items = {
                "Classic Era support, limited but real. Quest markers on the world map and the minimap, quest icons on nameplates, auto-accept and auto-turn-in, the minimap button and the /eqs options window all work on Classic Era. Burning Crusade Classic and Mists of Pandaria Classic are next.",
                "Objective markers on Classic show every place a quest can be advanced rather than a single spot, and say whether you are there to kill, loot or use something. Clicking one sets a TomTom waypoint if TomTom is installed, and objectives inside a dungeon are marked at the dungeon entrance.",
                "Objective markers on the minimap, for the zone you are standing in, with a hover tooltip naming the quest and what it still needs. There is a checkbox for them under /eqs > General.",
                "Marker tooltips aggregate. Hovering a marker lists every quest at that spot instead of only the top one, so overlapping markers no longer hide each other. This applies on every game version.",
            } },
            { head = "Improvements", items = {
                "Markers are a fixed size at every zoom level. They no longer shrink as you zoom out, which made them easy to miss on large or high-resolution displays. There is a scale slider under /eqs > General.",
                "A marker only names the objectives its own location serves. A spot that drops one of a quest's four items no longer advertises the other three, and a location whose objective is already finished is not drawn at all.",
                "Markers for one quest keep a minimum distance apart, which covers more of a zone with fewer icons.",
            } },
            { head = "Bug Fixes", items = {
                "Map pin frame levels are resolved properly again. The lookup read the wrong frame and always fell through to a hardcoded level, on every game version. Retail now leaves pin placement to the game as it did before, and Classic gets a level computed from what the client actually defines.",
            } },
        },
    },
    {
        version = "1.38.1", date = "2026-08-07",
        sections = {
            { head = "Bug Fixes", items = {
                "The Quest History Trends view no longer shows a box on Korean clients. The weekly date range separator used a dash the Korean game font has no glyph for, so it drew as an empty box in the bar tooltip and in exported text.",
            } },
            { head = "Improvements", items = {
                "More of the interface is translated in Korean. The phrases added by the tracker split are now covered, including the General tab's tracker settings button and the tracker icon options.",
                "The addon description and README match the split. Both still described a tracker that Everything Quests no longer contains, and pointed at options tabs that have moved to EQ Objective Tracker.",
            } },
            { head = "Notes", items = {
                "The Chain Guide's class and race check was corrected internally. It read your character's class and race in a way that quietly produced nothing at all. No chain published today varies its steps by class or race, so there is nothing to see here; the check is simply right now for chains that will. Faction handling was never affected.",
            } },
        },
    },
    {
        version = "1.38.0", date = "2026-08-06",
        sections = {
            { head = "Changes", items = {
                "The tracker is now its own addon, EQ Objective Tracker, and it comes down automatically with Everything Quests. Your position, size, fonts, colors, section order, filters and sorting all carry over on their own, along with your pinned quests, hidden quests, collapsed sections and saved world quest watches on every character. There is nothing to set up again.",
                "Tracker settings moved to their own panel. Open it with the cogwheel at the top right of the tracker, or by typing /eqot. Everything that was under /eqs > Tracker and /eqs > Appearance is there in the same shape, and those two tabs have been removed from Everything Quests. The General tab has a button through to the new panel.",
                "There is a new Everything Quests logo on the tracker beside the cogwheel, because the cogwheel now opens the tracker's own settings. It opens /eqs. The Chain Guide chain icon is still there, and all three icons can be switched off under /eqs > General. The minimap button is unchanged.",
                "The reason for the split is maintenance. There is one copy of the tracker code now instead of two, so a tracker fix lands everywhere at once. It also means anyone who only wants a tracker can run EQ Objective Tracker on its own.",
            } },
            { head = "Bug Fixes", items = {
                "Untracking a world quest sticks. A world quest untracked from the tracker could reappear on the next loading screen, because the map's saved watch list never heard about it.",
            } },
            { head = "Notes", items = {
                "Nothing else changed. The quest log book, world map overlays, nameplate icons, quest history and Chain Guide all work as before.",
                "If the tracker is missing, check that EQ Objective Tracker is enabled in your AddOns list. Typing /eqot status prints what the tracker is doing, and that output is the most useful thing to include in a bug report.",
            } },
        },
    },
    {
        version = "1.37.1", date = "2026-08-02",
        sections = {
            { head = "Bug Fixes", items = {
                "Equipment slot names in reward tooltips are now translated. The gear comparison line on a quest reward showed its slot in English no matter what language the client was set to. All 21 slot names now come from the game's own text, so they match the wording on the item tooltip you are comparing against and are correct in every language.",
                "A cloak reward no longer says \"go back\". The slot name for a cloak shared a phrase with the Chain Guide's navigation button, so French, Russian and Korean players comparing a cloak read the word for \"go back\" where the slot name should have been.",
                "The reward chest tooltip works again. Hovering the chest icon on a scenario bonus objective silently did nothing, because the icon sat underneath the panel's own drag region and the hover never reached it.",
                "The drag ghost is readable again. Reordering quests by hand showed a solid red block that covered the row you were dropping onto. It is now a gold-outlined label that matches the width of the row you picked up, and you can see through it to the row underneath.",
                "The profile list is sorted. The profile dropdown listed profiles in no particular order, and the order could change between sessions without you touching anything.",
            } },
        },
    },
    {
        version = "1.37.0", date = "2026-07-31",
        sections = {
            { head = "Bug Fixes", items = {
                "The scroll bar thumb no longer stays stuck on the solid color. Turning Solid color thumb back off left the thumb showing the flat color until you reloaded, and toggling the option again could not recover it. Current retail thumbs are plain textures rather than atlases, and only the atlas was being restored.",
                "Endeavor requirements no longer show a double dash. Every requirement line in the Endeavors section read \"- - 1 / 15 Quests completed\", because the game already supplies the bullet and Everything Quests added a second one. Completed requirements also had a stray dash next to their checkmark.",
                "Endeavor requirements show colored progress counts. The whole line was drawn in flat grey, so a requirement's 0/15 never got the red, orange or green treatment that quest objectives, achievements and event objectives all use. Requirements with no count of their own still stay grey, as they do elsewhere.",
                "Completed endeavor requirements and profession reagents follow your complete color. Both were locked to green and ignored Use title color for completed quests, which the Achievements and quest sections already honored.",
                "Endeavor titles follow your title color. The title color and Use class color options both name endeavor titles, but the Endeavors section never applied either and its titles stayed Blizzard yellow.",
            } },
            { head = "Improvements", items = {
                "The Chain Guide now knows The Curse of Ula'tek. The patch 12.0.7 storyline was listed as \"Revelations (12.0.7)\" with its five questlines sitting loose below the zones. It now carries the campaign name the game uses, sits with the other campaigns, and renders as a campaign map with its chapters in order: Legacy of the Amani, An Island of Fangs, Ghosts of the Past, Original Sin, and The Battle for Atal'Utek.",
            } },
        },
    },
    {
        version = "1.36.0", date = "2026-07-26",
        sections = {
            { head = "New Features", items = {
                "Card layout for the tracker - a new Quest Rows section under /eqs > Appearance switches the tracker from plain rows to a Card layout, which draws every quest, achievement, endeavor, tracked recipe and world quest on its own bordered panel. Background color, border color, border thickness and padding are all adjustable, and cards can optionally be tinted by quest type so campaign, legendary, dungeon and raid quests stand out at a glance. Plain remains the default, so nothing changes until you switch it on.",
            } },
            { head = "Bug Fixes", items = {
                "Profession reagents now count every quality tier. The Profession section only counted the lowest quality of a reagent, so a bag full of rank 2 or rank 3 materials could still read as 0 held; it now sums all qualities the way Blizzard's own tracker does.",
                "Tracked recrafts are no longer broken. A recraft was never recognized as one, so it was mislabeled, listed the reagents of the normal recipe instead of its own, collapsed into a single row when the same recipe was tracked both ways, and could throw an error when untracked.",
                "Required modifying slots and currency reagents no longer vanish from the Profession section - both were skipped entirely despite counting toward the craft.",
                "Variable-quantity reagent slots show a range instead of a count against zero.",
                "The tracker's content column is now centered. With the tracker background on, rows sat 4 pixels from the left edge but 22 from the right.",
            } },
            { head = "Improvements", items = {
                "The recraft label in the Profession section now follows your language instead of a hardcoded English suffix.",
                "French and Russian translations updated for the new options. Thanks to Zox (French) and Malevi4 (Russian).",
            } },
        },
    },
    {
        version = "1.35.0", date = "2026-07-26",
        sections = {
            { head = "New Features", items = {
                "Restyle the zone progress bar - a new Bar Texture dropdown and Bar Color picker under /eqs > Appearance let you change the bar's fill texture and color. Choose from seven bundled Everything Quests bar styles or any statusbar texture from SharedMedia and other media addons, each shown with a live preview in a scrollable list. Thanks to Da Warrior for the request.",
                "Tracker line and header spacing - two new sliders under /eqs > Appearance, Line Spacing and Header Spacing, add or reduce the vertical space between a quest's objective lines and around section headers. Thanks to Rhinoplasty for the line-spacing idea.",
                "Class color button in the color picker - for players without ElvUI, the color picker now has a Class button that sets any Everything Quests color to your class color.",
            } },
            { head = "Improvements", items = {
                "French and Russian translations updated for the new options. Thanks to Zox (French) and Malevi4 (Russian).",
            } },
        },
    },
    {
        version = "1.34.0", date = "2026-07-15",
        sections = {
            { head = "New Features", items = {
                "Scale the settings window - a new Options Window Scale slider under /eqs > General resizes the entire Everything Quests options window so you can make it larger or smaller to fit your screen. The setting is account-wide.",
            } },
            { head = "Improvements", items = {
                "More of the interface follows your language - several World Quest labels and status strings (time left, world quest, expired, ready to turn in, and others) that were shown in English regardless of your game client now use your language's translation.",
                "Lighter in the background - the World Quests section, profession reagent lookups, Quest History, and quest nameplate icons now do less redundant work on each refresh.",
                "French and Russian translations updated for this release. Thanks to Zox (French) and Malevi4 (Russian).",
            } },
            { head = "Bug Fixes", items = {
                "Quest item buttons no longer stay blank after combat. A usable quest item added to the tracker while you were in combat could show an empty button until the next update; it now paints correctly once combat ends.",
                "A hidden tracker no longer catches clicks. When the tracker was hidden during combat it could still intercept mouse clicks in its now-invisible area.",
                "Quest objectives that loaded blank on login now fill in. An objective line whose text had not yet streamed from the server could stay blank for the rest of the session.",
                "Wiping Quest History now also clears the gold and trends data. The per-day gold totals behind the Trends view used to survive a history wipe.",
                "Chain Guide chapters no longer appear twice. A campaign chapter could show under both its campaign and a zone questline until the guide was reopened.",
                "Reset all settings now truly resets everything - the window scale, What's New notice mode, and minimap-button visibility were left untouched despite the dialog's promise.",
                "Assorted smaller fixes to the History heatmap and timeline, the Endeavors header count, scenario header fonts, and several option hit areas, plus internal hardening so one failing module can no longer stop others from loading.",
            } },
        },
    },
    {
        version = "1.33.0", date = "2026-07-11",
        sections = {
            { head = "New Features", items = {
                "New quest nameplate icons - the marker over a quest enemy is now the Everything Quests crest in place of the default exclamation mark, and kill objectives use a custom skull. Thanks to DrahgunFyre for the suggestion.",
            } },
            { head = "Improvements", items = {
                "Quest History follows your local day - the activity heatmap, streak, and trends now group turn-ins by your own calendar day instead of server time, so a late-night quest counts on the day you actually did it. This also fixes day labels that could read one day early west of UTC.",
                "Smoother History search - typing in the History search box no longer re-runs the full search on every keystroke.",
            } },
            { head = "Bug Fixes", items = {
                "Chain Guide campaign chapters no longer attach to the wrong zone. On some setups a campaign's chapters could register under an unrelated zone category for the session, leaving the real campaign entry empty; they now register only under their own campaign.",
                "Quest nameplate icons no longer skip your own quest in a group. When a party member's quest for the same enemy was listed first, your own objective icon could be dropped; it now shows reliably.",
                "The World Quest faction filter now applies. A dead code path meant a quest's own faction was never checked, so unchecking a faction on the map only partly filtered it; it now filters by the quest's faction as intended.",
            } },
            { head = "Thanks", items = {
                "Special thanks to DrahgunFyre for the nameplate icon idea and the steady stream of features, fixes, and reports that keep shaping Everything Quests.",
            } },
        },
    },
    {
        version = "1.32.0", date = "2026-07-08",
        sections = {
            { head = "New Features", items = {
                "Criteria Text Size - a new slider under /eqs > Appearance > Scenario resizes the objective (criteria) lines inside scenarios and delves, which used to render smaller than the rest of your tracker text.",
            } },
            { head = "Bug Fixes", items = {
                "Show only quests in current zone no longer empties the tracker. It was matching quest-log group headers (often Campaign) against your zone name and hiding everything; it now uses the quests actually on your current map.",
                "The tracker's hide options (in combat, in instances, in Mythic+, on map open) now actually hide it. Under Midnight the tracker owns protected quest-item buttons that were silently blocking the hide, so it now fades out reliably.",
                "The World quests tracker filter now works - the checkbox previously had no effect.",
                "Currency quest rewards show in tooltips again after a Midnight API change, and reputation World Quests are now categorized correctly in every language.",
                "World Quests you tracked no longer return as phantom rows after each login, and right-click Track/Untrack on a World Quest now targets the correct quest and recognizes quests Blizzard is already watching.",
                "Distance sort now includes ready-to-turn-in quests instead of stranding them at the bottom of the list.",
                "Creating a New Profile with the same name as an existing profile now asks before overwriting it.",
                "Pinned quests you were not watching no longer freeze and stop updating their objectives.",
                "Reset filters to defaults now correctly re-checks the watched-only box.",
                "Assorted stability fixes to the Chain Guide, the Zone Progress bar, and the scenario banner.",
            } },
            { head = "Improvements", items = {
                "Lower background CPU and memory use - the scenario tracker, Bonus Objectives HUD, quest-completion sound, and internal event handling are now debounced and coalesced, several retry loops are capped, and the tracker no longer rebuilds while it is hidden.",
            } },
            { head = "Thanks", items = {
                "Special thanks to Agaman - thanks for the codework on this one, your help has been extremely helpful.",
                "French and Russian translations updated for this release, by Zox (French) and Malevi4 (Russian).",
            } },
        },
    },
    {
        version = "1.31.0", date = "2026-07-07",
        sections = {
            { head = "New Features", items = {
                "World Quests height - the World Quests area used to get squeezed down to a line or two when you had a lot of quests. There is now a Set a custom World Quests height option under /eqs > Tracker, with a slider to give it as much room as you want. Off by default. Thanks to TheOneMVP.",
                "Hide tracker in Mythic+ - a new option under /eqs > General tucks the tracker away during an active Mythic+ run and brings it back when the run ends, so it stays out of your way next to the dungeon timer. Off by default. Thanks to TheOneMVP.",
            } },
            { head = "Bug Fixes", items = {
                "The tracker no longer shrinks to a few lines after a relog when you have more quests than fit. The viewport was collapsing to a section boundary; it now fills the height you set and scrolls the overflow. Thanks to ShodanDelacroix for the debug info that pinpointed it.",
                "The quest-completion sound no longer occasionally plays once at login. On a cold login the sound tracker could capture its baseline before the quest log finished syncing, then mistake every already-complete quest for a fresh completion; it now only plays on a real incomplete-to-complete transition.",
                "Fixed a Lua error when opening the flight map with a quest tracked (the taxi-node highlighter misread a map API's return values). Thanks to DrahgunFyre for the report.",
            } },
        },
    },
    {
        version = "1.30.2", date = "2026-07-07",
        sections = {
            { head = "Bug Fixes", items = {
                "The tracker no longer shrinks to a few lines a moment after you log in. With a background or border enabled, the bordered window collapsed to hug the quest content while the resize handle stayed at the full height, leaving a large empty gap below it. The window now fills the full height you size it to. Thanks to ShodanDelacroix for the detailed report.",
            } },
            { head = "Improvements", items = {
                "Russian translation - the Campaign term now uses the WoW-official spelling «Кампания». Thanks to Malevi4.",
            } },
        },
    },
    {
        version = "1.30.1", date = "2026-07-06",
        sections = {
            { head = "Improvements", items = {
                "Translations - French and Russian now cover everything added in the last two updates: the Bonus Objectives HUD, the class-color options, the custom header divider color, and the independent header size from v1.30.0, plus the tracker section order and update-notice options from v1.29.0. Thanks to Zox (French) and Malevi4 (Russian).",
            } },
        },
    },
    {
        version = "1.30.0", date = "2026-07-05",
        sections = {
            { head = "New Features", items = {
                "Bonus Objectives HUD - a new movable on-screen checklist for the bonus objectives you might otherwise miss. In delves it tracks the bonus loot mechanics (Nemesis Strongbox packs and the Sanctified Banner) so you can grab the extra rewards before the boss. Turn it on under /eqs > Tracker > Scenario Bonus Objectives, drag it anywhere, and right-click to lock or reset. Off by default. Thanks to DrahgunFyre for the idea in the Discord.",
                "Class color for titles and headers - new \"Use class color\" toggles under /eqs > Appearance color your quest and achievement titles, and your section headers, with the class color of the character you are logged in on. Off by default. Thanks to ChipW0lf.",
                "Custom header divider color - the thin line under each section header (Quests, Campaign, and so on) is no longer locked to gold; set any color under /eqs > Appearance > Divider Line Color. Thanks to ChipW0lf.",
                "Independent header text size - a new Header Size Offset slider under /eqs > Appearance sizes the section headers separately from the quest text, so they do not get oversized on a low UI scale. Thanks to ChipW0lf.",
            } },
            { head = "Improvements", items = {
                "More fonts - the font pickers now list every font registered through LibSharedMedia, including fonts added by other addons, instead of only the ones bundled with Everything Quests. Thanks to ChipW0lf.",
            } },
            { head = "Bug Fixes", items = {
                "The Clear button next to Quest Title Color Override now resets the color swatch when clicked.",
                "When the zone progress bar is set to \"Same as tracker font\", it now follows the main tracker font, size, outline, and shadow live.",
            } },
        },
    },
    {
        version = "1.29.0", date = "2026-07-03",
        sections = {
            { head = "New Features", items = {
                "Reorder tracker sections — put the tracker's sections in any order under /eqs > Tracker > Section Order, using the up/down arrows to move Campaign, Quests, Profession, Endeavors, Achievements, and the Zone Progress bar. Thanks to DrahgunFyre for suggesting it in the Discord.",
                "World Quests position — a Top / Bottom switch in the same Section Order area moves the World Quests panel above or below your quests; it keeps its own scrollbar and size cap either way.",
                "Quieter update notices — choose how you hear about new features under /eqs > General > After an update: a popup window (the default), a quiet clickable chat link, or nothing at all. The popup also has its own \"Don't show these again\" checkbox.",
            } },
            { head = "Improvements", items = {
                "Setting tooltips on multi-button options (like World Quests position and Nameplate icon position) now appear reliably next to the button you hover.",
            } },
        },
    },
    {
        version = "1.28.0", date = "2026-06-27",
        sections = {
            { head = "New Features", items = {
                "Chain Guide — added The Sunstrider Omnium (the Magisters' Terrace questline that unlocks the Omnium Folio) as its own zone, with its full quest chain mapped out like the rest of the Midnight content.",
                "Chain Guide map pins — quest-giver map pins now show for The Sunstrider Omnium and Void Acropolis chains, so you can find each step on the world map (Void Acropolis had none before).",
            } },
            { head = "Improvements", items = {
                "New addon icon — the minimap button, Titan Panel, and AddOns list now use a new gold crest in place of the old book.",
            } },
            { head = "Bug Fixes", items = {
                "Tracker sections no longer crowd together — with a lot of quests, achievements, and world quests tracked at once, a section's header could appear with its contents cut off. The quest list now keeps its sections intact, and the World Quests area yields space and scrolls instead.",
                "Ritual Sites (such as Broken Throne) now show \"Ritual Site\" in the tracker's scenario header instead of \"Delves\" — they run on the delve system, but the addon now matches Blizzard's own label.",
                "Fixed a combat error (\"action blocked\") that could appear when entering a Ritual Site or scenario while in combat with a usable quest item tracked.",
            } },
        },
    },
    {
        version = "1.27.0", date = "2026-06-26",
        sections = {
            { head = "New Features", items = {
                "Chain Guide — added the Void Acropolis zone, with its quest chains (Assault and Strike Back: Val, and Umbral Blitz) now mapped out so you can follow them like the rest of the Midnight zones.",
            } },
            { head = "Improvements", items = {
                "The two right-click options on a tracked quest now read more clearly: \"Open in Map & Quest Log\" (the game's quest map) and \"Pop Out Quest Details\" (Everything Quests' own detail panel).",
                "Appearance sliders (font sizes, shadows, border thickness, bar height, and so on) now adjust in finer 0.5 steps for more precise tuning.",
            } },
            { head = "Bug Fixes", items = {
                "The world-quest map panel no longer overlaps its pull-tab — the panel now sits clear of the tab.",
            } },
        },
    },
    {
        version = "1.26.0", date = "2026-06-25",
        sections = {
            { head = "Improvements", items = {
                "World Quest map panel — the world-quest popout on the world map is now a single docked panel (a reward summary plus a scrollable zone list) instead of separate floating boxes, and its pull-tab matches Blizzard's quest-map side tabs, including ElvUI's styling when its quest skin is active. Thanks to Malevi4 for the request.",
            } },
            { head = "Bug Fixes", items = {
                "The quest list now resizes with the tracker when you drag it wider or narrower — it previously stayed at a fixed width — and the scenario / delve banner now lines up with the quest list instead of drifting to the right on a wider tracker. Thanks to Malevi4 for reporting it and helping track down the cause.",
            } },
            { head = "Translations", items = {
                "Korean (koKR) is now fully translated, thanks to labrie75.",
            } },
        },
    },
    {
        version = "1.25.0", date = "2026-06-23",
        sections = {
            { head = "New Features", items = {
                "Header bar styles & soft edges (Appearance tab) — choose Header Bar 1 (a horizontal gradient) or Header Bar 2 (a vertical gradient), and turn on Soft edges to feather the bar's top, left, and right edges so it blends into the UI. An Edge Softness slider tunes how soft the edges are. Thanks to Malevi4 for the requests.",
                "Reset to Defaults (Appearance tab) — restores just the appearance settings (fonts, colors, shadows, header bar, scroll-bar skin, zone-bar look) to defaults, leaving filters, sections, sounds, and the zone bar's position untouched.",
            } },
            { head = "Improvements", items = {
                "The Appearance tab now scrolls inside the Options window, so it no longer runs off the bottom of the screen.",
            } },
            { head = "Bug Fixes", items = {
                "A campaign quest with a ready-to-turn-in popup could appear twice (once under Campaign, once under Quests); it now renders once, in the correct section.",
            } },
            { head = "Translations", items = {
                "Korean (koKR) is now available, thanks to labrie75 — most of the addon is translated, with more on the way.",
                "Russian (ruRU) wording refinements from Malevi4, plus the new strings; French (frFR) updated by Zox.",
            } },
        },
    },
    {
        version = "1.24.0", date = "2026-06-22",
        sections = {
            { head = "New Features", items = {
                "Header bars (Appearance tab) — an optional colored gradient bar behind each section header (Quests, Campaign, World Quests, and so on) for a look closer to Blizzard's default tracker. Off by default, with Bar Color and Bar Height controls.",
            } },
            { head = "Improvements", items = {
                "The clickable quest-item button moved to the left of the quest icon, where it's easier to reach, and is slightly bigger; its red border was removed so it's just the icon.",
            } },
            { head = "Translations", items = {
                "French (frFR) and Russian (ruRU) are fully up to date again — thanks to Zox and Malevi4.",
            } },
        },
    },
    {
        version = "1.23.0", date = "2026-06-21",
        sections = {
            { head = "New Features", items = {
                "Scenario banner alignment & size (Appearance > Scenario) — move the delve / scenario banner Left, Center, or Right within the tracker, and resize its Stage and name text.",
                "'Search on Wowhead' in the quest right-click menu — opens a copy-ready link to the quest's Wowhead page (also on the world-quest menus).",
                "Nameplate quest-icon position & size (General tab) — place the icon + count Left, Right, Above, or Below the nameplate, with separate icon-size and count-text-size sliders.",
                "World map world-quest list behind a tab — the summary + list tuck behind a world-quest tab on the map's right edge; click to show or hide. The quest pins are unaffected.",
            } },
            { head = "Improvements", items = {
                "The tracker's quest right-click menu (and the world-quest menus) are now fully translatable.",
            } },
        },
    },
    {
        version = "1.22.1", date = "2026-06-18",
        sections = {
            { head = "Translations", items = {
                "Russian (ruRU) updated by Malevi4 and French (frFR) updated by Zox — both languages are now fully up to date with the latest features.",
            } },
            { head = "Other", items = {
                "Some code cleanup.",
            } },
        },
    },
    {
        version = "1.22.0", date = "2026-06-18",
        sections = {
            { head = "New Features", items = {
                "Shadow Size slider (Appearance) — set how far the tracker's text shadow is cast.",
                "A separate Scenario shadow group (Appearance) — the delve / scenario banner gets its own text-shadow toggle, color, and size, apart from the main tracker text.",
                "The world map's world-quest list now scrolls in a compact panel instead of filling the screen in zones with many world quests.",
            } },
            { head = "Improvements", items = {
                "Appearance tab cleanup — the color boxes line up, a new 'Tracker' header sits over the background/border options, and the scroll-bar options moved beside the Zone Bar group.",
                "The Options and Chain Guide windows no longer overlap — opening one closes the other.",
            } },
            { head = "Bug Fixes", items = {
                "Fixed your regular quests sometimes not loading on login (only world quests showing) until a /reload; the tracker now fills in as soon as your quest data arrives.",
                "Fixed an error when untracking a profession recipe from the tracker.",
                "Progress-bar achievements (like '61/100') now show their count in the tracker, not just their title.",
            } },
        },
    },
    {
        version = "1.21.1", date = "2026-06-17",
        sections = {
            { head = "Bug Fixes", items = {
                "Fixed the group-finder eye appearing on every world quest (a v1.21.0 regression); it now shows only on world bosses and group quests, matching Blizzard's own tracker.",
            } },
        },
    },
    {
        version = "1.21.0", date = "2026-06-17",
        sections = {
            { head = "New Features", items = {
                "Chain Guide overhaul, Phase 3 of 3 (map integration) — the overhaul is COMPLETE. Press Track on a chain and its quests pin on your world map (next step in gold) with a waypoint that auto-advances as you turn quests in, even with the guide closed.",
                "New 'Revelations (12.0.7)' chains — Legacy of the Amani and the March on Quel'Danas raid lead-up.",
                "Independent title size + a text-shadow option for the tracker (Appearance tab). (Suggested by tanglies.)",
                "Quick cogwheel + Chain Guide buttons at the top of the tracker, each with its own on/off toggle. (Suggested by tanglies.)",
                "Tracked achievements: a simplify mode (show only what's left), right-click to untrack, left-click to open the Achievement panel. (Suggested by tanglies.)",
            } },
            { head = "Improvements", items = {
                "The group-finder button now appears on every group-listable world boss, not just some.",
                "The Chain Guide resize grip (bottom-right) is bigger and easier to grab; the Track button reads Untrack while following a chain.",
            } },
            { head = "Bug Fixes", items = {
                "Fixed the chain 'next step' sometimes pointing at the opposite faction's version of a quest.",
                "Trimmed war-table / meta quests that aren't part of a storyline, so chains end at their real final quest.",
            } },
        },
    },
    {
        version = "1.20.0", date = "2026-06-16",
        sections = {
            { head = "New Features", items = {
                "Chain Guide overhaul, Phase 2 of 3 — every quest chain in Midnight (all zones and the campaign) now draws as a real branching graph instead of a flat list, so you can see which quests unlock which and where paths split and rejoin.",
                "Drag anywhere on the graph to pan around larger chains.",
                "The Chain Guide window is now resizable (drag the corner; your size is saved) with a button to collapse the side list so the graph fills the whole window.",
            } },
            { head = "Improvements", items = {
                "More compact quest cards so you see more of a chain at a glance.",
                "Scenario and dungeon titles are now centered in their banner.",
            } },
            { head = "Bug Fixes", items = {
                "Opening the options from the Chain Guide no longer leaves the two windows overlapping.",
            } },
        },
    },
    {
        version = "1.19.0", date = "2026-06-14",
        sections = {
            { head = "New Features", items = {
                "Chain Guide overhaul, Phase 1 of 3 — the guide now shows your NEXT step (gold border + a Continue button that routes you there) and tags quests already in your log as ON QUEST. Opening a chain scrolls to where you are.",
                "Rich Chain Guide tooltips — hover a quest for its level, objectives, and rewards, including the gear-upgrade comparison.",
                "Search the Chain Guide by quest name, not just ID (questline names match too).",
            } },
            { head = "Improvements", items = {
                "Chain nodes show each quest's level and ID; a quest ready to turn in is highlighted gold.",
                "Now available in Russian (ruRU), with updated French (frFR). New Chain Guide text will be translated once the overhaul is complete.",
            } },
            { head = "Bug Fixes", items = {
                "Getting directions from the Chain Guide in combat no longer trips an action-blocked error — the map open waits until you leave combat (the quest is still super-tracked immediately).",
            } },
        },
    },
    {
        version = "1.18.0", date = "2026-06-13",
        sections = {
            { head = "New Features", items = {
                "Search the Chain Guide by Quest ID — jumps to the chain containing it and rings the quest, so a non-English client can follow an English guide without translating names. (Sparta || Phrenic)",
                "Tracker Skins (Appearance tab): give the scroll bar a flat single-color thumb with its own color and width, or hide the up/down arrows. (Fostot)",
                "New About tab with links, slash commands, credits, and the changelog (/eqs about).",
            } },
            { head = "Improvements", items = {
                "The tracker background now wraps just your visible quests and hides when empty, instead of a tall empty box. (Spydawg2233)",
                "Every option's grey description moved into a hover tooltip for cleaner panels.",
                "Brightened the brand red used for headers, borders, and accents.",
            } },
            { head = "Bug Fixes", items = {
                "Newly accepted quests now track reliably (a stable manual watch instead of an evictable automatic one).",
            } },
        },
    },
    {
        version = "1.17.0", date = "2026-06-12",
        sections = {
            { head = "New Features", items = {
                "Quest reward gear comparison — hovering a quest in the tracker (and World Quest tooltips) shows each equippable reward's item level versus what you have equipped, and whether it's an upgrade.",
            } },
            { head = "Improvements", items = {
                "The tracker can stretch much taller — its maximum height was roughly doubled. (Spydawg2233)",
            } },
        },
    },
    {
        version = "1.16.0", date = "2026-06-08",
        sections = {
            { head = "New Features", items = {
                "Customize the floating zone progress bar — toggle its background/border, pick a border color, choose its font, and set the header and count colors.",
            } },
            { head = "Improvements", items = {
                "More of the interface displays in French (History tabs, Chain Guide nav and counts). (Zox)",
                "Lighter Chain Guide rendering.",
            } },
        },
    },
    {
        version = "1.15.0", date = "2026-06-07",
        sections = {
            { head = "New Features", items = {
                "Options button in the Chain Guide's navigation bar, opening settings straight to the Chain Guide tab. (Zox)",
            } },
            { head = "Improvements", items = {
                "More of the interface is translatable, plus a round of French refinements. (Zox)",
            } },
        },
    },
    {
        version = "1.14.1", date = "2026-06-06",
        sections = {
            { head = "Bug Fixes", items = {
                "The zone progress bar now shows up reliably on every character, including fully-completed zones.",
            } },
            { head = "Improvements", items = {
                "French translation complete — the whole interface displays in French on a French client. (Zox)",
            } },
        },
    },
}
