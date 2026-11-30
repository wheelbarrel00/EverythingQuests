-- The boss names the client's DungeonEncounter table does not carry, shared by tools/build_bosses.lua and tools/build_dungeons.lua.

-- The creatures in a fight the client names after a group, by a name the dump spells otherwise, or after only one of them.
local NAMED = {
    ["High Inquisitor Whitemane"] = { "Scarlet Commander Mograine" },
    ["Sneed"] = { "Sneed's Shredder" },
    ["Atal'ai Defenders"] = { "Gasher", "Loro", "Hukku", "Zolo", "Mijan", "Zul'Lor" },
    ["Ring of Law"] = { "Gorosh the Dervish", "Grizzle", "Eviscerator", "Ok'thor the Breaker", "Anub'shiah", "Hedrum the Creeper" },
    ["The Seven"] = { "Anger'rel", "Seeth'rel", "Dope'rel", "Gloom'rel", "Vile'rel", "Hate'rel", "Doom'rel" },
    ["The Vault"] = { "Watchman Doomgrip" },
    ["The Lost Dwarves"] = { "Baelog", "Eric \"The Swift\"", "Olaf" },
    ["Silithid Royalty"] = { "Princess Yauj", "Vem", "Lord Kri" },
    ["Twin Emperors"] = { "Emperor Vek'lor", "Emperor Vek'nilash" },
    ["Edge of Madness"] = { "Gri'lek", "Hazza'rah", "Renataki", "Wushoolay" },
    ["The Four Horsemen"] = { "Highlord Mograine", "Thane Korth'azz", "Lady Blaumeux", "Sir Zeliek" },
    ["Geilhast"] = { "Gelihast" },
    ["Kirtonos"] = { "Kirtonos the Herald" },
    ["Ras Frostwhisperer"] = { "Ras Frostwhisper" },
    ["Willey Hopebreaker"] = { "Cannon Master Willey" },
    ["Commander Malor"] = { "Malor the Zealous" },
    ["Instructor Galford"] = { "Archivist Galford" },
    ["Lord Aurius Rivendare"] = { "Baron Rivendare" },
    ["Ghaz'rilla"] = { "Gahz'rilla" },
    ["Reliquary of Souls"] = { "Essence of Suffering", "Essence of Desire", "Essence of Anger" },
    ["Opera Hall"] = { "Dorothee", "Roar", "Strawman", "Tinhead", "The Crone", "The Big Bad Wolf", "Romulo", "Julianne" },
    ["Chess Event"] = { "Echo of Medivh" },
    ["Eredar Twins"] = { "Lady Sacrolash", "Grand Warlock Alythess" },
    ["Vazruden the Herald"] = { "Nazan", "Vazruden" },
    ["Warchief Rend Blackhand"] = { "Gyth" },
}

-- Bosses and named elites Era's quests need that no encounter table or AllTheThings encounter names, such as the summoned Dungeon Set 2 bosses
local ALSO = { "Goraluk Anvilcrack", "Sergeant Bly", "Fras Siabi", "Death Knight Darkreaver", "Solakar Flamewreath",
               "Isalien", "Jarien", "Sothos", "Mor Grayhoof", "Theldren", "Overmaster Pyron" }

return { NAMED = NAMED, ALSO = ALSO }
