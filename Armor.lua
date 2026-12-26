local _, Journal = ...
local piece = Journal.Tier05Piece
local source = Journal.Tier05Sources
local rend = { "Blackrock Spire", "Warchief Rend Blackhand" }

-- Turn-in order and loot sources checked against the installed WotLK Questie and Classic AtlasLoot data.
Journal.AddTier05Guide("leather", "Leather", {
    { class = "DRUID", title = "Druid", pieces = {
        piece(16714, "Wildheart Bracers", 22108, "Feralheart Bracers", 1, "BoE", source.stratTrash, source.scholoTrash),
        piece(16716, "Wildheart Belt", 22106, "Feralheart Belt", 2, "BoE", { "Scholomance", "The Ravenian" }, source.scholoTrash, source.spireTrash, source.stratTrash),
        piece(16717, "Wildheart Gloves", 22110, "Feralheart Gloves", 2, "BoE", { "Stratholme", "The Unforgiven" }, source.spireTrash),
        piece(16715, "Wildheart Boots", 22107, "Feralheart Boots", 3, "BoP", { "Blackrock Spire", "Mother Smolderweb" }),
        piece(16719, "Wildheart Kilt", 22111, "Feralheart Kilt", 3, "BoP", source.legs),
        piece(16718, "Wildheart Spaulders", 22112, "Feralheart Spaulders", 3, "BoP", { "Blackrock Spire", "Gizrul the Slavener" }),
        piece(16720, "Wildheart Cowl", 22109, "Feralheart Cowl", 4, "BoP", source.helm),
        piece(16706, "Wildheart Vest", 22113, "Feralheart Vest", 4, "BoP", source.chest),
    } },
    { class = "ROGUE", title = "Rogue", pieces = {
        piece(16710, "Shadowcraft Bracers", 22004, "Darkmantle Bracers", 1, "BoE", { "Scholomance", "Instructor Malicia" }, source.scholoTrash, source.spireTrash, source.stratTrash),
        piece(16713, "Shadowcraft Belt", 22002, "Darkmantle Belt", 2, "BoE", source.spireTrash),
        piece(16712, "Shadowcraft Gloves", 22006, "Darkmantle Gloves", 2, "BoE", { "Blackrock Spire", "Shadow Hunter Vosh'gajin" }),
        piece(16711, "Shadowcraft Boots", 22003, "Darkmantle Boots", 3, "BoP", { "Scholomance", "Rattlegore" }),
        piece(16709, "Shadowcraft Pants", 22007, "Darkmantle Pants", 3, "BoP", source.legs),
        piece(16708, "Shadowcraft Spaulders", 22008, "Darkmantle Spaulders", 3, "BoP", { "Stratholme", "Cannon Master Willey" }),
        piece(16707, "Shadowcraft Cap", 22005, "Darkmantle Cap", 4, "BoP", source.helm),
        piece(16721, "Shadowcraft Tunic", 22009, "Darkmantle Tunic", 4, "BoP", source.chest),
    } },
})

