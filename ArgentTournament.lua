local _, Journal = ...

local dagger = { HUNTER = true, MAGE = true, PRIEST = true, ROGUE = true, SHAMAN = true, WARLOCK = true, WARRIOR = true }
local gun = { HUNTER = true, ROGUE = true, WARRIOR = true }
local axe = { DEATHKNIGHT = true, HUNTER = true, PALADIN = true, ROGUE = true, SHAMAN = true, WARRIOR = true }
local mace = { DEATHKNIGHT = true, DRUID = true, PALADIN = true, PRIEST = true, ROGUE = true, SHAMAN = true, WARRIOR = true }
local sword = { DEATHKNIGHT = true, HUNTER = true, MAGE = true, PALADIN = true, ROGUE = true, WARLOCK = true, WARRIOR = true }
local staff = { DRUID = true, HUNTER = true, MAGE = true, PRIEST = true, SHAMAN = true, WARLOCK = true, WARRIOR = true }
local greatsword = { DEATHKNIGHT = true, HUNTER = true, PALADIN = true, WARRIOR = true }

local function weapon(id, name, classes)
    return { id = id, name = name, classes = classes, currencyCost = 25 }
end

local function gear(id, name, requiredArmor)
    return { id = id, name = name, requiredArmor = requiredArmor, currencyCost = 10 }
end

local groups = {
    {
        id = "alliance", title = "Alliance Only",
        note = "Alliance Pavilion. Buy from any city quartermaster you've unlocked, such as Corporal Arthur Flew for Stormwind. They all carry the same Alliance gear.",
        items = {
            weapon(45078, "Dagger of Lunar Purity", dagger),
            weapon(45077, "Dagger of the Rising Moon", dagger),
            weapon(45130, "Blunderbuss of Khaz Modan", gun),
            weapon(45076, "Teldrassil Protector", axe),
            weapon(45075, "Ironforge Smasher", mace),
            weapon(45129, "Gnomeregan Bonechopper", sword),
            weapon(45128, "Silvery Sylvan Stave", staff),
            weapon(45074, "Claymore of the Prophet", greatsword),
            gear(45155, "Choker of Spiral Focus"),
            gear(45154, "Necklace of Valiant Blood"),
            gear(45152, "Pendant of Azure Dreams"),
            gear(45153, "Susurrating Shell Necklace"),
            gear(45156, "Sash of Shattering Hearts", 1),
            gear(45159, "Treads of Nimble Evasion", 2),
            gear(45181, "Wrap of the Everliving Tree", 2),
            gear(45184, "Cinch of Bonded Servitude", 3),
            gear(45183, "Treads of the Glorious Spirit", 3),
            gear(45182, "Gauntlets of Shattered Pride", 4),
            gear(45160, "Girdle of Valorous Defeat", 4),
            gear(45163, "Stanchions of Unseatable Furor", 4),
            gear(45131, "Jouster's Fury"),
        },
    },
    {
        id = "horde", title = "Horde Only",
        note = "Horde Pavilion. Buy from any city quartermaster you've unlocked, such as Freka Bloodaxe for Orgrimmar. They all carry the same Horde gear.",
        items = {
            weapon(45214, "Scalpel of the Royal Apothecary", dagger),
            weapon(45222, "Spinal Destroyer", dagger),
            weapon(45210, "Sen'jin Beakblade Longrifle", gun),
            weapon(45204, "Axe of the Sen'jin Protector", axe),
            weapon(45203, "Grimhorn Crusher", mace),
            weapon(45208, "Blade of the Keening Banshee", sword),
            weapon(45212, "Staff of Feral Furies", staff),
            weapon(45205, "Greatsword of the Sin'dorei", greatsword),
            gear(45206, "Choker of Feral Fury"),
            gear(45207, "Necklace of Stolen Skulls"),
            gear(45213, "Pendant of Emerald Crusader"),
            gear(45223, "Razor's Edge Pendant"),
            gear(45209, "Sash of Trumpted Pride", 1),
            gear(45220, "Treads of the Earnest Squire", 2),
            gear(45211, "Waistguard of Equine Fury", 2),
            gear(45215, "Links of Unquenched Savagery", 3),
            gear(45221, "Treads of Whispering Dreams", 3),
            gear(45218, "Blood-Caked Stompers", 4),
            gear(45217, "Clinch of Savage Fury", 4),
            gear(45216, "Gauntlets of Mending Touch", 4),
            gear(45219, "Jouster's Fury"),
        },
    },
}

local quartermasters = { id = "quartermasters", title = "City Quartermasters", items = {},
    note = "Buy from any city quartermaster you've unlocked in your faction's pavilion. All city quartermasters on that side carry the same gear." }
for index, group in ipairs(groups) do
    for _, item in ipairs(group.items) do
        item.note = item.currencyCost .. " Champion's Seals"
        item.faction = index == 1 and "Alliance" or "Horde"
        item.vendor = group.note
        quartermasters.items[#quartermasters.items + 1] = item
    end
end

Journal.guides[#Journal.guides + 1] = {
    id = "argent-tournament",
    category = "Vendors & Currencies",
    series = "Argent Tournament",
    title = "Argent Tournament",
    farm = {
        where = "Argent Tournament Grounds, northeastern Icecrown",
        source = "|cffffd100Unlock the vendor|r\nStart with Justicar Mariel Trueheart in the Argent Pavilion. Do the Aspirant dailies for 15 Aspirant's Seals, then complete The Aspirant's Challenge. Do the Valiant dailies for 25 Valiant's Seals, then complete The Valiant's Challenge and A Champion Rises to unlock your city's quartermaster. One city per faction is enough for its gear.\n\n"
            .. "|cffffd100Farm Champion's Seals|r\nPick up Taking Battle to the Enemy, Among the Champions, Battle Before the Citadel, and Threat From Above when available. Take the Champion's Purse when offered for a chance at an extra seal. Exalted Silver Covenant or Sunreavers reputation and the Crusader title unlock more dailies.",
        costedGear = true,
        purchaseCurrency = { id = 44990, name = "Champion's Seals", shortName = "Seals" },
        groups = { quartermasters },
    },
}
