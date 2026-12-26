local _, Journal = ...

local function classes(...)
    local allowed = {}
    for i = 1, select("#", ...) do allowed[select(i, ...)] = true end
    return allowed
end

local staves = classes("WARRIOR", "HUNTER", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID")
local twoHandedSwords = classes("WARRIOR", "PALADIN", "HUNTER", "DEATHKNIGHT")
local daggers = classes("WARRIOR", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID")
local feathers = "Collect amber, blue, and green feathers from the six Atal'ai trolls on the upper balconies."

Journal.guides[#Journal.guides + 1] = {
    id = "sunken-temple-class-quests",
    category = "Quests & Unlocks",
    series = "Sunken Temple",
    title = "Class Quest Rewards",
    farm = {
        where = "Temple of Atal'Hakkar, Swamp of Sorrows",
        source = "Start these chains at level 50 with the class trainer listed for your faction. In Classes, select the classes you're collecting attunements for. Each heading shows which class must do the quest. Check the reward choices before turning it in.",
        groups = {
            { id = "druid", title = "Druid / A Better Ingredient",
                note = "Pick up Torwa Pathfinder from Sheldras Moontree in Stormwind or Turak Runetotem in Thunder Bluff. Meet Torwa in Un'Goro Crater. Click the statues around the pit in order (S, N, SW, SE, NW, NE) to summon Atal'alarion in the basement. Loot the Putrid Vine and return it to Torwa.",
                items = {
                    { id = 22274, name = "Grizzled Pelt", requiredArmor = 2 },
                    { id = 22272, name = "Forest's Embrace", requiredArmor = 2 },
                    { id = 22458, name = "Moonshadow Stave", classes = staves },
                } },
            { id = "hunter", title = "Hunter / The Green Drake",
                note = "Pick up The Hunter's Charm from Ulfir Ironbeard in Stormwind or Xor'juul in Orgrimmar. Meet Ogtinc in Azshara. Bring him the Tooth of Morphaz to finish.",
                items = {
                    { id = 20083, name = "Hunting Spear", classes = classes("WARRIOR", "PALADIN", "HUNTER", "DEATHKNIGHT", "DRUID") },
                    { id = 19991, name = "Devilsaur Eye" },
                    { id = 19992, name = "Devilsaur Tooth" },
                } },
            { id = "mage", title = "Mage / Destroy Morphaz",
                note = "Pick up Magecraft from Maginor Dumas in Stormwind or Uthel'nay in Orgrimmar. Ask Sanath Lim-yo in Azshara to teleport you to Archmage Xylem. Bring Xylem the Arcane Shard from Morphaz to finish.",
                items = {
                    { id = 20035, name = "Glacial Spike", classes = daggers },
                    { id = 20037, name = "Arcane Crystal Pendant" },
                    { id = 20036, name = "Fire Ruby" },
                } },
            { id = "paladin", title = "Paladin (Alliance) / Forging the Mightstone",
                note = "Pick up Chillwind Camp from Lord Grayson Shadowbreaker in Stormwind. Meet Commander Ashlam Valorfist at Chillwind Camp in Western Plaguelands. " .. feathers .. " Return to the commander.",
                items = {
                    { id = 20504, name = "Lightforged Blade", classes = twoHandedSwords },
                    { id = 20512, name = "Sanctified Orb" },
                    { id = 20505, name = "Chivalrous Signet" },
                } },
            { id = "paladin-horde", title = "Paladin (Horde) / Ancient Evil",
                note = "On a Blood Elf Paladin, pick up To The Bulwark from Champion Bachi in Silvermoon City or Champion Cyssa Dawnrose in Undercity. Meet Mehlar Dawnblade at the Bulwark. Click the statues around the pit in order (S, N, SW, SE, NW, NE) to summon Atal'alarion in the basement. Loot the Putrid Vine and return it to Mehlar for Scourgebane.",
                items = {
                    { id = 30696, name = "Scourgebane" },
                } },
            { id = "priest", title = "Priest / Blood of Morphaz",
                note = "Pick up Cenarion Aid from Brother Joshua in Stormwind or Ur'kyo in Orgrimmar. Meet Ogtinc in Azshara. Bring Morphaz's blood to Greta Mosshoof in Felwood to finish.",
                items = {
                    { id = 19990, name = "Blessed Prayer Beads" },
                    { id = 20082, name = "Woestave", classes = classes("PRIEST", "MAGE", "WARLOCK") },
                    { id = 20006, name = "Circle of Hope" },
                } },
            { id = "rogue", title = "Rogue / The Azure Key",
                note = "Pick up A Simple Request from Lord Tony Romano in Stormwind or Ormok in Orgrimmar. Meet Lord Jorach Ravenholdt at Ravenholdt Manor. Loot the Azure Key from Morphaz and return it to Jorach.",
                items = {
                    { id = 19984, name = "Ebon Mask", requiredArmor = 2 },
                    { id = 20255, name = "Whisperwalk Boots", requiredArmor = 2 },
                    { id = 19982, name = "Duskbat Drape" },
                } },
            { id = "shaman", title = "Shaman / Da Voodoo",
                note = "Pick up Elemental Mastery from Farseer Umbrua in Stormwind or Sagorne Creststrider in Orgrimmar. Meet Bath'rah the Windwatcher in the Alterac Mountains. " .. feathers,
                items = {
                    { id = 20369, name = "Azurite Fists", requiredArmor = 3 },
                    { id = 20556, name = "Wildstaff", classes = staves },
                    { id = 20503, name = "Enamored Water Spirit", classes = classes("SHAMAN") },
                } },
            { id = "warlock", title = "Warlock / Trolls of a Feather",
                note = "Pick up An Imp's Request from Demisette Cloyce in Stormwind or Grol'dar in Orgrimmar. Bring one Felcloth to Impsy in Felwood. " .. feathers .. " Return all six to Impsy.",
                items = {
                    { id = 20536, name = "Soul Harvester", classes = staves },
                    { id = 20534, name = "Abyss Shard", classes = classes("WARLOCK") },
                    { id = 20530, name = "Robes of Servitude" },
                } },
            { id = "warrior", title = "Warrior / Voodoo Feathers",
                note = "Pick up A Troubled Spirit from Wu Shen in Stormwind or Sorek in Orgrimmar. Meet the Fallen Hero of the Horde at the entrance to the Blasted Lands. " .. feathers,
                items = {
                    { id = 20521, name = "Fury Visor", requiredArmor = 4 },
                    { id = 20130, name = "Diamond Flask" },
                    { id = 20517, name = "Razorsteel Shoulders", requiredArmor = 4 },
                } },
        },
    },
}
