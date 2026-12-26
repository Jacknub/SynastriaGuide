local ADDON, Journal = ...

local gold = { 1, 0.82, 0.46 }
local cream = { 0.94, 0.90, 0.81 }
local muted = { 0.70, 0.65, 0.57 }
local green = { 0.48, 0.87, 0.59 }
local amber = { 0.89, 0.72, 0.46 }
local skipTag = "  |cff8de6be[Good skip target]|r"
local skipTip = "Use a Quest Skip Token before finishing this quest, then complete it once. Future characters will autocomplete it. Don't spend skip tokens on the gear turn-ins until you've done the more annoying quests. You'd need a separate token for each class you need."
local navigationSeries = { 0.74, 0.77, 0.84 }
local navigationLeaf = { 0.72, 0.86, 0.91 }
local navigationSelected = { 0.51, 0.93, 1 }
local navigationSelection = { 0.04, 0.21, 0.26, 1 }
local neutralBand = { 0.10, 0.11, 0.13, 1 }
local preparationStyle = {
    text = { 0.57, 0.94, 0.86 },
    border = { 0.23, 0.52, 0.49, 1 },
    header = { 0.07, 0.24, 0.23, 1 },
    band = { 0.07, 0.14, 0.14, 1 },
}
local gearText = { 0.70, 0.91, 0.72 }
local gearBand = { 0.12, 0.26, 0.17, 1 }
local dungeonText = { 0.66, 0.84, 1 }
local dungeonBand = { 0.11, 0.24, 0.42, 1 }
local dungeonHeader = { 0.12, 0.18, 0.29, 1 }
local farmStyle = { text = dungeonText, border = { 0.34, 0.52, 0.73, 1 }, header = dungeonBand, band = dungeonHeader }
local materialsBand = { 0.32, 0.22, 0.08, 1 }
local remindersStyle = {
    text = { 0.90, 0.78, 1 },
    border = { 0.48, 0.35, 0.60, 1 },
    header = { 0.22, 0.13, 0.32, 1 },
    band = { 0.13, 0.09, 0.18, 1 },
}
local floor, min, max = math.floor, math.min, math.max
local render, resize, openGuide, showValthalakReminder, rememberPosition
local ready, snapshot, shownBalances, shownBankBalances
local guideHistory = {}
local sizing, sizingElapsed, layoutWidth, layoutHeight
local keepFocusOpen, openedThisSession
local showingHome = false
local valthalakQuestTitle = "Mea Culpa, Lord Valthalak"

local function setShown(region, shown)
    if shown then region:Show() else region:Hide() end
end

local function backdrop(frame)
    frame:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        edgeSize = 12,
        insets = { left = 3, right = 3, top = 3, bottom = 3 },
    })
    frame:SetBackdropColor(0, 0, 0, 1)
    frame:SetBackdropBorderColor(0.36, 0.38, 0.43, 1)
end

local function graphiteBorder(frame)
    local texture = "Interface\\Buttons\\WHITE8X8"
    frame:SetBackdrop({
        bgFile = texture,
        edgeFile = texture,
        edgeSize = 2,
        insets = { left = 2, right = 2, top = 2, bottom = 2 },
    })
    frame:SetBackdropColor(0, 0, 0, 1)
    frame:SetBackdropBorderColor(0.55, 0.45, 0.30, 1)
end

local navParentFont = GameFontNormalLarge
local navFace, navSize, navFlags = navParentFont:GetFont()
local navLeafFont = CreateFont("SynastriaGuideNavigationLeafFont")
navLeafFont:SetFont(navFace, navSize * 0.72, navFlags)
navLeafFont:SetShadowColor(0, 0, 0, 1)
navLeafFont:SetShadowOffset(1, -1)

local function label(parent, template)
    local text = parent:CreateFontString(nil, "OVERLAY", template or "GameFontHighlight")
    text:SetJustifyH("LEFT")
    text:SetJustifyV("MIDDLE")
    return text
end

local function button(parent, text, width)
    local control = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    control:SetNormalTexture(nil)
    control:SetPushedTexture(nil)
    control:SetDisabledTexture(nil)
    control:SetHighlightTexture("Interface\\Buttons\\WHITE8X8")
    control:GetHighlightTexture():SetVertexColor(.37, .59, .59, .18)
    control:SetBackdrop({bgFile="Interface\\Buttons\\WHITE8X8", edgeFile="Interface\\Buttons\\WHITE8X8", edgeSize=1})
    control:SetBackdropColor(.065, .09, .10, 1)
    control:SetBackdropBorderColor(.32, .43, .41, 1)
    control:SetNormalFontObject("GameFontHighlightSmall")
    control:SetHighlightFontObject("GameFontNormalSmall")
    control:SetDisabledFontObject("GameFontDisableSmall")
    control:SetPushedTextOffset(0, -1)
    control:SetSize(width, 23)
    control:SetText(text)
    return control
end

local window = CreateFrame("Frame", "SynastriaGuideFrame", UIParent)
window:SetFrameStrata("DIALOG")
window:SetFrameLevel(10)
window:SetPoint("CENTER")
window:SetClampedToScreen(true)
window:SetMovable(true)
window:SetResizable(true)
window:EnableMouse(true)
graphiteBorder(window)
window:Hide()

