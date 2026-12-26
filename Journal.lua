local _, Journal = ...

Journal.categories = {
    "Professions",
    "Quests & Unlocks", "Fishing", "Crafting & Gathering", "Gold", "Farms & Drops", "Vendors & Currencies",
}

Journal.classes = {
    { "WARRIOR", "Warrior", 1 }, { "PALADIN", "Paladin", 2 }, { "HUNTER", "Hunter", 3 },
    { "ROGUE", "Rogue", 4 }, { "PRIEST", "Priest", 5 }, { "DEATHKNIGHT", "Death Knight", 6 },
    { "SHAMAN", "Shaman", 7 }, { "MAGE", "Mage", 8 }, { "WARLOCK", "Warlock", 9 },
    { "DRUID", "Druid", 11 },
}

local classIds, classTokens, classNames = {}, {}, {}
for _, class in ipairs(Journal.classes) do
    classIds[class[1]] = class[3]
    classTokens[class[3]] = class[1]
    classNames[class[1]] = class[2]
end

function Journal.ClassName(token)
    return classNames[token] or token or ""
end

function Journal.PlayerClasses()
    local classes, seen = {}, {}
    local function add(token)
        if classIds[token] and not seen[token] then
            seen[token] = true
            classes[#classes + 1] = token
        end
    end
    local count = CMCGetClassCount and CMCGetClassCount() or 0
    if count > 0 and CMCGetClassAt then
        for index = 1, count do
            add(classTokens[CMCGetClassAt(index)])
        end
    end
    if #classes == 0 then add(select(2, UnitClass("player"))) end
    local mask = CustomGetClassMask and CustomGetClassMask() or 0
    for _, class in ipairs(Journal.classes) do
        if math.floor(mask / 2 ^ (class[3] - 1)) % 2 == 1 then add(class[1]) end
    end
    return classes
end

local classArmor = {
    MAGE = 1, PRIEST = 1, WARLOCK = 1, DRUID = 2, ROGUE = 2, HUNTER = 3, SHAMAN = 3,
    DEATHKNIGHT = 4, PALADIN = 4, WARRIOR = 4,
}

function Journal.Initialize()
    SynastriaGuideDB = SynastriaGuideDB or {}
    Journal.db = SynastriaGuideDB
    for _, key in ipairs({ "selectedClasses", "checks", "expanded", "pins", "questClasses", "windowLayout" }) do
        Journal.db[key] = Journal.db[key] or {}
    end
    Journal.db.scope = Journal.db.scope or "character"
    if not Journal.db.activeFilter then
        Journal.db.activeFilter = Journal.db.scope == "character" and next(Journal.db.selectedClasses)
            and "classes" or "scope"
    end
    Journal.db.guide = Journal.db.guide or Journal.guides[1].id
    for old, target in pairs({
        ["badge-of-justice-gear"] = { "emblems-and-badges", "drops:badges" },
        ["wrath-emblem-gear"] = { "emblems-and-badges", "drops:triumph" },
        ["wrath-emblem-gear-horde"] = { "emblems-and-badges", "drops:triumph" },
        ["stranglethorn-fishing-extravaganza"] = { "fishing-attunements", "fish:derbies" },
        ["kaluak-fishing-derby"] = { "fishing-attunements", "fish:derbies" },
        ["outland-fishing-dailies"] = { "fishing-attunements", "fish:dailies" },
        ["northrend-fishing-dailies"] = { "fishing-attunements", "fish:dailies" },
        ["other-fishing-catches"] = { "fishing-attunements", "fish:catches" },
        ["outland-primals"] = { "primals-and-eternals", "material:outland-primals" },
        ["wrath-eternals"] = { "primals-and-eternals", "material:wrath-eternals" },
    }) do
        if Journal.db.guide == old then
            Journal.db.guide = target[1]
            Journal.db.expanded[target[1] .. ":" .. target[2]] = true
        end
        if Journal.db.pins[old] then
            Journal.db.pins[target[1]] = true
            Journal.db.pins[old] = nil
        end
    end
    if Journal.db.myGearOnly == nil then Journal.db.myGearOnly = Journal.db.focusMyGear end
    local expanded = Journal.db.expanded
    if expanded["category:Quests & Unlocks"] == nil then
        expanded["category:Quests & Unlocks"] = expanded["category:Quests"]
    end
    if expanded["series:Quests & Unlocks:Tier 0.5"] == nil then
        expanded["series:Quests & Unlocks:Tier 0.5"] = expanded["series:Quests:Tier 0.5"]
    end
end

function Journal.SelectedClasses()
    local selected = {}
    if Journal.db.activeFilter == "classes" then
        for class in pairs(classIds) do
            if Journal.db.selectedClasses[class] then selected[class] = true end
        end
        if next(selected) then return selected end
    end
    if Journal.db.scope == "account" then
        for class in pairs(classIds) do
            selected[class] = true
        end
        return selected
    end

    for _, class in ipairs(Journal.PlayerClasses()) do selected[class] = true end
    return selected
end

function Journal.Attuned(itemId)
    if GetItemAttuneForge then
        local forge = GetItemAttuneForge(itemId)
        if type(forge) == "number" then return forge >= 0 end
    end
    if HasAttunedAnyVariantOfItem then
        local attuned = HasAttunedAnyVariantOfItem(itemId)
        return attuned == true or attuned == 1
    end
end

local function classEligibility(reward, class, currentClass)
    if CanAttuneItemHelperEx then
        return CanAttuneItemHelperEx(reward, classIds[class])
    elseif class == currentClass and CanAttuneItemHelper then
        return CanAttuneItemHelper(reward)
    end
end

local function professionRow(item, selected, currentClass)
    local names, estimated, visible = {}, false, false
    for _, class in ipairs(Journal.classes) do
        local token = class[1]
        local result = classEligibility(item.id, token, currentClass)
        if type(result) ~= "number" then
            estimated = true
            result = classArmor[token] >= item.requiredArmor and 1 or 0
        end
        if result > 0 then
            names[#names + 1] = class[2]
            if selected[token] then visible = true end
        end
    end
    if not visible then return end
    local row = {}
    for key, value in pairs(item) do row[key] = value end
    local list = #names == #Journal.classes and "All classes" or table.concat(names, ", ")
    row.note = "Learn: " .. item.learner .. "\nAttune" .. (estimated and " (estimated)" or "") .. ": " .. list
    return row
end

local function isEligible(reward, classes, currentClass, requiredArmor, allowedClasses)
    for class in pairs(classes) do
        local result = classEligibility(reward, class, currentClass)
        if type(result) == "number" then
            if result > 0 then return true end
        elseif allowedClasses then
            if allowedClasses[class] then return true end
        elseif (classArmor[class] or 0) >= requiredArmor then
            return true
        end
    end
    return false
end

function Journal.VisibleSets(guide, classes)
    local sets = {}
    for _, set in ipairs(guide.sets) do
        if classes[set.class] then sets[#sets + 1] = set end
    end
    return sets
end

function Journal.VisibleFarmGroups(farm, classes)
    local groups = {}
    local _, currentClass = UnitClass("player")
    for _, group in ipairs(farm.groups) do
        local visible = { id = group.id, title = group.title, note = group.note, currencyId = group.currencyId, items = {} }
        for _, item in ipairs(group.items) do
            local eligible
            if item.learner then
                local row = professionRow(item, classes, currentClass)
                if row then visible.items[#visible.items + 1] = row end
            elseif farm.manualChecklist then
                for class in pairs(classes) do
                    if item.classes[class] then
                        eligible = true
                        break
                    end
                end
            else
                eligible = isEligible(item.reward or item.id, classes, currentClass, item.requiredArmor or 1, item.classes)
            end
            if eligible then
                visible.items[#visible.items + 1] = item
            end
        end
        if #visible.items > 0 or farm.currencyOverview then groups[#groups + 1] = visible end
    end
    return groups
end

function Journal.TokenRewardProgress(item, classes, currentClass, includeAttuned)
    local progress = { needed = 0, unknown = 0, turnIns = {} }
    for index, turnIn in ipairs(item.turnIns) do
        local rows = {}
        progress.turnIns[index] = rows
        for _, reward in ipairs(turnIn.items) do
            local allowedClasses = turnIn.classGear and { [reward.class] = true } or nil
            if isEligible(reward.id, classes, currentClass, reward.requiredArmor, allowedClasses) then
                local attuned = Journal.Attuned(reward.id)
                if includeAttuned or not attuned then
                    rows[#rows + 1] = { reward = reward, attuned = attuned, unknown = attuned == nil }
                    if attuned == nil then
                        progress.unknown = progress.unknown + 1
                    elseif not attuned then
                        progress.needed = progress.needed + 1
                    end
                end
            end
        end
    end
    return progress
end

function Journal.EmblemCosts(groups, classes, currentClass, grand, counted)
    local totals = {}
    for _, group in ipairs(groups) do
        local subtotal = {}
        local seen = {}
        local function add(item, missing)
            local currency = item.emblem
            if not currency or seen[item.id] then return end
            seen[item.id] = true
            subtotal[currency] = (subtotal[currency] or 0) + (missing and item.emblemCost or 0)
            if missing and not counted[item.id] then
                counted[item.id] = true
                grand[currency] = (grand[currency] or 0) + item.emblemCost
            end
        end
        for _, item in ipairs(group.items) do
            if item.emblemPurchase then
                for _, turnIn in ipairs(item.turnIns) do
                    for _, reward in ipairs(turnIn.items) do
                        if reward.emblem then subtotal[reward.emblem] = subtotal[reward.emblem] or 0 end
                    end
                end
                local progress = Journal.TokenRewardProgress(item, classes, currentClass)
                for _, turnIn in ipairs(progress.turnIns) do
                    for _, row in ipairs(turnIn) do add(row.reward, not row.unknown) end
                end
            elseif item.emblem then
                add(item, Journal.Attuned(item.id) == false)
            end
        end
        if next(subtotal) then totals[group.id] = subtotal end
    end
    return totals
end

function Journal.QuestNote(quest, sets)
    if not quest.routes then return quest.note end
    local notes = {}
    for _, set in ipairs(sets) do
        local route = quest.routes[set.class]
        if route then notes[#notes + 1] = set.title .. ": " .. route end
    end
    if quest.note then notes[#notes + 1] = quest.note end
    return table.concat(notes, "\n")
end

function Journal.OwnQuestSets(guide)
    local sets = {}
    for _, class in ipairs(Journal.PlayerClasses()) do
        for _, set in ipairs(guide.sets) do
            if class == set.class then sets[#sets + 1] = set end
        end
    end
    return sets
end

function Journal.QuestingSet(guide, ownSets)
    local selections = Journal.db.questClasses[UnitName("player")]
    local override = selections and selections[guide.id]
    if ownSets then
        for _, set in ipairs(ownSets) do
            if set.class == override then return set end
        end
        return ownSets[1]
    end
    local classes = override and { override } or Journal.PlayerClasses()
    for _, class in ipairs(classes) do
        for _, set in ipairs(guide.sets) do
            if set.class == class then return set end
        end
    end
end

function Journal.QuestRouteSets(questSet)
    if not questSet then return {} end
    local classes = Journal.PlayerClasses()
    for _, class in ipairs(classes) do
        if class == questSet.class then
            local routes = {}
            for _, token in ipairs(classes) do
                routes[#routes + 1] = { class = token, title = Journal.ClassName(token) }
            end
            return routes
        end
    end
    return { questSet }
end

function Journal.SetQuestingClass(guide, class)
    local name = UnitName("player")
    local selections = Journal.db.questClasses
    selections[name] = selections[name] or {}
    selections[name][guide.id] = class
end

function Journal.FarmingGroups(sets)
    local dungeons = {}
    for _, set in ipairs(sets) do
        for _, item in ipairs(set.pieces) do
            for _, source in ipairs(item.sources) do
                local dungeon, boss = source[1], source[2]
                dungeons[dungeon] = dungeons[dungeon] or {}
                local bosses = dungeons[dungeon]
                bosses[boss] = bosses[boss] or {}
                local drops = bosses[boss]
                drops[#drops + 1] = { item = item, class = set.title }
            end
        end
    end
    return dungeons
end

function Journal.ResourceBankCount(itemId)
    local count = GetCustomGameData and GetCustomGameData(13, itemId)
    if type(count) == "number" and count >= 0 then return count end
end

function Journal.Counts(material)
    local bags = GetItemCount and GetItemCount(material.id) or 0
    return bags, material.bank and Journal.ResourceBankCount(material.id) or nil
end

function Journal.Checks(guide, section)
    local checks = Journal.db.checks
    local id = (guide.farm and guide.farm.manualChecklist) or guide.id
    checks[id] = checks[id] or {}
    checks[id][section] = checks[id][section] or {}
    return checks[id][section]
end

function Journal.ToggleCheck(guide, section, key)
    local checks = Journal.Checks(guide, section)
    checks[key] = not checks[key] or nil
end

local function checklist()
    return { quests = {}, prep = {} }
end

local checklistSections = { "quests", "prep" }
local function include(parent, child)
    for _, section in ipairs(checklistSections) do
        for key in pairs(child[section]) do parent[section][key] = true end
    end
end

function Journal.QuestChecklist(guide, set)
    local stages = {}
    for stageIndex, stage in ipairs(guide.stages) do
        local stageChecks = checklist()
        stageChecks.children = {}
        stages[stageIndex] = stageChecks
        for questIndex in ipairs(stage.quests) do
            local entry = checklist()
            entry.key = "quest:" .. stageIndex .. ":" .. questIndex
            entry.quests[entry.key] = true
            entry.gear = {}
            stageChecks.children[questIndex] = entry

            if questIndex == #stage.quests then
                for _, item in ipairs(set.pieces) do
                    if item.stage == stageIndex then
                        entry.gear[#entry.gear + 1] = item
                        entry.prep[item.id] = true
                    end
                end
            end
            include(stageChecks, entry)
        end
    end
    return stages
end

local function storageSection(section, class)
    if section == "prep" then return section end
    return section .. ":" .. class
end

function Journal.ChecklistState(guide, entry, class)
    local checked, unchecked = false, false
    for _, section in ipairs(checklistSections) do
        local checks = Journal.Checks(guide, storageSection(section, class))
        for key in pairs(entry[section]) do
            if checks[key] then checked = true else unchecked = true end
        end
    end
    if checked and unchecked then return "partial" end
    return checked and "checked" or "unchecked"
end

function Journal.SetChecklist(guide, entry, class, checked)
    for _, section in ipairs(checklistSections) do
        local checks = Journal.Checks(guide, storageSection(section, class))
        for key in pairs(entry[section]) do checks[key] = checked or nil end
    end
end

function Journal.ClearChecks(guide, section)
    wipe(Journal.Checks(guide, section))
end

function Journal.ClearQuestChecks(guide, class)
    Journal.ClearChecks(guide, storageSection("quests", class))
    Journal.ClearChecks(guide, storageSection("materials", class))
end
