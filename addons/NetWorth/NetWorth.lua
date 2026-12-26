local ADDON = "NetWorth"
local current, tooltipOwner, attachTooltip, updateTooltip
local ahOpen = false
local auctionRefreshPending = false
local auctionSession = 0
local labels, hooked = {}, {}
local pending, registered = false, false
local bankOpen = false
local pricesDirty, metadataDirty = true, false
local inventoryDirty, bankDirty = true, true
local repriceRequested = false
local activeBag, activeBank
local batchAH
local unresolved = {}
local deadline = 0
local events = CreateFrame("Frame")
local refresh
-- One trailing-edge timer, only for useful work. No permanent ticker.
local function runQueued()
    local remaining = deadline - GetTime()
    if remaining > 0.01 then
        C_Timer.After(remaining, runQueued)
        return
    end
    pending = false
    refresh()
end
local function queue(delay)
    delay = delay or 0.08
    deadline = GetTime() + delay
    if pending then return end
    pending = true
    C_Timer.After(delay, runQueued)
end
local function visible(frame)
    return frame and frame:IsVisible()
end
local function viewing()
    return visible(activeBag) or (bankOpen and visible(activeBank))
end
local function queueVisible(delay)
    if viewing() then queue(delay) end
end
local function api()
    return Auctionator and Auctionator.API and Auctionator.API.v1
end
local function readable(v)
    return not issecretvalue or not issecretvalue(v)
end
-- Keep actual binding state and vendor value, not just the old total.
local requested = {}
local lastKnownVendor = {}
local function safe(v, kind)
    return readable(v) and type(v) == kind and v or nil
end
local function vendorPrice(link, id)
    local key = link or id
    local cached = lastKnownVendor[key]
    if cached ~= nil then return cached end
    local f = (C_Item and C_Item.GetItemInfo) or GetItemInfo
    if f then
        local ok, value = pcall(function() return select(11, f(link or id)) end)
        if ok and safe(value, "number") then
            lastKnownVendor[key] = value
            if id then unresolved[id] = nil end
            return value
        end
        if link and id and link ~= id then
            ok, value = pcall(function() return select(11, f(id)) end)
            if ok and safe(value, "number") then
                lastKnownVendor[key] = value
                unresolved[id] = nil
                return value
            end
        end
    end
    if id then unresolved[id] = true end
    local now = GetTime()
    if id and C_Item and C_Item.RequestLoadItemDataByID
        and (not requested[id] or now - requested[id] >= 5) then
        requested[id] = now
        pcall(C_Item.RequestLoadItemDataByID, id)
    end
    return lastKnownVendor[key] or lastKnownVendor[id]
end
local function snapshotItem(info, bag, slot, id, count, link, previous)
    local bound = info and info.isBound
    if not readable(bound) or type(bound) ~= "boolean" then
        bound = nil
        if ItemLocation and ItemLocation.CreateFromBagAndSlot and C_Item and C_Item.IsBound then
            local ok, value = pcall(function()
                return C_Item.IsBound(ItemLocation:CreateFromBagAndSlot(bag, slot))
            end)
            if ok and readable(value) and type(value) == "boolean" then bound = value end
        end
    end
    local same = previous and previous.itemID == id
        and (not link or not previous.hyperlink or link == previous.hyperlink)
    local vendor = vendorPrice(link, id)
    if vendor == nil and same then vendor = previous.vendor end
    return {itemID = id, hyperlink = link, stackCount = count, bag = bag, slot = slot,
        vendor = vendor, tradeable = bound == false,
        lastAH = same and bound == false and previous.lastAH or nil}
end
local function price(info)
    local vendor = info.vendor
    if vendor == nil then
        vendor = vendorPrice(info.hyperlink, info.itemID)
        info.vendor = vendor
    end
    local ah = 0
    local a = api()
    if info.tradeable == true then
        ah = info.lastAH or 0
        local function lookup(f, key)
            if not f or not key then return nil end
            local ok, value = pcall(f, ADDON, key)
            if ok and safe(value, "number") and value > 0 then return value end
        end
        if a then
            -- Share Auctionator results across stacks and snapshots within this batch.
            local key = info.hyperlink or info.itemID
            local value = batchAH and batchAH[key]
            if value == nil then
                value = lookup(a.GetAuctionPriceByItemLink, info.hyperlink)
                    or lookup(a.GetAuctionPriceByItemID, info.itemID) or false
                if batchAH then batchAH[key] = value end
            end
            if value then ah = value; info.lastAH = value end
        end
    end
    return math.max(vendor or 0, ah) * info.stackCount
