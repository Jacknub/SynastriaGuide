local _, Journal = ...

Journal.guides[#Journal.guides + 1] = {
    id = "ethereum-prison-keys",
    category = "Farms & Drops",
    series = "Ethereum Prison Keys",
    title = "Ethereum Prison Keys",
    farm = {
        where = "Manaforge Ultris, Netherstorm / Bash'ir Landing, Blade's Edge Mountains",
        source = "|cffffd100Unlock key drops|r\nAt Honored with the Consortium, complete A Mission of Mercy for Commander Ameer at the Protectorate Watch Post (59.5, 32.4). Take Ethereum Secrets next.\n\n"
            .. "|cffffd100Farm prison keys|r\nRun Normal Mana-Tombs for Ethereum Prison Keys and Motes of Shadow. Outdoor alternative: clear the Ethereum Staging Grounds and check near Manaforge Ultris for up to two Ethereum Jailors. Search Ethereum Jailor in the Map Tracker or run .findnpc Ethereum Jailor. You can mail Ethereum Prison Keys to an alt.\n\n"
            .. "|cffffd100Unlock stasis chambers|r\nTurn in the prisoner I.D. tag for Ethereum Secrets. At Revered, bring five prison keys for A Thousand Worlds. Use the Alpha tablet for Stasis Chambers of Bash'ir, then finish at the Image of Commander Ameer (52.9, 15.0).",
        groups = {
            {
                id = "prisons",
                title = "Ethereum Prisons",
                note = "Use one Ethereum Prison Key per prison in the Ethereum Staging Grounds. Friendly prisoners grant reputation. Hostile prisoners can drop gear and provide the Ethereum Prisoner I.D. Tag for Ameer. For random affixes, check the exact variant in Synastria's Attunable Items window.",
                items = {
                    { id = 31557, name = "Windchanneller's Boots", note = "Porfus the Gem Gorger." },
                    { id = 31565, name = "Skystalker's Boots", requiredArmor = 2, note = "Forgosh." },
                    { id = 31573, name = "Mistshroud Boots", requiredArmor = 3, note = "Fel Tinkerer Zortan." },
                    { id = 31581, name = "Slatesteel Boots", requiredArmor = 4, note = "Malevus the Mad." },
                    { id = 31940, name = "Ethereum Torque", note = "Gul'bor." },
                    { id = 31943, name = "Ethereum Band", note = "Armbreaker Huffaz." },
                    { id = 32520, name = "Manaforged Sphere", note = "Wrathbringer Laz-tarash." },
                    { id = 31925, name = "Fiery Band" },
                    { id = 31926, name = "Frigid Band" },
                    { id = 31927, name = "Living Band" },
                    { id = 31928, name = "Dark Band" },
                    { id = 31929, name = "Enigmatic Band" },
                    { id = 31935, name = "Frigid Cloak" },
                    { id = 31936, name = "Fiery Cloak" },
                    { id = 31937, name = "Living Cloak" },
                    { id = 31938, name = "Enigmatic Cloak" },
                    { id = 31939, name = "Dark Cloak" },
                },
            },
            {
                id = "stasis",
                title = "Stasis Chambers",
                note = "At Bash'ir Landing, repeat Purging the Chambers of Bash'ir to trade five Ethereum Prison Keys for one Ethereum Stasis Chamber Key. Use it on a chamber in the camp. These chambers always release a hostile elite. Save a Mark of the Nexus-King to continue the Yor chain.",
                items = {
                    { id = 31553, name = "Windchanneller's Mantle", note = "Matron Li-sahar." },
                    { id = 31561, name = "Skystalker's Shoulders", requiredArmor = 2, note = "Solus the Eternal." },
                    { id = 31569, name = "Mistshroud Shoulders", requiredArmor = 3, note = "Gorgolon the All-seeing." },
                    { id = 31577, name = "Slatesteel Shoulders", requiredArmor = 4, note = "King Dorfbruiser." },
                    { id = 32522, name = "Demonic Bulwark", note = "Trelopades.",
                        classes = { WARRIOR = true, PALADIN = true, SHAMAN = true } },
                },
            },
            {
                id = "yor",
                title = "Yor in Heroic Mana-Tombs",
                note = "Turn in The Mark of the Nexus-King to the Image of Commander Ameer. For Stasis Chambers of the Mana-Tombs, use the supplied key on the chamber just before Nexus-Prince Shaffar in Heroic Mana-Tombs. At Exalted, complete The Eye of Haramad for the reusable key.",
                items = {
                    { id = 31554, name = "Windchanneller's Tunic" },
                    { id = 31562, name = "Skystalker's Tunic", requiredArmor = 2 },
                    { id = 31570, name = "Mistshroud Tunic", requiredArmor = 3 },
                    { id = 31578, name = "Slatesteel Breastplate", requiredArmor = 4 },
                    { id = 31923, name = "Band of the Crystalline Void" },
                    { id = 31919, name = "Nexus-Prince's Ring of Balance" },
                    { id = 31922, name = "Ring of Conflict Survival" },
                    { id = 31920, name = "Shaffar's Band of Brutality" },
                    { id = 31921, name = "Yor's Collapsing Band" },
                    { id = 31924, name = "Yor's Revenge" },
                },
            },
        },
    },
}