Journal.AddTier05Guide("mail", "Mail", {
    { class = "HUNTER", title = "Hunter", pieces = {
        piece(16681, "Beaststalker's Bindings", 22011, "Beastmaster's Bindings", 1, "BoE", source.stratTrash, source.spireTrash),
        piece(16680, "Beaststalker's Belt", 22010, "Beastmaster's Belt", 2, "BoE", source.spireTrash),
        piece(16676, "Beaststalker's Gloves", 22015, "Beastmaster's Gloves", 2, "BoE", { "Blackrock Spire", "War Master Voone" }),
        piece(16675, "Beaststalker's Boots", 22061, "Beastmaster's Boots", 3, "BoP", { "Stratholme", "Nerub'enkan" }),
        piece(16678, "Beaststalker's Pants", 22017, "Beastmaster's Pants", 3, "BoP", source.legs),
        piece(16679, "Beaststalker's Mantle", 22016, "Beastmaster's Mantle", 3, "BoP", { "Blackrock Spire", "Overlord Wyrmthalak" }),
        piece(16677, "Beaststalker's Cap", 22013, "Beastmaster's Cap", 4, "BoP", source.helm),
        piece(16674, "Beaststalker's Tunic", 22060, "Beastmaster's Tunic", 4, "BoP", source.chest),
    } },
    { class = "SHAMAN", title = "Shaman", pieces = {
        piece(16671, "Bindings of Elements", 22095, "Bindings of The Five Thunders", 1, "BoE", source.stratTrash, source.scholoTrash),
        piece(16673, "Cord of Elements", 22098, "Cord of The Five Thunders", 2, "BoE", source.spireTrash),
        piece(16672, "Gauntlets of Elements", 22099, "Gauntlets of The Five Thunders", 2, "BoE", { "Blackrock Spire", "Pyroguard Emberseer" }),
        piece(16670, "Boots of Elements", 22096, "Boots of The Five Thunders", 3, "BoP", { "Blackrock Spire", "Highlord Omokk" }),
        piece(16668, "Kilt of Elements", 22100, "Kilt of The Five Thunders", 3, "BoP", source.legs),
        piece(16669, "Pauldrons of Elements", 22101, "Pauldrons of The Five Thunders", 3, "BoP", rend),
        piece(16667, "Coif of Elements", 22097, "Coif of The Five Thunders", 4, "BoP", source.helm),
        piece(16666, "Vest of Elements", 22102, "Vest of The Five Thunders", 4, "BoP", source.chest),
    } },
})

Journal.AddTier05Guide("plate", "Plate", {
    { class = "PALADIN", title = "Paladin", pieces = {
        piece(16722, "Lightforge Bracers", 22088, "Soulforge Bracers", 1, "BoE", { "Scholomance", "Lord Alexei Barov" }, source.scholoTrash, source.stratTrash),
        piece(16723, "Lightforge Belt", 22086, "Soulforge Belt", 2, "BoE", source.stratTrash),
        piece(16724, "Lightforge Gauntlets", 22090, "Soulforge Gauntlets", 2, "BoE", { "Stratholme", "Timmy the Cruel" }),
        piece(16725, "Lightforge Boots", 22087, "Soulforge Boots", 3, "BoP", { "Stratholme", "Balnazzar" }),
        piece(16728, "Lightforge Legplates", 22092, "Soulforge Legplates", 3, "BoP", source.legs),
        piece(16729, "Lightforge Spaulders", 22093, "Soulforge Spaulders", 3, "BoP", { "Blackrock Spire", "The Beast" }),
        piece(16727, "Lightforge Helm", 22091, "Soulforge Helm", 4, "BoP", source.helm),
        piece(16726, "Lightforge Breastplate", 22089, "Soulforge Breastplate", 4, "BoP", source.chest),
    } },
    { class = "WARRIOR", title = "Warrior", pieces = {
        piece(16735, "Bracers of Valor", 21996, "Bracers of Heroism", 1, "BoE", source.spireTrash),
        piece(16736, "Belt of Valor", 21994, "Belt of Heroism", 2, "BoE", source.stratTrash, source.spireTrash),
        piece(16737, "Gauntlets of Valor", 21998, "Gauntlets of Heroism", 2, "BoE", { "Stratholme", "Ramstein the Gorger" }),
        piece(16734, "Boots of Valor", 21995, "Boots of Heroism", 3, "BoP", { "Scholomance", "Kirtonos the Herald" }),
        piece(16732, "Legplates of Valor", 22000, "Legplates of Heroism", 3, "BoP", source.legs),
        piece(16733, "Spaulders of Valor", 22001, "Spaulders of Heroism", 3, "BoP", rend),
        piece(16731, "Helm of Valor", 21999, "Helm of Heroism", 4, "BoP", source.helm),
        piece(16730, "Breastplate of Valor", 21997, "Breastplate of Heroism", 4, "BoP", source.chest),
    } },
})
