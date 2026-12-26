local _, Journal = ...

local function addPage(id, title, where, note, turnIn)
    Journal.guides[#Journal.guides + 1] = {
        id = id,
        category = "Quests & Unlocks",
        series = "The Scepter of the Shifting Sands",
        title = title,
        reminder = {
            defaultOpen = true,
            heading = "Quest Tips",
            where = where,
            note = note,
            turnIn = turnIn,
        },
    }
end

addPage("scepter-overview", "Where to Start", "Cenarion Hold, Silithus / Caverns of Time, Tanaris",
    "Start What Tomorrow Brings with Baristolth of the Shifting Sands in Cenarion Hold. Follow the introductory quests and reach Neutral with the Brood of Nozdormu. After A Pawn on the Eternal Board, finish The Charge of the Dragonflights with Anachronos.\n\n"
        .. "|cffffd100The three branches|r\nRed: speak to Vaelastrasz in Blackwing Lair.\nGreen: approach the Shade of Eranikus in Sunken Temple to meet Malfurion.\nBlue: talk to the Spirit of Azuregos in Azshara and take the ledger to Narain Soothfancy. You can work on all three in parallel.",
    "Bring all three shards back to Anachronos to finish The Might of Kalimdor.")

addPage("scepter-red-shard", "Red Shard - Vaelastrasz", "Blackwing Lair, Blackrock Mountain",
    "After The Charge of the Dragonflights, speak to Vaelastrasz the Corrupt before he becomes hostile and accept Nefarius's Corruption. Make sure you're ready to clear the rest of the raid. Defeat Nefarian and loot the Red Scepter Shard within the five-hour quest timer.\n\n"
        .. "If you have The Only Prescription from the blue branch, pick up Draconic for Dummies Chapter VII near the Alchemy Lab, in the room past Broodlord Lashlayer.",
    "Return the Red Scepter Shard to Anachronos at the Caverns of Time.")

addPage("scepter-green-shard", "Green Shard - Eranikus", "Sunken Temple, Swamp of Sorrows",
    "Approach the Shade of Eranikus. Malfurion Stormrage appears nearby and offers Eranikus, Tyrant of the Dream. You can get the quest before fighting the Shade. Take it to the Forest Wisp outside Darnassus in Teldrassil, near 37.6, 48.0. The wisp sends you to Keeper Remulos in Moonglade.\n\n"
        .. "For The Nightmare's Corruption, visit the Emerald Dream portals at Bough Shadow (Ashenvale), Dream Bough (Feralas), Seradane (the Hinterlands), and Twilight Grove (Duskwood). Warp just outside Twilight Grove or approach on foot, then walk in to spawn the Twilight Corrupter. Warping directly into the grove won't trigger his spawn.\n\n"
        .. "For The Nightmare Manifests, keep Remulos alive and defend Nighthaven until Tyrande arrives. Leave Eranikus alive so she can redeem him.",
    "After the event, take The Champion Returns from Remulos and deliver the Green Scepter Shard to Anachronos.")

addPage("scepter-blue-shard", "Blue Shard - Azuregos", "Southeastern Azshara / Steamwheedle Port, Tanaris",
    "Speak to the Spirit of Azuregos in southeastern Azshara to get the Magical Ledger. He patrols the coast near 55.6, 79.6. Bring the ledger to Narain Soothfancy near Steamwheedle Port, Tanaris (65.2, 18.6). After Translating the Ledger, accept all three quests from Narain.\n\n"
        .. "|cffffd100Draconic for Dummies - the fatigue crossing|r\nThe Freshly Dug Dirt is on an island off the southern edge of the Tanaris map. Easiest route: use a water-walking spell or an Elixir of Water Walking (Alchemy), then ride your mount across the fatigue water from Land's End Beach.\n\n"
        .. "Swim alternative: find Meridith the Mermaiden off Land's End Beach (about 59.4, 96.1). Accept Love Song for Narain, deliver the letter, then return to Meridith and speak to her for Siren's Song. Use the swim-speed buff to reach the island.\n\n"
        .. "Once on the island, click the Freshly Dug Dirt and bring the ransom letter back to Narain.\n\n"
        .. "|cffffd100Stewvul|r\nFind the Inconspicuous Crate at Greymane Wall in Silverpine Forest (46.2, 86.6), then loot the Scrying Goggles in Molten Core.\n\n|cffffd100Isle of Dread|r\nVisit Dirge Quikcleave in Gadgetzan. On the Isle of Dread in Feralas, loot Lakmaeran's Carcass and plan on two passes through the Chimaeroks for all 20 tenderloins. Bring 20 Goblin Rocket Fuel and 20 Deeprock Salt for the follow-up.\n\n"
        .. "|cffffd100Finish the ledger|r\nAfter the ransom and Decoy! steps, recover the eight chapters for The Only Prescription: Doctor Weavil on Alcaz Island, demons in the Tainted Scar, demons in Darkwhisper Gorge, Undercity's Magic Quarter, Stormwind Keep's library, Onyxia, Blackwing Lair's Alchemy Lab, and Ragnaros. Bind the pages with the Magical Book Binding. Then bring Narain 20 Arcanite Bars, 10 Elementium Ore, 10 Azerothian Diamonds, and 10 Blue Sapphires.",
    "Use Narain's Arcanite Buoy at the Swirling Maelstrom in the Bay of Storms, Azshara (about 65.1, 53.7). Kill Maws and bring the Blue Scepter Shard to Anachronos.")
