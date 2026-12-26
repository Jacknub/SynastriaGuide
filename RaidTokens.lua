local _, Journal = ...

local fallenClasses = {
    { name = "Champion", classes = { PALADIN = true, ROGUE = true, SHAMAN = true } },
    { name = "Defender", classes = { WARRIOR = true, PRIEST = true, DRUID = true } },
    { name = "Hero", classes = { HUNTER = true, MAGE = true, WARLOCK = true } },
}
local forgottenClasses = {
    { name = "Conqueror", classes = { PALADIN = true, PRIEST = true, WARLOCK = true } },
    { name = "Protector", classes = { WARRIOR = true, HUNTER = true, SHAMAN = true } },
    { name = "Vanquisher", classes = { ROGUE = true, MAGE = true, DRUID = true } },
}

local raids = {
    { id = "karazhan", title = "Karazhan", tier = 4, drops = {
        { "Gloves", "Curator", { 29757, 29758, 29756 } },
        { "Helm", "Prince Malchezaar", { 29760, 29761, 29759 } },
    } },
    { id = "gruul", title = "Gruul's Lair", tier = 4, drops = {
        { "Pauldrons", "High King Maulgar", { 29763, 29764, 29762 } },
        { "Leggings", "Gruul the Dragonkiller", { 29766, 29767, 29765 } },
    } },
    { id = "magtheridon", title = "Magtheridon's Lair", tier = 4, drops = {
        { "Chestguard", "Magtheridon", { 29754, 29753, 29755 } },
    } },
    { id = "ssc", title = "Serpentshrine Cavern", tier = 5, drops = {
        { "Gloves", "Leotheras the Blind", { 30239, 30240, 30241 } },
        { "Leggings", "Fathom-Lord Karathress", { 30245, 30246, 30247 } },
        { "Helm", "Lady Vashj", { 30242, 30243, 30244 } },
    } },
    { id = "the-eye", title = "Tempest Keep: The Eye", tier = 5, drops = {
        { "Pauldrons", "Void Reaver", { 30248, 30249, 30250 } },
        { "Chestguard", "Kael'thas Sunstrider", { 30236, 30237, 30238 } },
    } },
    { id = "hyjal", title = "Hyjal Summit", tier = 6, drops = {
        { "Gloves", "Azgalor", { 31092, 31094, 31093 } },
        { "Helm", "Archimonde", { 31097, 31095, 31096 } },
    } },
    { id = "black-temple", title = "Black Temple", tier = 6, drops = {
        { "Pauldrons", "Mother Shahraz", { 31101, 31103, 31102 } },
        { "Leggings", "The Illidari Council", { 31098, 31100, 31099 } },
        { "Chestguard", "Illidan Stormrage", { 31089, 31091, 31090 } },
    } },
    { id = "sunwell", title = "Sunwell Plateau", tier = 6, drops = {
        { "Bracers", "Kalecgos or the Eredar Twins", { 34848, 34851, 34852 } },
        { "Belt", "Brutallus or the Eredar Twins", { 34853, 34854, 34855 } },
        { "Boots", "Felmyst or the Eredar Twins", { 34856, 34857, 34858 } },
    } },
}

local tiers = { [4] = "Fallen", [5] = "Vanquished", [6] = "Forgotten" }
local tierVendors = {
    [4] = "Asuur at Aldor Rise or Arodis Sunblade at Scryer's Tier, Shattrath",
    [5] = "Kelara at Aldor Rise or Veynna Dawnstar at Scryer's Tier, Shattrath",
    [6] = "Tydormu inside the Battle for Mount Hyjal entrance",
}
local armory = " upstairs in Sun's Reach Armory, Isle of Quel'Danas"
local pvpVendors = {
    [4] = "Karynna" .. armory,
    [5] = "Olus" .. armory,
    [6] = "Soryn" .. armory,
}
local tierOverview = {
    [4] = "Trade Tier 4 tokens at the Aldor or Scryer vendors in Shattrath, or at Karynna upstairs in Sun's Reach Armory for PvP gear.",
    [5] = "Trade Tier 5 tokens at the Aldor or Scryer vendors in Shattrath, or at Olus upstairs in Sun's Reach Armory for PvP gear.",
    [6] = "Trade the five main armor tokens to Tydormu at the Mount Hyjal raid entrance. Take Sunwell wrist, waist, and feet tokens to Theremis by the Isle of Quel'Danas flight master. Soryn and Kayri handle the PvP trades upstairs in Sun's Reach Armory.",
}

