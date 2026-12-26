local _, Journal = ...

local function classes(...)
    local eligible = {}
    for i = 1, select("#", ...) do eligible[select(i, ...)] = true end
    return eligible
end

Journal.guides[#Journal.guides + 1] = {
    id = "apexis-shards",
    category = "Farms & Drops",
    series = "Apexis Shards",
    title = "Depleted Gear",
    farm = {
        where = "Blade's Edge Mountains",
        source = "Import the Depleted Gear loot rule before you farm. Move it above any sell or destroy rules so the Depleted Gear rule handles those drops first. Run .t [item link] to check which rule will handle a drop.\n"
            .. "Dailies - Do Ogri'la dailies for reputation and Apexis Shards.\n"
            .. "Shard farming - Search Apexis Shard Formation in the Map Tracker to find deposits that yield Apexis Shards between dailies.\n"
            .. "Apexis Crystals - Spend 35 shards at a Fel Crystal Prism near a demon camp, then defeat the summoned demon for 1 Apexis Crystal.\n"
            .. "Depleted gear - Farm the ethereals at Bash'ir Landing in Blade's Edge Mountains. Apexis Flayers near Ogri'la can also drop these items.",
        lootRule = "gQACAwANAERlcGxldGVkIEdlYXItAJ5/LgCnfw==",
        currency = { id = 32569, name = "Apexis Shards", count = 50, bank = true },
        groups = {
            { id = "armor", title = "Armor & Accessories", items = {
                { id = 32676, name = "Depleted Cloth Bracers", reward = 32655, rewardName = "Crystalweave Bracers" },
                { id = 32675, name = "Depleted Mail Gauntlets", reward = 32656, rewardName = "Crystalhide Handwraps", requiredArmor = 3 },
                { id = 32677, name = "Depleted Cloak", reward = 32665, rewardName = "Crystalweave Cape" },
                { id = 32678, name = "Depleted Ring", reward = 32664, rewardName = "Dreamcrystal Band" },
                { id = 32672, name = "Depleted Badge", reward = 32658, rewardName = "Badge of Tenacity" },
            } },
            { id = "weapons", title = "Weapons", items = {
                { id = 32673, name = "Depleted Dagger", reward = 32659, rewardName = "Crystal-Infused Shiv",
                    classes = classes("WARRIOR", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID") },
                { id = 32671, name = "Depleted Mace", reward = 32661, rewardName = "Apexis Crystal Mace",
                    classes = classes("WARRIOR", "PALADIN", "ROGUE", "PRIEST", "DEATHKNIGHT", "SHAMAN", "DRUID") },
                { id = 32679, name = "Depleted Staff", reward = 32662, rewardName = "Flaming Quartz Staff",
                    classes = classes("WARRIOR", "HUNTER", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID") },
                { id = 32674, name = "Depleted Sword", reward = 32660, rewardName = "Crystalforged Sword",
                    classes = classes("WARRIOR", "PALADIN", "HUNTER", "ROGUE", "DEATHKNIGHT", "MAGE", "WARLOCK") },
                { id = 32670, name = "Depleted Two-Handed Axe", reward = 32663, rewardName = "Apexis Cleaver",
                    classes = classes("WARRIOR", "PALADIN", "HUNTER", "DEATHKNIGHT", "SHAMAN") },
            } },
        },
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "apexis-dragons",
    category = "Farms & Drops",
    series = "Apexis Shards",
    title = "4 Dragons",
    farm = {
        where = "Blade's Edge Mountains",
        source = "Click each egg with 35 Apexis Shards (140 total). Wait for the dragon to land, kill it and loot its scale. With all four scales in your bags, right-click a scale to use Stitch Scales and make the Deathwing Brood Cloak.",
        currency = { id = 32569, name = "Apexis Shards", count = 35, bank = true },
        scales = {
            { id = 32681, name = "Onyx Scale of Rivendark", egg = "Rivendark", coords = "27.2, 64.8" },
            { id = 32682, name = "Obsidia Scale", egg = "Obsidia", coords = "34.0, 54.8" },
            { id = 32684, name = "Insidion's Ebony Scale", egg = "Insidion", coords = "62.8, 7.3" },
            { id = 32683, name = "Jet Scale of Furywing", egg = "Furywing", coords = "66.7, 14.3" },
        },
        groups = {
            { id = "cloak", title = "Cloak", items = {
                { id = 31942, name = "Deathwing Brood Cloak" },
            } },
        },
    },
}