local function updateEscapeBehavior()
    local name = window:GetName()
    for index, frameName in ipairs(UISpecialFrames) do
        if frameName == name then
            if Journal.db.focus then table.remove(UISpecialFrames, index) end
            return
        end
    end
    if not Journal.db.focus then UISpecialFrames[#UISpecialFrames + 1] = name end
end

local function closeWindow()
    keepFocusOpen = false
    window:Hide()
end

local header = CreateFrame("Frame", nil, window)
header:SetPoint("TOPLEFT", 10, -8)
header:SetPoint("TOPRIGHT", -185, -8)
header:SetHeight(42)
header:EnableMouse(true)
header:RegisterForDrag("LeftButton")
header:SetScript("OnDragStart", function() window:StartMoving() end)
header:SetScript("OnDragStop", function()
    window:StopMovingOrSizing()
    rememberPosition()
end)

local titlePlate = header:CreateTexture(nil, "BACKGROUND")
titlePlate:SetTexture("Interface\\Buttons\\WHITE8X8")
titlePlate:SetVertexColor(.095, .115, .12, .95)
titlePlate:SetAllPoints()
local title = label(header, "GameFontNormalLarge")
title:SetPoint("TOPLEFT", 8, -2)
title:SetText("Op's Farming Compendium")
title:SetTextColor(.91, .81, .63)
local breadcrumb = label(header, "GameFontHighlightSmall")
breadcrumb:SetPoint("TOPLEFT", 8, -24)
breadcrumb:SetWordWrap(false)
breadcrumb:SetTextColor(unpack(muted))

local close = CreateFrame("Button", nil, window, "UIPanelCloseButton")
close:SetPoint("TOPRIGHT", -3, -3)
close:SetScript("OnClick", closeWindow)
local focus = button(window, "Focus", 66)
focus:SetPoint("RIGHT", close, "LEFT", -4, 0)
local pin = button(window, "Pin", 63)
pin:SetPoint("RIGHT", focus, "LEFT", -5, 0)
local grip = CreateFrame("Button", "SynastriaGuideResizeGrip", window)
grip:SetSize(16, 16)
grip:SetPoint("BOTTOMRIGHT", -5, 5)
grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
local collapseAll = button(window, "Collapse All", 84)
collapseAll:SetHeight(19)
collapseAll:SetPoint("BOTTOMRIGHT", grip, "BOTTOMLEFT", -6, 0)
local myGear = button(window, "My Gear: Off", 99)
myGear:SetHeight(19)
myGear:SetPoint("BOTTOMRIGHT", collapseAll, "BOTTOMLEFT", -6, 0)
myGear:Hide()

local scope = button(window, "Character", 91)
scope:SetPoint("TOPLEFT", 17, -55)
local filterOr = label(window, "GameFontHighlightSmall")
filterOr:SetText("OR")
filterOr:SetTextColor(unpack(muted))
filterOr:SetWidth(19)
filterOr:SetJustifyH("CENTER")
filterOr:SetPoint("LEFT", scope, "RIGHT", 3, 0)
local filter = button(window, "Classes", 91)
filter:SetPoint("LEFT", filterOr, "RIGHT", 3, 0)
local missingOnly = button(window, "Show: All", 108)
local menu = CreateFrame("Frame", "SynastriaGuideFilterMenu", window, "UIDropDownMenuTemplate")
menu:Hide()
local questMenu = CreateFrame("Frame", "SynastriaGuideQuestClassMenu", window, "UIDropDownMenuTemplate")
questMenu:Hide()
local questMenuGuide

local searchLabel = label(window, "GameFontHighlightSmall")
searchLabel:SetPoint("LEFT", filter, "RIGHT", 13, 0)
searchLabel:SetText("Search")
local search = CreateFrame("EditBox", "SynastriaGuideSearch", window, "InputBoxTemplate")
search:SetHeight(23)
search:SetPoint("LEFT", searchLabel, "RIGHT", 10, 0)
search:SetAutoFocus(false)
search:SetMaxLetters(80)
local clearSearch = button(window, "Clear", 53)
clearSearch:SetPoint("TOPRIGHT", -16, -55)
search:SetPoint("RIGHT", clearSearch, "LEFT", -6, 0)

local function pane(name)
    local border = CreateFrame("Frame", nil, window)
    backdrop(border)
    local scroll = CreateFrame("ScrollFrame", name, border, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 8, -8)
    scroll:SetPoint("BOTTOMRIGHT", -28, 8)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(1, 1)
    scroll:SetScrollChild(content)
    return { border = border, scroll = scroll, content = content, rows = {}, offsets = {}, sections = {}, guides = {} }
end

local sidebar = pane("SynastriaGuideNavigationScroll")
local body = pane("SynastriaGuideContentScroll")
local homeCover = CreateFrame("Frame", nil, body.content)
homeCover:SetAllPoints()
homeCover:SetFrameLevel(body.content:GetFrameLevel())
local coverTrim = homeCover:CreateTexture(nil, "BACKGROUND")
coverTrim:SetAllPoints()
coverTrim:SetTexture(0.69, 0.50, 0.32, 1)
local coverLeather = homeCover:CreateTexture(nil, "BORDER")
coverLeather:SetPoint("TOPLEFT", 2, -2)
coverLeather:SetPoint("BOTTOMRIGHT", -2, 2)
coverLeather:SetTexture(0.29, 0.13, 0.14, 1)
local coverRule = homeCover:CreateTexture(nil, "ARTWORK")
coverRule:SetTexture(0.67, 0.48, 0.30, 0.65)
coverRule:SetHeight(1)
local coverBook = homeCover:CreateTexture(nil, "ARTWORK")
coverBook:SetPoint("TOP", 0, -10)
coverBook:SetTexture("Interface\\AddOns\\SynastriaGuide\\Art\\GuidebookCover")
-- Keep the transparent padding out of the layout without stretching the illustration.
coverBook:SetTexCoord(24 / 512, 488 / 512, 57 / 512, 452 / 512)
local homeMapTip = label(homeCover, "GameFontHighlightSmall")
homeMapTip:SetPoint("BOTTOMLEFT", 12, 8)
homeMapTip:SetPoint("BOTTOMRIGHT", -12, 8)
homeMapTip:SetHeight(26)
homeMapTip:SetJustifyH("CENTER")
homeMapTip:SetWordWrap(true)
homeMapTip:SetTextColor(unpack(gold))
homeMapTip:SetText("ALWAYS USE THE MAP TRACKER")
homeCover:Hide()
local homeButton = button(window, "Home", 54)
homeButton:SetHeight(19)
homeButton:SetPoint("BOTTOMLEFT", 13, 5)
local footer = label(window, "GameFontHighlightSmall")
footer:SetPoint("BOTTOMLEFT", 75, 9)
footer:SetTextColor(unpack(muted))
footer:SetText("Account-wide progress")

local function itemThumbnail(id)
    local icon = GetItemIcon and GetItemIcon(id)
    if not icon and GetItemInfoCustom then icon = select(10, GetItemInfoCustom(id)) end
    return "|T" .. (icon or "Interface\\Icons\\INV_Misc_QuestionMark") .. ":16:16:0:0|t"
end

local function itemTooltip(control)
    local itemId = control.itemId
    if not itemId then return end
    GameTooltip_SetDefaultAnchor(GameTooltip, control)
    GameTooltip:SetHyperlink("item:" .. itemId .. ":0:0:0:0:0:0:0")
    if control.itemDetails then
        GameTooltip:AddLine(control.itemDetails, 1, 0.85, 0.55, true)
    end
    GameTooltip:Show()
end

local function rowButton(parent)
    local control = CreateFrame("Button", nil, parent)
    local caption = label(control)
    caption:SetPoint("TOPLEFT", 3, -2)
    caption:SetPoint("BOTTOMRIGHT", -3, 2)
    control.caption = caption
    local highlight = control:CreateTexture(nil, "HIGHLIGHT")
    highlight:SetAllPoints()
    highlight:SetTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
    highlight:SetAlpha(0.28)
    control.rowHighlight = highlight
    control:SetScript("OnEnter", itemTooltip)
    control:SetScript("OnLeave", function(self)
        if self.itemId then GameTooltip:Hide() end
    end)
    control:SetScript("OnClick", function(self, pressed)
        if self.action then
            self.action(self)
        elseif self.itemId then
            local _, link = (GetItemInfoCustom or GetItemInfo)(self.itemId)
            if not link then return end
            if IsShiftKeyDown() and ChatEdit_InsertLink then
                ChatEdit_InsertLink(link)
            elseif SetItemRef then
                local reference = link:match("|H([^|]+)|h")
                if reference then SetItemRef(reference, link, pressed or "LeftButton") end
            end
        end
    end)
    return control
end

local function newRow(parent)
    local row = CreateFrame("Frame", nil, parent)
    row:SetFrameLevel(parent:GetFrameLevel() + 2)
    row.background = row:CreateTexture(nil, "BACKGROUND")
    row.background:SetAllPoints()
    row.accent = row:CreateTexture(nil, "ARTWORK")
    row.accent:SetPoint("TOPLEFT", 0, -1)
    row.accent:SetPoint("BOTTOMLEFT", 0, 1)
    row.accent:SetWidth(2)
    row.accent:SetTexture("Interface\\Buttons\\WHITE8X8")
    row.rule = row:CreateTexture(nil, "ARTWORK")
    row.rule:SetPoint("BOTTOMLEFT", 2, 0)
    row.rule:SetPoint("BOTTOMRIGHT", 0, 0)
    row.rule:SetHeight(1)
    row.rule:SetTexture("Interface\\Buttons\\WHITE8X8")
    row.left, row.right = rowButton(row), rowButton(row)
    row.right.chrome = row.right:CreateTexture(nil, "BACKGROUND")
    row.right.chrome:SetAllPoints()
    row.right.chrome:SetTexture("Interface\\Buttons\\WHITE8X8")
    row.right.chrome:SetVertexColor(.12,.19,.19,.85)
    row.right.chromeLine = row.right:CreateTexture(nil, "BORDER")
    row.right.chromeLine:SetPoint("BOTTOMLEFT", 0, 1)
    row.right.chromeLine:SetPoint("BOTTOMRIGHT", 0, 1)
    row.right.chromeLine:SetHeight(1)
    row.right.chromeLine:SetTexture("Interface\\Buttons\\WHITE8X8")
    row.right.chromeLine:SetVertexColor(.45,.64,.60,.85)
    row.check = CreateFrame("CheckButton", nil, row, "UICheckButtonTemplate")
    row.check:SetSize(23, 23)
    row.partial = row.check:CreateTexture(nil, "OVERLAY")
    row.partial:SetSize(9, 2)
    row.partial:SetPoint("CENTER")
    row.partial:SetTexture(unpack(gold))
    return row
end

local function begin(p)
    p.next, p.height = 0, 2
    p.sectionStyle = nil
    p.subsectionDepth = 0
    p.guideColor = nil
    wipe(p.offsets)
    for _, section in pairs(p.sections) do section:Hide() end
    for _, guide in pairs(p.guides) do guide:Hide() end
end

local function sectionInset(p)
    return p.sectionStyle and (9 + p.subsectionDepth * 4) or 0
end

local function rowContentWidth(p)
    return p.content:GetWidth() - 2 * sectionInset(p) - (p.columnLeft or 0) - (p.columnRight or 0)
end

local function line(p, text, options)
    local o = options or {}
    p.next = p.next + 1
    local row = p.rows[p.next] or newRow(p.content)
    p.rows[p.next] = row
    if row.guideMap then row.guideMap:Hide() end
    if row.armorTiles then
        for _, tile in ipairs(row.armorTiles) do tile:Hide() end
    end
    local height = o.height or 25
    local indent = o.indent or 4
    local leftMargin = (o.margin or sectionInset(p)) + (p.columnLeft or 0)
    local rightMargin = sectionInset(p) + (p.columnRight or 0)
    local rowWidth = p.content:GetWidth() - leftMargin - rightMargin
    if p == body and rowWidth < 270 then indent = min(indent, max(7, floor(rowWidth * 0.07))) end
    row:ClearAllPoints()
    row:SetPoint("TOPLEFT", leftMargin, -p.height)
    row:SetPoint("TOPRIGHT", -rightMargin, -p.height)
    row:SetHeight(height)
    if o.key then p.offsets[o.key] = p.height end
    p.height = p.height + height + (o.gap or 0)

    local left, right, check = row.left, row.right, row.check
    local arrowSpace = o.conversion and 19 or 0
    if o.conversion and not row.conversion then
        row.conversion = label(row, "GameFontHighlightSmall")
        row.conversion:SetPoint("RIGHT", right, "LEFT", -3, 0)
        row.conversion:SetTextColor(unpack(gold))
        row.conversion:SetText("->")
    end
    if row.conversion then setShown(row.conversion, o.conversion) end
    local preview = p == body and p.tierPreview and p.sectionStyle
    local tint = o.tint or (o.band and (p.sectionStyle and p.sectionStyle.band or neutralBand))
        or (preview and o.previewKind == "subsection" and p.sectionStyle.band)
    if tint then row.background:SetTexture(unpack(tint)) end
    setShown(row.background, tint)
    local accent = preview and o.previewKind and (o.guideColor or o.color or p.sectionStyle.text)
    if accent then
        row.accent:SetVertexColor(accent[1], accent[2], accent[3], o.previewKind == "section" and .9 or .65)
        row.rule:SetVertexColor(accent[1], accent[2], accent[3], o.previewKind == "section" and .45 or .25)
    end
    setShown(row.accent, accent)
    setShown(row.rule, accent)
    for _, control in ipairs({left, right}) do
        control.rowHighlight:SetVertexColor(preview and .54 or 1, preview and .85 or 1, preview and .78 or 1)
        control.rowHighlight:SetAlpha(preview and .18 or .28)
    end
    check:ClearAllPoints()
    check:SetPoint("TOPLEFT", row, "TOPLEFT", indent, -1)
    setShown(check, o.toggle)
    check:SetChecked(o.checked and true or false)
    setShown(row.partial, o.partial)
    check:SetScript("OnClick", o.toggle)

    right:ClearAllPoints()
    if o.rightBeside then
        right:SetPoint("TOPLEFT", row, "TOPLEFT", o.rightBeside, 0)
        right:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", o.rightBeside, 0)
    else
        right:SetPoint("TOPRIGHT", row, "TOPRIGHT", -3, 0)
        right:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -3, 0)
    end
    local rightWidth = o.rightWidth or min(220, floor(rowWidth * 0.40))
    right:SetWidth(rightWidth)
    right.caption:ClearAllPoints()
    right.caption:SetPoint("RIGHT", right, "RIGHT", -3, 0)
    right.caption:SetWidth(max(1, rightWidth - 6))
    right.caption:SetJustifyH(o.rightLeft and "LEFT" or "RIGHT")
    right.caption:SetFontObject(o.rightFont or GameFontHighlight)
    right.caption:SetWordWrap(o.wrap and true or false)
    right.caption:SetText(o.right or "")
    right.caption:SetTextColor(unpack(o.rightColor or muted))
    right.action, right.itemId = o.rightAction, o.rightItemId
    if preview then
        local border = p.sectionStyle.border
        right.chrome:SetVertexColor(.065 + border[1] * .17, .07 + border[2] * .17, .075 + border[3] * .17, .95)
        right.chromeLine:SetVertexColor(border[1], border[2], border[3], .9)
    end
    setShown(right.chrome, preview and o.right and o.rightAction)
    setShown(right.chromeLine, preview and o.right and o.rightAction)
    right:EnableMouse(right.action ~= nil or right.itemId ~= nil)
    setShown(right, o.right)

    local leadingWidth = o.leadingItemId and (o.itemIcon and 35 or 22) or 0
    local iconWidth = o.itemIcon and 20 or 0
    local leftInset = indent + (o.toggle and 23 or 0) + leadingWidth
    left:ClearAllPoints()
    left:SetPoint("TOPLEFT", row, "TOPLEFT", leftInset, 0)
    if o.right then
        left:SetPoint("BOTTOMRIGHT", right, "BOTTOMLEFT", -3 - arrowSpace, 0)
    else
        left:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -4, 0)
    end
    left.caption:SetFontObject(o.font or (o.large and GameFontNormalLarge or GameFontHighlight))
    left.caption:SetTextColor(unpack(o.color or cream))
    left.caption:SetWordWrap(o.wrap and true or false)
    left.caption:SetText(text)
    left.action, left.itemId, left.itemDetails = o.action, o.itemId, o.itemDetails
    left:EnableMouse(left.action ~= nil or left.itemId ~= nil)
    row:Show()

    local leftSpace = o.rightBeside or (rowWidth - (o.right and right:GetWidth() + 6 or 0))
    local width = leftSpace - leftInset - iconWidth - 10 - arrowSpace
    left.caption:ClearAllPoints()
    left.caption:SetPoint("LEFT", left, "LEFT", 3 + iconWidth, 0)
    left.caption:SetWidth(max(20, width))
    if o.itemIcon then
        if not row.itemIcon then
            row.itemIcon = label(left)
            row.itemIcon:SetPoint("TOPRIGHT", left.caption, "TOPLEFT", -4, 0)
        end
        row.itemIcon:SetText(itemThumbnail(o.itemId))
    end
    if row.itemIcon then setShown(row.itemIcon, o.itemIcon) end
    if o.leadingItemId then
        if not row.leadingItem then
            row.leadingItem = rowButton(row)
            row.leadingItem:SetSize(22, 22)
        end
        row.leadingItem:ClearAllPoints()
        row.leadingItem:SetPoint("TOPRIGHT", left.caption, "TOPLEFT", o.itemIcon and -34 or -1, 3)
        row.leadingItem.itemId = o.leadingItemId
        row.leadingItem.itemDetails = o.leadingItemDetails
        row.leadingItem.caption:SetText(itemThumbnail(o.leadingItemId))
        if o.itemIcon and not row.leadingArrow then
            row.leadingArrow = label(row, "GameFontHighlightSmall")
            row.leadingArrow:SetPoint("LEFT", row.leadingItem, "RIGHT", 1, 0)
            row.leadingArrow:SetTextColor(unpack(muted))
            row.leadingArrow:SetText("->")
        end
    end
    if row.leadingItem then setShown(row.leadingItem, o.leadingItemId) end
    if row.leadingArrow then setShown(row.leadingArrow, o.leadingItemId and o.itemIcon) end
    if o.wrap then
        local textHeight = max(left.caption:GetHeight() or 0, left.caption:GetStringHeight() or 0)
        if o.right then
            textHeight = max(textHeight, right.caption:GetHeight() or 0, right.caption:GetStringHeight() or 0)
        end
        local extra = max(0, math.ceil(textHeight) + 9 - height)
        row:SetHeight(height + extra)
        p.height = p.height + extra
    end
    return row
end

local function finish(p, previous, target)
    for i = p.next + 1, #p.rows do p.rows[i]:Hide() end
    p.content:SetHeight(max(1, p.height))
    p.scroll:UpdateScrollChildRect()
    p.scroll:SetVerticalScroll(min(p.scroll:GetVerticalScrollRange(), target or previous or 0))
end

