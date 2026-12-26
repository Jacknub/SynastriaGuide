local _, Journal = ...

local function addGuide(id, category, title, sections)
    Journal.guides[#Journal.guides + 1] = {
        id = id,
        category = category,
        series = title,
        title = title,
        referenceSections = sections,
    }
end

addGuide("gold-spending-and-drops", "Gold", "Selling Drops and Buying Gear", {
    { title = "What to Spend Gold On",
        note = "|cffffd100Gamba boxes|r - Buy them in the Dalaran Sewers for a chance at warps, box-only attuneable gear, and 36-slot bags.\n"
            .. "|cffffd100Forged vendor gear|r - Use ScootsVendorForge and VendorForgeList to find forged pieces you still need.\n"
            .. "|cffffd100Gear from other players|r - Ask in World chat if someone has the piece you need. Post a bounty for specific items you don't want to farm yourself." },
    { title = "Sell Spare Drops",
        note = "If you're running Mythics for attunements, check your spare BoEs before vendoring them. Attune the ones you still need, then check for bounties, sell the extras to other players, or disenchant them for more Stone Keeper's Shards. Spare recipes and materials can sell too." },
})

local function outlandGear()
    local halaa = { id = "halaa", title = "Halaa, Nagrand", currency = "Battle",
        note = "Visit Quartermaster Davian Vaclav (Alliance) or Jaffrey Noreliqe (Horde) while your faction controls Halaa.", items = {} }
    local function armor(id, name, weight, research)
        table.insert(halaa.items, { id = id, name = name, requiredArmor = weight,
            cost = research * 20, research = research })
    end
    armor(27638, "Hierophant's Sash", 1, 1)
    armor(27649, "Hierophant's Leggings", 1, 2)
    armor(27645, "Dreamstalker Sash", 2, 1)
    armor(27648, "Dreamstalker Leggings", 2, 2)
    armor(27637, "Shadowstalker's Sash", 2, 1)
    armor(27650, "Shadowstalker's Leggings", 2, 2)
    armor(27646, "Marksman's Belt", 3, 1)
    armor(27647, "Marksman's Legguards", 3, 2)
    armor(27643, "Stormbreaker's Girdle", 3, 1)
    armor(27652, "Stormbreaker's Leggings", 3, 2)
    armor(27644, "Avenger's Waistguard", 4, 1)
    armor(27654, "Avenger's Legplates", 4, 2)
    armor(27639, "Slayer's Waistguard", 4, 1)
    armor(27653, "Slayer's Leggings", 4, 2)

    local alliance = { id = "honor-hold", title = "Marks of Honor Hold", currency = "Honor Hold", items = {},
        note = "Rings: Warrant Officer Tracy Proudwell in Honor Hold (56, 63). Other gear: Alliance Field Scout in Zangarmarsh (65, 47)." }
    local horde = { id = "thrallmar", title = "Marks of Thrallmar", currency = "Thrallmar", items = {},
        note = "Rings: Battlecryer Blackeye in Thrallmar (56, 39). Other gear: Horde Field Scout in Zangarmarsh (33, 49)." }
    local function pair(a, h, name, cost, classes)
        table.insert(alliance.items, { id = a, name = name, cost = cost, faction = "Alliance", classes = classes })
        table.insert(horde.items, { id = h, name = name, cost = cost, faction = "Horde", classes = classes })
    end
    pair(27833, 27832, "Band of the Victor", 15)
    pair(27834, 27830, "Circlet of the Victor", 15)
    pair(27921, 27920, "Mark of Conquest", 30)
    pair(27922, 27924, "Mark of Defiance", 30)
    pair(27927, 27926, "Mark of Vindication", 30)
    pair(27929, 27928, "Terminal Edge", 15, { WARRIOR = true, ROGUE = true, HUNTER = true })
    pair(27931, 27930, "Splintermark", 15, { WARRIOR = true, ROGUE = true, HUNTER = true })
    pair(27942, 27939, "Incendic Rod", 15, { MAGE = true, PRIEST = true, WARLOCK = true })
    pair(27983, 27949, "Libram of Zeal", 15, { PALADIN = true })
    pair(27984, 27947, "Totem of Impact", 15, { SHAMAN = true })
    pair(27990, 27989, "Idol of Savagery", 15, { DRUID = true })
    return { groups = { halaa, alliance, horde } }
end

