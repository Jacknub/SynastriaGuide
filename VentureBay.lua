local _, Journal = ...

local function gear(id, name, cost, classes)
    return { id = id, name = name, note = cost .. " coins", classes = classes, currencyCost = cost }
end

local wandUsers = { MAGE = true, PRIEST = true, WARLOCK = true }
local thrownUsers = { HUNTER = true, ROGUE = true, WARRIOR = true }
local druid = { DRUID = true }
local paladin = { PALADIN = true }
local shaman = { SHAMAN = true }
local deathKnight = { DEATHKNIGHT = true }

Journal.guides[#Journal.guides + 1] = {
    id = "venture-bay-pvp-gear",
    category = "Vendors & Currencies",
    series = "Venture Bay PvP Gear",
    title = "Venture Bay PvP Gear",
    farm = {
        where = "Venture Bay, Grizzly Hills",
        purchaseCurrency = { id = 37836, name = "Venture Coins", shortName = "Coins" },
        rewardsFirst = true,
        source = "|cffffd100Earn Venture Coins|r\nDo the four regular dailies for 40 coins per character. If your faction controls Venture Bay, add Riding the Red Rocket for 50 total.\n\n"
            .. "|cffffd100Pick up the four regular dailies|r\nGrab three in Venture Bay from your faction's quest givers. Alliance: near 21.5, 80.7. Horde: near 11.0, 76.4. Pick up the fourth at Blackriver Logging Camp, on your faction's side of the river between Amberpine Lodge and Conquest Hold.\n\n"
            .. "|cffffd100Riding the Red Rocket|r\nWhen your faction controls Venture Bay, pick up the quest near 14.7, 86.2. Go near the stern of the ship carrying Element-115. It auto-loots from outside the ship if it's there. Head back to the dock near the quest giver, board a rocket, and ride it around to hit the enemy faction's ship.\n\n"
            .. "|cffffd100Buy the gear|r\nWhile your faction controls the lighthouse, buy gear from \"Grizzly\" D. Adams (Alliance) or Purkom (Horde) in the building next to it. Run the dailies on multiple characters to buy different pieces costing 50 coins or less in one day. For either 70-coin trinket, come back another day on the same character.",
        groups = {
            { id = "vendor-gear", title = "Venture Coin Gear", items = {
                gear(38356, "Venture Battle Wand", 30, wandUsers),
                gear(38357, "Sharpened Throwing Gizmo", 30, thrownUsers),
                gear(38360, "Idol of Arcane Terror", 30, druid),
                gear(38365, "Idol of Perspicacious Attacks", 30, druid),
                gear(38366, "Idol of Pure Thoughts", 30, druid),
                gear(38364, "Venture Co. Libram of Mostly Holy Deeds", 30, paladin),
                gear(38363, "Venture Co. Libram of Protection", 30, paladin),
                gear(38362, "Venture Co. Libram of Retribution", 30, paladin),
                gear(38367, "Venture Co. Flame Slicer", 30, shaman),
                gear(38361, "Venture Co. Lightning Rod", 30, shaman),
                gear(38368, "Totem of the Bay", 30, shaman),
                gear(40875, "Sigil of Arthritic Binding", 30, deathKnight),
                gear(40822, "Sigil of the Frozen Conscience", 30, deathKnight),
                gear(40867, "Sigil of the Wild Buck", 30, deathKnight),
                gear(38354, "Oil-Stained Tarp", 50),
                gear(38355, "Thick Goblin Back Protector", 50),
                gear(38353, "Venture Bay Buccaneer's Cape", 50),
                gear(38358, "Arcane Revitalizer", 70),
                gear(38359, "Goblin Repetition Reducer", 70),
            } },
        },
    },
}
