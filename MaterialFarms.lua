local _, Journal = ...

local eternals = {
    id = "wrath-eternals",
    title = "Wrath Eternals",
    note = "Ten matching Crystallized elements make one Eternal. Frozo the Renowned in Dalaran's crafting district trades Frozen Orbs for Eternals. Use the Zapthrottle Mote Extractor for clouds and search their names in the Map Tracker.",
    items = {
        { id = 35623, name = "Eternal Air",
            note = "Engineering: salvage Flame Leviathan and XT-002 Deconstructor in Ulduar. Outdoor alternative: search Arctic Cloud in the Map Tracker while viewing Dragonblight or the Storm Peaks for Crystallized Air and Water." },
        { id = 35624, name = "Eternal Earth",
            note = "Engineering: salvage Flame Leviathan and XT-002 Deconstructor in Ulduar. Outdoor alternative: mine Saronite and Titanium in Northrend." },
        { id = 36860, name = "Eternal Fire",
            note = "Engineering: salvage Flame Leviathan and XT-002 Deconstructor in Ulduar. Outdoor alternative: farm fire elementals at the Cauldron of Flames in Wintergrasp and search Cinder Cloud in the Map Tracker. You can also check the Obsidian Dragonshrine in Dragonblight or the Savage Thicket in Sholazar Basin. Dungeon alternative: earn Frozen Orbs in Heroic dungeons and trade them to Frozo in Dalaran." },
        { id = 35625, name = "Eternal Life",
            note = "Loot Freya's Alchemist's Pouch in Ulduar for a chance at Eternal Life. If you need Northrend herbs too, gather them before killing her. The nodes disappear after the fight." },
        { id = 35627, name = "Eternal Shadow",
            note = "Engineering: salvage Flame Leviathan and XT-002 Deconstructor in Ulduar. Outdoor alternative: farm Saronite in Northrend for Crystallized Shadow." },
        { id = 35622, name = "Eternal Water",
            note = "Search Steam Cloud in the Map Tracker while viewing Sholazar Basin or Borean Tundra. These clouds give Crystallized Water and Fire. Outdoor alternative: gather Arctic Clouds. Dungeon alternative: kill the water elementals before the second boss in Halls of Lightning." },
    },
}

local primals = {
    id = "outland-primals",
    title = "TBC Primals",
    note = "Ten matching Motes make one Primal. Use the Zapthrottle Mote Extractor on clouds found through the Map Tracker. For Primal Air, Fire, Water, and Earth, farm the respawning executioner near the end of Mythic Shattered Halls. Dungeon alternative: Heroic Shattered Halls has lower drop rates.",
    items = {
        { id = 22451, name = "Primal Air",
            note = "Farm the respawning executioner in Mythic Shattered Halls. Outdoor alternative: search Windy Cloud in the Map Tracker while viewing Nagrand." },
        { id = 22452, name = "Primal Earth",
            note = "Farm the respawning executioner in Mythic Shattered Halls. Outdoor alternatives: kill Shattered Rumblers in Nagrand or earth elementals in Shadowmoon Valley." },
        { id = 21884, name = "Primal Fire",
            note = "Farm the respawning executioner in Mythic Shattered Halls. Outdoor alternative: kill fire elementals in Shadowmoon Valley." },
        { id = 21886, name = "Primal Life",
            note = "Clear the entrance trash in Heroic Underbog, then leave and reset when you can. Raid alternative: farm the bog mobs in Serpentshrine Cavern." },
        { id = 22457, name = "Primal Mana",
            note = "Farm Karazhan. Search Mote of Mana in the Loot Database for the exact mobs. The full Synastria Farming Compendium in Google Docs includes a video of the Karazhan route. Outdoor alternative: search Arcane Vortex in the Map Tracker while viewing Netherstorm." },
        { id = 22456, name = "Primal Shadow", relatedGuide = "ethereum-prison-keys",
            note = "Search Felmist in the Map Tracker while viewing Shadowmoon Valley. Use the Zapthrottle Mote Extractor on the clouds to gather Motes of Shadow. Dungeon alternative: run Normal Mana-Tombs for Motes of Shadow and Ethereum Prison Keys." },
        { id = 21885, name = "Primal Water",
            note = "Farm the respawning executioner in Mythic Shattered Halls. Dungeon alternative: clear the front room of Steamvault. Outdoor alternative: search Swamp Gas in the Map Tracker while viewing Zangarmarsh." },
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "primals-and-eternals",
    category = "Crafting & Gathering",
    series = "Primals and Eternals",
    title = "Primals and Eternals",
    materialFarm = {
        note = "Have combines your bags and Resource Bank when available. Expand any material to see its count breakdown and farm locations.",
        relatedGuide = "zapthrottle-mote-extractor",
        sections = { primals, eternals },
    },
}
