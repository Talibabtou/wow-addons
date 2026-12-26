local _, SS = ...
local bankOpen=false
local roles={'DPS','Heal','Tank','PvP'}
local slotList={1,2,3,15,5,9,10,6,7,8,11,12,13,14,16,17,18}
local provider
local busy=false
local EMPTY={}
local API={version=1}
_G.SmartSortAPI=API
local function public(v)
    if issecretvalue and issecretvalue(v) then return nil end
    return v
end
local function call(fn,...)
    if type(fn) ~= 'function' then return nil end
    local ok,v = pcall(fn,...)
    if ok then return public(v) end
end
local function key(link) return type(link)=='string' and (link:match('|H(item:[^|]+)|h') or link:match('^(item:[^|]+)$')) or nil end
local function itemGUID(bag,slot)
    if not ItemLocation or not C_Item or not C_Item.GetItemGUID then return nil end
    local ok, guid=pcall(function()
        local loc = bag==nil and ItemLocation:CreateFromEquipmentSlot(slot) or ItemLocation:CreateFromBagAndSlot(bag,slot)
        return C_Item.GetItemGUID(loc)
    end)
    if ok and type(public(guid))=='string' then return guid end
end
local function bagIDs(isBank)
    local out={}
    local e=Enum and Enum.BagIndex
    if isBank then
        -- Forever's combined personal bank uses the purchased tab IDs in display order.
        local panel=_G.BankFrame and _G.BankFrame.BankPanel
        local bt=panel and call(panel.GetActiveBankType,panel)
        local personal=bt==nil or (Enum and Enum.BankType and bt==Enum.BankType.Character)
        if bankOpen and personal and panel and type(panel.purchasedBankTabData)=='table' then
            local seen={}
            for _,tab in ipairs(panel.purchasedBankTabData) do
                local id=public(tab.ID)
                if type(id)=='number' and not seen[id] then out[#out+1]=id; seen[id]=true end
            end
            if #out>0 then return out end
        end
        if e and e.CharacterBankTab_1 then
            for b=e.CharacterBankTab_1,e.CharacterBankTab_9 or (e.CharacterBankTab_1+8) do out[#out+1]=b end
        else
            out[1]=BANK_CONTAINER or -1
            local last=NUM_BAG_SLOTS or 4
            for b=last+1,last+(NUM_BANKBAGSLOTS or 7) do out[#out+1]=b end
        end
    else
        for b=0,NUM_BAG_SLOTS or 4 do out[#out+1]=b end
        if e and e.ReagentBag and e.ReagentBag>(NUM_BAG_SLOTS or 4) then out[#out+1]=e.ReagentBag end
    end
    return out
end
local function bankRoots()
    local out,seen={},{}
    local function add(f) if f and not seen[f] then seen[f]=true; out[#out+1]=f end end
    add(_G.BankFrame); add(_G.BankFrame and _G.BankFrame.BankPanel); add(_G.BankPanel); add(_G.BankSlotsFrame); add(_G.ContainerFrameCombinedBags)
    -- Bank bags can also use regular ContainerFrame item buttons.
    for i=1,NUM_CONTAINER_FRAMES or 13 do add(_G['ContainerFrame'..i]) end
    return out
end
local function validPos(bag,slot,validBags)
    return type(bag)=='number' and validBags[bag] and type(slot)=='number' and slot>=1 and slot%1==0
end
local function buttonPos(b,validBags)
    if not b or not b.GetObjectType then return end
    local kind=b:GetObjectType()
    if kind~='Button' and kind~='CheckButton' and kind~='ItemButton' then return end
    local name=call(b.GetName,b) or ''
    if b.isBag or b.isBagSlot or name:match('^FlareUI_BagButton') then return end
    -- Native Forever bank slots expose the bank tab ID, not necessarily GetBagID.
    local bank=call(b.GetBankTabID,b)
    local bankSlot=call(b.GetContainerSlotID,b)
    if validPos(bank,bankSlot,validBags) then return bank,bankSlot end
    local loc=call(b.GetItemLocation,b)
    if type(loc)=='table' and call(loc.IsBagAndSlot,loc) then
        local ok,bag,slot=pcall(loc.GetBagAndSlot,loc)
        if ok then bag,slot=public(bag),public(slot); if validPos(bag,slot,validBags) then return bag,slot end end
    end
    local bag=call(b.GetBagID,b) or call(b.GetContainerID,b)
    local slot=call(b.GetSlotID,b) or call(b.GetContainerSlotID,b) or call(b.GetID,b)
    if validPos(bag,slot,validBags) then return bag,slot end
    local classic=tonumber(name:match('^BankFrameItem(%d+)$') or name:match('^BankFrameItemButton(%d+)$'))
    if classic and validPos(BANK_CONTAINER or -1,classic,validBags) then return BANK_CONTAINER or -1,classic end
    -- Older container templates use their parent's bag ID. Only accept item buttons.
    if name:match('^ContainerFrame%d+Item%d+$') or b.icon or b.Icon then
        local parent=b:GetParent()
        if parent then bag=call(parent.GetBagID,parent) or call(parent.GetID,parent) end
        if validPos(bag,slot,validBags) then return bag,slot end
    end
end

local function clone(value)
    if type(value)~='table' then return value end
    local out={}; for k,v in pairs(value) do out[k]=clone(v) end; return out
end
local function database()
    if type(SmartSortDB)~='table' then SmartSortDB={} end
    if type(SmartSortDB.smartSort)~='table' then
        local old=type(GearVaultDB)=='table' and GearVaultDB.smartSort
        SmartSortDB.smartSort=type(old)=='table' and clone(old) or {}
        SmartSortDB.migratedFromGearVault=type(old)=='table' and true or false
    end
    return SmartSortDB
end
local function sets()
    local value=provider and provider.GetSets()
    return type(value)=='table' and value or EMPTY
end
local function sorting(active)
    busy=not not active
    if provider and provider.OnBusyChanged then provider.OnBusyChanged(busy) end
end
function API.RegisterPresetProvider(p)
    if type(p)~='table' or type(p.GetSets)~='function' or type(p.ResolveItem)~='function' or type(p.BankReady)~='function' then return false end
    provider=p
    if p.OnBusyChanged then p.OnBusyChanged(busy) end
    if SS.SortInventoryRefreshed then SS.SortInventoryRefreshed() end
    return true
end
function API.IsBusy() return busy or (SS.SaleActive and SS.SaleActive()) or false end
function API.NotifyPresetsChanged()
    if SS.SortInventoryRefreshed then SS.SortInventoryRefreshed() end
end
function API.TransferSet(role,direction)
    if provider and SS.TransferSet then return SS.TransferSet(role,direction) end
end
function API.RegisterHoverTarget(frame,getRecord)
    if SS.RegisterHoverTarget then return SS.RegisterHoverTarget(frame,getRecord) end
end
SS.SetTransferStatus=function(...)
    if provider and provider.OnTransferStatus then provider.OnTransferStatus(...) end
end
SS.SortBridge={
    isSorting=function() return busy end, db=database, sets=sets, roles=roles, slots=slotList,
    bankOpen=function() return bankOpen end,
    setBankOpen=function(value) bankOpen=value end,
    bankReady=function() return provider and provider.BankReady() or false end,
    bagIDs=bagIDs, roots=bankRoots, buttonPos=buttonPos, key=key, guid=itemGUID,
    lookup=function(r) if provider then return provider.ResolveItem(r) end end,
    equipped=function()
        local out={}
        for _,slot in ipairs(slotList) do
            local link=call(GetInventoryItemLink,'player',slot)
            if key(link) then out[#out+1]={link=link,guid=itemGUID(nil,slot),where='equipped',slot=slot}
            elseif call(GetInventoryItemID,'player',slot) then return nil end
        end
        return out
    end,
    sorting=sorting,
}
