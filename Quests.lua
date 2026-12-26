local _, Journal = ...

Journal.guides[#Journal.guides + 1] = {
    id = "duke-of-cynders",
    category = "Farms & Drops",
    series = "Silithus",
    title = "Twilight Cultist Farm",
    reminder = {
        heading = "Farming & Summoning",
        where = "Twilight camps, Silithus",
        note = "|cffffd100Getting started|r\nGo to Cenarion Hold in Silithus and speak to Huum Wildmane by the moonwell. Pick up both quests involving Aurel Goldleaf and turn them in.\n\n"
            .. "|cffffd100Reputation|r\nFarm the Temple of Ahn'Qiraj (AQ40, the right-hand entrance) to reach Exalted with the Cenarion Circle quickly.\n\n"
            .. "|cffffd100Aurel Goldleaf|r\nTrade 3 Abyssal Crests and 1 Large Brilliant Shard for a Medallion of Station. Trade 3 Abyssal Signets and 5 Large Brilliant Shards for a Ring of Lordship. Lesser Wind Stones require no jewelry, regular Wind Stones require the medallion, and Greater Wind Stones require both pieces.\n\n"
            .. "|cffffd100Farm the outfit|r\nKill Twilight Cultists for the Cowl, Mantle, and Robe. Search for any one piece in the Map Tracker to show all drop areas. Every mob that drops one piece can drop all three. The northeast camp drops clothing and has no Wind Stones. Keep spare sets between farming sessions. Summons consume clothing from your inventory first and also consume any required jewelry.\n\n"
            .. "|cffffd100Lesser Wind Stone - Templars (Crimson Templar, Azure Templar, Earthen Templar, Hoary Templar)|r\nPick up Field Duty assignments for Cenarion Tactical Badges before farming Templar drops. Tactical assignments often ask you to kill a specific Templar, so you can earn badges while farming its loot. Equip all three pieces of Twilight Cultist clothing and kill the Templar for an Abyssal Crest and its loot.\n\n"
            .. "|cffffd100Wind Stone - Dukes (Duke of Cynders, Duke of Fathoms, Duke of Shards, Duke of Zephyrs)|r\nEquip all three clothing pieces and the Medallion of Station. Dukes drop Abyssal Signets.\n\n"
            .. "|cffffd100Greater Wind Stone - Lords (Prince Skaldrenox, High Marshal Whirlaxis, Baron Kazum, Lord Skwol)|r\nEquip all three clothing pieces, the Medallion of Station, and the Ring of Lordship. Lords drop Abyssal Scepters.\n\n"
            .. "|cffffd100Large Brilliant Shards|r\nLook for rare (blue) gear that typically requires level 51-60 to equip. Check for item level 56-65 before disenchanting. Greens in that item-level range rarely yield shards.\n\n"
            .. "|cffffd100Encrypted Twilight Text|r\nSave Encrypted Twilight Texts for Hermit Ortell, who takes them in batches of 10. He later mails you Decoded True Believer Clippings, which can contain profession recipes or rare scrolls that create a Crest, Signet, or Scepter of Beckoning.\n\n"
            .. "Each Beckoning item comes in Fire, Water, Stone, or Thunder. Craft it with the scroll, then consume the item at the matching Wind Stone to choose which elemental to summon. For example, a Scepter of Beckoning: Water lets you summon Lord Skwol at a Greater Wind Stone.",
        turnIn = "For Three Kings of Flame, use a Signet of Beckoning: Fire at a regular Wind Stone to select the Duke of Cynders. Loot the Cinder of Cynders for Bodley.",
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "silithus-field-duty",
    category = "Farms & Drops",
    series = "Silithus",
    title = "Field Duty and Cenarion Badges",
    referenceSections = {
        { title = "Get your papers signed",
            note = "Pick up Field Duty from Windcaller Kaldon in Cenarion Hold. Right-click the Unsigned Field Duty Papers to prepare them, then take them to Captain Blackanvil near Hive'Zora (Alliance) or Krug Skullsplit near Hive'Regal (Horde) to get them signed." },
        { title = "Choose an assignment",
            note = "Return the Signed Field Duty Papers to Kaldon and choose Combat, Tactical, or Logistics. Open the assignment for its briefing and complete the task to earn the matching Cenarion badge. Pick up Tactical tasks before farming Twilight Templars so you can work on both at once." },
        { title = "Pick up fresh papers right away",
            note = "Grab fresh papers before you leave Kaldon. Right-click them as soon as the three-minute cooldown is up. Stockpile Tactical and Logistics assignments because some tasks give you no follow-up. For Combat, keep picking up fresh assignments as you use them." },
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "armaments-of-war",
    category = "Farms & Drops",
    series = "Silithus",
    title = "Armaments of War",
    referenceSections = {
        { title = "Finish The Calling",
            note = "Complete The Calling for Geologist Larksbane in Cenarion Hold, then turn in your class's version of Armaments of War. The gear rewards vary by class." },
        { title = "Collect the other class rewards",
            note = "Repeat The Calling on the other classes that award gear your main can attune. Druid and Rogue get the same leggings, but Druid gets Sandstorm Boots and Rogue gets Dunestalker's Boots. Attune each pair on the character that earns it." },
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "blast-the-infernals",
    category = "Quests & Unlocks",
    series = "Quest Help",
    expansion = "The Burning Crusade",
    zone = "Shadowmoon Valley",
    title = "Blast the Infernals!",
    reminder = {
        where = "Legion Hold, Shadowmoon Valley (Outland)",
        coordinates = "22.75, 40.03",
        note = "Stand on the green glyph and use the Fel Bomb. If it doesn't register, take a tiny step west toward 22.73, 40.03 and try again. Both spots were reported on Synastria.",
        turnIn = "Alliance: Wing Commander Nuainn at Wildhammer Stronghold.\nHorde: Blood Guard Gulmok at Shadowmoon Village.",
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "the-fel-and-the-furious",
    category = "Quests & Unlocks",
    series = "Quest Help",
    expansion = "The Burning Crusade",
    zone = "Shadowmoon Valley",
    title = "The Fel and the Furious",
    reminder = {
        where = "Invasion Point: Cataclysm, Shadowmoon Valley",
        note = "Use a Fel Reaver Control Console to take control of a Fel Reaver Sentinel. Moving too far from the console ejects you. Destroy all the Deathforged Infernals you can reach, then wait in range for them to respawn. Repeat until you reach 60 kills.",
        turnIn = "Alliance: Plexi at Invasion Point: Cataclysm.\nHorde: Nakansi at Invasion Point: Cataclysm.",
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "when-smokey-sings",
    category = "Quests & Unlocks",
    series = "Quest Help",
    expansion = "Classic",
    zone = "Eastern Plaguelands",
    title = "When Smokey Sings, I Get Violent",
    reminder = {
        where = "Plaguewood, Eastern Plaguelands",
        coordinates = "27.71, 21.63",
        note = "From Stratholme's bridge, head toward Plaguewood and stop at the fork in the road. Wait there for about 2 minutes, then use Smokey's Special Compound at the Marks of Detonation inside the three nearest buildings. They form a triangle around the fork. Return to the fork, wait about 2 more minutes, and repeat until you have credit for all 8 structures.",
        turnIn = "Smokey LaRue at Light's Hope Chapel.",
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "scarlet-subterfuge",
    category = "Quests & Unlocks",
    series = "Quest Help",
    expansion = "Classic",
    zone = "Western Plaguelands",
    title = "Scarlet Subterfuge",
    reminder = {
        where = "Hearthglen, Western Plaguelands",
        coordinates = "53.30, 23.61 (fallback)",
        note = "If Taelan isn't at his marked spot in Mardenholde Keep, run .findnpc Highlord Taelan Fordring in chat. He'll likely be near the tower along the road out of Hearthglen, around 53.30, 23.61.",
        turnIn = "Give Tirion's Gift to Highlord Taelan Fordring and accept In Dreams.",
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "in-dreams",
    category = "Quests & Unlocks",
    series = "Quest Help",
    expansion = "Classic",
    zone = "Western Plaguelands",
    title = "In Dreams",
    reminder = {
        where = "Hearthglen, Western Plaguelands",
        note = "After accepting In Dreams from Taelan, check your quest log. It should update to Complete. Once it does, head back to Tirion's usual spot along the river.",
        turnIn = "Tirion Fordring along the river in Eastern Plaguelands.",
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "the-human-ras-frostwhisper",
    category = "Quests & Unlocks",
    series = "Quest Help",
    expansion = "Classic",
    zone = "Western Plaguelands",
    title = "The Human, Ras Frostwhisper",
    reminder = {
        where = "Caer Darrow, Western Plaguelands",
        note = "Get Spectral Essence from Eva Sarkhoff and equip it to see the ghosts of Caer Darrow. If they still don't appear, move Spectral Essence from one trinket slot to the other. Swapping slots reactivates the effect.",
        turnIn = "Bring the Keepsake of Remembrance from Stromgarde Keep to Magistrate Marduke in Caer Darrow.",
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "menethils-gift",
    category = "Quests & Unlocks",
    series = "Quest Help",
    expansion = "Classic",
    zone = "Eastern Plaguelands",
    title = "Menethil's Gift",
    reminder = {
        where = "Baron Rivendare's room, Stratholme (Undead side)",
        note = "Place the Keepsake of Remembrance on Menethil's Gift in Baron Rivendare's room.",
        turnIn = "Accept the next quest there, also called Menethil's Gift, and take the Soulbound Keepsake to Leonid Barthalomew at Light's Hope Chapel.",
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "the-plains-of-nasam",
    category = "Quests & Unlocks",
    series = "Quest Help",
    expansion = "Wrath of the Lich King",
    zone = "Borean Tundra",
    title = "The Plains of Nasam",
    reminder = {
        where = "Plains of Nasam, Borean Tundra",
        note = "If you run out of Scourge before reaching 100 kills, wait for respawns or come back for a second pass. For the Kel'Thuzad objective, just approach the front of his platform to get credit. You can leave him alone.",
        turnIn = "Return to Garrosh Hellscream at Warsong Hold.",
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "suntara-stones",
    category = "Quests & Unlocks",
    series = "Quest Help",
    expansion = "Classic",
    zone = "Searing Gorge",
    title = "Suntara Stones",
    reminder = {
        where = "Searing Gorge",
        note = "At the end of the escort, let the Dark Iron Marksman shoot Dorius Stonetender before you attack. If Dorius doesn't get shot and the quest fails, abandon it and pick it up again from Dorius.",
        turnIn = "Interact with the Singed Letter at the end of the escort. Take the follow-up to Curator Thorius in the Hall of Explorers in Ironforge.",
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "baron-aquanis",
    category = "Quests & Unlocks",
    series = "Quest Help",
    expansion = "Classic",
    zone = "Ashenvale",
    title = "Baron Aquanis",
    reminder = {
        where = "Inside Blackfathom Deeps, Moonshrine Ruins (Ashenvale)",
        note = "Horde: Pick up Amongst the Ruins from Je'neu Sancrea at Zoram'gar Outpost before entering Blackfathom Deeps. Inside the dungeon, find the large open chamber in the Moonshrine Ruins. Dive beneath the stone walkway and click the Fathom Stone to collect the Fathom Core and summon Baron Aquanis. Kill him, loot the Strange Water Globe and right-click it in your bags to start Baron Aquanis.",
        turnIn = "Bring the Strange Water Globe to Je'neu Sancrea at Zoram'gar Outpost in Ashenvale.",
    },
}

Journal.guides[#Journal.guides + 1] = {
    id = "winterfall-firewater",
    category = "Quests & Unlocks",
    series = "Quest Help",
    expansion = "Classic",
    zone = "Winterspring",
    title = "Winterfall Firewater",
    reminder = {
        where = "Winterfall Village, Winterspring",
        note = "Follow the Winterfall Firewater questline until no more quests are available. Then wait for the mail that starts the final quest.",
    },
}