local icecrownBosses = {
    "Deathbringer Saurfang", "Professor Putricide", "Blood-Queen Lana'thel", "Sindragosa", "The Lich King",
}
local trialCostGroups = {
    [47241] = { "Emblems Only" },
    [47242] = { "Trophies and Emblems" },
    [47557] = { "Tokens" },
    [47558] = { "Tokens" },
    [47559] = { "Tokens" },
}

local function additionalTokenSources(item)
    local id = item.id
    if id == 49426 then return end
    if trialCostGroups[id] then return trialCostGroups[id] end
    if id >= 52025 and id <= 52030 then return icecrownBosses end

    local bosses = {}
    local sources = item.note:gsub(" %(%d+%-player%)", ""):gsub(" or ", ", ")
    for boss in sources:gmatch("[^,]+") do
        bosses[#bosses + 1] = boss:match("^%s*(.-)%s*$")
    end
    return bosses
end

function Journal.RaidTokenSources(items)
    local sources, byName = {}, {}
    for _, item in ipairs(items) do
        for _, name in ipairs(item.raidSources) do
            local source = byName[name]
            if not source then
                source = { title = name, items = {} }
                byName[name] = source
                sources[#sources + 1] = source
            end
            source.items[#source.items + 1] = item
        end
    end
    return sources
end

local function tokenTurnIns(tier, slot, family, sunwell)
    local tierGear, pvpGear = {}, {}
    for _, reward in ipairs(Journal.TbcTokenRewards[tier][slot]) do
        if family[reward.class] then
            local rewards = reward.kind == "pve" and tierGear or pvpGear
            rewards[#rewards + 1] = reward
        end
    end
    if tier == 6 and not sunwell then
        for _, reward in ipairs(Journal.TbcTokenRewards[5][slot]) do
            if reward.kind == "arena" and family[reward.class] then
                pvpGear[#pvpGear + 1] = reward
            end
        end
    end
    return {
        { title = "Tier gear", vendor = sunwell and "Theremis on the ship by the flight master, Isle of Quel'Danas"
            or tierVendors[tier], items = tierGear, classGear = true },
        { title = "PvP gear", vendor = sunwell and ("Kayri" .. armory) or pvpVendors[tier], items = pvpGear },
    }
end

local byTier, byRaid = {}, {}
for tier = 4, 6 do
    byTier[tier - 3] = { id = "tier-" .. tier, title = "Tier " .. tier .. " / " .. tiers[tier],
        note = tierOverview[tier], items = {} }
end

for _, raid in ipairs(raids) do
    local tierGroup = byTier[raid.tier - 3]
    local raidGroup = { id = raid.id, title = raid.title, note = tierOverview[raid.tier], items = {} }
    byRaid[#byRaid + 1] = raidGroup
    local families = raid.tier == 6 and forgottenClasses or fallenClasses
    for _, drop in ipairs(raid.drops) do
        local boss, alternative = drop[2]:match("^(.-) or the (.+)$")
        local bosses = boss and { boss, "The " .. alternative } or { drop[2] }
        for index, itemId in ipairs(drop[3]) do
            local family = families[index]
            local item = {
                id = itemId,
                name = drop[1] .. " of the " .. tiers[raid.tier] .. " " .. family.name,
                classes = family.classes,
                note = raid.title .. " / " .. drop[2],
                raidSources = bosses,
                turnIns = tokenTurnIns(raid.tier, drop[1], family.classes, raid.id == "sunwell"),
            }
            tierGroup.items[#tierGroup.items + 1] = item
            raidGroup.items[#raidGroup.items + 1] = item
        end
    end
end

local function addExpansionGroups(classic)
    local tierIndex, raidIndex = {}, {}
    local function groupFor(groups, index, title, note)
        if not index[title] then
            local group = { id = title, title = title, note = note, items = {} }
            index[title] = group
            groups[#groups + 1] = group
        end
        return index[title]
    end
    for _, section in ipairs(Journal.AdditionalRaidTokens) do
        local tierNumber = tonumber(section.tier:match("^Tier (%d+)")) or 0
        if (tierNumber < 4) == classic then
            local raidTitle = section.raid == "Naxxramas" and "Naxxramas (Wrath)" or section.raid
            local note
            if raidTitle == "Classic Naxxramas" then
                note = "Turn in the original Classic tokens at Light's Hope Chapel. Check the Loot Database for token availability on Synastria."
            elseif tierNumber == 9 then
                note = "Trade in at the Trial of the Crusader entrance on the Argent Tournament Grounds in Icecrown. Choose your faction's vendor for the item level you need."
            elseif tierNumber == 10 then
                note = "Buy or upgrade Tier 10 from your class vendor inside Icecrown Citadel or the vendor for your armor type in Dalaran. Keep each piece for the next upgrade."
            elseif tierNumber == 7 or tierNumber == 8 then
                note = "Take the token to the vendor for your armor type in Dalaran."
            elseif raidTitle == "Zul'Gurub" then
                note = "Take your Primal Hakkari tokens to the appropriate quest giver on Yojamba Isle in Stranglethorn Vale."
            elseif raidTitle == "Ruins of Ahn'Qiraj" then
                note = "Turn in the token, idols, and scarabs at Cenarion Hold in Silithus."
            elseif raidTitle == "Temple of Ahn'Qiraj" then
                note = "Turn in the token, idols, and scarabs to the bronze dragons inside the raid."
            end
            local tierGroup = groupFor(byTier, tierIndex, section.tier, note)
            local raidGroup = groupFor(byRaid, raidIndex, raidTitle, note)
            for _, item in ipairs(section.items) do
                item.classes = {}
                for _, turnIn in ipairs(item.turnIns) do
                    for _, reward in ipairs(turnIn.items) do
                        item.classes[reward.class] = true
                        if reward.emblem then item.emblemPurchase = true end
                    end
                end
                tierGroup.items[#tierGroup.items + 1] = item
                item.raidSources = additionalTokenSources(item)
                if item.raidSources then raidGroup.items[#raidGroup.items + 1] = item end
            end
        end
    end
end

local tbcByTier, tbcByRaid = byTier, byRaid
byTier, byRaid = {}, {}
addExpansionGroups(true)
for _, group in ipairs(tbcByTier) do byTier[#byTier + 1] = group end
for _, group in ipairs(tbcByRaid) do byRaid[#byRaid + 1] = group end
addExpansionGroups(false)
Journal.AdditionalRaidTokens = nil

local function addChecklist(id, title, groups, byBoss)
    Journal.guides[#Journal.guides + 1] = {
        id = id,
        category = "Vendors & Currencies",
        series = "Tier Tokens",
        title = title,
        farm = {
            where = "Classic, Burning Crusade, and Wrath",
            source = (byBoss and "Expand a boss to see its tokens and the gear they buy. Trial of the Crusader groups gear by cost."
                or "Open a tier, then expand a token or currency to see the gear it buys.")
                .. " Switch to Show: Missing to hide attuned gear. To plan for an alt, select its class or switch to Account.",
            manualChecklist = "tbc-raid-tokens",
            emblemTotals = true,
            byBoss = byBoss,
            groups = groups,
        },
    }
end

addChecklist("tbc-tokens-by-tier", "Raid Tokens by Tier", byTier)
addChecklist("tbc-tokens-by-raid", "Raid Tokens by Raid", byRaid, true)
