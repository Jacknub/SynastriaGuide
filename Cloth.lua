local _, Journal = ...

-- Item IDs and sources: the installed AtlasLoot Classic and Questie WotLK data.
-- Order within a class is the order of the original quest turn-ins.
local helm = { "Scholomance", "Darkmaster Gandling" }
local chest = { "Blackrock Spire", "General Drakkisath" }
local legs = { "Stratholme", "Baron Rivendare" }
local spireTrash = { "Blackrock Spire", "Trash" }
local stratTrash = { "Stratholme", "Trash" }
local scholoTrash = { "Scholomance", "Trash" }

-- Room and route landmarks for the Dungeon Farming list.
local bossLocations = {
    ["Blackrock Spire"] = {
        ["General Drakkisath"] = "UBRS, final chamber",
        ["Gizrul the Slavener"] = "LBRS, arrives after Halycon",
        ["Highlord Omokk"] = "LBRS, early ogre halls",
        ["Mother Smolderweb"] = "LBRS, Skitterweb Tunnels",
        ["Overlord Wyrmthalak"] = "LBRS, final chamber",
        ["Pyroguard Emberseer"] = "UBRS, just past the rune hall",
        ["Shadow Hunter Vosh'gajin"] = "LBRS, troll area past Omokk",
        ["Solakar Flamewreath"] = "UBRS, Father Flame in the Rookery",
        ["The Beast"] = "UBRS, cave past Rend's arena",
        ["War Master Voone"] = "LBRS, down the ramp past Vosh'gajin",
        ["Warchief Rend Blackhand"] = "UBRS, Blackrock Stadium arena",
        Trash = "LBRS and UBRS, varies by drop",
    },
    Scholomance = {
        ["Darkmaster Gandling"] = "Headmaster's Study, after all six rooms",
        ["Doctor Theolen Krastinov"] = "Upper study level, Hall of the Damned",
        ["Instructor Malicia"] = "Upper study level, the Coven",
        ["Jandice Barov"] = "Basement, Chamber of Summoning",
        ["Kirtonos the Herald"] = "Reliquary balcony, summon with blood",
        ["Lord Alexei Barov"] = "Lower study level, Barov Family Vault",
        ["Lorekeeper Polkelt"] = "Upper study level, Hall of Secrets",
        ["Ras Frostwhisper"] = "The Laboratory, past the Viewing Room",
        Rattlegore = "The Great Ossuary, below the whelp room",
        ["The Ravenian"] = "Lower study level, Vault of the Ravenian",
        Trash = "Throughout the dungeon, varies by drop",
    },
    Stratholme = {
        ["Archivist Galford"] = "Live side, library in Scarlet Bastion",
        Balnazzar = "Live side, Crimson Throne",
        ["Baron Rivendare"] = "Undead side, keep beyond Slaughter Square",
        ["Baroness Anastari"] = "Undead side, banshee ziggurat",
        ["Cannon Master Willey"] = "Live side, cannon room in Scarlet Bastion",
        ["Hearthsinger Forresten"] = "Live side, rare around the early streets",
        ["Maleki the Pallid"] = "Undead side, lich ziggurat",
        ["Nerub'enkan"] = "Undead side, spider ziggurat",
        ["Ramstein the Gorger"] = "Undead side, clear Slaughter Square",
        ["The Unforgiven"] = "Live side, ghost ambush near Market Row",
        ["Timmy the Cruel"] = "Live side, clear Crusaders' Square",
        Trash = "Live and Undead sides, varies by drop",
    },
}

local druidical = "Druidical Remains from Hive'Regal in Silithus, then Mor Grayhoof in War Master Voone's room in Lower Blackrock Spire."
local ashes = "Soul Ashes from the ghosts on Purgation Isle in Hillsbrad, then Kormok in Ras Frostwhisper's room in Scholomance."
local relic = "Starbreeze Village Relic from Frostmaul giants in Winterspring, then Isalien in Alzzin's room in Dire Maul East."
local sword = "Brilliant Sword of Zealotry from Scarlet Praetorians near Tyr's Hand, then Jarien and Sothos in Balnazzar's room on the Live side of Stratholme."

local function piece(id, name, reward, rewardName, stage, bind, ...)
    return { id = id, name = name, reward = reward, rewardName = rewardName, stage = stage,
        bind = bind, sources = { ... } }
end