end
local function revalue(items)
    local sum = 0
    for _, item in ipairs(items) do sum = sum + price(item) end
    return sum
end
-- A missing item price must not freeze the complete inventory. Retain the
-- previous slot only when the slot itself cannot be read, not when it is empty.
local function total(isBank, previousItems)
    local items, previous = {}, {}
    local readableBags = 0
    for _, item in ipairs(previousItems or {}) do
        if item.bag ~= nil and item.slot ~= nil then
            previous[item.bag] = previous[item.bag] or {}
            previous[item.bag][item.slot] = item
        end
        if item.vendor ~= nil then
            lastKnownVendor[item.hyperlink or item.itemID] = item.vendor
        end
    end
    local function get(f, bag, slot, kind)
        if not f then return nil end
        local ok, v = pcall(f, bag, slot)
        if ok then return safe(v, kind) end
    end
    local function addBag(bag)
        local old = previous[bag] or {}
        local ok, slots = pcall(C_Container.GetContainerNumSlots, bag)
        if not ok or not readable(slots) or type(slots) ~= "number" then
            for _, item in pairs(old) do items[#items + 1] = item end
            return
        end
        readableBags = readableBags + 1
        for slot = 1, slots do
            local okInfo, info = pcall(C_Container.GetContainerItemInfo, bag, slot)
            local unknown = not okInfo or not readable(info)
            if unknown then info = nil end
            local id = info and safe(info.itemID, "number")
                or get(C_Container.GetContainerItemID, bag, slot, "number")
            local link = info and safe(info.hyperlink, "string")
            if not link and (id or info or unknown) then
                link = get(C_Container.GetContainerItemLink, bag, slot, "string")
            end
            if not id and link then id = tonumber(link:match("item:(%d+)")) end
            if id then
                local count = info and safe(info.stackCount, "number")
                if (not count or count <= 0) and C_Item and C_Item.GetStackCount and ItemLocation then
                    local okCount, v = pcall(function()
                        return C_Item.GetStackCount(ItemLocation:CreateFromBagAndSlot(bag, slot))
                    end)
                    if okCount then count = safe(v, "number") end
                end
                if count and count > 0 then
                    items[#items + 1] = snapshotItem(info, bag, slot, id, count, link, old[slot])
                elseif old[slot] and old[slot].itemID == id then
                    items[#items + 1] = old[slot]
                end
            elseif (unknown or info) and old[slot] then
                items[#items + 1] = old[slot]
            end
        end
    end
    if isBank then
        local e = Enum and Enum.BagIndex
        if e and e.CharacterBankTab_1 then
            for bag = e.CharacterBankTab_1, e.CharacterBankTab_9 or (e.CharacterBankTab_1 + 8) do addBag(bag) end
        else
            addBag(BANK_CONTAINER or -1)
            local last = NUM_BAG_SLOTS or 4
            for bag = last + 1, last + (NUM_BANKBAGSLOTS or 7) do addBag(bag) end
        end
    else
        for bag = 0, NUM_BAG_SLOTS or 4 do addBag(bag) end
        local reagent = Enum and Enum.BagIndex and Enum.BagIndex.ReagentBag
        if reagent and reagent > (NUM_BAG_SLOTS or 4) then addBag(reagent) end
    end
    return revalue(items), items, readableBags > 0
end
-- Account-wide snapshots; missing values remain nil until observed.
local function character()
    if current then return current end
    local name, realm = UnitFullName("player")
    if not name then return nil end
    realm = realm and realm ~= "" and realm or GetRealmName()
    if not realm then return nil end
    NetWorthDB = NetWorthDB or {}
    NetWorthDB.characters = NetWorthDB.characters or {}
    local key = name .. "-" .. realm
    NetWorthDB.characters[key] = NetWorthDB.characters[key] or {}
    current = NetWorthDB.characters[key]
    -- Keep the legacy key to preserve existing snapshots; the second return is
    -- the surname on Forever, not the market realm.
    current.realm = GetRealmName() or ""
    current.displayName = name
    local first, surname = UnitName("player")
    if first and first ~= "" then
        current.displayName = first
        if surname and surname ~= "" then current.displayName = first .. " " .. surname end
    end
    current.faction = UnitFactionGroup("player")
    return current
end
local function save(field, value)
    local c = character()
    if c and type(value) == "number" and readable(value) then c[field] = value end
end
local function cash()
    save("cash", GetMoney())
end
-- Active commodity prices can be per unit; sold rows already contain the sale total.
-- Replace the snapshot on each server update; never accumulate sold rows twice.
local function auctionSnapshot()
    if not ahOpen or not C_AuctionHouse or not C_AuctionHouse.GetOwnedAuctions then return end
    local ok, auctions = pcall(C_AuctionHouse.GetOwnedAuctions)
    if not ok or not readable(auctions) or type(auctions) ~= "table" then return end
    local activeTotal, soldTotal = 0, 0
    local statuses = Enum and Enum.AuctionStatus
    local active = statuses and statuses.Active or 0
    local sold = statuses and statuses.Sold or 1
    local function positive(v)
        return readable(v) and type(v) == "number" and v > 0
    end
    for _, auction in ipairs(auctions) do
        if not readable(auction.status) or not readable(auction.buyoutAmount)
            or not readable(auction.bidAmount) or not readable(auction.quantity) then return end
        if auction.status == active or auction.status == sold then
            if not positive(auction.quantity) then return end
            local amount
            if auction.status == sold then
                amount = positive(auction.bidAmount) and auction.bidAmount or auction.buyoutAmount
            else
                amount = positive(auction.buyoutAmount) and auction.buyoutAmount or auction.bidAmount
            end
            if positive(amount) then
                local value = amount
                if auction.status == active then value = amount * auction.quantity end
                if auction.status == sold then soldTotal = soldTotal + value
                else activeTotal = activeTotal + value end
            end
        end
    end
    local c = character()
    if c then
        c.auctionsActive = activeTotal
        c.auctionsPending = soldTotal
        c.auctions = activeTotal + soldTotal
    end
    if tooltipOwner then updateTooltip() end
end
local function label(frame)
    if not labels[frame] then
        local overlay = CreateFrame("Frame", nil, frame)
        overlay:SetSize(240, 16)
        overlay:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 16, 7)
        overlay:SetFrameLevel(frame:GetFrameLevel() + 30)
        local text = overlay:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        text:SetPoint("LEFT", overlay, "LEFT", 0, 0)
        text:SetJustifyH("LEFT")
        text:SetTextColor(1, 1, 1)
        labels[frame] = text
    end
    return labels[frame]
end
local function watch(frame, isBank)
    if frame and not hooked[frame] then
        hooked[frame] = true
        frame:HookScript("OnShow", function()
            if isBank then bankDirty = true else inventoryDirty = true end
            queue()
        end)
        frame:HookScript("OnHide", function() queue() end)
        return true
    end
end
local function target()
    local combined = ContainerFrameCombinedBags
    watch(combined, false)
    local backpack
    for i = 1, (NUM_CONTAINER_FRAMES or 13) do
        local frame = _G["ContainerFrame" .. i]
        if frame then
            watch(frame, false)
            if frame:IsVisible() and frame:GetID() == 0 then backpack = frame end
        end
    end
    if visible(combined) then return combined end
    return backpack
end
local function register()
    local a = api()
    if not registered and a and a.RegisterForDBUpdate then
        registered = pcall(a.RegisterForDBUpdate, ADDON, function()
            pricesDirty = true
            -- Defer closed-window work to the next opening or AH close.
            queueVisible(0.35)
        end)
    end
end
local function bankTarget()
    local frame = BankFrame
    local panel = BankPanel or (frame and frame.BankPanel)
    watch(frame, true)
    watch(panel, true)
    if not bankOpen then return nil end
    if visible(frame) then return frame end
    if visible(panel) then return panel end
end
local function money(value)
    value = math.floor(value)
    return string.format("%d|TInterface\\MoneyFrame\\UI-GoldIcon:13:13:0:0|t %02d|TInterface\\MoneyFrame\\UI-SilverIcon:13:13:0:0|t %02d|TInterface\\MoneyFrame\\UI-CopperIcon:13:13:0:0|t", math.floor(value/10000), math.floor(value/100)%100, value%100)
end
-- Read the actual coin counter font, without changing the native frame.
local function moneyFont(frame, text)
    local function copy(button, align, owner)
        if not button or not button.GetFontString then return false end
        local source = button:GetFontString()
        if not source or not source.GetFont then return false end
        local file, size, flags = source:GetFont()
        if not file or not size then return false end
        text:SetFont(file, size, flags)
        local r, g, b, a = source:GetTextColor()
        text:SetTextColor(r, g, b, a)
        local x, y = source:GetShadowOffset()
        text:SetShadowOffset(x, y)
        text:SetShadowColor(source:GetShadowColor())
        -- Keep the left margin, but use the native digit row as the vertical reference.
        -- All coordinates are converted to the text parent's effective scale.
        if align then
            local overlay = text:GetParent()
            local left = overlay:GetLeft()
            local sourceLeft = source:GetLeft()
            local scale = overlay:GetEffectiveScale()
            local sourceScale = button:GetEffectiveScale()
            -- Mirror the native copper coin's right inset at our left edge.
            local name = owner and owner:GetName()
            local copper = owner and (owner.CopperButton or (name and _G[name .. "CopperButton"]))
            if copper then
                local icon = copper.GetNormalTexture and copper:GetNormalTexture()
                local edge = icon and icon:GetRight() or copper:GetRight()
                local coinScale = copper:GetEffectiveScale()
                local frameRight, frameLeft = frame:GetRight(), frame:GetLeft()
                local frameScale = frame:GetEffectiveScale()
                if edge and coinScale and frameRight and frameLeft and frameScale and scale and scale > 0 then
                    local inset = (frameRight * frameScale - edge * coinScale) / scale
                    if inset >= 0 and inset <= 48 then
                        left = frameLeft * frameScale / scale + inset
                    end
                end
            end
            if left and sourceLeft and scale and scale > 0 and sourceScale then
                local offset = left - sourceLeft * sourceScale / scale
                text:ClearAllPoints()
                text:SetPoint("LEFT", source, "LEFT", offset, 0)
            end
        end
        return true
    end
    local function scan(owner, depth, align)
        if not owner or depth > 5 then return false end
        local name = owner:GetName()
        local gold = owner.GoldButton or (name and _G[name .. "GoldButton"])
        if copy(gold, align, owner) then return true end
        if owner.GetChildren then
            for _, child in ipairs({owner:GetChildren()}) do
                if scan(child, depth + 1, align) then return true end
            end
        end
        return false
    end
    if scan(frame, 0, true) then return end
    local name = frame:GetName()
    if name and scan(_G[name .. "MoneyFrame"], 0, true) then return end
    if scan(ContainerFrameCombinedBags, 0, false) then return end
    if NumberFontNormal then text:SetFontObject(NumberFontNormal) end
end
local function worth(c)
    return (c.cash or 0) + (c.inventory or 0) + (c.bank or 0) + (c.auctions or 0)
end
local function formatSnapshot(value)
    return value == nil and "—" or money(value)
end
local tooltipFont
local lastTooltipSignature
local NetWorthTooltip = CreateFrame("GameTooltip", "NetWorthTooltip", UIParent, "GameTooltipTemplate")
local savedRightAnchors = {}
local function restoreRightAnchors()
    for fs, points in pairs(savedRightAnchors) do
        fs:ClearAllPoints()
        for _, point in ipairs(points) do fs:SetPoint(unpack(point)) end
    end
    savedRightAnchors = {}
end
local function alignRightColumn()
    local reference = _G.NetWorthTooltipTextRight2
    if not reference or not reference:GetRight() then return end
    local _, referenceY = reference:GetCenter()
    if not referenceY then return end
    for _, line in ipairs({3, 4, 5, 7, 8}) do
        local fs = _G["NetWorthTooltipTextRight" .. line]
        if fs and fs:IsShown() then
            local _, y = fs:GetCenter()
            local right = fs:GetRight()
            if y and right and math.abs(right - reference:GetRight()) > 0.01 then
                local points = {}
                for i = 1, fs:GetNumPoints() do points[i] = {fs:GetPoint(i)} end
                savedRightAnchors[fs] = points
                fs:ClearAllPoints()
                fs:SetPoint("RIGHT", reference, "RIGHT", 0, y - referenceY)
            end
        end
    end
end
local function styleTooltipLine(line, large, dim)
    for _, side in ipairs({"Left", "Right"}) do
        local fs = _G["NetWorthTooltipText" .. side .. line]
        if fs and side == "Right" then fs:SetJustifyH("RIGHT") end
        if fs and tooltipFont then
            local file, size, flags = tooltipFont:GetFont()
            if file and size then fs:SetFont(file, size + (large and 3 or (dim and -1 or 0)), flags) end
        end
    end
end
updateTooltip = function()
    if not tooltipOwner or not tooltipOwner:IsVisible() then return end
    local c = character()
    if not c then return end
    local others, count = 0, 0
    for _, alt in pairs(NetWorthDB.characters) do
        if alt ~= c then others = others + worth(alt); count = count + 1 end
    end
    local signature = tostring(others)..":"..tostring(count)..":"..tostring(c.cash)..":"..tostring(c.inventory)..":"..tostring(c.bank)..":"..tostring(c.auctions)
    if NetWorthTooltip:IsOwned(tooltipOwner) and NetWorthTooltip:IsShown() and lastTooltipSignature == signature then return end
    lastTooltipSignature = signature
    restoreRightAnchors()
    NetWorthTooltip:SetOwner(tooltipOwner, "ANCHOR_TOPLEFT")
    NetWorthTooltip:ClearLines()
    NetWorthTooltip:AddLine(c.displayName or UnitName("player") or "NetWorth", 1, .82, 0)
    local rows = {{"Liquide", c.cash}, {"Inventaire", c.inventory}, {"Banque", c.bank}, {"Enchères", c.auctions}}
    for _, row in ipairs(rows) do
        NetWorthTooltip:AddDoubleLine(row[1], formatSnapshot(row[2]), .85, .85, .85, 1, 1, 1)
    end
    NetWorthTooltip:AddLine(" ")
    NetWorthTooltip:AddDoubleLine("Total", money(worth(c)), 1, .82, 0, 1, .82, 0)
    NetWorthTooltip:AddDoubleLine("Alts", count > 0 and money(others) or "—", .65, .65, .65, .8, .8, .8)
    for i = 1, NetWorthTooltip:NumLines() do styleTooltipLine(i, i == 7, i == 8) end
    if NetWorthTooltip.SetPadding then NetWorthTooltip:SetPadding(4, 0) end
    NetWorthTooltip:Show()
    alignRightColumn()
end
attachTooltip = function(text)
    if text.netWorthHover then return text.netWorthHover end
    local hover = CreateFrame("Frame", nil, text:GetParent())
    hover:SetPoint("TOPLEFT", text, "TOPLEFT", -2, 2)
    hover:SetPoint("BOTTOMRIGHT", text, "BOTTOMRIGHT", 2, -2)
    hover:EnableMouse(true)
    if hover.SetMouseClickEnabled then hover:SetMouseClickEnabled(false) end
    hover:SetScript("OnEnter", function(self)
        tooltipOwner, tooltipFont = self, text
        cash()
        updateTooltip()
    end)
    local function leave(self)
        if tooltipOwner == self then
            tooltipOwner = nil
            if NetWorthTooltip:IsOwned(self) then NetWorthTooltip:Hide() end
        end
    end
    hover:SetScript("OnLeave", leave)
    hover:SetScript("OnHide", leave)
    text.netWorthHover = hover
    return hover
end
local function scanAndSave(isBank)
    local c = character()
    if not c then return nil end
    local field = isBank and "bank" or "inventory"
    local ok, value, items, readableScan = pcall(total, isBank, c[field .. "Items"])
    if ok and readableScan then
        c[field .. "Items"] = items
        save(field, value)
        return true
    end
    return false
end
local function display(frame, isBank, shown, restyle)
    if not frame then return end
    local text = label(frame)
    if restyle or not text.netWorthStyled then
        pcall(moneyFont, frame, text)
        text.netWorthStyled = true
    end
    if not text.netWorthValueSet or text.netWorthValue ~= shown then
        text:SetText(shown ~= nil and money(shown) or "--")
        text.netWorthValue, text.netWorthValueSet = shown, true
    end
    if not text:IsShown() then text:Show() end
    if not isBank then
        local hover = attachTooltip(text)
        if not hover:IsShown() then hover:Show() end
    end
end
refresh = function()
    if IsLoggedIn and not IsLoggedIn() then return end
    register()
    local frame, bank = target(), bankTarget()
    local bagChanged, bankChanged = frame ~= activeBag, bank ~= activeBank
    activeBag, activeBank = frame, bank
    if bagChanged or bankChanged then
        for owner, text in pairs(labels) do
            if owner ~= frame and owner ~= bank then
                text:Hide()
                if text.netWorthHover then text.netWorthHover:Hide() end
            end
        end
    end
    local c = character()
    if not c then return end
    if not frame and not bank and not repriceRequested then return end
    batchAH = {}
    local scannedInventory, scannedBank = false, false
    if frame and (inventoryDirty or bagChanged or metadataDirty) then
        scannedInventory = scanAndSave(false)
        inventoryDirty = not scannedInventory
    end
    if bank and (bankDirty or bankChanged or metadataDirty) then
        scannedBank = scanAndSave(true)
        bankDirty = not scannedBank
    end
    if pricesDirty or metadataDirty then
        local allPrices = pricesDirty
        pricesDirty, metadataDirty = false, false
        for _, record in pairs(NetWorthDB.characters) do
            if record.realm == c.realm and record.faction == c.faction then
                for _, field in ipairs({"inventory", "bank"}) do
                    local items = record[field .. "Items"]
                    local alreadyScanned = record == c and
                        ((field == "inventory" and scannedInventory) or (field == "bank" and scannedBank))
                    if type(items) == "table" and not alreadyScanned then
                        local needsValue = allPrices
                        if not needsValue then
                            for _, item in ipairs(items) do
                                if item.vendor == nil then needsValue = true; break end
                            end
                        end
                        if needsValue then
                            local ok, value = pcall(revalue, items)
                            if ok then record[field] = value end
                        end
                    end
                end
            end
        end
    end
    repriceRequested = false
    batchAH = nil
    display(frame, false, c.inventory, bagChanged)
    display(bank, true, c.bank, bankChanged)
    if tooltipOwner then updateTooltip() end
end
-- Request a fresh owned-auction snapshot only after the server confirms posting.
-- Coalesce rapid consecutive deposits and wait for OWNED_AUCTIONS_UPDATED.
local function requestOwnedAfterPost()
    if not ahOpen or auctionRefreshPending then return end
    auctionRefreshPending = true
    local session = auctionSession
    C_Timer.After(0.35, function()
        if session ~= auctionSession then return end
        auctionRefreshPending = false
        if ahOpen and C_AuctionHouse and C_AuctionHouse.QueryOwnedAuctions then
            pcall(C_AuctionHouse.QueryOwnedAuctions, {})
        end
    end)
end
-- Only subscribe to events that can affect a displayed or saved value.
for _, event in ipairs({"PLAYER_LOGIN", "PLAYER_LOGOUT", "PLAYER_MONEY",
    "PLAYER_ENTERING_WORLD", "BAG_UPDATE_DELAYED", "BAG_UPDATE",
    "GET_ITEM_INFO_RECEIVED", "ITEM_DATA_LOAD_RESULT", "ADDON_LOADED",
    "AUCTION_HOUSE_SHOW", "AUCTION_HOUSE_CLOSED", "OWNED_AUCTIONS_UPDATED",
    "AUCTION_HOUSE_AUCTION_CREATED", "USE_COMBINED_BAGS_CHANGED",
    "BANKFRAME_OPENED", "BANKFRAME_CLOSED", "PLAYERBANKSLOTS_CHANGED",
    "PLAYERBANKBAGSLOTS_CHANGED", "BANK_TAB_SLOTS_CHANGED", "PLAYERBANKTAB_SLOTS_CHANGED"}) do
    pcall(events.RegisterEvent, events, event)
end
local sawBagUpdate = false
local function dirtyBag(bag)
    local last = NUM_BAG_SLOTS or 4
    local reagent = Enum and Enum.BagIndex and Enum.BagIndex.ReagentBag
    if type(bag) ~= "number" or not readable(bag) then
        inventoryDirty = true
        if bankOpen then bankDirty = true end
    elseif (bag >= 0 and bag <= last) or bag == reagent then
        inventoryDirty = true
    elseif bankOpen then
        bankDirty = true
    end
end
events:SetScript("OnEvent", function(_, event, arg, success)
    if event == "PLAYER_MONEY" then
        cash()
        if tooltipOwner then updateTooltip() end
    elseif event == "PLAYER_LOGOUT" then
        cash()
        -- Last inventory snapshot for alts, even if the player logs out with bags closed.
        if inventoryDirty then batchAH = {}; scanAndSave(false); batchAH = nil end
    elseif event == "PLAYER_LOGIN" or event == "PLAYER_ENTERING_WORLD" then
        cash()
        inventoryDirty = true
        queue()
    elseif event == "BAG_UPDATE" then
        sawBagUpdate = true
        dirtyBag(arg)
        queueVisible(0.35)
    elseif event == "BAG_UPDATE_DELAYED" then
        if not sawBagUpdate then
            inventoryDirty = true
            if bankOpen then bankDirty = true end
        end
        sawBagUpdate = false
        if inventoryDirty or bankDirty then queueVisible(0.35) end
    elseif event == "BANKFRAME_OPENED" then
        bankOpen, bankDirty = true, true
        queue()
    elseif event == "BANKFRAME_CLOSED" then
        bankOpen, bankDirty = false, true
        queue()
    elseif event == "PLAYERBANKSLOTS_CHANGED" or event == "PLAYERBANKBAGSLOTS_CHANGED"
        or event == "BANK_TAB_SLOTS_CHANGED" or event == "PLAYERBANKTAB_SLOTS_CHANGED" then
        bankDirty = true
        if bankOpen then queueVisible(0.35) end
    elseif event == "GET_ITEM_INFO_RECEIVED" or event == "ITEM_DATA_LOAD_RESULT" then
        if readable(arg) and unresolved[arg] and success ~= false then
            unresolved[arg] = nil
            metadataDirty = true
            queueVisible(0.35)
        end
    elseif event == "ADDON_LOADED" then
        if arg == "Auctionator" then
            pricesDirty = true
            register()
            queueVisible(0.35)
        elseif arg == "FlareUI" or (type(arg) == "string" and
            (arg:match("^Blizzard_.*Bank") or arg:match("^Blizzard_.*Container"))) then
            queue()
        end
    elseif event == "USE_COMBINED_BAGS_CHANGED" then
        inventoryDirty = true
        queue()
    elseif event == "AUCTION_HOUSE_SHOW" then
        ahOpen = true
        auctionSession = auctionSession + 1
        auctionRefreshPending = false
        if C_AuctionHouse and C_AuctionHouse.QueryOwnedAuctions then
            pcall(C_AuctionHouse.QueryOwnedAuctions, {})
        end
    elseif event == "AUCTION_HOUSE_AUCTION_CREATED" then
        requestOwnedAfterPost()
    elseif event == "OWNED_AUCTIONS_UPDATED" then
        auctionSnapshot()
    elseif event == "AUCTION_HOUSE_CLOSED" then
        ahOpen = false
        auctionSession = auctionSession + 1
        auctionRefreshPending = false
        if pricesDirty or metadataDirty then
            repriceRequested = true
            queue(0.35)
        end
    end
end)
-- Newly created bag frames may appear after login. The anchor hook only
-- discovers new frames, never scans contents or restyles existing labels.
if type(UpdateContainerFrameAnchors) == "function" then
    hooksecurefunc("UpdateContainerFrameAnchors", function()
        local combined = ContainerFrameCombinedBags
        if watch(combined, false) and visible(combined) then queue() end
        if visible(combined) then return end
        for i = 1, (NUM_CONTAINER_FRAMES or 13) do
            local frame = _G["ContainerFrame" .. i]
            if watch(frame, false) and visible(frame) then queue() end
        end
    end)
end
queue()