addGuide("honor-and-pvp", "Vendors & Currencies", "Honor and PvP Gear", {
    { title = "Wrath Honor and Arena gear",
        note = "Check the goblin vendors in the Dalaran Sewers. You can earn Honor in Arathi Basin against bots or by disenchanting Mythic items. In Arathi Basin, let your team's bots engage first, then tag enemies from range. The Sewers vendors also trade Stone Keeper's Shards for account-bound Honor tokens and Honor for Arena Points." },
    { title = "Wintergrasp",
        note = "Group up and wait for everyone before tagging guards and turrets. Participate in 10 kills to reach First Lieutenant, then capture a workshop and build a Demolisher. On defense, start at the center tower and move to a side tower if you still need kills. On offense, enter through a fortress portal with your group, tag guards across the keep, then use the Demolisher to help breach it. Spend Wintergrasp Marks on the zone's attuneable gear." },
    { title = "Vault of Archavon",
        note = "Run the vault before spending Honor on gear it can drop. The portal works regardless of which faction controls Wintergrasp. In the item's source list, if every listed vendor has a ? and the vault is the listed drop source, farm the item from the vault." },
    { title = "TBC marks and tokens",
        note = "Arathi Basin bots always drop Wintergrasp Tokens. Exchange them for TBC PvP tokens, including Halaa Battle Tokens and Honor Hold or Thrallmar Marks. Save Oshu'gun Crystal Powder Samples while questing in Nagrand and turn them in to the Halaa researcher for Research Tokens. Halaa gear uses both types of token." },
})
Journal.guides[#Journal.guides].farm = outlandGear()

addGuide("glyphs-and-herbs", "Crafting & Gathering", "Glyphs and Northrend Herbs", {
    { title = "Books of Glyph Mastery",
        note = "Farm Converted Heroes in Icecrown Glacier. Keep reading the books until you've learned every glyph they teach." },
    { title = "Inscription Research",
        note = "Gather the Northrend herbs in Freya's room before killing her. The herbs disappear after the fight. Once your Ulduar speed buff reaches 30, use the teleporter outside her room for return trips." },
    { title = "Make ink and finish research",
        note = "Mill the herbs to make Ink of the Sea, which you can trade for other common inks at the Ink Trader in Dalaran. Mill the specific herbs that yield the uncommon pigments you need to make uncommon inks. Complete both Northrend Inscription Research and Minor Inscription Research. Learned recipes are shared across characters." },
})

addGuide("ore-farming", "Crafting & Gathering", "Ore Farming", {
    { title = "Farm outdoors",
        note = "Open the Map Tracker and search Saronite Deposit and Titanium Vein in Northrend, or Khorium Vein in Outland. Pick an area with several marked nodes and loop through the cluster. Synastria removed ore from dungeons and increased outdoor node availability and respawn rates." },
})

addGuide("zapthrottle-mote-extractor", "Crafting & Gathering", "Zapthrottle Mote Extractor", {
    { title = "Get the schematic",
        note = "Pick up The Zapthrottle Mote Extractor! in Zangarmarsh. Alliance starts with K. Lee Smallfry at Telredor. Horde starts with Mack Diver at Zabra'jin. Collect 15 Steam Pump Parts, turn them in for the schematic, then learn it and craft the extractor." },
    { title = "Find gas clouds",
        note = "Open the Map Tracker and search for the cloud by name. Use the TBC Primals and Wrath Eternals pages to see which clouds drop the materials you need. Try Felmist in Shadowmoon Valley for Motes of Shadow." },
})

addGuide("jewelcrafting-tokens", "Crafting & Gathering", "Jewelcrafting Tokens and Recipes", {
    { title = "Save Damaged Necklaces",
        note = "Kill Ulduar trash as you clear, especially in Freya's room. Repair each necklace with one Chalcedony and turn it in at the Jewelcrafting trainers in Dalaran for a Dalaran Jewelcrafter's Token." },
    { title = "Spend tokens",
        note = "Check the vendors beside the trainer for recipes and attuneable jewelry. Buy Dragon's Eyes for recipes that require them. Each costs one token." },
    { title = "Keep your Kirin Tor rings",
        note = "Reach Exalted for the vendor discount if you're buying all four base rings. Attune each ring before trading it in for the next upgrade. Each ring has three upgrades, for 16 attunements across all four lines." },
})

addGuide("overworld-affix-farms", "Farms & Drops", "Overworld Affix Farms", {
    { title = "Pick a route",
        note = "Use Airgeatlam's maps below to find packs for BoE Coercion. If you're after a specific green, check the Loot Database to make sure it drops there before you start." },
    { title = "Outland",
        note = "In Hellfire Peninsula, check the Pools of Aggonar, the grounds around Hellfire Citadel, Expedition Armory, and Zeth'Gor. In Zangarmarsh, check the Ango'rosh Grounds, Marshlight Lake, and the shores near Coilfang Reservoir and the Lagoon.",
        maps = {
            { title = "Hellfire Peninsula Map", file = "AffixHellfirePeninsula", height = 455 },
            { title = "Zangarmarsh Map", file = "AffixZangarmarsh", height = 455 },
        } },
    { title = "Northrend",
        note = "In Borean Tundra, clear the hot spring pools near Kaskala and Taunka'le Village. In Dragonblight, try the southern coast below Stars' Rest and the area around New Hearthglen. In Icecrown, clear the steps and both sides of Onslaught Keep. In Sholazar Basin, check the Suntouched Pillar, the Lifeblood Pillar, and the area south of Frenzyheart Hill.",
        maps = {
            { title = "Borean Tundra Map", file = "AffixBoreanTundra", height = 547 },
            { title = "Dragonblight Map", file = "AffixDragonblight", height = 396 },
            { title = "Icecrown Map", file = "AffixIcecrown", height = 472 },
            { title = "Sholazar Basin Map", file = "AffixSholazarBasin", height = 435 },
        } },
})

addGuide("map-tracker", "Guide Index", "How to Use the Map Tracker", {
    { title = "Show spawn and drop locations",
        note = "Open the world map and use the search field at the bottom of the Tracking pane. Search for an item, NPC, quest, vein, or cloud. Results depend on the zone or continent you're viewing. Click a result to show its locations as colored dots. Click it again to clear them." },
    { title = "Track a patrol",
        note = "Open the tracker dropdown and enable Show Creature Waypoints. For a quick test, view Silithus and search Twilight Cultist Cowl to see where the outfit drops." },
})