local cloth = {
    id = "cloth",
    category = "Quests & Unlocks",
    series = "Tier 0.5",
    title = "Cloth Tier 0.5",
    bossLocations = bossLocations,
    sets = {
        { class = "WARLOCK", title = "Warlock", pieces = {
            piece(16703, "Dreadmist Bracers", 22071, "Deathmist Bracers", 1, "BoE", spireTrash),
            piece(16702, "Dreadmist Belt", 22070, "Deathmist Belt", 2, "BoE", stratTrash, scholoTrash),
            piece(16705, "Dreadmist Wraps", 22077, "Deathmist Wraps", 2, "BoE", { "Scholomance", "Lorekeeper Polkelt" }, scholoTrash),
            piece(16704, "Dreadmist Sandals", 22076, "Deathmist Sandals", 3, "BoP", { "Stratholme", "Baroness Anastari" }),
            piece(16699, "Dreadmist Leggings", 22072, "Deathmist Leggings", 3, "BoP", legs),
            piece(16701, "Dreadmist Mantle", 22073, "Deathmist Mantle", 3, "BoP", { "Scholomance", "Jandice Barov" }),
            piece(16698, "Dreadmist Mask", 22074, "Deathmist Mask", 4, "BoP", helm),
            piece(16700, "Dreadmist Robe", 22075, "Deathmist Robe", 4, "BoP", chest),
        } },
        { class = "PRIEST", title = "Priest", pieces = {
            piece(16697, "Devout Bracers", 22079, "Virtuous Bracers", 1, "BoE", stratTrash),
            piece(16696, "Devout Belt", 22078, "Virtuous Belt", 2, "BoE", spireTrash),
            piece(16692, "Devout Gloves", 22081, "Virtuous Gloves", 2, "BoE", { "Stratholme", "Archivist Galford" }),
            piece(16691, "Devout Sandals", 22084, "Virtuous Sandals", 3, "BoP", { "Stratholme", "Maleki the Pallid" }),
            piece(16694, "Devout Skirt", 22085, "Virtuous Skirt", 3, "BoP", legs),
            piece(16695, "Devout Mantle", 22082, "Virtuous Mantle", 3, "BoP", { "Blackrock Spire", "Solakar Flamewreath" }),
            piece(16693, "Devout Crown", 22080, "Virtuous Crown", 4, "BoP", helm),
            piece(16690, "Devout Robe", 22083, "Virtuous Robe", 4, "BoP", chest),
        } },
        { class = "MAGE", title = "Mage", pieces = {
            piece(16683, "Magister's Bindings", 22063, "Sorcerer's Bindings", 1, "BoE", spireTrash),
            piece(16685, "Magister's Belt", 22062, "Sorcerer's Belt", 2, "BoE", spireTrash, stratTrash, scholoTrash),
            piece(16684, "Magister's Gloves", 22066, "Sorcerer's Gloves", 2, "BoE", { "Scholomance", "Doctor Theolen Krastinov" }, scholoTrash),
            piece(16682, "Magister's Boots", 22064, "Sorcerer's Boots", 3, "BoP", { "Stratholme", "Hearthsinger Forresten" }),
            piece(16687, "Magister's Leggings", 22067, "Sorcerer's Leggings", 3, "BoP", legs),
            piece(16689, "Magister's Mantle", 22068, "Sorcerer's Mantle", 3, "BoP", { "Scholomance", "Ras Frostwhisper" }),
            piece(16686, "Magister's Crown", 22065, "Sorcerer's Crown", 4, "BoP", helm),
            piece(16688, "Magister's Robes", 22069, "Sorcerer's Robes", 4, "BoP", chest),
        } },
    },
    stages = {
        { title = "An Earnest Proposition", slots = "Wrists",
            reminder = "Bring the Tier 0 wrists and 20 gold. Alliance needs 15 Winterspring Blood Samples. Horde needs 15 Silithus Venom Samples.",
            quests = {
            { title = "An Earnest Proposition", where = "Ironforge or Orgrimmar",
                note = "Alliance: Deliana in the High Seat, 15 Winterspring Blood Samples and 20 gold. Horde: Mokvar in Grommash Hold, 15 Silithus Venom Samples and 20 gold. Bring the class's Tier 0 wrists." },
        } },
        { title = "Just Compensation", slots = "Waist and hands",
            reminder = "Hunting for Ectoplasm is a good skip target. Kill ghosts near the Distiller and bring spare fuel. Get Volatile Rum from Southsea or Bloodsail pirates.",
            quests = {
            { title = "A Supernatural Device", where = "Gadgetzan, Tanaris", note = "Take the sealed sample container to Mux Manascrambler." },
            { title = "The Ectoplasmic Distiller", where = "Gadgetzan, Tanaris", note = "Bring the converter, essences, oil, ash and 40 gold." },
            { title = "Hunting for Ectoplasm", where = "Silithus, Winterspring and Eastern Plaguelands", skipRecommended = true,
                note = "Gather 12 ectoplasms per zone. Kill the ghosts close to the deployed Distiller. Bring spare fuel for moving between camps. Tanaris Southsea pirates and Stranglethorn Bloodsail pirates drop Volatile Rum, a fuel reagent. Check the Distiller tooltip for the fuel it consumes." },
            { title = "A Portable Power Source", where = "Burning Steppes", note = "Magma Lord Bokk drops the Magma Core." },
            { title = "A Shifty Merchant", where = "Darkwhisper Gorge, Winterspring", note = "Buy the Fel Elemental Rod from the imp in a cave near the entrance to the gorge." },
            { title = "Just Compensation", where = "Ironforge or Orgrimmar", note = "Return the Tier 0 belt and gloves to Deliana or Mokvar." },
        } },
        { title = "Anthion's Parting Words", slots = "Feet, legs and shoulders",
            reminder = "Use the Ghost Revealer outside Stratholme. For Falrin, enter Dire Maul West. Farm his Warbeads in Dire Maul North.",
            quests = {
            { title = "In Search of Anthion", where = "Outside Stratholme",
                note = "Use the Extra-Dimensional Ghost Revealer at the entrance to see Anthion Harmon. Keep the revealer for Bodley later." },
            { title = "Dead Man's Plea", where = "Stratholme",
                note = "Use the service entrance and go straight to Baron Rivendare for the timed rescue. Speak to Ysida after the kill." },
            { title = "Proof of Life", where = "Outside Stratholme", note = "Take Ysida's locket back to Anthion." },
            { title = "Anthion's Strange Request", where = "Outside Stratholme", note = "Bring the crafted materials to Anthion." },
            { title = "Anthion's Old Friend", where = "Dire Maul West, Library", note = "Find Falrin Treeshaper in the Athenaeum. Enter from Dire Maul West." },
            { title = "Falrin's Vendetta", where = "Dire Maul West, Library",
                note = "Farm the ogres in Dire Maul North for 25 Ogre Warbeads. Use the Dire Maul West entrance to reach Falrin in the Library (Athenaeum)." },
            { title = "The Instigator's Enchantment", where = "Dire Maul West, Library", note = "Bring Falrin the Jeering Spectre's Essence, Dark Runes and Large Brilliant Shards." },
            { title = "The Challenge", where = "Blackrock Depths, Ring of Law",
                note = "Place the Banner of Provocation in the center of the arena during High Justice Grimstone's sentencing. Return the amulet piece to Anthion." },
            { title = "Anthion's Parting Words", where = "Ironforge or Orgrimmar", note = "Bring the Tier 0 boots, legs and shoulders to Deliana or Mokvar." },
        } },
        { title = "Saving the Best for Last", slots = "Head and chest",
            reminder = "Three Kings of Flame is a good skip target. Loop the three Bloodkelp baskets. Assemble the amulet after looting the Right Piece, then use it on Valthalak's corpse.",
            quests = {
            { title = "Bodley's Unfortunate Fate", where = "Blackrock Mountain", note = "Use the Ghost Revealer outside the Blackrock Spire portal." },
            { title = "Three Kings of Flame", where = "Blackrock Depths, Blackrock Spire and Silithus", skipRecommended = true,
                relatedGuide = "duke-of-cynders",
                note = "The three drops come from Lord Incendius, Pyroguard Emberseer and the Duke of Cynders. You can buy the Hallowed Brazier from Argent Quartermaster Lightspark at Chillwind Camp in the Western Plaguelands. Argent Quartermaster Hasana also sells it." },
            { title = "Components of Importance / Left Piece", where = "Varies by quest class",
                routes = { WARRIOR = druidical, MAGE = druidical, WARLOCK = relic, DRUID = relic,
                    HUNTER = sword, ROGUE = sword, PALADIN = ashes, PRIEST = ashes, SHAMAN = ashes } },
            { title = "I See Alcaz Island In Your Future...", where = "Alcaz Island, Dustwallow Marsh",
                note = "Collect 20 Bloodkelp from Strashaz naga or the island's baskets.\nThere are three Bloodkelp Basket spawn locations. The baskets respawn faster than the elite naga, so loop back through those spots to finish." },
            { title = "More Components of Importance / Right Piece", where = "Varies by quest class",
                note = "After looting the Right Piece, right-click it in your bags to combine it with the Left and Top Pieces before returning to Bodley.",
                routes = { WARRIOR = relic, ROGUE = relic, PALADIN = druidical, SHAMAN = druidical,
                    DRUID = druidical, MAGE = sword, PRIEST = sword, HUNTER = ashes, WARLOCK = ashes } },
            { title = "Final Preparations", where = "Blackrock Spire", note = "Blackrock orcs drop the bracers. Bring a Flask of Supreme Power to Bodley too." },
            { title = "Mea Culpa, Lord Valthalak", where = "Upper Blackrock Spire",
                note = "Use the Brazier of Beckoning in The Beast's room at roughly 60.76, 46.57, just before the two piles of meat closest to the bonfires. Use the assembled amulet on Valthalak's corpse and speak to his spirit." },
            { title = "Return to Bodley / Back to the Beginning", where = "Blackrock Mountain, then Ironforge or Orgrimmar", note = "Return the brazier to Bodley and go back to Deliana or Mokvar." },
            { title = "Saving the Best for Last", where = "Ironforge or Orgrimmar", note = "Bring the Tier 0 head and chest pieces for the final turn-in." },
        } },
    },
    materials = {
        { id = 16006, name = "Delicate Arcanite Converter", count = "1", stage = 2, quest = "The Ectoplasmic Distiller",
            source = "Engineering or Auction House", bank = true },
        { id = 16203, name = "Greater Eternal Essence", count = "4", stage = 2, quest = "The Ectoplasmic Distiller",
            source = "Disenchant high-level Classic gear or check the Auction House", bank = true },
        { id = 13423, name = "Stonescale Oil", count = "10", stage = 2, quest = "The Ectoplasmic Distiller",
            source = "Alchemy from Stonescale Eels", bank = true },
        { id = 22338, name = "Volcanic Ash", count = "25", stage = 2, quest = "The Ectoplasmic Distiller",
            source = "Ground piles in Burning Steppes", questOnly = true },
        { id = 9260, name = "Volatile Rum", count = "1 per fuel craft", stage = 2, quest = "Hunting for Ectoplasm",
            source = "Southsea pirates (Tanaris) or Bloodsail pirates (Stranglethorn Vale)." },
        { id = 4625, name = "Firebloom", count = "1 per fuel craft", stage = 2, quest = "Hunting for Ectoplasm",
            source = "Herbalism in dry zones such as Tanaris or check the Auction House", bank = true },
        { id = 9061, name = "Goblin Rocket Fuel", count = "Bring spares", stage = 2, quest = "Hunting for Ectoplasm",
            source = "Alchemy or Auction House. Check the Distiller tooltip", bank = true },
        { id = 11371, name = "Dark Iron Bar", count = "3", stage = 3, quest = "Anthion's Strange Request",
            source = "Smelt Dark Iron at the Black Forge in Blackrock Depths", bank = true },
        { id = 12810, name = "Enchanted Leather", count = "20", stage = 3, quest = "Anthion's Strange Request",
            source = "Enchanting or Auction House", bank = true },
        { id = 14342, name = "Mooncloth", count = "3", stage = 3, quest = "Anthion's Strange Request",
            source = "Tailoring at a moonwell or Auction House", bank = true },
        { id = 15407, name = "Cured Rugged Hide", count = "4", stage = 3, quest = "Anthion's Strange Request",
            source = "Leatherworking or Auction House", bank = true },
        { id = 21982, name = "Ogre Warbeads", count = "25", stage = 3, quest = "Falrin's Vendetta",
            source = "Ogres in Dire Maul North", questOnly = true },
        { id = 22224, name = "Jeering Spectre's Essence", count = "1", stage = 3, quest = "The Instigator's Enchantment",
            source = "Jeering Spectres in Dire Maul West", questOnly = true },
        { id = 20520, name = "Dark Rune", count = "4", stage = 3, quest = "The Instigator's Enchantment",
            source = "Scholomance or Auction House", bank = true },
        { id = 14344, name = "Large Brilliant Shard", count = "8", stage = 3, quest = "The Instigator's Enchantment",
            source = "Disenchant rare (blue) gear at item level 56–65, typically requiring level 51–60 to equip, or check the Auction House.", bank = true },
        { id = 22138, name = "Blackrock Bracer", count = "40", stage = 4, quest = "Final Preparations",
            source = "Blackrock orcs in Blackrock Spire", questOnly = true },
        { id = 13512, name = "Flask of Supreme Power", count = "1", stage = 4, quest = "Final Preparations",
            source = "Alchemy or Auction House", bank = true },
    },
}

Journal.guides = { cloth }

function Journal.AddTier05Guide(id, armor, sets)
    Journal.guides[#Journal.guides + 1] = {
        id = id, category = cloth.category, series = cloth.series, title = armor .. " Tier 0.5",
        sets = sets, stages = cloth.stages, materials = cloth.materials, bossLocations = cloth.bossLocations,
    }
end

Journal.Tier05Piece = piece
Journal.Tier05Sources = {
    helm = helm, chest = chest, legs = legs, spireTrash = spireTrash,
    stratTrash = stratTrash, scholoTrash = scholoTrash,
}