local function keys(t)
    local result = {}
    for key in pairs(t) do result[#result + 1] = key end
    table.sort(result)
    return result
end

local function filterText(classes)
    if Journal.db.activeFilter == "scope" and Journal.db.scope == "account" then return "All classes" end
    local names = {}
    for _, class in ipairs(Journal.classes) do
        if classes[class[1]] then names[#names + 1] = class[2] end
    end
    if #names > 3 then return #names .. " selected classes" end
    return table.concat(names, ", ")
end

local function menuEntry(text, fields, level)
    local info = UIDropDownMenu_CreateInfo()
    info.text = text
    for key, value in pairs(fields or {}) do info[key] = value end
    UIDropDownMenu_AddButton(info, level)
end

local function filterMenu(_, level)
    local db = Journal.db
    level = level or 1
    if level ~= 1 then return end
    menuEntry("Clear all", { notCheckable = true, func = function()
        wipe(db.selectedClasses)
        db.activeFilter = "scope"
        render()
    end }, level)
    for _, class in ipairs(Journal.classes) do
        local token = class[1]
        menuEntry(class[2], { isNotRadio = true, keepShownOnClick = true,
            checked = db.selectedClasses[token] == true, func = function()
                db.selectedClasses[token] = not db.selectedClasses[token] or nil
                db.activeFilter = next(db.selectedClasses) and "classes" or "scope"
                render()
            end }, level)
    end
end

local function heading(p, text, key, options)
    local open = Journal.db.expanded[key]
    local o = options or {}
    if open == nil then open = o.defaultOpen end
    o.action = function()
        Journal.db.expanded[key] = not open
        render()
    end
    if o.rightToggles then o.rightAction = o.action end
    line(p, (open and "-  " or "+  ") .. text, o)
    return open
end

local function drawSidebarGuide(guide, current, margin)
    local caption = guide.title
    if guide.zone then caption = caption .. "\n|cffb4a691" .. guide.zone .. "|r" end
    line(sidebar, caption, {
        margin = margin or (guide.expansion and 41 or 30), indent = 5, height = guide.zone and 32 or 23,
        font = navLeafFont, wrap = true,
        color = current == guide and navigationSelected or navigationLeaf,
        tint = current == guide and navigationSelection or nil,
        action = function() openGuide(guide) end,
    })
end

local function drawSidebar(available, current)
    local pinned = false
    for _, entry in ipairs(available) do
        if Journal.db.pins[entry.guide.id] then
            if not pinned then
                line(sidebar, "Pinned", { color = navigationSeries, height = 23 })
                pinned = true
            end
            local guide = entry.guide
            line(sidebar, guide.title, { margin = 12, height = 19, font = navLeafFont,
                color = current == guide and navigationSelected or navigationLeaf,
                action = function() openGuide(guide) end })
        end
    end
    local tree = {}
    for _, entry in ipairs(available) do
        local guide = entry.guide
        tree[guide.category] = tree[guide.category] or {}
        local category = tree[guide.category]
        category[guide.series] = category[guide.series] or {}
        table.insert(category[guide.series], guide)
    end
    for _, category in ipairs(Journal.categories) do
        local groups = tree[category]
        local options = { color = groups and cream or navigationSeries, font = navParentFont, height = 32, wrap = true }
        if not groups then
            line(sidebar, category, options)
        elseif heading(sidebar, category, "category:" .. category, options) then
            for _, series in ipairs(keys(groups)) do
                local seriesKey = "series:" .. category .. ":" .. series
                local guides = groups[series]
                if #guides == 1 and guides[1].title == series and not guides[1].expansion then
                    drawSidebarGuide(guides[1], current, 10)
                elseif heading(sidebar, series, seriesKey,
                    { indent = 15, color = navigationSeries, font = navLeafFont, height = 23, wrap = true }) then
                    local expansions = {}
                    for _, guide in ipairs(groups[series]) do
                        if guide.expansion then
                            local quests = expansions[guide.expansion] or {}
                            quests[#quests + 1] = guide
                            expansions[guide.expansion] = quests
                        else
                            drawSidebarGuide(guide, current)
                        end
                    end
                    for _, expansion in ipairs({ "Classic", "The Burning Crusade", "Wrath of the Lich King" }) do
                        local quests = expansions[expansion]
                        if quests and heading(sidebar, expansion, seriesKey .. ":" .. expansion,
                            { indent = 27, color = navigationLeaf, font = navLeafFont, height = 23, wrap = true }) then
                            for _, guide in ipairs(quests) do drawSidebarGuide(guide, current) end
                        end
                    end
                end
            end
        end
    end
end

local function gearRow(guide, item, options)
    local attuned = Journal.Attuned(item.reward)
    local width = rowContentWidth(body)
    local narrow = width < (options.paired and 270 or 315)
    local iconOnly = width < 205
    local rewardWidth = narrow and 77 or (options.compact and 108 or nil)
    local reward
    if options.showReward then
        local status = attuned == nil and "Unknown" or (attuned and "Attuned" or "Unattuned")
        local icon = itemThumbnail(item.reward)
        reward = narrow and icon .. " " .. status or icon .. " " .. item.rewardName .. "\n" .. status
        if options.cost then reward = reward .. (narrow and "\n" or "  ·  ") .. options.cost end
        if options.paired and not narrow then rewardWidth = floor(width * 0.48) end
    end
    local checked = Journal.Checks(guide, "prep")[item.id]
    local compactDone = options.compactDone and checked
    local font = (options.compact or compactDone or narrow) and GameFontHighlightSmall or nil
    local text = itemThumbnail(item.id)
    if not iconOnly then
        text = text .. " " .. item.name
        if item.bind then text = text .. "  " .. item.bind end
        if options.context then text = text .. "\n" .. options.context end
    elseif options.compactDone and options.context then
        text = text .. " " .. options.context
    end
    line(body, text, {
        key = options.key, height = (iconOnly or compactDone) and 25 or (options.context and 34 or 32), font = font,
        color = compactDone and muted or cream, wrap = not iconOnly or options.compactDone,
        indent = options.indent, itemId = item.id,
        right = reward, rightItemId = options.showReward and item.reward or nil,
        rightFont = font, rightWidth = rewardWidth, rightLeft = options.paired, conversion = options.paired,
        rightColor = attuned and green or muted,
        checked = checked, toggle = function()
            Journal.ToggleCheck(guide, "prep", item.id)
            render()
        end,
    })
end

local function drawColumns(entries, minimumWidth, drawEntry)
    local width = body.content:GetWidth() - 2 * sectionInset(body)
    local useColumns = width >= minimumWidth and #entries > 1
    local columns = useColumns and 2 or 1
    local spacing = useColumns and floor((width + 16) / 2) or 0

    for first = 1, #entries, columns do
        local top, bottom = body.height, body.height
        for i = first, min(first + columns - 1, #entries) do
            body.height = top
            body.columnLeft = (i - first) * spacing
            body.columnRight = spacing - body.columnLeft
            drawEntry(entries[i], useColumns)
            bottom = max(bottom, body.height)
        end
        body.height = bottom + 4
    end
    body.columnLeft, body.columnRight = nil, nil
end

local function dungeonDropsLeft(bosses, checks, missing)
    for _, drops in pairs(bosses) do
        for _, drop in ipairs(drops) do
            if not checks[drop.item.id] then missing[drop.item.id] = true end
        end
    end
end

local function drawDungeonBosses(guide, dungeon, bosses)
    local locations = guide.bossLocations and guide.bossLocations[dungeon] or {}
    local onlyMissing = Journal.db.missingOnly
    local checks = Journal.Checks(guide, "prep")
    local visible = {}
    for _, boss in ipairs(keys(bosses)) do
        for _, drop in ipairs(bosses[boss]) do
            if not onlyMissing or not checks[drop.item.id] then
                visible[#visible + 1] = boss
                break
            end
        end
    end
    drawColumns(visible, 540, function(boss)
        line(body, boss, { indent = 23, color = cream, font = GameFontHighlightSmall, height = 23, wrap = true })
        if locations[boss] then
            line(body, locations[boss], {
                indent = 23, color = muted, font = GameFontHighlightSmall, height = 16, wrap = true,
            })
        end
        for _, drop in ipairs(bosses[boss]) do
            if not onlyMissing or not checks[drop.item.id] then
                gearRow(guide, drop.item, {
                    context = drop.class .. " / Turn-in " .. drop.item.stage, indent = 32, compactDone = true,
                })
            end
        end
    end)
end

local function materialRow(guide, material)
    local compact = rowContentWidth(body) < 315
    local bags, bank = Journal.Counts(material)
    local key = "material:" .. material.id
    local font = compact and GameFontHighlightSmall or nil
    local needed = material.count
    if needed == "1 per fuel craft" then needed = "1/craft" end
    if needed == "Bring spares" then needed = "spares" end
    local separator = compact and "\n" or "  ·  "
    local counts = "Have " .. (bags + (bank or 0)) .. separator .. "Need " .. needed
    local text = itemThumbnail(material.id) .. " " .. material.name .. "\n|cffb4a691" .. material.source .. "|r"
    local details = bank and ("Bags " .. bags .. "  ·  Resource Bank " .. bank)
    line(body, text, {
        key = key,
        indent = 15, height = compact and 33 or 37, wrap = true, font = font,
        right = counts, rightFont = GameFontHighlightSmall, rightWidth = compact and 75 or 155,
        rightColor = bank and green or muted, itemId = material.id, itemDetails = details,
        checked = Journal.Checks(guide, "prep")[key], toggle = function()
            Journal.ToggleCheck(guide, "prep", key)
            render()
        end,
    })
end

StaticPopupDialogs["SYNASTRIA_GUIDE_RESET"] = {
    text = "Clear manual checks in %s?",
    button1 = "Reset checks",
    button2 = CANCEL,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    OnAccept = function(self)
        if not self.data then return end
        self.data()
        render()
    end,
}

local function confirmReset(titleText, clear)
    local popup = StaticPopup_Show("SYNASTRIA_GUIDE_RESET", titleText)
    if popup then popup.data = clear end
end

local function showMyGear(guide)
    local db = Journal.db
    return guide and guide.series == "Tier 0.5" and db.activeFilter == "scope" and db.scope == "character" and db.myGearOnly
end

local function questClassMenu()
    local guide = questMenuGuide
    if not guide then return end
    local ownSets = showMyGear(guide) and Journal.OwnQuestSets(guide) or nil
    local selected = Journal.QuestingSet(guide, ownSets)
    menuEntry("Questing as", { isTitle = true, notCheckable = true }, 1)
    for _, set in ipairs(ownSets or guide.sets) do
        local class = set.class
        menuEntry(set.title, { checked = set == selected, func = function()
            Journal.SetQuestingClass(guide, class)
            render()
        end }, 1)
    end
    menuEntry("Use current character's class", { notCheckable = true, func = function()
        Journal.SetQuestingClass(guide, nil)
        render()
    end }, 1)
    if selected then
        menuEntry("Reset " .. selected.title .. " quest checks", { notCheckable = true, func = function()
            confirmReset(selected.title .. " Quest Reminders", function()
                Journal.ClearQuestChecks(guide, selected.class)
            end)
        end }, 1)
    end
end

local function checklistOptions(guide, entry, class, options)
    local state = Journal.ChecklistState(guide, entry, class)
    options.checked = state == "checked"
    options.partial = state == "partial"
    options.toggle = function()
        Journal.SetChecklist(guide, entry, class, state ~= "checked")
        render()
    end
    return options
end

local function sectionBorder(key, inset, top, r, g, b, a)
    local frame = body.sections[key]
    if not frame then
        frame = CreateFrame("Frame", nil, body.content)
        frame:SetFrameLevel(body.content:GetFrameLevel() + 1)
        -- The pane already supplies the black fill. Keep this frame border-only
        -- so a scroll-child frame reorder cannot paint over the section rows.
        frame:SetBackdrop({
            edgeFile = "Interface\\Buttons\\WHITE8X8",
            edgeSize = 1,
        })
        frame:EnableMouse(false)
        body.sections[key] = frame
    end
    frame:SetBackdropBorderColor(r, g, b, a)
    frame:ClearAllPoints()
    frame:SetPoint("TOPLEFT", inset, -top)
    frame:SetPoint("TOPRIGHT", -inset, -top)
    return frame
end

local function subsection(titleText, key, options, drawContents)
    if body.tierPreview then options.previewKind = "subsection" end
    if options.alwaysOpen then
        line(body, titleText, options)
    elseif not heading(body, titleText, key, options) then
        return
    end
    local previousColor = body.guideColor
    body.guideColor = options.guideColor or previousColor or body.sectionStyle.text
    local r, g, b = unpack(body.guideColor)
    local guide = body.guides[key]
    if not guide then
        guide = body.content:CreateTexture(nil, "BACKGROUND")
        guide:SetWidth(1)
        body.guides[key] = guide
    end
    local start = body.height
    guide:SetWidth(body.tierPreview and 2 or 1)
    guide:SetTexture(r, g, b, 0.48)
    guide:ClearAllPoints()
    guide:SetPoint("TOPLEFT", sectionInset(body) + 1, -start)
    body.subsectionDepth = body.subsectionDepth + 1
    body.height = body.height + 2
    drawContents()
    guide:SetHeight(body.height - start)
    guide:Show()
    body.height = body.height + 6
    body.subsectionDepth = body.subsectionDepth - 1
    body.guideColor = previousColor
end

local function inlinePreparationAction(options)
    local width = rowContentWidth(body)
    if width < 250 then return end
    options.rightBeside = min(204, width - 118)
    options.rightWidth, options.rightLeft = 114, true
    options.right = "|cff589d96|||r   " .. options.right
end

local function drawSection(guide, key, titleText, style, drawContents, questSet)
    local start = body.height
    local frame = sectionBorder(key, 0, start, unpack(style.border))
    body.height = start + 3
    body.sectionStyle = style
    local options = {
        key = key, tint = style.header, color = style.text, large = body.content:GetWidth() >= 300, height = 32,
        indent = 7, gap = 5, rightColor = style.text,
        defaultOpen = key == "quests" and (guide.series == "Quest Help" or (guide.reminder and guide.reminder.defaultOpen)),
    }
    if body.tierPreview then options.previewKind = "section" end
    local pickerText, pickerAction
    if key == "prep" and not (guide.farm and guide.farm.costedGear) then
        options.right, options.rightWidth = "Reset checks", (body.tierPreview and Journal.db.focus) and 88 or 104
        if body.tierPreview then inlinePreparationAction(options) end
        options.rightAction = function()
            confirmReset(titleText, function() Journal.ClearChecks(guide, key) end)
        end
    elseif guide.sets and key == "quests" and (questSet or not showMyGear(guide)) then
        pickerText = "Questing as: " .. (questSet and questSet.title or "Choose class") .. "  v"
        pickerAction = function(anchor)
            questMenuGuide = guide
            ToggleDropDownMenu(1, nil, questMenu, anchor, 0, 0)
        end
        if body.content:GetWidth() >= 412 then
            options.right = "|cff987eb0|||r   " .. pickerText
            options.rightBeside, options.rightWidth, options.rightLeft = 204, 178, true
            options.rightAction = pickerAction
            pickerText = nil
        end
    end
    local expanded
    local alwaysOpen = (key == "prep" and guide.farm)
        or (key == "fishing" and guide.fishing)
        or (key == "quests" and guide.id == "duke-of-cynders")
        or (key == "material-farm" and guide.materialFarm)
        or guide.goldFarm
    if alwaysOpen then
        line(body, titleText, options)
        expanded = true
    else
        expanded = heading(body, titleText, guide.id .. ":" .. key, options)
    end
    if expanded then
        if pickerText then
            line(body, pickerText, { color = style.text, font = GameFontHighlightSmall, height = 22,
                indent = 7, action = pickerAction })
        end
        drawContents()
    end
    frame:SetHeight(body.height - start + (expanded and 5 or 0))
    frame:Show()
    body.height = body.height + (expanded and 5 or 0) + 14
    body.sectionStyle = nil
end

local function drawQuestReminder(reminder)
    line(body, reminder.where, { color = remindersStyle.text, wrap = true, height = 25 })
    if reminder.coordinates then
        line(body, reminder.coordinates, { color = gold, large = true, height = 28 })
    end
    line(body, reminder.note, { color = cream, wrap = true, height = 32, gap = 7 })
    if reminder.turnIn then
        line(body, reminder.turnIn, { color = muted, wrap = true, height = 37 })
    end
end

StaticPopupDialogs["SYNASTRIA_GUIDE_COPY_TEXT"] = {
    text = "%s\nPress Ctrl+C to copy the selected text.",
    button1 = CLOSE,
    hasEditBox = true,
    maxLetters = 255,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
}

local function showCopyText(titleText, value)
    local dialog = StaticPopup_Show("SYNASTRIA_GUIDE_COPY_TEXT", titleText)
    if not dialog then return end
    local edit = dialog.editBox or _G[dialog:GetName() .. "EditBox"]
    edit:SetText(value)
    edit:SetFocus()
    edit:HighlightText()
end

local function farmItemComplete(item, classes, currentClass)
    if item.turnIns then
        local progress = Journal.TokenRewardProgress(item, classes, currentClass)
        return progress.needed + progress.unknown == 0, progress
    end
    return Journal.Attuned(item.reward or item.id)
end

local function drawChecklistReward(guide, item, complete, key)
    local status = complete == nil and "Unknown" or (complete and "Attuned" or "Unattuned")
    local caption = itemThumbnail(item.id)
    if rowContentWidth(body) >= 205 then caption = caption .. " " .. item.name end
    if item.note then caption = caption .. "\n|cffb4a691" .. item.note .. "|r" end
    line(body, caption, { key = key, indent = 7, itemId = item.id,
        wrap = true, font = GameFontHighlightSmall, right = status, rightWidth = 78,
        rightFont = GameFontHighlightSmall, rightColor = complete and green or muted,
        checked = Journal.Checks(guide, "prep")[item.id], toggle = function()
            Journal.ToggleCheck(guide, "prep", item.id)
            render()
        end })
end

local function raidTokenSourceKey(group, source)
    return "boss:" .. group.id .. ":" .. source.title
end

local function shortTokenCost(cost)
    return (cost:gsub("Trophy of the Crusade", "Trophy")
        :gsub("Emblems? of Triumph", "Triumph")
        :gsub("Emblems? of Frost", "Frost")
        :gsub("Champion's Seals", "Seals")
        :gsub("Badges of Justice", "Badges")
        :gsub("^1 matching Mark %+ .+ %(item level (%d+)%)$", "1 Mark + ilvl %1 piece")
        :gsub("1 matching Regalia", "1 Regalia"))
end

local factionTags = { Alliance = "|cff80bfff[Alliance]|r", Horde = "|cffff8f83[Horde]|r" }

local function drawCostedGear(reward, attuned, cost, vendor, key, token, sourceDetails, faction)
    local width = rowContentWidth(body)
    local stacked = Journal.db.focus or width < 380
    local shortCost = cost and shortTokenCost(cost)
    local caption = reward.name
    local tag = factionTags[faction or reward.faction]
    if tag then caption = caption .. " " .. tag end
    if attuned == nil then caption = caption .. " (attunement unknown)" end
    if stacked and shortCost then
        caption = caption .. "\n|cffffd77c" .. shortCost .. "|r"
    end
    local details = cost and (cost .. "\n" .. vendor) or vendor
    line(body, caption, { leadingItemId = token and token.id, leadingItemDetails = sourceDetails,
        itemId = reward.id, itemIcon = true, itemDetails = details, key = key,
        indent = 12, height = 23, font = GameFontHighlightSmall, wrap = true,
        right = not stacked and shortCost or nil, rightWidth = min(240, floor(width * 0.40)),
        rightFont = GameFontHighlightSmall, rightColor = gold,
        color = attuned and green or cream })
end

local function drawTokenTurnIns(item, progress, prefix, overview, flat)
    if not flat then
        line(body, item.note, { color = muted, indent = 18, height = 22, wrap = true })
    end
    local vendors = 0
    if not flat then
        for _, rows in ipairs(progress.turnIns) do
            if #rows > 0 then vendors = vendors + 1 end
        end
    end
    for index, turnIn in ipairs(item.turnIns) do
        local rows = progress.turnIns[index]
        if #rows > 0 then
            local vendor = turnIn.vendor
            local faction = vendor:match(" %((Alliance)%)$") or vendor:match(" %((Horde)%)$")
            if not flat and (vendors > 1 or not overview) then
                if overview then
                    vendor = vendor:match("^(.-) at ") or vendor
                    if faction then vendor = vendor .. " (" .. faction .. ")" end
                end
                line(body, vendor, { color = dungeonText, font = GameFontHighlightSmall, indent = 18, wrap = true })
            end
            for _, row in ipairs(rows) do
                local reward = row.reward
                drawCostedGear(reward, row.attuned, reward.cost, turnIn.vendor,
                    prefix .. "token-reward:" .. item.id .. ":" .. reward.id, item, flat and item.note or nil, faction)
            end
        end
    end
end

local function drawTokenSections(guide, items, progressById, prefix, overview)
    for _, item in ipairs(items) do
        local progress = progressById[item.id]
        local count = progress.needed
            .. (progress.needed == 1 and " item" or " items")
            .. (progress.unknown > 0 and " + " .. progress.unknown .. " unknown" or "")
        local key = prefix .. "item:" .. item.id
        subsection(item.name, guide.id .. ":" .. key, {
            key = key, color = dungeonText, tint = dungeonHeader, indent = 10, height = 25, wrap = true,
            right = count, rightFont = GameFontHighlightSmall, rightToggles = true,
        }, function()
            drawTokenTurnIns(item, progress, prefix, overview)
        end)
    end
end

local emblemIds = { Triumph = 47241, Frost = 49426 }

local function readCurrencyBalances(ids, bagsOnly)
    local balances = {}
    if not bagsOnly and GetCurrencyListSize and GetCurrencyListInfo then
        for index = 1, GetCurrencyListSize() or 0 do
            local _, _, _, _, _, count, _, _, id = GetCurrencyListInfo(index)
            if id and ids[id] ~= nil and type(count) == "number" then balances[id] = count end
        end
    end
    for id in pairs(ids) do
        if balances[id] == nil then
            local count = GetItemCount and GetItemCount(id)
            balances[id] = type(count) == "number" and count or false
        end
    end
    return balances
end

local function readBankBalances(ids)
    local balances = {}
    for id in pairs(ids) do balances[id] = Journal.ResourceBankCount(id) or false end
    return balances
end

local function trackCurrencyBalances(ids, includeBank)
    shownBalances = readCurrencyBalances(ids, includeBank)
    shownBankBalances = includeBank and readBankBalances(ids) or nil
    return shownBalances, shownBankBalances
end

local function balancesChanged(old, current)
    for id, count in pairs(current) do
        if count ~= old[id] then return true end
    end
    return false
end

local function balanceText(count)
    if not count then return "?" end
    local digits = tostring(count):reverse():gsub("(%d%d%d)", "%1,")
    return (digits:reverse():gsub("^,", ""))
end

local function resourceTotal(bags, bank)
    if bags then return bags + (bank or 0) end
end

local function drawResourceBreakdown(bags, bank)
    if bank then
        line(body, "Bags " .. balanceText(bags) .. "  ·  Resource Bank " .. balanceText(bank),
            { color = muted, font = GameFontHighlightSmall, height = 20, wrap = true })
    end
end

local function currencySummary(balance, needed, name)
    return name .. "  ·  Have " .. balanceText(balance) .. "  ·  Need " .. balanceText(needed)
end

local function emblemCostText(cost, balances)
    local parts = {}
    for _, emblem in ipairs({ "Triumph", "Frost" }) do
        if cost[emblem] then
            parts[#parts + 1] = balances and currencySummary(balances[emblemIds[emblem]], cost[emblem], emblem)
                or ("Need " .. balanceText(cost[emblem]) .. " " .. emblem)
        end
    end
    return table.concat(parts, balances and "\n" or "  ·  ")
end

local function drawOutlandGear(guide, groups)
    local balances = trackCurrencyBalances({ [26045] = true, [26044] = true, [24579] = true, [24581] = true })
    line(body, "TBC PvP gear  ·  Cost of missing items", { color = gold, wrap = true })
    for _, group in ipairs(groups) do
        local rows, missing, unknown, cost, research = {}, 0, 0, 0, 0
        for _, item in ipairs(group.items) do
            local done = Journal.Attuned(item.id)
            if done == false then
                missing = missing + 1
                cost = cost + item.cost
                research = research + (item.research or 0)
            elseif done == nil then
                unknown = unknown + 1
            end
            if not done or not Journal.db.missingOnly then
                rows[#rows + 1] = { item = item, done = done }
            end
        end
        local function price(amount, extra)
            if group.id == "halaa" then return amount .. " Battle + " .. extra .. " Research" end
            return amount .. " marks"
        end
        local key = "drops:" .. group.id
        local title = group.title .. "  ·  " .. missing .. " missing"
        local summary
        if group.id == "halaa" then
            summary = currencySummary(balances[26045], cost, "Battle")
                .. "\n" .. currencySummary(balances[26044], research, "Research")
        else
            local id = group.id == "honor-hold" and 24579 or 24581
            summary = "Have " .. balanceText(balances[id]) .. "  ·  Need " .. balanceText(cost)
        end
        if unknown > 0 then title = title .. "  ·  " .. unknown .. " unknown (excluded)" end
        title = title .. (group.id == "halaa" and "\n" or "  ·  ") .. "|cffffd100" .. summary .. "|r"
        if heading(body, title, guide.id .. ":" .. key, {
            key = key, color = dungeonText, tint = dungeonHeader, wrap = true, height = 27,
        }) then
            line(body, group.note, { color = muted, indent = 10, wrap = true, gap = 4 })
            for _, row in ipairs(rows) do
                local item = row.item
                drawCostedGear(item, row.done, price(item.cost, item.research), group.note, "item:" .. item.id)
            end
            if #rows == 0 then line(body, "All eligible items attuned.", { color = green }) end
        end
    end
end

local function drawFarmingGuide(guide, groups, classes)
    local farm = guide.farm
    local currency = farm.currency
    local purchase = farm.purchaseCurrency
    local _, currentClass = UnitClass("player")
    line(body, farm.where, { color = farmStyle.text, band = true, height = 24, wrap = true })
    if currency then
        local ids = { [currency.id] = true }
        for _, scale in ipairs(farm.scales or {}) do ids[scale.id] = true end
        local bags, bank = trackCurrencyBalances(ids, currency.bank)
        local stored = bank and bank[currency.id]
        local needed = currency.count
        if farm.scales then
            needed = 0
            for _, scale in ipairs(farm.scales) do
                if (resourceTotal(bags[scale.id], bank[scale.id]) or 0) == 0 then
                    needed = needed + currency.count
                end
            end
        end
        line(body, itemThumbnail(currency.id) .. " " .. currencySummary(resourceTotal(bags[currency.id], stored),
            needed, currency.name) .. (farm.scales and " for missing scales" or " per item"),
            { itemId = currency.id, color = gold, height = 24, gap = 5, wrap = true })
        drawResourceBreakdown(bags[currency.id], stored)
    end
    local purchaseSubtotals, purchaseAttunements
    if purchase or farm.currencyOverview then
        local total = 0
        purchaseSubtotals, purchaseAttunements = {}, {}
        for _, group in ipairs(groups) do
            local subtotal = 0
            for _, item in ipairs(group.items) do
                local attuned = Journal.Attuned(item.reward or item.id)
                purchaseAttunements[item.id] = attuned
                if attuned == false then subtotal = subtotal + item.currencyCost end
            end
            purchaseSubtotals[group.id] = subtotal
            total = total + subtotal
        end
        if purchase then
            local bags, bank = trackCurrencyBalances({ [purchase.id] = true }, purchase.bank)
            local stored = bank and bank[purchase.id]
            line(body, currencySummary(resourceTotal(bags[purchase.id], stored), total, purchase.name),
                { itemId = purchase.id, color = gold, height = 25, wrap = true })
            drawResourceBreakdown(bags[purchase.id], stored)
        else
            local ids = {}
            for _, group in ipairs(groups) do ids[group.currencyId] = true end
            trackCurrencyBalances(ids)
        end
    end
    local emblemSubtotals
    if farm.emblemTotals then
        local balances = trackCurrencyBalances({ [emblemIds.Triumph] = true, [emblemIds.Frost] = true })
        local grand, counted = { Triumph = 0, Frost = 0 }, {}
        emblemSubtotals = Journal.EmblemCosts(groups, classes, currentClass, grand, counted)
        local title = farm.byBoss and "Emblems for Raid Gear" or "Tier Emblems"
        line(body, title .. "\n" .. emblemCostText(grand, balances), { color = gold, height = 25, wrap = true })
    end
    if not farm.rewardsFirst then line(body, farm.source, { color = muted, height = 22, wrap = true }) end
    if farm.scales then
        for _, scale in ipairs(farm.scales) do
            local held = shownBalances[scale.id]
            local stored = shownBankBalances[scale.id]
            local status = held and held > 0 and "In bags" or stored and stored > 0 and "In bank" or "Missing"
            line(body, scale.egg .. "'s Egg  ·  " .. scale.coords .. "\n" .. scale.name, {
                key = "scale:" .. scale.id, itemId = scale.id, itemIcon = true, wrap = true, height = 40,
                right = status, rightWidth = 65, rightColor = status == "Missing" and muted or green,
            })
        end
    end
    if farm.currencyOverview then
        for _, candidate in ipairs(Journal.guides) do
            if candidate.id == "tbc-tokens-by-tier" then
                local grand = { Triumph = purchaseSubtotals.triumph or 0, Frost = purchaseSubtotals.frost or 0 }
                Journal.EmblemCosts(Journal.VisibleFarmGroups(candidate.farm, classes), classes, currentClass, grand, {})
                line(body, "Including Tier Gear  ·  " .. emblemCostText(grand),
                    { color = gold, height = 25, wrap = true })
                break
            end
        end
    end
    if farm.lootRule then
        line(body, "Copy Depleted Gear loot rule", { color = navigationSelected, height = 23, wrap = true,
            action = function() showCopyText("Depleted Gear loot rule", farm.lootRule) end })
        line(body, "Import as a single Auto Loot rule and move it above any rule that sells or destroys these drops.",
            { color = muted, font = GameFontHighlightSmall, height = 20, wrap = true, gap = 4 })
    end
    if farm.lootRules then
        subsection("Sunmote loot rules", guide.id .. ":loot-rules", {
            color = dungeonText, tint = dungeonHeader, height = 27, wrap = true,
        }, function()
            line(body, "Import each string as its own Auto Loot rule above any sell or destroy rules. Leather uses two rules.",
                { color = muted, font = GameFontHighlightSmall, wrap = true, gap = 4 })
            for _, entry in ipairs(farm.lootRules) do
                local rule = entry
                line(body, "Copy " .. rule.title .. " loot rule", { color = navigationSelected, wrap = true,
                    height = 23, action = function() showCopyText(rule.title, rule.value) end })
            end
        end)
    end
    if #groups == 0 then
        line(body, farm.manualChecklist and "No raid tokens for the selected classes."
            or "No eligible rewards for the selected classes.", { color = muted, wrap = true })
    end
    local hasVisibleGroup = false
    for _, group in ipairs(groups) do
        local items, left, unknown = {}, 0, 0
        local tokenProgress = {}
        for _, item in ipairs(group.items) do
            local complete
            if farm.manualChecklist then
                local progress = Journal.TokenRewardProgress(item, classes, currentClass, not Journal.db.missingOnly)
                complete = progress.needed + progress.unknown == 0
                tokenProgress[item.id] = progress
                left = left + progress.needed
                unknown = unknown + progress.unknown
            else
                if purchaseAttunements then
                    complete = purchaseAttunements[item.id]
                else
                    complete = farmItemComplete(item, classes, currentClass)
                end
                if complete == false then left = left + 1 end
                if complete == nil then unknown = unknown + 1 end
            end
            if not Journal.db.missingOnly or not complete then items[#items + 1] = item end
        end
        if not farm.manualChecklist or not Journal.db.missingOnly or #items > 0 then
            hasVisibleGroup = true
            local titleText = group.title
            if guide.id == "apexis-shards" then
                titleText = titleText .. "  |cffb4a691/ Depleted Gear Remaining " .. left
                    .. (unknown > 0 and " + " .. unknown .. " unknown" or "") .. "|r"
            elseif not farm.currencyOverview and (purchase or farm.manualChecklist or group.note or farm.rewardsFirst) then
                titleText = titleText .. "  |cffb4a691/ " .. left .. (left == 1 and " item" or " items")
                    .. (unknown > 0 and " + " .. unknown .. " unknown" or "") .. "|r"
            end
            local emblemSubtotal = emblemSubtotals and emblemSubtotals[group.id]
            if group.currencyId then
                titleText = titleText .. "  |cffffd100·  Have " .. balanceText(shownBalances[group.currencyId])
                    .. "  ·  Need " .. balanceText(purchaseSubtotals[group.id]) .. "|r"
                    .. (unknown > 0 and ("  |cffb4a691·  " .. unknown .. " unknown|r") or "")
            elseif emblemSubtotal then
                titleText = titleText .. "  |cffffd100·  " .. emblemCostText(emblemSubtotal) .. "|r"
            elseif purchaseSubtotals and #groups > 1 then
                titleText = titleText .. "  |cffffd100·  Need "
                    .. balanceText(purchaseSubtotals[group.id]) .. " " .. purchase.shortName .. "|r"
            end
            subsection(titleText, guide.id .. ":drops:" .. group.id,
                { key = "drops:" .. group.id, indent = 9, color = farm.manualChecklist and gold or dungeonText,
                    tint = farm.manualChecklist and dungeonBand or dungeonHeader,
                    large = farm.manualChecklist and not Journal.db.focus,
                    height = 27, gap = 4, wrap = true, alwaysOpen = farm.rewardsFirst and #farm.groups == 1 }, function()
                    if group.note then
                        line(body, group.note, { indent = 9, color = muted, font = GameFontHighlightSmall, wrap = true, gap = 4 })
                    end
                    if #items == 0 then line(body, "All rewards attuned.", { color = green, wrap = true }) end
                    if farm.costedGear then
                        for _, item in ipairs(items) do
                            drawCostedGear(item, purchaseAttunements[item.id], item.note, item.vendor or group.note, "item:" .. item.id)
                        end
                        return
                    end
                    if farm.manualChecklist then
                        if farm.byBoss then
                            for _, source in ipairs(Journal.RaidTokenSources(items)) do
                                local key = raidTokenSourceKey(group, source)
                                subsection(source.title, guide.id .. ":" .. key, {
                                    key = key, indent = 10, color = dungeonText, height = 25, wrap = true,
                                }, function()
                                    for _, item in ipairs(source.items) do
                                        drawTokenTurnIns(item, tokenProgress[item.id], key .. ":", group.note, true)
                                    end
                                end)
                            end
                        else
                            drawTokenSections(guide, items, tokenProgress, "", group.note)
                        end
                        return
                    end
                    drawColumns(items, 610, function(item, compact)
                        if item.reward then
                            gearRow(guide, item, { key = "item:" .. item.id, indent = 7, showReward = true,
                                paired = true, compact = compact, compactDone = true, cost = purchase and purchase.itemCost })
                        else
                            local complete = farmItemComplete(item, classes, currentClass)
                            drawChecklistReward(guide, item, complete, "item:" .. item.id)
                        end
                    end)
                end)
        end
    end
    if #groups > 0 and not hasVisibleGroup then
        line(body, "No raid token rewards left.", { color = green, wrap = true })
    end
    if farm.rewardsFirst then
        line(body, farm.source, { color = cream, height = 25, wrap = true, gap = 5 })
    end
end

local function drawFishing(guide, classes)
    local fishing = guide.fishing
    line(body, fishing.note, { color = muted, wrap = true, gap = 6 })
    for _, section in ipairs(fishing.sections) do
        local key = "fish:" .. section.id
        subsection(section.title, guide.id .. ":" .. key, {
            key = key, color = dungeonText, tint = dungeonHeader, height = 27, gap = 4, wrap = true,
        }, function()
            if section.note then line(body, section.note, { color = muted, wrap = true, gap = 6 }) end
            for _, entry in ipairs(section.entries) do
                local farm = entry.farm
                line(body, entry.title, { key = "fish:" .. entry.id, color = dungeonText, band = true, wrap = true,
                    right = "Reset checks", rightWidth = 85, rightFont = GameFontHighlightSmall, rightAction = function()
                        confirmReset(entry.title, function() Journal.ClearChecks(entry, "prep") end)
                    end })
                if farm.source then
                    line(body, farm.where .. "\n" .. farm.source, { color = muted, wrap = true, gap = 5 })
                end
                for _, note in ipairs(farm.repeatNotes or {}) do
                    line(body, note, { color = muted, wrap = true, gap = 4 })
                end
                for _, macro in ipairs(farm.macros or {}) do
                    line(body, "Copy macro / " .. macro.title, { key = "fish:" .. entry.id .. ":" .. macro.title,
                        color = navigationSelected, height = 23, wrap = true,
                        action = function() showCopyText(macro.title, macro.text) end })
                end
                local visible = Journal.VisibleFarmGroups(farm, classes)
                local hasReward = false
                for _, group in ipairs(visible) do
                    if group.note then
                        line(body, group.title .. "\n" .. group.note, { color = muted, wrap = true, gap = 4 })
                    end
                    for _, item in ipairs(group.items) do
                        local complete = Journal.Attuned(item.id)
                        if not Journal.db.missingOnly or not complete then
                            hasReward = true
                            drawChecklistReward(entry, item, complete, "fish:" .. entry.id .. ":" .. item.id)
                        end
                    end
                end
                if not hasReward then
                    line(body, "No rewards to show for the current filters.", { color = muted, wrap = true })
                end
            end
        end)
    end
end

local function newArmorTile(row)
    local tile = CreateFrame("Frame", nil, row)
    tile:SetSize(47, 38)
    tile.original = rowButton(tile)
    tile.original:SetPoint("TOPLEFT")
    tile.original:SetSize(22, 22)
    tile.reward = rowButton(tile)
    tile.reward:SetPoint("TOPRIGHT")
    tile.reward:SetSize(22, 22)
    tile.check = CreateFrame("CheckButton", nil, tile, "UICheckButtonTemplate")
    tile.check:SetPoint("BOTTOMLEFT", 2, 0)
    tile.check:SetSize(17, 17)
    tile.status = label(tile, "GameFontHighlightSmall")
    tile.status:SetPoint("BOTTOM", tile.reward, "BOTTOM", 0, -13)
    local divider = tile:CreateTexture(nil, "ARTWORK")
    divider:SetPoint("TOPLEFT", -5, -2)
    divider:SetSize(1, 32)
    divider:SetTexture(0.65, 0.55, 0.38, 0.55)
    tile.divider = divider
    return tile
end

local function drawArmorStrip(guide, strip, checks)
    local offset = body.height
    local row = line(body, "", { height = 41, gap = 2 })
    row.armorTiles = row.armorTiles or {}
    for index, cell in ipairs(strip) do
        local item = cell.item
        local tile = row.armorTiles[index] or newArmorTile(row)
        row.armorTiles[index] = tile
        tile:ClearAllPoints()
        tile:SetPoint("TOPLEFT", row, "TOPLEFT", cell.x, -1)
        setShown(tile.divider, cell.divider)
        tile.original.itemId = item.id
        tile.original.caption:SetText(itemThumbnail(item.id))
        local sources = {}
        for _, source in ipairs(item.sources) do sources[#sources + 1] = table.concat(source, " / ") end
        local stage = guide.stages[item.stage]
        tile.original.itemDetails = "Turn-in " .. item.stage .. " / " .. stage.slots .. "\n" .. table.concat(sources, "\n")
        tile.reward.itemId = item.reward
        tile.reward.caption:SetText(itemThumbnail(item.reward))
        tile.reward.itemDetails = cell.attuned == nil and "Attunement unknown"
            or (cell.attuned and "Attuned" or "Unattuned")
        tile.status:SetText(cell.attuned == nil and "?" or (cell.attuned and "+" or "-"))
        tile.status:SetTextColor(unpack(cell.attuned and green or muted))
        tile.check:SetChecked(checks[item.id] and true or false)
        tile.check:SetScript("OnClick", function()
            Journal.ToggleCheck(guide, "prep", item.id)
            render()
        end)
        body.offsets["item:" .. item.id] = offset
        tile:Show()
    end
end

local function drawGearByClass(guide, sets)
    local checks = Journal.Checks(guide, "prep")
    local available = rowContentWidth(body) - 12
    line(body, "Original + check  /  Reward + attunement", { color = muted, font = GameFontHighlightSmall, wrap = true })
    for _, set in ipairs(sets) do
        local batches, farmed, attuned, known = {}, 0, 0, 0
        for _, item in ipairs(set.pieces) do
            if checks[item.id] then farmed = farmed + 1 end
            local done = Journal.Attuned(item.reward)
            if done ~= nil then known = known + 1 end
            if done then attuned = attuned + 1 end
            if not Journal.db.missingOnly or not done then
                batches[item.stage] = batches[item.stage] or {}
                local batch = batches[item.stage]
                batch[#batch + 1] = { item = item, attuned = done }
            end
        end
        local total = #set.pieces
        local count = farmed .. "/" .. total .. " farmed"
        if known == total then count = count .. "  ·  " .. attuned .. "/" .. total .. " attuned" end
        line(body, set.title .. "  ·  " .. count, { tint = gearBand, color = gearText,
            key = "set:" .. set.class, height = 25, gap = 3, wrap = true })
        if not next(batches) then line(body, "All rewards attuned.", { color = green, wrap = true }) end
        local strip, used = {}, 6
        for stage = 1, #guide.stages do
            local batch = batches[stage]
            if batch then
                local divider = #strip > 0
                if divider and used + 10 + #batch * 47 > available then
                    drawArmorStrip(guide, strip, checks)
                    strip, used, divider = {}, 6, false
                end
                if divider then used = used + 10 end
                for index, cell in ipairs(batch) do
                    if #strip > 0 and used + 47 > available then
                        drawArmorStrip(guide, strip, checks)
                        strip, used = {}, 6
                    end
                    cell.x, cell.divider = used, divider and index == 1
                    strip[#strip + 1] = cell
                    used = used + 47
                end
            end
        end
        if #strip > 0 then drawArmorStrip(guide, strip, checks) end
    end
end

local function drawPreparation(guide, sets)
    local byDungeon = Journal.db.prepByDungeon
    local options = {
        key = "prep-view", color = gold, tint = gearBand, height = 26, wrap = true,
        right = byDungeon and "By Class >" or "By Dungeon >", rightColor = navigationSelected,
        rightWidth = Journal.db.focus and 88 or 101, rightFont = GameFontHighlightSmall, rightAction = function()
            Journal.db.prepByDungeon = not byDungeon
            render("prep-view")
        end,
    }
    inlinePreparationAction(options)
    line(body, byDungeon and "By Dungeon" or "By Class", options)
    if #sets == 0 then
        line(body, "No Tier 0 gear for your selected classes here.", { color = muted, wrap = true })
    elseif byDungeon then
        local groups = Journal.FarmingGroups(sets)
        local checks = Journal.Checks(guide, "prep")
        local visible = false
        for _, dungeon in ipairs(keys(groups)) do
            local bosses = groups[dungeon]
            local remaining = {}
            dungeonDropsLeft(bosses, checks, remaining)
            local count = #keys(remaining)
            if not Journal.db.missingOnly or count > 0 then
                visible = true
                line(body, dungeon .. "  |cffb4a691·  " .. count .. (count == 1 and " drop left" or " drops left") .. "|r",
                    { color = dungeonText, tint = dungeonHeader, indent = 9, height = 27, gap = 4, wrap = true })
                drawDungeonBosses(guide, dungeon, bosses)
            end
        end
        if not visible then line(body, "All drops checked.", { color = muted, wrap = true }) end
    else
        drawGearByClass(guide, sets)
    end

    subsection("Materials", guide.id .. ":materials", {
        key = "materials", tint = materialsBand, color = amber, guideColor = amber, indent = 9, height = 29, gap = 3,
    }, function()
        local materialsByStage = {}
        for _, material in ipairs(guide.materials) do
            if not material.questOnly then
                local index = material.stage
                materialsByStage[index] = materialsByStage[index] or {}
                table.insert(materialsByStage[index], material)
            end
        end
        for index, stage in ipairs(guide.stages) do
            local materials = materialsByStage[index]
            if materials then
                line(body, "Turn-in " .. index .. " · " .. stage.title,
                    { indent = 12, color = amber, band = true, height = 23, wrap = true })
                for _, material in ipairs(materials) do materialRow(guide, material) end
            end
        end
    end)
end

local function drawRelatedGuide(source, entry)
    if not entry.relatedGuide then return end
    for _, destination in ipairs(Journal.guides) do
        if destination.id == entry.relatedGuide then
            local titleText = destination.title
            if titleText ~= destination.series then titleText = titleText .. " / " .. destination.series end
            line(body, titleText .. "  >", {
                indent = 39, color = navigationSelected, wrap = true, height = 23,
                action = function()
                    local prefix = source.id .. ":"
                    local expanded = {}
                    for key, value in pairs(Journal.db.expanded) do
                        if key:sub(1, #prefix) == prefix then expanded[key] = value end
                    end
                    guideHistory[#guideHistory + 1] = {
                        source = source, destination = destination, scroll = body.scroll:GetVerticalScroll(),
                        expanded = expanded,
                    }
                    openGuide(destination, "back", destination.reminder and { "quests" })
                end,
            })
            return
        end
    end
end

local function drawMaterialFarm(guide)
    local farm = guide.materialFarm
    line(body, farm.note, { color = cream, height = 25, wrap = true, gap = 8 })
    drawRelatedGuide(guide, farm)
    local ids = {}
    for _, section in ipairs(farm.sections) do
        for _, item in ipairs(section.items) do ids[item.id] = true end
    end
    local bags, bank = trackCurrencyBalances(ids, true)
    for _, section in ipairs(farm.sections) do
        local key = "material:" .. section.id
        subsection(section.title, guide.id .. ":" .. key, {
            key = key, color = dungeonText, tint = dungeonHeader, height = 27, gap = 4, wrap = true,
        }, function()
            line(body, section.note, { color = muted, height = 24, wrap = true, gap = 5 })
            for _, item in ipairs(section.items) do
                local itemKey = "material:" .. item.id
                subsection(itemThumbnail(item.id) .. " " .. item.name, guide.id .. ":" .. itemKey, {
                    key = itemKey, itemId = item.id, color = dungeonText, height = 25, wrap = true,
                    right = "Have " .. balanceText(resourceTotal(bags[item.id], bank[item.id])), rightFont = GameFontHighlightSmall,
                    rightWidth = 78, rightToggles = true,
                }, function()
                    drawResourceBreakdown(bags[item.id], bank[item.id])
                    line(body, item.note, { itemId = item.id, color = muted, indent = 10, height = 23, wrap = true, gap = 5 })
                    drawRelatedGuide(guide, item)
                end)
            end
        end)
    end
end

local function drawGoldFarm(guide)
    local farm = guide.goldFarm
    local function drawEntries(entries, key)
        for index, entry in ipairs(entries) do
            line(body, entry.title, { key = key .. index, color = dungeonText, band = true, wrap = true })
            line(body, entry.note, { indent = 10, wrap = true, gap = 5 })
        end
    end
    drawSection(guide, "gold-attunement", "Finish Raid Attunements First", preparationStyle, function()
        line(body, farm.before, { wrap = true })
    end)
    drawSection(guide, "gold-routes", "Naxxramas Routes", farmStyle, function()
        line(body, farm.routeIntro, { wrap = true, gap = 8 })
        drawEntries(farm.routes, "naxx-route")
    end)
    local function drawSpecs(specs)
        local width = rowContentWidth(body)
        local classWidth = min(126, floor(width * 0.46))
        local specWidth = max(20, width - classWidth - 4)
        line(body, "Class", { right = "Farming Spec", rightBeside = classWidth, rightWidth = specWidth,
            rightLeft = true, wrap = true, color = dungeonText, rightColor = dungeonText, band = true })
        for index, row in ipairs(specs) do
            line(body, Journal.ClassName(row.class), { key = "naxx-spec:" .. row.class, right = row.spec,
                rightBeside = classWidth, rightWidth = specWidth, rightLeft = true, wrap = true,
                font = GameFontHighlightSmall, rightFont = GameFontHighlightSmall, rightColor = cream,
                tint = index % 2 == 1 and neutralBand or nil })
        end
    end
    drawSection(guide, "gold-specs", "Preferred Farming Specs", farmStyle, function()
        drawEntries(farm.preferred, "naxx-preferred")
        drawSpecs(farm.specs)
    end)
    drawSection(guide, "gold-poor-specs", "Poor Options", farmStyle, function()
        drawSpecs(farm.poorSpecs)
    end)
end

local function drawQuests(guide, questSet)
    line(body, "View Preparation Materials", {
        color = navigationSelected, font = GameFontHighlightSmall, height = 22, gap = 4,
        action = function()
            Journal.db.expanded[guide.id .. ":prep"] = true
            Journal.db.expanded[guide.id .. ":materials"] = true
            render("materials")
        end,
    })
    if not questSet then
        local text = showMyGear(guide) and "No questline for your classes here." or "Choose the class doing these quests."
        line(body, text, { indent = 10, color = muted, wrap = true })
        return
    end
    local questsKey = guide.id .. ":quests"
    local stages = Journal.QuestChecklist(guide, questSet)
    local class = questSet.class
    local sets = Journal.QuestRouteSets(questSet)
    for stageIndex, stage in ipairs(guide.stages) do
        local stageChecks = stages[stageIndex]
        local key = "quests:" .. stageIndex
        local title = stageIndex .. ". " .. stage.title .. "  |cffb4a691/ " .. stage.slots .. "|r"
        if stage.reminder then title = title .. "\n|cffb4a691" .. stage.reminder .. "|r" end
        subsection(title, questsKey .. ":" .. stageIndex, checklistOptions(guide, stageChecks, class, {
            key = key, color = remindersStyle.text, band = true, indent = 8, height = 32, gap = 4,
            font = GameFontHighlightSmall, wrap = true,
        }), function()
            for questIndex, quest in ipairs(stage.quests) do
                local entry = stageChecks.children[questIndex]
                local narrow = rowContentWidth(body) < 250
                local titleText = quest.title .. (quest.skipRecommended and (narrow and " [Skip]" or skipTag) or "")
                titleText = titleText .. (narrow and "\n" or "  /  ") .. "|cffb4a691" .. quest.where .. "|r"
                line(body, titleText, checklistOptions(guide, entry, class, {
                    key = entry.key, height = 25, indent = 12, color = cream, font = GameFontHighlightSmall, wrap = true,
                }))
                if quest.skipRecommended then
                    line(body, skipTip, { indent = 25, height = 20, color = green, font = GameFontHighlightSmall, wrap = true })
                end
                local noteOptions = { indent = 25, height = 20, color = muted, font = GameFontHighlightSmall, wrap = true, gap = 5 }
                if quest.title == valthalakQuestTitle then
                    noteOptions.right = "Test popup"
                    noteOptions.rightWidth = 80
                    noteOptions.rightColor = remindersStyle.text
                    noteOptions.rightAction = showValthalakReminder
                end
                line(body, Journal.QuestNote(quest, sets), noteOptions)
                drawRelatedGuide(guide, quest)
                for _, item in ipairs(entry.gear) do
                    gearRow(guide, item, { indent = 25, showReward = true })
                end
            end
        end)
    end
end

openGuide = function(guide, target, expand)
    showingHome = false
    Journal.db.guide = guide.id
    if guide.sets and target and target:sub(1, 5) == "item:" then
        Journal.db.prepByDungeon = false
    end
    if expand then
        for _, key in ipairs(expand) do Journal.db.expanded[guide.id .. ":" .. key] = true end
    end
    if search:GetText() ~= "" then search:SetText("") end
    search:ClearFocus()
    render(target or "guide")
end

local categoryDescriptions = {
    ["Quests & Unlocks"] = "Quest chains and rewards.",
    ["Fishing"] = "Fishing spots and catches.",
    ["Professions"] = "Class requirements and attunements.",
    ["Crafting & Gathering"] = "Recipes and material routes.",
    ["Gold"] = "Gold farms and tips.",
    ["Farms & Drops"] = "Loot sources and checklists.",
    ["Vendors & Currencies"] = "Merchants and currency sources.",
}

local function homeEntry(category, guide)
    local headingColor = guide and "|cffffdf9e" or "|cffd9bfb3"
    local text = headingColor .. category .. "|r\n|cffece3d3" .. (categoryDescriptions[category] or "") .. "|r"
    if not guide then return text end
    return text, function()
        local expanded = Journal.db.expanded
        local seriesKey = "series:" .. guide.category .. ":" .. guide.series
        expanded["category:" .. guide.category] = true
        expanded[seriesKey] = true
        if guide.expansion then expanded[seriesKey .. ":" .. guide.expansion] = true end
        openGuide(guide)
    end
end

local function drawHome(available)
    local byCategory = {}
    for _, entry in ipairs(available) do
        local guide = entry.guide
        if not byCategory[guide.category] or Journal.db.guide == guide.id then
            byCategory[guide.category] = guide
        end
    end

    local width = body.content:GetWidth()
    local columns = width >= 460 and 2 or 1
    local bookWidth = max(1, min(columns == 2 and 205 or 135, width - 24))
    local bookHeight = bookWidth * 395 / 464
    coverBook:SetSize(bookWidth, bookHeight)
    body.height = bookHeight + 20
    coverRule:ClearAllPoints()
    coverRule:SetPoint("TOPLEFT", 12, -body.height)
    coverRule:SetPoint("TOPRIGHT", -12, -body.height)
    body.offsets.home = 0
    line(body, "Guide Index", { large = true, color = gold, height = 29, indent = 14 })
    for index = 1, #Journal.categories, columns do
        local category = Journal.categories[index]
        local text, action = homeEntry(category, byCategory[category])
        local options = { height = 33, indent = 14, wrap = true, gap = 4, action = action }
        local second = columns == 2 and Journal.categories[index + 1]
        if second then
            options.right, options.rightAction = homeEntry(second, byCategory[second])
            options.rightBeside = floor(width / 2)
            options.rightWidth = width - options.rightBeside - 8
            options.rightLeft = true
        end
        line(body, text, options)
    end
    local tracker = byCategory["Guide Index"]
    if tracker then
        line(body, tracker.title, { color = gold, wrap = true, indent = 14,
            action = function() openGuide(tracker) end })
    end
    body.height = max(body.height + 42, body.scroll:GetHeight())
    homeCover:Show()
end

local function drawSearch(available, query, classes)
    local count = 0
    local related = {}
    local _, currentClass = UnitClass("player")
    local function result(guide, caption, details, searchText, target, expand, ownDetails)
        local function matches(text)
            return text:lower():find(query, 1, true)
        end
        if not matches(caption) and not matches(ownDetails or details) then
            local plain = searchText:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("%s+", " ")
            local first, last = matches(plain)
            if not first then return end
            local before = plain:sub(1, first - 1)
            local after = plain:sub(last + 1)
            if #before > 52 then before = "... " .. before:sub(-52):gsub("^%S*%s", "") end
            if #after > 72 then after = after:sub(1, 72):gsub("%s%S*$", "") .. "..." end
            details = details .. "\n" .. before .. plain:sub(first, last) .. after
        end
        count = count + 1
        local text = caption .. "\n|cffb4a691" .. details .. "|r"
        local options = { height = 40, wrap = true, color = gold,
            action = function() openGuide(guide, target, expand) end }
        if matches(caption) then
            line(body, text, options)
        else
            related[#related + 1] = { text, options }
        end
    end
    line(body, "Search results", { large = true, color = gold, height = 33 })
    for _, entry in ipairs(available) do
        local guide = entry.guide
        local reminder = guide.reminder
        if reminder then
            local location = reminder.where
            if reminder.coordinates then location = location .. " / " .. reminder.coordinates end
            result(guide, guide.title, location,
                reminder.note .. " " .. (reminder.turnIn or "") .. " " .. guide.series .. " " .. (guide.expansion or ""),
                "quests", { "quests" })
        elseif guide.referenceSections then
            result(guide, guide.title, guide.category, "", "guide")
            for _, group in ipairs(entry.farmGroups or {}) do
                local key = "drops:" .. group.id
                result(guide, group.title, guide.title, group.note, key, { key })
                for _, item in ipairs(group.items) do
                    if not Journal.db.missingOnly or not Journal.Attuned(item.id) then
                        result(guide, item.name, group.title, item.faction or "", "item:" .. item.id, { key })
                    end
                end
            end
            for index, section in ipairs(guide.referenceSections) do
                result(guide, section.title, guide.title, section.note, "reference:" .. index)
                for _, map in ipairs(section.maps or {}) do
                    local key = "map:" .. map.file
                    result(guide, map.title, guide.title .. " / " .. section.title, "", key, { key })
                end
            end
        elseif guide.goldFarm then
            local farm = guide.goldFarm
            result(guide, guide.title, guide.category, farm.before .. " " .. farm.routeIntro, "guide")
            for index, route in ipairs(farm.routes) do
                result(guide, route.title, guide.title, route.note, "naxx-route" .. index)
            end
            for index, entry in ipairs(farm.preferred) do
                result(guide, entry.title, guide.title, entry.note, "naxx-preferred" .. index)
            end
            for _, specs in ipairs({ farm.specs, farm.poorSpecs }) do
                for _, row in ipairs(specs) do
                    result(guide, Journal.ClassName(row.class), guide.title, row.spec, "naxx-spec:" .. row.class)
                end
            end
        elseif guide.fishing then
            local fishing = guide.fishing
            result(guide, guide.title, guide.category, fishing.note, "fishing")
            for _, section in ipairs(fishing.sections) do
                local key = "fish:" .. section.id
                local expand = { key }
                result(guide, section.title, guide.title, section.note or "", key, expand)
                for _, record in ipairs(section.entries) do
                    local farm = record.farm
                    local prefix = "fish:" .. record.id
                    result(guide, record.title, section.title .. " / " .. farm.where, farm.source or "", prefix, expand)
                    for _, macro in ipairs(farm.macros or {}) do
                        result(guide, macro.title, record.title, table.concat(farm.repeatNotes or {}, " "),
                            prefix .. ":" .. macro.title, expand)
                    end
                    for _, group in ipairs(Journal.VisibleFarmGroups(farm, classes)) do
                        for _, item in ipairs(group.items) do
                            if not Journal.db.missingOnly or not Journal.Attuned(item.id) then
                                local note = (item.note or "") .. " " .. (group.note or "")
                                result(guide, item.name, record.title .. " / " .. group.title, note, prefix .. ":" .. item.id, expand)
                            end
                        end
                    end
                end
            end
        elseif guide.materialFarm then
            local farm = guide.materialFarm
            result(guide, guide.title, guide.category .. " / " .. guide.series, farm.note, "material-farm")
            for _, section in ipairs(farm.sections) do
                local key = "material:" .. section.id
                result(guide, section.title, guide.title, section.note, key, { key })
                for _, item in ipairs(section.items) do
                    local itemKey = "material:" .. item.id
                    result(guide, item.name, section.title, item.note, itemKey, { key, itemKey })
                end
            end
        elseif guide.farm then
            local farm = guide.farm
            local title = guide.series == guide.title and guide.title or guide.series .. " / " .. guide.title
            result(guide, title, guide.category .. " / " .. farm.where,
                farm.source .. (farm.currency and " " .. farm.currency.name or ""), "prep", { "prep" })
            for _, scale in ipairs(farm.scales or {}) do
                result(guide, scale.name, title, scale.egg .. "'s Egg " .. scale.coords,
                    "scale:" .. scale.id, { "prep" }, "")
            end
            for _, group in ipairs(entry.farmGroups) do
                local expand = { "prep", "drops:" .. group.id }
                local tokenProgress, visibleTokens, firstSource = {}, {}, {}
                if farm.manualChecklist then
                    for _, item in ipairs(group.items) do
                        local progress = Journal.TokenRewardProgress(item, classes, currentClass, not Journal.db.missingOnly)
                        if not Journal.db.missingOnly or progress.needed + progress.unknown > 0 then
                            tokenProgress[item.id] = progress
                            visibleTokens[#visibleTokens + 1] = item
                        end
                    end
                    if farm.byBoss then
                        for _, source in ipairs(Journal.RaidTokenSources(visibleTokens)) do
                            local key = raidTokenSourceKey(group, source)
                            result(guide, source.title, guide.series .. " / " .. group.title, "",
                                key, { expand[1], expand[2], key })
                            for _, item in ipairs(source.items) do
                                firstSource[item.id] = firstSource[item.id] or key
                            end
                        end
                    end
                end
                if group.note and (not farm.manualChecklist or not Journal.db.missingOnly or #visibleTokens > 0) then
                    result(guide, group.title, guide.series, group.note, "drops:" .. group.id, expand, "")
                end
                for _, item in ipairs(farm.manualChecklist and visibleTokens or group.items) do
                    if farm.manualChecklist then
                        local bossKey = firstSource[item.id]
                        local prefix = bossKey and (bossKey .. ":") or ""
                        local key = prefix .. "item:" .. item.id
                        local open = { expand[1], expand[2], bossKey or key }
                        local progress = tokenProgress[item.id]
                        local tokenTarget = not bossKey and key or nil
                        for _, turnIn in ipairs(progress.turnIns) do
                            for _, row in ipairs(turnIn) do
                                local reward = row.reward
                                local target = prefix .. "token-reward:" .. item.id .. ":" .. reward.id
                                tokenTarget = tokenTarget or target
                                if reward.name:lower():find(query, 1, true) then
                                    result(guide, reward.name, group.title .. " / " .. item.name, "", target, open)
                                end
                            end
                        end
                        if tokenTarget then
                            result(guide, item.name, guide.series .. " / " .. group.title, item.note or "", tokenTarget, open)
                        end
                    elseif not Journal.db.missingOnly or not farmItemComplete(item, classes, currentClass) then
                        local name = item.rewardName and item.name .. " / " .. item.rewardName or item.name
                        local details = (item.note or "") .. " " .. (item.vendor or "") .. " " .. (item.faction or "")
                        result(guide, name, guide.series .. " / " .. group.title, details, "item:" .. item.id, expand,
                            group.note and "" or group.title)
                    end
                end
            end
        else
            result(guide, guide.title, guide.category .. " / " .. guide.series, "", "guide")
        end
        for _, set in ipairs(entry.sets or {}) do
            for _, item in ipairs(set.pieces) do
                local sources, locations = {}, {}
                for _, source in ipairs(item.sources) do
                    sources[#sources + 1] = table.concat(source, " / ")
                    local dungeon = guide.bossLocations and guide.bossLocations[source[1]]
                    if dungeon and dungeon[source[2]] then locations[#locations + 1] = dungeon[source[2]] end
                end
                if not Journal.db.missingOnly or not Journal.Attuned(item.reward) then
                    result(guide, item.name .. " / " .. item.rewardName,
                        guide.title .. " / " .. set.title .. " / " .. table.concat(sources, ", "),
                        guide.stages[item.stage].title .. " " .. table.concat(locations, " "),
                        "item:" .. item.id, { "prep" })
                end
            end
        end
        local questSets = guide.sets and Journal.QuestRouteSets(Journal.QuestingSet(guide, entry.ownSets)) or {}
        for i, stage in ipairs(guide.stages or {}) do
            local stageKey = "quests:" .. i
            local expand = { "quests", stageKey }
            if stage.reminder then
                result(guide, stage.title, guide.title .. " / " .. stage.slots, stage.reminder, stageKey, expand)
            end
            for j, quest in ipairs(stage.quests) do
                local key = "quest:" .. i .. ":" .. j
                local caption = quest.title .. (quest.skipRecommended and skipTag or "")
                local details = Journal.QuestNote(quest, questSets) .. (quest.skipRecommended and " " .. skipTip or "")
                result(guide, caption, guide.title .. " / " .. quest.where, details, key, expand)
            end
        end
        for _, material in ipairs(guide.materials or {}) do
            local details = guide.title .. " / " .. material.source
            if material.questOnly then
                for j, quest in ipairs(guide.stages[material.stage].quests) do
                    if quest.title == material.quest then
                        local key = "quest:" .. material.stage .. ":" .. j
                        result(guide, material.name, details, quest.title, key, { "quests", "quests:" .. material.stage })
                        break
                    end
                end
            else
                result(guide, material.name, details, "", "material:" .. material.id,
                    { "prep", "materials" })
            end
        end
    end
    if #related > 0 and count > #related then
        line(body, "Also mentioned in", { color = muted, height = 25 })
    end
    for _, row in ipairs(related) do line(body, row[1], row[2]) end
    if count == 0 then line(body, "No matches for the selected classes.", { color = muted }) end
end

render = function(target)
    if not ready or not window:IsShown() then return end
    shownBalances, shownBankBalances = nil, nil
    local db = Journal.db
    local previousBody, previousSidebar = body.scroll:GetVerticalScroll(), sidebar.scroll:GetVerticalScroll()
    local classes, available = Journal.SelectedClasses(), {}
    local current, firstTierGuide, filteredTierGuide
    for _, guide in ipairs(Journal.guides) do
        local sets = guide.sets and Journal.VisibleSets(guide, classes)
        if guide.reminder or guide.farm or guide.fishing or guide.materialFarm or guide.goldFarm or guide.referenceSections
            or (sets and #sets > 0) then
            local ownSets = showMyGear(guide) and Journal.OwnQuestSets(guide) or nil
            if ownSets then
                sets = {}
                for _, set in ipairs(ownSets) do
                    if classes[set.class] then sets[#sets + 1] = set end
                end
            end
            local entry = { guide = guide, sets = sets, ownSets = ownSets }
            if guide.farm then entry.farmGroups = Journal.VisibleFarmGroups(guide.farm, classes) end
            available[#available + 1] = entry
            if db.guide == guide.id then current = entry end
            if guide.sets and not firstTierGuide then firstTierGuide = entry end
        elseif guide.sets and db.guide == guide.id then
            filteredTierGuide = true
        end
    end
    current = current or (filteredTierGuide and firstTierGuide) or available[1]
    local guide = current and current.guide
    local ownSets = current and current.ownSets
    local questSet = guide and guide.sets and Journal.QuestingSet(guide, ownSets)
    if guide then db.guide = guide.id end
    local query = search:GetText():lower():match("^%s*(.-)%s*$")
    local home = showingHome and (query == "" or db.focus)
    local path = guide and (guide.category .. " / " .. (guide.series ~= guide.title and guide.series .. " / " or "")
        .. (guide.expansion and guide.expansion .. " / " or "") .. guide.title) or ""
    breadcrumb:SetText(home and "Home" or (db.focus and (guide and guide.title or "Journal") or path))
    if ownSets then
        local names = {}
        for _, class in ipairs(Journal.PlayerClasses()) do names[#names + 1] = Journal.ClassName(class) end
        footer:SetText(table.concat(names, " + "))
    else
        footer:SetText(db.focus and filterText(classes) or ("Account-wide progress  |  " .. filterText(classes)))
    end
    scope:SetText(db.scope == "account" and "Account" or "Character")
    scope:SetAlpha(db.activeFilter == "scope" and 1 or 0.65)
    filter:SetAlpha(db.activeFilter == "classes" and 1 or 0.65)
    missingOnly:SetText(db.missingOnly and "Show: Missing" or "Show: All")
    setShown(missingOnly, not db.focus or (guide and (guide.sets or guide.farm or guide.fishing)))
    focus:SetText(db.focus and "Expand" or "Focus")
    pin:SetText(guide and db.pins[guide.id] and "Unpin" or "Pin")
    setShown(pin, not home and guide ~= nil and not db.focus)
    setShown(collapseAll, not home)
    if home then homeButton:Disable() else homeButton:Enable() end
    local hasMyGear = not home and guide and guide.series == "Tier 0.5"
        and db.activeFilter == "scope" and db.scope == "character"
    myGear:SetText(db.myGearOnly and "My Gear: On" or "My Gear: Off")
    setShown(myGear, hasMyGear)
    footer:SetWidth(max(1, window:GetWidth() - (hasMyGear and 292 or 191)))

    if not db.focus then
        begin(sidebar)
        drawSidebar(available, not home and guide or nil)
        finish(sidebar, previousSidebar)
    end
    begin(body)
    body.tierPreview = query == "" and not home and guide and guide.series == "Tier 0.5"
    homeCover:Hide()
    if query ~= "" and not db.focus then
        drawSearch(available, query, classes)
    elseif home then
        drawHome(available)
    elseif guide then
        local previous = guideHistory[#guideHistory]
        if previous and previous.destination == guide then
            line(body, "<  Back to " .. previous.source.title, { color = navigationSelected, height = 23,
                wrap = true, key = "back", action = function()
                    table.remove(guideHistory)
                    local prefix = previous.source.id .. ":"
                    for key in pairs(db.expanded) do
                        if key:sub(1, #prefix) == prefix then db.expanded[key] = nil end
                    end
                    for key, value in pairs(previous.expanded) do db.expanded[key] = value end
                    openGuide(previous.source)
                    body.scroll:SetVerticalScroll(min(body.scroll:GetVerticalScrollRange(), previous.scroll))
                end })
        end
        line(body, guide.title, { key = "guide", large = true, color = gold, height = 31 })
        if guide.reminder then
            drawSection(guide, "quests", guide.reminder.heading or "Quest Tips", remindersStyle, function()
                drawQuestReminder(guide.reminder)
            end)
        elseif guide.referenceSections then
            if current.farmGroups then drawOutlandGear(guide, current.farmGroups) end
            for index, section in ipairs(guide.referenceSections) do
                local title = section.title
                if section.currencyId then
                    local balance = trackCurrencyBalances({ [section.currencyId] = true })[section.currencyId]
                    title = title .. "  ·  Have " .. balanceText(balance)
                end
                line(body, title, { key = "reference:" .. index, color = dungeonText,
                    tint = dungeonHeader, wrap = true })
                line(body, section.note, { indent = 10, wrap = true, gap = 8 })
                for _, map in ipairs(section.maps or {}) do
                    local key = "map:" .. map.file
                    if heading(body, map.title, guide.id .. ":" .. key, {
                        key = key, color = navigationSelected, indent = 10, wrap = true,
                    }) then
                        local width = min(800, max(1, rowContentWidth(body) - 20))
                        line(body, "", { height = width * map.height / 800, gap = 8 })
                        local row = body.rows[body.next]
                        if not row.guideMap then
                            row.guideMap = row:CreateTexture(nil, "ARTWORK")
                            row.guideMap:SetPoint("TOPLEFT", 10, 0)
                        end
                        row.guideMap:SetSize(width, width * map.height / 800)
                        row.guideMap:SetTexture("Interface\\AddOns\\SynastriaGuide\\Art\\" .. map.file)
                        row.guideMap:SetTexCoord(0, 800 / 1024, 0, map.height / 1024)
                        row.guideMap:Show()
                    end
                end
            end
        elseif guide.goldFarm then
            drawGoldFarm(guide)
        elseif guide.fishing then
            drawSection(guide, "fishing", "Fishing Guide", farmStyle, function()
                drawFishing(guide, classes)
            end)
        elseif guide.materialFarm then
            drawSection(guide, "material-farm", "Farming Routes", farmStyle, function()
                drawMaterialFarm(guide)
            end)
        elseif guide.farm then
            local headingText = guide.farm.currencyOverview and "Currency Guide" or (guide.farm.currency and "Farming" or "Rewards")
            drawSection(guide, "prep", headingText, farmStyle, function()
                drawFarmingGuide(guide, current.farmGroups, classes)
            end)
        else
            drawSection(guide, "prep", "Preparation", preparationStyle, function()
                drawPreparation(guide, current.sets)
            end)
            drawSection(guide, "quests", "Quest Reminders", remindersStyle, function()
                drawQuests(guide, questSet)
            end, questSet)
        end
    else
        line(body, "No eligible guides for this selection.", { color = muted })
    end
    finish(body, previousBody, target and (body.offsets[target] or 0))
end

local function savedLayout()
    local db = Journal.db
    local key = db.focus and "focus" or "journal"
    db.windowLayout[key] = db.windowLayout[key] or {}
    return db.windowLayout[key]
end

rememberPosition = function()
    local layout = savedLayout()
    local left, top = window:GetLeft(), window:GetTop()
    if left and top then
        layout.left = left / UIParent:GetWidth()
        layout.top = top / UIParent:GetHeight()
    end
end

local function layoutWindow(width)
    local db = Journal.db
    layoutWidth, layoutHeight = width, window:GetHeight()
    local sideWidth = min(212, floor(width * 0.26))
    local bodyLeft = db.focus and 9 or sideWidth + 18
    local toolbarTop = db.focus and 45 or 83
    local secondRow = db.focus and width < 300
    local top = toolbarTop + (secondRow and 49 or 25)
    header:SetPoint("TOPRIGHT", db.focus and -108 or -185, -8)
    setShown(titlePlate, not db.focus)
    title:SetFontObject(db.focus and GameFontNormal or GameFontNormalLarge)
    breadcrumb:SetWidth(max(40, width - (db.focus and 128 or 205)))
    sidebar.border:ClearAllPoints()
    sidebar.border:SetPoint("TOPLEFT", 12, -top)
    sidebar.border:SetPoint("BOTTOMLEFT", 12, 25)
    sidebar.border:SetWidth(sideWidth)
    sidebar.content:SetWidth(sideWidth - 36)
    body.border:ClearAllPoints()
    body.border:SetPoint("TOPLEFT", bodyLeft, -top)
    body.border:SetPoint("BOTTOMRIGHT", -12, 25)
    body.content:SetWidth(width - bodyLeft - 48)
    scope:ClearAllPoints()
    if db.focus then
        scope:SetPoint("TOPLEFT", 12, -toolbarTop)
        scope:SetWidth(70)
        scope:SetNormalFontObject(GameFontHighlightSmall)
        scope:SetHighlightFontObject(GameFontNormalSmall)
        filter:SetWidth(61)
        filter:SetNormalFontObject(GameFontHighlightSmall)
        filter:SetHighlightFontObject(GameFontNormalSmall)
    else
        scope:SetPoint("TOPLEFT", 17, -55)
        scope:SetWidth(91)
        scope:SetNormalFontObject(GameFontNormal)
        scope:SetHighlightFontObject(GameFontNormal)
        filter:SetWidth(91)
        filter:SetNormalFontObject(GameFontNormal)
        filter:SetHighlightFontObject(GameFontNormal)
    end
    missingOnly:ClearAllPoints()
    missingOnly:SetPoint("TOPRIGHT", -15, -toolbarTop - (secondRow and 24 or 0))
    for _, control in ipairs({ sidebar.border, searchLabel, search, clearSearch }) do
        setShown(control, not db.focus)
    end
end

resize = function()
    local screenWidth, screenHeight = UIParent:GetWidth(), UIParent:GetHeight()
    local compact = Journal.db.focus
    local defaultWidth = compact and min(360, screenWidth * 0.37) or min(1080, screenWidth * 0.76)
    local defaultHeight = compact and min(340, screenHeight * 0.56) or min(760, screenHeight * 0.68)
    local minWidth = min(defaultWidth, compact and 340 or max(500, defaultWidth * 0.76))
    local minHeight = min(defaultHeight, compact and 200 or max(325, defaultHeight * 0.73))
    local maxWidth = min(screenWidth * 0.96, defaultWidth * (compact and 1.50 or 1.28))
    local maxHeight = min(screenHeight * 0.94, defaultHeight * (compact and 1.55 or 1.30))
    local layout = savedLayout()
    local width = min(maxWidth, max(minWidth, layout.width or defaultWidth))
    local height = min(maxHeight, max(minHeight, layout.height or defaultHeight))
    window:SetMinResize(minWidth, minHeight)
    window:SetMaxResize(maxWidth, maxHeight)
    window:SetSize(width, height)
    window:ClearAllPoints()
    if layout.left and layout.top then
        local left = min(screenWidth - width, max(0, layout.left * screenWidth))
        local top = min(screenHeight, max(height, layout.top * screenHeight))
        window:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top)
    elseif compact then
        window:SetPoint("RIGHT", UIParent, "RIGHT", -16, 0)
    else
        window:SetPoint("CENTER")
    end
    layoutWindow(width)
end

local function stopSizing()
    if not sizing then return end
    window:StopMovingOrSizing()
    sizing = false
    local layout = savedLayout()
    layout.width, layout.height = window:GetWidth(), window:GetHeight()
    rememberPosition()
    resize()
    render()
end

grip:SetScript("OnMouseDown", function(_, pressed)
    if pressed ~= "LeftButton" then return end
    CloseDropDownMenus()
    sizing, sizingElapsed = true, 0
    window:StartSizing("BOTTOMRIGHT")
end)
grip:SetScript("OnMouseUp", stopSizing)

focus:SetScript("OnClick", function()
    Journal.db.focus = not Journal.db.focus
    keepFocusOpen = Journal.db.focus
    updateEscapeBehavior()
    search:ClearFocus()
    CloseDropDownMenus()
    resize()
    render()
end)
collapseAll:SetScript("OnClick", function()
    wipe(Journal.db.expanded)
    for _, guide in ipairs(Journal.guides) do
        if guide.series == "Quest Help" or (guide.reminder and guide.reminder.defaultOpen) then
            Journal.db.expanded[guide.id .. ":quests"] = false
        end
    end
    render("guide")
end)
homeButton:SetScript("OnClick", function()
    showingHome = true
    if search:GetText() ~= "" then search:SetText("") end
    search:ClearFocus()
    render("home")
end)
myGear:SetScript("OnClick", function()
    Journal.db.myGearOnly = not Journal.db.myGearOnly
    CloseDropDownMenus()
    local scroll = body.scroll:GetVerticalScroll()
    for _, key in ipairs({ "quests", "materials", "prep-view", "prep" }) do
        if body.offsets[key] and scroll >= body.offsets[key] then
            render(key)
            return
        end
    end
    render()
end)
pin:SetScript("OnClick", function()
    local db = Journal.db
    db.pins[db.guide] = not db.pins[db.guide] or nil
    render()
end)
scope:SetScript("OnClick", function()
    local db = Journal.db
    if db.activeFilter == "scope" then
        db.scope = db.scope == "account" and "character" or "account"
    end
    db.activeFilter = "scope"
    CloseDropDownMenus()
    render("guide")
end)
filter:SetScript("OnClick", function()
    local db = Journal.db
    if db.activeFilter ~= "classes" and next(db.selectedClasses) then
        db.activeFilter = "classes"
        render("guide")
    end
    ToggleDropDownMenu(1, nil, menu, filter, 0, 0)
end)
missingOnly:SetScript("OnClick", function()
    Journal.db.missingOnly = not Journal.db.missingOnly or nil
    render()
end)
search:SetScript("OnTextChanged", function() render("guide") end)
search:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
search:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
clearSearch:SetScript("OnClick", function()
    search:SetText("")
    search:ClearFocus()
end)

local minimap = CreateFrame("Button", "SynastriaGuideMinimapButton", Minimap)
minimap:SetSize(31, 31)
minimap:SetFrameLevel(Minimap:GetFrameLevel() + 12)
minimap:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
local icon = minimap:CreateTexture(nil, "BACKGROUND")
icon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
icon:SetSize(20, 20)
icon:SetPoint("CENTER", 0, 1)
local ring = minimap:CreateTexture(nil, "OVERLAY")
ring:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
ring:SetSize(53, 53)
ring:SetPoint("TOPLEFT", 0, 0)
minimap:Hide()

local function positionMinimap(angle)
    local radius = min(Minimap:GetWidth(), Minimap:GetHeight()) / 2 + 4
    minimap:ClearAllPoints()
    minimap:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radius, math.sin(angle) * radius)
end

local function toggleWindow()
    if window:IsShown() then closeWindow() else window:Show() end
end

minimap:RegisterForDrag("LeftButton")
minimap:SetScript("OnClick", toggleWindow)
minimap:SetScript("OnDragStart", function(self)
    self:SetScript("OnUpdate", function()
        local scale = Minimap:GetEffectiveScale()
        local x, y = GetCursorPosition()
        local cx, cy = Minimap:GetCenter()
        local angle = math.atan2(y / scale - cy, x / scale - cx)
        Journal.db.minimapAngle = angle
        positionMinimap(angle)
    end)
end)
minimap:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
minimap:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine("Op's Farming Compendium")
    GameTooltip:AddLine("Click to open   /sguide", 0.9, 0.9, 0.9)
    GameTooltip:Show()
end)
minimap:SetScript("OnLeave", function() GameTooltip:Hide() end)

local elapsed = 0
window:SetScript("OnUpdate", function(_, delta)
    if sizing then
        sizingElapsed = sizingElapsed + delta
        if sizingElapsed >= 0.08 then
            sizingElapsed = 0
            if window:GetWidth() ~= layoutWidth or window:GetHeight() ~= layoutHeight then
                layoutWindow(window:GetWidth())
                render()
            end
        end
        return
    end
    elapsed = elapsed + delta
    if elapsed < 2 then return end
    elapsed = 0
    local state = Journal.PlayerClasses()
    local seenFarmRewards = {}
    local function trackFarmReward(id)
        if seenFarmRewards[id] then return end
        seenFarmRewards[id] = true
        state[#state + 1] = tostring(Journal.Attuned(id))
    end
    for _, guide in ipairs(Journal.guides) do
        if guide.fishing and (guide.id == Journal.db.guide or search:GetText() ~= "") then
            for _, section in ipairs(guide.fishing.sections) do
                for _, entry in ipairs(section.entries) do
                    for _, group in ipairs(entry.farm.groups) do
                        for _, item in ipairs(group.items) do trackFarmReward(item.id) end
                    end
                end
            end
        end
        if guide.farm and (not guide.farm.manualChecklist or guide.id == Journal.db.guide or search:GetText() ~= "") then
            for _, group in ipairs(guide.farm.groups) do
                for _, item in ipairs(group.items) do
                    if item.turnIns then
                        for _, turnIn in ipairs(item.turnIns) do
                            for _, reward in ipairs(turnIn.items) do trackFarmReward(reward.id) end
                        end
                    else
                        trackFarmReward(item.reward or item.id)
                    end
                end
            end
        end
        for _, set in ipairs(guide.sets or {}) do
            for _, item in ipairs(set.pieces) do
                state[#state + 1] = tostring(Journal.Attuned(item.reward))
            end
        end
        for _, material in ipairs(guide.materials or {}) do
            local bags, bank = Journal.Counts(material)
            state[#state + 1] = bags .. ":" .. tostring(bank)
        end
    end
    local latest = table.concat(state, ",")
    if latest ~= snapshot or (shownBankBalances and balancesChanged(shownBankBalances, readBankBalances(shownBankBalances))) then
        snapshot = latest
        render()
    end
end)
window:SetScript("OnShow", function()
    if not openedThisSession then
        wipe(Journal.db.expanded)
        openedThisSession = true
        showingHome = true
    end
    keepFocusOpen = Journal.db.focus
    resize()
    render()
end)
window:SetScript("OnHide", function()
    stopSizing()
    CloseDropDownMenus()
    search:ClearFocus()
end)

local reminder = CreateFrame("Frame", "SynastriaGuideValthalakReminder", UIParent)
reminder:SetFrameStrata("FULLSCREEN_DIALOG")
reminder:SetSize(350, 59)
reminder:SetPoint("TOP", UIParent, "TOP", 0, -115)
backdrop(reminder)
reminder:SetBackdropBorderColor(unpack(preparationStyle.border))
reminder:EnableMouse(false)
local reminderTitle = label(reminder, "GameFontNormal")
reminderTitle:SetPoint("TOP", 0, -10)
reminderTitle:SetText(valthalakQuestTitle)
local reminderText = label(reminder, "GameFontHighlight")
reminderText:SetPoint("TOP", reminderTitle, "BOTTOM", 0, -7)
local valthalakReminderText = "Use Lord Valthalak's Amulet on his corpse."
reminderText:SetText(valthalakReminderText)
reminder:Hide()

local function valthalakQuestIndex()
    local questId = 8995
    local index = GetQuestLogIndexByID and GetQuestLogIndexByID(questId)
    if index and index > 0 then return index end
    for i = 1, GetNumQuestLogEntries() do
        local title, _, _, _, _, _, _, eighth, ninth = GetQuestLogTitle(i)
        if title == valthalakQuestTitle or eighth == questId or ninth == questId then return i end
    end
end

local function valthalakKillCredit(questIndex)
    for i = 1, (GetNumQuestLeaderBoards(questIndex) or 0) do
        local _, objectiveType, done = GetQuestLogLeaderBoard(i, questIndex)
        if objectiveType == "monster" then return done == true or done == 1 end
    end
end

local lastCorpse, lastKillNotice, hadKillCredit, reminderTime
local reminderDuration = 7
showValthalakReminder = function()
    reminderTime = reminderDuration
    reminder:Show()
end

local function remindForValthalakKill()
    local now = GetTime()
    if lastKillNotice and now - lastKillNotice < reminderDuration then return end
    lastKillNotice = now
    showValthalakReminder()
    DEFAULT_CHAT_FRAME:AddMessage("|cffffd100Op's Farming Compendium|r " .. valthalakReminderText)
end

local function checkValthalakQuestProgress()
    local questIndex = valthalakQuestIndex()
    local killCredit = questIndex and valthalakKillCredit(questIndex)
    if hadKillCredit == false and killCredit then remindForValthalakKill() end
    if not questIndex or killCredit ~= nil then hadKillCredit = killCredit end
end

local function checkValthalakCorpse(guid, name)
    if type(guid) ~= "string" or guid == lastCorpse then return end
    local isValthalak = name == "Lord Valthalak"
        or (guid:sub(1, 6) == "0xF130" and tonumber(guid:sub(7, 12), 16) == 16042)
    if isValthalak and valthalakQuestIndex() then
        lastCorpse = guid
        remindForValthalakKill()
    end
end
reminder:SetScript("OnUpdate", function(self, delta)
    reminderTime = reminderTime - delta
    if reminderTime <= 0 then self:Hide() end
end)

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("PLAYER_ENTERING_WORLD")
events:RegisterEvent("DISPLAY_SIZE_CHANGED")
events:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
events:RegisterEvent("QUEST_LOG_UPDATE")
events:RegisterEvent("PLAYER_TARGET_CHANGED")
events:RegisterEvent("UNIT_HEALTH")
events:RegisterEvent("CURRENCY_DISPLAY_UPDATE")
events:RegisterEvent("BAG_UPDATE")
events:SetScript("OnEvent", function(self, event, first, subEvent, _, _, _, destGUID, destName)
    if event == "COMBAT_LOG_EVENT_UNFILTERED" then
        -- 3.3.5 combat log: timestamp, subevent, source GUID/name/flags, destination GUID/name.
        if subEvent == "UNIT_DIED" or subEvent == "PARTY_KILL" then
            checkValthalakCorpse(destGUID, destName)
        end
    elseif event == "CURRENCY_DISPLAY_UPDATE" or event == "BAG_UPDATE" then
        if ready and window:IsShown() and shownBalances
            and (balancesChanged(shownBalances, readCurrencyBalances(shownBalances, shownBankBalances ~= nil))
                or (shownBankBalances and balancesChanged(shownBankBalances, readBankBalances(shownBankBalances)))) then
            render()
        end
    elseif event == "QUEST_LOG_UPDATE" then
        checkValthalakQuestProgress()
    elseif event == "PLAYER_TARGET_CHANGED" or (event == "UNIT_HEALTH" and first == "target") then
        if UnitIsDead("target") then
            checkValthalakCorpse(UnitGUID("target"), UnitName("target"))
        end
    elseif event == "ADDON_LOADED" and first == ADDON then
        Journal.Initialize()
        updateEscapeBehavior()
        UIDropDownMenu_Initialize(menu, filterMenu, "MENU")
        UIDropDownMenu_Initialize(questMenu, questClassMenu, "MENU")
        ready = true
        self:UnregisterEvent("ADDON_LOADED")
    elseif event == "PLAYER_LOGIN" then
        checkValthalakQuestProgress()
        positionMinimap(Journal.db.minimapAngle or 3.82)
        setShown(minimap, not Journal.db.hideMinimap)
    elseif event == "PLAYER_ENTERING_WORLD" and keepFocusOpen then
        -- Wait until the client has finished closing windows during the zone transition.
        self:SetScript("OnUpdate", function(frame)
            frame:SetScript("OnUpdate", nil)
            if keepFocusOpen and Journal.db.focus then window:Show() end
        end)
    elseif event == "DISPLAY_SIZE_CHANGED" and ready then
        if window:IsShown() then
            resize()
            render()
        end
        positionMinimap(Journal.db.minimapAngle or 3.82)
    end
end)

SLASH_SYNASTRIAGUIDE1 = "/sguide"
SLASH_SYNASTRIAGUIDE2 = "/sjournal"
SlashCmdList.SYNASTRIAGUIDE = function(message)
    local command = (message or ""):lower():match("^%s*(.-)%s*$")
    if command == "minimap" then
        Journal.db.hideMinimap = not Journal.db.hideMinimap or nil
        setShown(minimap, not Journal.db.hideMinimap)
    elseif command == "testpopup" then
        showValthalakReminder()
    else
        toggleWindow()
    end
end
