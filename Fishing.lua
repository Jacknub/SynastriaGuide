local _, Journal = ...

local derbies = { id = "derbies", title = "Derbies", entries = {} }
local dailies = { id = "dailies", title = "Dailies", entries = {} }
local catches = { id = "catches", title = "Individual Catches", entries = {} }

local function addCatch(section, id, title, farm)
    section.entries[#section.entries + 1] = { id = id, title = title, farm = farm }
end

local function derbyTime(day)
    return "Fish from 2:00 AM realm time on " .. day .. ". The calendar lists 2:00 PM, but the event opens 12 hours early on Synastria."
end
local repeatSetup = "Enable Automatic Fishing and turn off Automatic Banking. Bring a fishing pole and Jeeves. Summon Jeeves, open your bank, and leave it open. Run the full-bag macro once, then fish. It moves the named quest item into the open bank so you can keep catching it."
local repeatTurnIn = "Move the catches back to your bags before turning in. ScootsSpeedrun can accept the quest again, turn it in, and open reward bags. Replace Jeeves when he expires. Use /reload to stop the current macro before switching to another one."
dailies.note = repeatSetup .. "\n\n" .. repeatTurnIn
local function fishingMacro(quest, fish)
    return {
        title = quest,
        text = '/run f=CreateFrame("Frame")f:RegisterEvent("BAG_UPDATE")f:SetScript("OnEvent",function()for b=0,4 do for s=1,GetContainerNumSlots(b)do if GetItemInfo(select(7,GetContainerItemInfo(b,s)))=="'
            .. fish .. '"then UseContainerItem(b,s)end end end end)',
    }
end

addCatch(derbies, "stranglethorn-fishing-extravaganza", "Stranglethorn Fishing Extravaganza", {
    where = "Booty Bay and the Stranglethorn Vale coast",
    source = derbyTime("Sunday") .. "\nHead to the coast just north of Booty Bay and fish a School of Tastyfish. The pools don't run out, so you can stay at the same pool. You can collect all three attunements without winning the derby.",
    groups = {
        { id = "rewards", title = "Derby rewards", items = {
            { id = 19808, name = "Rockhide Strongfish", note = "This one-handed mace can be caught in Stranglethorn Vale outside the derby. It has a higher catch chance in Schools of Tastyfish during the event.",
                classes = { WARRIOR = true, PALADIN = true, ROGUE = true, PRIEST = true, DEATHKNIGHT = true, SHAMAN = true, DRUID = true } },
            { id = 19972, name = "Lucky Fishing Hat", note = "Turn in Keefer's Angelfish to Fishbot 5000 in Booty Bay." },
            { id = 19969, name = "Nat Pagle's Extreme Anglin' Boots", note = "Turn in Brownell's Blue Striped Racer to Fishbot 5000 in Booty Bay." },
        } },
    },
})

addCatch(derbies, "kaluak-fishing-derby", "Kalu'ak Fishing Derby", {
    where = "Northrend fishing pools and Dalaran",
    source = derbyTime("Saturday") .. "\nSynastria allows multiple winners. Accept the quest from Elder Clearwater in Dalaran, then fish Northrend pools outside the sea for a Blacktip Shark. Check Blacktip Shark in the Loot Database if you're unsure about a pool.",
    groups = {
        { id = "rewards", title = "Derby reward", items = {
            { id = 50255, name = "Dread Pirate Ring", note = "Bring a Blacktip Shark to Elder Clearwater and choose the ring." },
        } },
    },
})

addCatch(dailies, "outland-fishing-dailies", "The Burning Crusade", {
    where = "Old Man Barlo, lake northeast of Shattrath City",
    source = "On Synastria, one quest is picked at random each day, and you can repeat it while it's available. Bait Bandits and Crocolisks in the City fit the full-bag macro within WoW's 255-character limit. Open the Bag of Fishing Treasures after each turn-in.",
    repeatNotes = {
        "Bait Bandits - Catch a Blackfin Darter in Terokkar Forest. Crocolisks in the City - Catch a Baby Crocolisk in Stormwind or Orgrimmar.",
    },
    macros = { fishingMacro("Bait Bandits", "Blackfin Darter"), fishingMacro("Crocolisks in the City", "Baby Crocolisk") },
    groups = {
        { id = "bag", title = "Bag of Fishing Treasures", items = {
            { id = 33820, name = "Weather-Beaten Fishing Hat" },
            { id = 34837, name = "The 2 Ring" },
        } },
    },
})

addCatch(dailies, "northrend-fishing-dailies", "Wrath of the Lich King", {
    where = "Marcia Chase, fountain near the Alliance bank in Dalaran",
    source = "On Synastria, one quest is picked at random each day, and you can repeat it while it's available. Jewel of the Sewers is the easiest to loop. Fish Corroded Jewelry in the Dalaran Underbelly and turn it in to Marcia Chase.",
    macros = { fishingMacro("Jewel of the Sewers", "Corroded Jewelry") },
    groups = {
        { id = "bag", title = "Bag of Fishing Treasures", items = {
            { id = 33820, name = "Weather-Beaten Fishing Hat" },
            { id = 45991, name = "Bone Fishing Pole" },
            { id = 45992, name = "Jeweled Fishing Pole" },
        } },
        { id = "lockbox", title = "Tiny Titanium Lockbox",
            note = "Found in the daily reward bag. Have a rogue open it with 400 Lockpicking.",
            items = {
                { id = 45994, name = "Lost Ring" },
                { id = 45995, name = "Forgotten Necklace" },
                { id = 45859, name = "The 5 Ring" },
            } },
    },
})

local redgillNote = "Open Bloated Redgill from Azshara, Felwood, Feralas, Maraudon, the Hinterlands, Un'Goro Crater, Moonglade, Sunken Temple, or Western Plaguelands."

addCatch(catches, "other-fishing-catches", "Open Water and Container Rewards", {
    where = "Open-water catches and container rewards",
    groups = {
        { id = "catches", title = "Individual catches", items = {
            { id = 34486, name = "Old Crafty", note = "Fish open water in Orgrimmar." },
            { id = 34484, name = "Old Ironjaw", note = "Fish open water in Ironforge's Forlorn Cavern." },
            { id = 8350, name = "The 1 Ring", note = "Fish capital-city waters or check the Loot Database for other low-level waters." },
            { id = 5000, name = "Coral Band", note = "Open Bloated Catfish from Ashenvale, Duskwood, Hillsbrad, Redridge, Stonetalon, or Wetlands." },
            { id = 7549, name = "Fairy's Embrace", note = redgillNote },
            { id = 7551, name = "Entwined Opaline Talisman", note = redgillNote },
            { id = 6360, name = "Steelscale Crushfish", note = "Fish the Veiled Sea from the dock outside the Exodar. Coastal Ashenvale, Wetlands, and Hillsbrad are alternatives.",
                classes = { WARRIOR = true, PALADIN = true, ROGUE = true, PRIEST = true, DEATHKNIGHT = true, SHAMAN = true, DRUID = true } },
            { id = 44703, name = "Dark Herring", note = "Start with Fangtooth Herring schools or inland water in Howling Fjord. Check the Loot Database for other waters.",
                classes = { WARRIOR = true, HUNTER = true, ROGUE = true, PRIEST = true, SHAMAN = true, MAGE = true, WARLOCK = true, DRUID = true } },
            { id = 37891, name = "Cast Iron Shackles", requiredArmor = 4,
                note = "Fish a Rusty Prison Key from the two pools outside Violet Hold. Use it on the locked chest behind broken bars on the right as you face the entrance." },
        } },
    },
})

Journal.guides[#Journal.guides + 1] = {
    id = "fishing-attunements",
    category = "Fishing",
    series = "Fishing Attunements",
    title = "Fishing Attunements",
    fishing = {
        note = "Enable Automatic Fishing and check the in-game Loot Database for waters that drop the item you're after. Derby times are in realm time.",
        sections = { derbies, dailies, catches },
    },
}
