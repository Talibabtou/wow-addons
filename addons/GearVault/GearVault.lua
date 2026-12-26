local _, GV = ...
local function smartSort()
    local api=_G.SmartSortAPI
    if type(api)=='table' and api.version==1 then return api end
end
local FR = GetLocale() == 'frFR'
local function T(fr,en) return FR and fr or en end
local roles = {'DPS','Heal','Tank','PvP'}
local roleColors = {{1,.52,.45},{.50,.86,.54},{.49,.72,1},{.82,.60,1}}
local slotList = {1,2,3,15,5,9,10,6,7,8,11,12,13,14,16,17,18}
-- Paper doll order is independent of the logical set/transfer slot order.
-- Shirt and tabard are decorative placeholders: presets remain combat gear only.
local paperLeft = {1,2,3,15,5,4,19,9}
local paperRight = {10,6,7,8,11,12,13,14}
local paperWeapons = {16,17,18}
local cosmeticSlots = {
    [4]={'ShirtSlot','Chemise','Shirt'},
    [19]={'TabardSlot','Tabard','Tabard'},
}
local WINDOW_SCALE=1.10
local PAPER_SIZE,PAPER_STEP=40,42
local PAPER_X,PAPER_Y=8,-48
local WEAPON_Y,ALT_Y=-391,-452
local slotInfo = {
 [1]={'HeadSlot','Tête','Head','INVTYPE_HEAD'},[2]={'NeckSlot','Cou','Neck','INVTYPE_NECK'},
 [3]={'ShoulderSlot','Épaules','Shoulders','INVTYPE_SHOULDER'},[15]={'BackSlot','Dos','Back','INVTYPE_CLOAK'},
 [5]={'ChestSlot','Torse','Chest','INVTYPE_CHEST','INVTYPE_ROBE'},[9]={'WristSlot','Poignets','Wrists','INVTYPE_WRIST'},
 [10]={'HandsSlot','Mains','Hands','INVTYPE_HAND'},[6]={'WaistSlot','Ceinture','Waist','INVTYPE_WAIST'},
 [7]={'LegsSlot','Jambes','Legs','INVTYPE_LEGS'},[8]={'FeetSlot','Pieds','Feet','INVTYPE_FEET'},
 [11]={'Finger0Slot','Anneau 1','Ring 1','INVTYPE_FINGER'},[12]={'Finger1Slot','Anneau 2','Ring 2','INVTYPE_FINGER'},
 [13]={'Trinket0Slot','Bijou 1','Trinket 1','INVTYPE_TRINKET'},[14]={'Trinket1Slot','Bijou 2','Trinket 2','INVTYPE_TRINKET'},
 [16]={'MainHandSlot','Main droite','Main hand','INVTYPE_2HWEAPON','INVTYPE_WEAPON','INVTYPE_WEAPONMAINHAND'},
 [17]={'SecondaryHandSlot','Main gauche','Off hand','INVTYPE_SHIELD','INVTYPE_HOLDABLE'},
 [18]={'RangedSlot','Libram','Relic','INVTYPE_RELIC'},
}
local db, frame, refresh, scan, queued
local updateHighlights, paintBank, hookBank, makeFrame, toggleFrame, updateBankCache, anchorBankCache
local bankOpenedVault=false
local manualCacheOpen=false
local bankOpen, bankReady, liveReady = false, false, false
local live, byPosition = {}, {}
local origin
local sorting=false
local transferStatus={}
local updateTransferControls
local requestedIDs, pendingIDs = {}, {}
local trackedIDs, unresolvedIDs={}, {}
local metadataReady=setmetatable({},{__mode="k"})
local scanDirty=true
local function public(v)
    if issecretvalue and issecretvalue(v) then return nil end
    return v
end
local function call(fn,...)
    if type(fn) ~= 'function' then return nil end
    local ok,v = pcall(fn,...)
    if ok then return public(v) end
end
local function msg(_) end -- Silent: retain existing control flow without chat output.
local function now() return GetServerTime and GetServerTime() or time() end
local function key(link) return type(link)=='string' and (link:match('|H(item:[^|]+)|h') or link:match('^(item:[^|]+)$')) or nil end
local function sameLink(a,b) return key(a) ~= nil and key(a)==key(b) end
local function copy(t)
    local r={} for k,v in pairs(t) do r[k]=v end return r
end
local function itemGUID(bag,slot)
    if not ItemLocation or not C_Item or not C_Item.GetItemGUID then return nil end
    local ok, guid=pcall(function()
        local loc = bag==nil and ItemLocation:CreateFromEquipmentSlot(slot) or ItemLocation:CreateFromBagAndSlot(bag,slot)
        return C_Item.GetItemGUID(loc)
    end)
    if ok and type(public(guid))=='string' then return guid end
end
local function metadata(r)
    if not r or not r.link then return end
    if metadataReady[r]==r.link then return end
    local getter = C_Item and C_Item.GetItemInfo or GetItemInfo
    if not getter then return end
    local ok,name,_,quality,level,_,_,_,_,equip,icon=pcall(getter,r.link)
    if not ok then return end
    name,quality,level,equip,icon=public(name),public(quality),public(level),public(equip),public(icon)
    if name then r.name=name end
    if quality then r.quality=quality end
    if level then r.level=call(C_Item and C_Item.GetDetailedItemLevelInfo or GetDetailedItemLevelInfo,r.link) or level end
    if equip and equip~='' then r.equip=equip end
    if icon then r.icon=icon end
    if not r.equip and C_Item and C_Item.GetItemInfoInstant then
        local ok2,_,_,_,e,ic=pcall(C_Item.GetItemInfoInstant,r.link)
        if ok2 then e,ic=public(e),public(ic); if e and e~='' then r.equip=e end; r.icon=r.icon or ic end
    end
    if name and level and r.equip and icon and quality then metadataReady[r]=r.link end
    local id=tonumber(r.link:match('item:(%d+)'))
    if id and (not name or not level) and C_Item and C_Item.RequestLoadItemDataByID and not requestedIDs[id] then
        requestedIDs[id]=true; pendingIDs[id]=true
        pcall(C_Item.RequestLoadItemDataByID,id)
    end
end
local function makeRecord(link, guid, where, bag, slot)
    if not key(link) then return nil end
    return {link=link,guid=guid,where=where,bag=bag,slot=slot}
end
local function posKey(bag,slot) return (bag==nil and 'e' or tostring(bag))..':'..slot end
local function add(list,positions,r)
    if r then list[#list+1]=r; positions[posKey(r.bag,r.slot)]=r end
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
local function readBag(bag,where,list,positions)
    if not C_Container then return false,false end
    local n=call(C_Container.GetContainerNumSlots,bag)
    if type(n)~='number' then return false,false end
    local complete=true
    for slot=1,n do
        local link=call(C_Container.GetContainerItemLink,bag,slot)
        local id
        if not link then
            id=call(C_Container.GetContainerItemID,bag,slot)
            if id or not C_Container.GetContainerItemID then
                local info=call(C_Container.GetContainerItemInfo,bag,slot)
                if type(info)=='table' then link=public(info.hyperlink); id=id or public(info.itemID) end
            end
        end
        if key(link) then
            local r=makeRecord(link,itemGUID(bag,slot),where,bag,slot)
            if where=='bank' then
                local info=call(C_Container.GetContainerItemInfo,bag,slot)
                if type(info)=='table' then
                    r.count=public(info.stackCount); r.icon=public(info.iconFileID); r.quality=public(info.quality)
                    if public(info.isLocked) then complete=false end
                end
                if not r.count then complete=false end
            end
            add(list,positions,r)
        elseif id then complete=false; unresolvedIDs[id]=true end
    end
    return complete,n>0,n
end
local function cursorItem()
    local typ,id,link=GetCursorInfo()
    typ,id,link=public(typ),public(id),public(link)
    if typ=='item' and key(link) then return link end
    -- A bare item ID would discard enchants and suffixes; do not save it.
end
local function lookup(r)
    if not r then return nil end
    local matches,seen={},{}
    local function consider(x, stale)
        local equal = r.guid and x.guid==r.guid or (not r.guid and sameLink(r.link,x.link))
        if not equal then return end
        if x.guid and seen[x.guid] then return end
        if x.guid then seen[x.guid]=true end
        matches[#matches+1]={item=x,stale=stale}
    end
    for _,x in ipairs(live) do consider(x,false) end
    if r.guid and #matches==1 then return matches[1].item.where,matches[1].item end
    for _,x in ipairs(db.bank or {}) do consider(x,not bankOpen or not bankReady) end
    if #matches==1 then
        local m=matches[1]
        return m.stale and 'banklast' or m.item.where,m.item
    elseif #matches>1 then return 'ambiguous' end
    if r.guid then
        for _,x in ipairs(live) do if not x.guid and sameLink(r.link,x.link) then return 'unknown' end end
        for _,x in ipairs(db.bank or {}) do if not x.guid and sameLink(r.link,x.link) then return 'unknown' end end
    end
    if liveReady and bankOpen and bankReady then return 'missing' end
    return 'unknown'
end
local function sync(r)
    local status,x=lookup(r)
    if x and r.guid and x.guid==r.guid and not sameLink(r.link,x.link) then
        r.link=x.link; r.name=nil; r.level=nil; r.quality=nil; r.equip=nil; r.icon=nil; r.requested=nil
    end
    metadata(r)
    return status
end
local function init()
    if type(GearVaultDB)~='table' then GearVaultDB={} end
    db=GearVaultDB; db.version=2
    if type(db.showPvP)~='boolean' then db.showPvP=false end
    if type(db.minimapAngle)~='number' then db.minimapAngle=210 end
    if type(db.sets)~='table' then db.sets={} end
    for _,role in ipairs(roles) do
        local s=db.sets[role]
        if type(s)~='table' then s={}; db.sets[role]=s end
        if type(s.slots)~='table' then s.slots={} end
        if type(s.alts)~='table' then s.alts={} end
    end
    if type(db.bank)~='table' then db.bank={} end
    if type(db.showBankCache)~='boolean' then db.showBankCache=false end
end
scan=function()
    if not db or not scanDirty then return end
    -- Keep the last complete snapshot during a drag or a SmartSort transaction.
    if sorting or GetCursorInfo() then return end
    scanDirty=false
    unresolvedIDs={}
    local list,positions={},{}
    local complete=true
    for _,slot in ipairs(slotList) do
        local link=call(GetInventoryItemLink,'player',slot)
        if key(link) then add(list,positions,makeRecord(link,itemGUID(nil,slot),'equipped',nil,slot))
        else
            local id=call(GetInventoryItemID,'player',slot)
            if id then complete=false; unresolvedIDs[id]=true end
        end
    end
    for _,bag in ipairs(bagIDs(false)) do
        local ok=readBag(bag,'bag',list,positions)
        if not ok then complete=false end
    end
    live,byPosition,liveReady=list,positions,complete
    if bankOpen then
        local panel=(_G.BankFrame and _G.BankFrame.BankPanel) or _G.BankPanel
        local bt=panel and call(panel.GetActiveBankType,panel)
        local personal=bt==nil or (Enum and Enum.BankType and bt==Enum.BankType.Character)
        local b,p,sizes={},{},{}
        local good,readable=not not personal,false
        if personal then
            for _,bag in ipairs(bagIDs(true)) do
                local ok,has,n=readBag(bag,'bank',b,p)
                if not ok then good=false end
                if has then readable=true; sizes[#sizes+1]={bag=bag,size=n} end
            end
        end
        bankReady=good and readable
        if bankReady then db.bank=b; db.bankLayout=sizes; db.bankSeen=now() end
        for k,v in pairs(p) do byPosition[k]=v end
    end
    if refresh then refresh() end
end
local function queue()
    scanDirty=true
    if sorting or queued or GetCursorInfo() then return end
    queued=true
    C_Timer.After(.25,function() queued=false; scan() end)
end
local function fromCursor()
    local link=cursorItem()
    if not link then return nil end
    local r
    if origin and sameLink(origin.link,link) then r=copy(origin)
    else
        local _,x=lookup({link=link})
        if x then r=copy(x) else r={link=link} end
    end
    r.link=link; metadata(r)
    return r
end
local function allowed(slot,r)
    if not r.equip then return false end
    for i=4,#slotInfo[slot] do if slotInfo[slot][i]==r.equip then return true end end
    return false
end
local function isTwo(s) return s.slots[16] and s.slots[16].equip=='INVTYPE_2HWEAPON' end
local function duplicate(s,slot,r)
    for i,x in pairs(s.slots) do
        if i~=slot and ((r.guid and x.guid==r.guid) or (not r.guid and not x.guid and sameLink(r.link,x.link))) then return true end
    end
end
local function dropAllowed(s,slot,alt,r)
    if not r or not r.equip then return false end
    if alt then
        for _,id in ipairs(slotList) do if allowed(id,r) then return true end end
        return false
    end
    return allowed(slot,r) and not (slot==17 and isTwo(s)) and not duplicate(s,slot,r)
end
local function saveDrop(role,slot,alt)
    if sorting then return end
    if InCombatLockdown() then msg(T('Modification hors combat uniquement.','Changes are out of combat only.')); return end
    local r=fromCursor()
    if not r then return end
    local s=db.sets[role]
    if not r.equip then msg(T('Objet en cours de chargement, réessaie.','Item loading, try again.')); return end
    if not dropAllowed(s,slot,alt,r) then
        if not alt and duplicate(s,slot,r) then msg(T('Cet exemplaire est déjà dans cet ensemble.','This item is already in this set.'))
        else msg(T('Emplacement incompatible.','Incompatible slot.')) end
        return
    end
    -- Return the real item to its source; never place it in a real slot.
    local ok=pcall(ClearCursor)
    if not ok or GetCursorInfo() then msg(T('Impossible de libérer le curseur.','Could not clear cursor.')); return end
    origin=nil
    if alt then s.alts[slot]=r
    else
        s.slots[slot]=r
        if slot==16 and r.equip=='INVTYPE_2HWEAPON' then s.slots[17]=nil end
    end
    refresh(); queue()
end
local function import(role)
    if sorting then return end
    if InCombatLockdown() or GetCursorInfo() then msg(T('Libère le curseur et quitte le combat.','Clear cursor and leave combat.')); return end
    local out={}
    for _,slot in ipairs(slotList) do
        local link=call(GetInventoryItemLink,'player',slot)
        if key(link) then
            local r=makeRecord(link,itemGUID(nil,slot),'equipped',nil,slot); metadata(r)
            if not r.equip then msg(T('Équipement en cours de chargement. Réessaie.','Gear is loading. Try again.')); return end
            out[slot]=r
        elseif call(GetInventoryItemID,'player',slot) then msg(T('Équipement en cours de chargement.','Gear is loading.')); return end
    end
    if out[16] and out[16].equip=='INVTYPE_2HWEAPON' then out[17]=nil end
    db.sets[role].slots=out; refresh(); queue()
end
local statusText={
 equipped={T('Équipé','Equipped'),'E',.38,.9,.42}, bag={T('Inventaire','Bags'),'S',.48,.76,1},
 bank={T('Banque','Bank'),'B',1,.76,.32}, banklast={T('Banque — dernier relevé','Bank — last seen'),'B',.76,.60,.34},
 missing={T('Introuvable (dernier scan)','Not found (last scan)'),'!',1,.34,.34},
 unknown={T('Localisation non confirmée','Location unconfirmed'),'?',.7,.7,.7},
 ambiguous={T('Plusieurs exemplaires possibles','Multiple possible copies'),'?',1,.70,.25},
}
local bands={{1150,'ff8000'},{1080,'ee4584'},{1000,'a335ee'},{930,'6541e8'},{850,'0070dd'},{750,'00ccae'},{610,'1eff00'},{520,'aaff85'},{180,'ffffff'},{70,'cecece'},{0,'9d9d9d'}}
local function scoreColor(gs)
    for _,b in ipairs(bands) do if gs>=b[1] then return '|cff'..b[2] end end
    return '|cffffffff'
end
-- Native single-piece textures avoid the seams of four one-unit lines.
-- Texture dimensions follow the native item button (37 px icon / 64 px art).
local function stableTexture(t)
    if t.SetSnapToPixelGrid then t:SetSnapToPixelGrid(false) end
    if t.SetTexelSnappingBias then t:SetTexelSnappingBias(0) end
    return t
end
local function slotBackground(b)
    local bg=stableTexture(b:CreateTexture(nil,'BACKGROUND',nil,-1)); bg:SetAllPoints()
    -- Same atlas used by FlareUI for native empty bag slots.
    if not bg.SetAtlas or not pcall(bg.SetAtlas,bg,'bags-item-slot64') then
        bg:SetTexture('Interface\\PaperDoll\\UI-PaperDoll-Slot-Bag')
    end
    return bg
end
local function slotArt(b,bagStyle)
    b.bg=slotBackground(b)
    b.icon=stableTexture(b:CreateTexture(nil,'ARTWORK')); b.icon:SetPoint('TOPLEFT',2,-2); b.icon:SetPoint('BOTTOMRIGHT',-2,2); b.icon:SetTexCoord(.07,.93,.07,.93)
    b.slotFrame=stableTexture(b:CreateTexture(nil,'OVERLAY',nil,0))
    b.slotFrame:SetTexture('Interface\\Buttons\\UI-Quickslot2')
    -- Confine the artwork to its own button (no overlap with adjacent slots).
    b.slotFrame:SetTexCoord(.125,.875,.125,.875); b.slotFrame:SetAllPoints()
    if bagStyle then b.slotFrame:Hide() end
    b.qualityFrame=stableTexture(b:CreateTexture(nil,'OVERLAY',nil,1))
    b.qualityFrame:SetTexture('Interface\\Common\\WhiteIconFrame')
    b.qualityFrame:SetPoint('TOPLEFT',1,-1); b.qualityFrame:SetPoint('BOTTOMRIGHT',-1,1)
    b.qualityFrame:Hide()
end
local function border(b,r,disabled)
    b.slotFrame:SetVertexColor(1,1,1,disabled and .65 or 1)
    local red,green,blue
    if r and r.quality and not disabled then
        if C_Item and C_Item.GetItemQualityColor then red,green,blue=C_Item.GetItemQualityColor(r.quality)
        elseif GetItemQualityColor then red,green,blue=GetItemQualityColor(r.quality)
        elseif ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[r.quality] then local c=ITEM_QUALITY_COLORS[r.quality]; red,green,blue=c.r,c.g,c.b end
    end
    if red and green and blue then
        b.qualityFrame:SetVertexColor(red,green,blue,1); b.qualityFrame:Show()
    else b.qualityFrame:Hide() end
end
local function makeCosmetic(parent,slot,x,y)
    local b=CreateFrame('Frame',nil,parent); b.GearVaultOwned=true
    b:SetSize(PAPER_SIZE,PAPER_SIZE); b:SetPoint('TOPLEFT',parent,'TOPLEFT',x,y)
    b:SetFrameLevel(parent:GetFrameLevel()+2)
    slotArt(b)
    local info=cosmeticSlots[slot]
    local _,texture=GetInventorySlotInfo(info[1]); b.icon:SetTexture(texture or 'Interface\\Buttons\\UI-EmptySlot-Disabled')
    b.icon:SetDesaturated(true); b.icon:SetAlpha(.42); border(b,nil,true)
    b:EnableMouse(true)
    b:SetScript('OnEnter',function(self)
        GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:SetText(T(info[2],info[3]))
        GameTooltip:AddLine(T('Emplacement cosmétique, hors ensemble.','Cosmetic slot, not part of the preset.'),.7,.7,.7,true); GameTooltip:Show()
    end)
    b:SetScript('OnLeave',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    b:SetScript('OnHide',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    return b
end
local function tooltip(b)
    local s=db.sets[b.role]
    local r=b.alt and s.alts[b.slot] or (not b.alt and s.slots[b.slot])
    GameTooltip:SetOwner(b,'ANCHOR_RIGHT')
    if r then
        GameTooltip:SetHyperlink(r.link)
    else
        GameTooltip:SetText(b.alt and T('Équipement alternatif','Alternative equipment') or T(slotInfo[b.slot][2],slotInfo[b.slot][3]))
        if not b.alt and b.slot==17 and isTwo(s) then GameTooltip:AddLine(T('Arme à deux mains','Two-handed weapon'),.65,.65,.65) end
    end
    GameTooltip:Show()
end
local function makeButton(parent,role,slot,alt,x,y)
    local b=CreateFrame('Button',nil,parent)
    b.GearVaultOwned=true
    b:SetSize(PAPER_SIZE,PAPER_SIZE); b:SetPoint('TOPLEFT',parent,'TOPLEFT',x,y); b.role=role; b.slot=slot; b.alt=alt
    b:SetFrameLevel(parent:GetFrameLevel()+2)
    slotArt(b)
    b.statusBG=b:CreateTexture(nil,'OVERLAY',nil,3); b.statusBG:SetPoint('BOTTOMRIGHT',-3,3); b.statusBG:SetSize(13,13); b.statusBG:SetColorTexture(0,0,0,.8)
    b.mark=b:CreateFontString(nil,'OVERLAY','GameFontNormalSmall',4); b.mark:SetPoint('CENTER',b.statusBG,0,0)
    b.ilvl=b:CreateFontString(nil,'OVERLAY','NumberFontNormalSmall',4); b.ilvl:SetPoint('BOTTOMLEFT',3,3)
    b:SetHighlightTexture('Interface\\Buttons\\ButtonHilight-Square','ADD')
    -- Separate overlay: do not replace quality borders or native hover highlight.
    b.dropGlow=b:CreateTexture(nil,'OVERLAY',nil,6)
    b.dropGlow:SetAllPoints(); b.dropGlow:SetTexture('Interface\\Buttons\\ButtonHilight-Square')
    b.dropGlow:SetBlendMode('ADD'); b.dropGlow:SetVertexColor(.32,1,.42,.9); b.dropGlow:Hide()
    b.dropFill=b:CreateTexture(nil,'ARTWORK',nil,2); b.dropFill:SetAllPoints()
    b.dropFill:SetColorTexture(.15,.85,.25,.19); b.dropFill:Hide()
    b:RegisterForClicks('LeftButtonUp','RightButtonUp')
    b:SetScript('OnReceiveDrag',function() saveDrop(role,slot,alt) end)
    b:SetScript('OnClick',function(self,button)
        if button=='LeftButton' and cursorItem() then saveDrop(role,slot,alt)
        elseif button=='RightButton' and not sorting and not GetCursorInfo() and not InCombatLockdown() then
            local s=db.sets[role]; if alt then s.alts[slot]=nil else s.slots[slot]=nil end
            refresh()
        end
    end)
    b:SetScript('OnEnter',tooltip); b:SetScript('OnLeave',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    if not alt then local _,texture=GetInventorySlotInfo(slotInfo[slot][1]); b.empty=texture end
    local api=smartSort(); if api then api.RegisterHoverTarget(b,function() local set=db and db.sets[role]; return set and (alt and set.alts[slot] or (not alt and set.slots[slot])) end) end
    return b
end
local panels={}
updateTransferControls=function()
    if not db then return end
    local enabled=smartSort() and bankOpen and bankReady and not sorting and not InCombatLockdown() and not GetCursorInfo()
    for role,p in pairs(panels) do
        if p.withdraw then
            local any=next(db.sets[role].slots)~=nil or next(db.sets[role].alts)~=nil
            local bag,bank=false,false
            if enabled and any then
                for _,group in ipairs({db.sets[role].slots,db.sets[role].alts}) do
                    for _,r in pairs(group) do local where=lookup(r); bag=bag or where=='bag'; bank=bank or where=='bank' end
                end
            end
            p.withdraw:SetEnabled(not not (enabled and any and bank))
            p.deposit:SetEnabled(not not (enabled and any and bag))
            p.imp:SetEnabled(not sorting and not InCombatLockdown() and not GetCursorInfo())
            local st=transferStatus[role]
            p.transferLine:SetText(st and st.short or '')
            p.transferLine:SetTextColor(st and st.error and 1 or .75,st and st.error and .43 or .75,st and st.error and .35 or .75)
        end
    end
end
GV.SetTransferStatus=function(role,short,detail,err)
    transferStatus[role]={short=short,detail=detail,error=err}
    updateTransferControls()
end
updateHighlights=function()
    if not db or not frame or not frame:IsShown() then return end
    local r=not sorting and not InCombatLockdown() and fromCursor() or nil
    for role,p in pairs(panels) do
        local visible=p:IsShown()
        for _,b in ipairs(p.buttons) do
            local valid=visible and r and dropAllowed(db.sets[role],b.slot,b.alt,r) or false
            b.dropGlow:SetShown(valid); b.dropFill:SetShown(valid)
        end
    end
end
refresh=function()
    if not db then return end
    trackedIDs={}
    for _,role in ipairs(roles) do
        local s=db.sets[role]; local p=panels[role]
        for _,group in ipairs({s.slots,s.alts}) do
            for _,r in pairs(group) do
                local id=r.link and tonumber(r.link:match('item:(%d+)'))
                sync(r)
                if id and metadataReady[r]~=r.link then trackedIDs[id]=true end
            end
        end
        if p and frame and frame:IsShown() then
            local gs,ilvl=GV.ScoreSet(s.slots)
            p.score:SetText(gs and (scoreColor(gs)..'GS '..gs..'  /  iLvl '..ilvl..'|r') or 'GS —  /  iLvl —')
            for _,b in ipairs(p.buttons) do
                local r=b.alt and s.alts[b.slot] or (not b.alt and s.slots[b.slot])
                local disabled=not b.alt and b.slot==17 and isTwo(s)
                b.status=r and lookup(r) or nil
                b.icon:SetTexture(r and (r.icon or 134400) or b.empty or 'Interface\\Buttons\\UI-PlusButton-Up')
                b.icon:SetDesaturated(not r or disabled); b.icon:SetAlpha(r and 1 or (disabled and .12 or .42))
                border(b,r,disabled)
                b.ilvl:SetText(r and r.level and tostring(r.level) or '')
                if r and r.quality and C_Item and C_Item.GetItemQualityColor then
                    local cr,cg,cb=C_Item.GetItemQualityColor(r.quality); b.ilvl:SetTextColor(cr or 1,cg or 1,cb or 1)
                else b.ilvl:SetTextColor(1,1,1) end
                local st=b.status and statusText[b.status]
                b.statusBG:SetShown(st~=nil); b.mark:SetShown(st~=nil)
                if st then b.mark:SetText(st[2]); b.mark:SetTextColor(st[3],st[4],st[5]) end
            end
        end
    end
    updateHighlights()
    updateTransferControls()
    if paintBank then paintBank() end
    if updateBankCache then updateBankCache() end
    if GV.RefreshCompare then GV.RefreshCompare() end
    local api=smartSort(); if api then api.NotifyPresetsChanged() end
end
-- Independent read-only view, never a native bank item button. It is not
-- included in SmartSort discovery, and never invokes an inventory action.
local cache,cacheRendered,cacheLayout,cacheToggle
local CACHE_CELL,CACHE_GAP=32,4
local function cacheLayoutFor(items,layout)
    -- Preserve the saved display order and capacities. Older saves may only
    -- contain occupied positions; recover missing capacities conservatively.
    local rows,sizes,seen={}, {}, {}
    local hasLayout=type(layout)=='table' and #layout>0
    for _,r in ipairs(items or {}) do
        if type(r.bag)=='number' and type(r.slot)=='number' and r.slot>0 then
            sizes[r.bag]=math.max(sizes[r.bag] or 0,r.slot)
        end
    end
    if hasLayout then
        for _,tab in ipairs(layout) do
            if type(tab.bag)=='number' and type(tab.size)=='number' and tab.size>0 and not seen[tab.bag] then
                rows[#rows+1]={bag=tab.bag,size=math.max(tab.size,sizes[tab.bag] or 0)}; seen[tab.bag]=true
            end
        end
    end
    local extra={}
    for bag,n in pairs(sizes) do if not seen[bag] then extra[#extra+1]={bag=bag,size=n} end end
    table.sort(extra,function(a,b) return a.bag<b.bag end)
    for _,tab in ipairs(extra) do rows[#rows+1]=tab end
    return rows,not hasLayout or #extra>0
end
local function cacheGeometry(count,screenW,screenH)
    local step=CACHE_CELL+CACHE_GAP
    -- A single continuous grid, including all actual empty slots. Keep its
    -- footprint compact; scroll only when the screen cannot fit every row.
    local maxCols=math.max(1,math.min(12,math.floor((screenW-70)/step)))
    local cols=math.min(maxCols,math.max(1,math.min(count,math.max(7,math.ceil(math.sqrt(count*1.25))))))
    local rows=math.max(1,math.ceil(count/cols))
    local contentH=rows*step-CACHE_GAP
    local viewportH=math.min(contentH,math.max(CACHE_CELL,screenH-120))
    local scroll=contentH>viewportH
    local contentW=cols*step-CACHE_GAP
    return cols,contentW,contentH,viewportH,math.max(280,contentW+34+(scroll and 24 or 0)),viewportH+96,scroll
end
local function cachedIcon(r)
    if not r then return nil end
    if r.icon then return r.icon end
    local getter=C_Item and C_Item.GetItemInfoInstant or GetItemInfoInstant
    if getter then local ok,_,_,_,_,icon=pcall(getter,r.link); if ok and icon then return public(icon) end end
    return 134400
end
local function clearCacheTooltip()
    local owner=GameTooltip:GetOwner()
    if owner and owner.GearVaultCacheSlot then GameTooltip:Hide() end
end
anchorBankCache=function()
    if not cache or not frame then return end
    cache:ClearAllPoints()
    local right,left=frame:GetRight(),frame:GetLeft()
    local available=UIParent:GetWidth()/WINDOW_SCALE
    local width=cache:GetWidth()+8
    if right and left and available and available-right<width and left>available-right then
        cache:SetPoint('TOPRIGHT',frame,'TOPLEFT',-6,0)
    else cache:SetPoint('TOPLEFT',frame,'TOPRIGHT',6,0) end
end
local function makeBankCache()
    -- A sibling panel on a lower stratum stays behind GearVault even when
    -- screen clamping makes the two windows overlap. Visibility is managed
    -- by updateBankCache and GearVault's existing OnHide handler.
    cache=CreateFrame('Frame',nil,UIParent,'ButtonFrameTemplate'); cache.GearVaultOwned=true
    cache:SetScale(WINDOW_SCALE); cache:SetSize(280,128); cache:SetFrameStrata('LOW'); cache:SetFrameLevel(8); cache:SetClampedToScreen(true)
    if cache.SetToplevel then cache:SetToplevel(false) end
    cache:EnableMouse(true)
    if ButtonFrameTemplate_HideButtonBar then pcall(ButtonFrameTemplate_HideButtonBar,cache) end
    if cache.CloseButton then cache.CloseButton:Hide() end
    if cache.SetTitle then cache:SetTitle(T('Banque','Bank')) elseif cache.TitleText then cache.TitleText:SetText(T('Banque','Bank')) end
    if cache.SetPortraitToAsset then pcall(cache.SetPortraitToAsset,cache,'Interface\\Icons\\INV_Misc_Bag_10') end
    cache.note=cache:CreateFontString(nil,'OVERLAY','GameFontHighlightSmall'); cache.note:SetPoint('BOTTOMRIGHT',-13,12); cache.note:SetJustifyH('RIGHT'); cache.note:SetTextColor(.8,.8,.8)
    cache.readOnly=cache:CreateFontString(nil,'OVERLAY','GameFontHighlightSmall'); cache.readOnly:SetPoint('BOTTOMLEFT',14,12); cache.readOnly:SetText(T('Lecture seule','Read only')); cache.readOnly:SetTextColor(.8,.8,.8)
    cache.panel=CreateFrame('Frame',nil,cache,'InsetFrameTemplate3')
    cache.panel:SetPoint('TOPLEFT',11,-56); cache.panel:SetPoint('BOTTOMRIGHT',-11,34)
    local level=cache:GetFrameLevel()
    for _,child in ipairs({cache:GetChildren()}) do level=math.max(level,child:GetFrameLevel()) end
    cache.panel:SetFrameLevel(level+1)
    cache.scroll=CreateFrame('ScrollFrame','GearVaultBankCacheScroll',cache.panel,'UIPanelScrollFrameTemplate'); cache.scroll.GearVaultOwned=true
    cache.scroll:SetPoint('TOPLEFT',cache.panel,'TOPLEFT',6,-3)
    cache.scroll:SetFrameLevel(cache.panel:GetFrameLevel()+1)
    cache.grid=CreateFrame('Frame',nil,cache.scroll); cache.grid.GearVaultOwned=true; cache.grid:SetFrameLevel(cache.scroll:GetFrameLevel()+1)
    cache.scroll:SetScrollChild(cache.grid)
    -- Templates can specify their own strata; keep all cache decorations
    -- and scroll controls below the MEDIUM GearVault window.
    local function lowerTree(f)
        f:SetFrameStrata('LOW')
        for _,child in ipairs({f:GetChildren()}) do lowerTree(child) end
    end
    lowerTree(cache)
    cache.slots={}
    cache:Hide(); cache:SetScript('OnHide',clearCacheTooltip)
    anchorBankCache()
end
local function cacheSlot(i)
    local f=cache.slots[i]; if f then return f end
    f=CreateFrame('Frame',nil,cache.grid); f.GearVaultOwned=true; f.GearVaultCacheSlot=true; f:SetSize(CACHE_CELL,CACHE_CELL); f:EnableMouse(true)
    f:SetFrameStrata('LOW'); f:SetFrameLevel(cache.grid:GetFrameLevel()+1)
    slotArt(f,true)
    f.icon:SetDesaturated(false); f.icon:SetAlpha(1)
    f.count=f:CreateFontString(nil,'OVERLAY','NumberFontNormalSmall',3); f.count:SetPoint('BOTTOMRIGHT',-2,2)
    f:SetScript('OnEnter',function(self)
        local r=self.record; if not r then return end
        GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:SetHyperlink(r.link); GameTooltip:Show()
    end)
    f:SetScript('OnLeave',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    f:SetScript('OnHide',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    local api=smartSort(); if api then api.RegisterHoverTarget(f,function(self) return self.record end) end
    cache.slots[i]=f; return f
end
updateBankCache=function()
    if not frame or not db then return end
    if cacheToggle then cacheToggle:SetShown(not bankOpen) end
    if bankOpen or not frame:IsShown() or not db.showBankCache then if cache then cache:Hide() end; return end
    if not cache then makeBankCache() end
    local items=db.bank or {}
    local sw,sh=UIParent:GetWidth()/WINDOW_SCALE,UIParent:GetHeight()/WINDOW_SCALE
    local changed=cacheRendered~=items or cacheLayout~=db.bankLayout or cache.screenW~=sw or cache.screenH~=sh or not cache.rendered
    if changed then
        clearCacheTooltip()
        local layout,legacy=cacheLayoutFor(items,db.bankLayout)
        local map={}; for _,r in ipairs(items) do if r.bag and r.slot then map[posKey(r.bag,r.slot)]=r end end
        local total=0; for _,tab in ipairs(layout) do total=total+tab.size end
        local cols,w,h,viewH,frameW,frameH,scroll=cacheGeometry(total,sw,sh)
        cache:SetSize(frameW,frameH); cache.scroll:SetSize(w,viewH); cache.grid:SetSize(w,h)
        local bar=cache.scroll.ScrollBar or _G.GearVaultBankCacheScrollScrollBar
        if bar then bar:SetShown(scroll); if bar.SetValue then bar:SetValue(0) end end
        cache.scroll:EnableMouseWheel(scroll)
        cache.scroll:SetVerticalScroll(0)
        local i=0
        for _,tab in ipairs(layout) do
            for slot=1,tab.size do
                i=i+1
                local f=cacheSlot(i); local r=map[posKey(tab.bag,slot)]
                local col,row=(i-1)%cols,math.floor((i-1)/cols)
                f:ClearAllPoints(); f:SetPoint('TOPLEFT',cache.grid,'TOPLEFT',col*(CACHE_CELL+CACHE_GAP),-row*(CACHE_CELL+CACHE_GAP)); f.record=r
                f.icon:SetTexture(cachedIcon(r)); f.icon:SetShown(r~=nil)
                f.count:SetText(r and r.count and r.count>1 and tostring(r.count) or '')
                border(f,r,false); f:Show()
            end
        end
        for j=i+1,#cache.slots do cache.slots[j].record=nil; cache.slots[j]:Hide() end
        cacheRendered,cacheLayout=items,db.bankLayout; cache.screenW,cache.screenH=sw,sh; cache.rendered=true
        cache.legacy=legacy
        anchorBankCache()
    end
    local stamp=db.bankSeen and date('%d/%m/%Y %H:%M',db.bankSeen)
    cache.note:SetText(stamp or T('Aucun relevé','No snapshot'))
    cache.readOnly:SetText(cache.legacy and T('Ancien relevé','Old snapshot') or T('Lecture seule','Read only'))
    if not cache:IsShown() then anchorBankCache(); cache:Show() end
end

makeFrame=function()
    frame=CreateFrame('Frame','GearVaultFrame',UIParent,'ButtonFrameTemplate')
    frame:SetScale(WINDOW_SCALE); frame:SetSize(454,640); frame:SetFrameStrata('MEDIUM'); frame:SetFrameLevel(8); frame:SetClampedToScreen(true)
    if frame.SetToplevel then frame:SetToplevel(true) end
    if frame.SetClipsChildren then frame:SetClipsChildren(false) end
    -- Standard portrait panel, like the bank/character window, not a dialog.
    if ButtonFrameTemplate_HideButtonBar then pcall(ButtonFrameTemplate_HideButtonBar,frame) end
    local decorations={frame:GetChildren()}
    local function contentLevel()
        local level=frame:GetFrameLevel()
        for _,child in ipairs(decorations) do level=math.max(level,child:GetFrameLevel()) end
        return level+2
    end
    local function stabilizeLayers()
        local level=contentLevel()
        for _,p in pairs(panels) do
            if p:GetFrameLevel()~=level then p:SetFrameLevel(level) end
            for _,b in ipairs(p.buttons) do if b:GetFrameLevel()~=level+2 then b:SetFrameLevel(level+2) end end
            for _,b in ipairs(p.cosmetics) do if b:GetFrameLevel()~=level+2 then b:SetFrameLevel(level+2) end end
        end
    end
    local portraitSet=frame.SetPortraitToAsset and pcall(frame.SetPortraitToAsset,frame,'Interface\\Icons\\INV_Chest_Plate03')
    if not portraitSet then
        local portrait=frame.portrait or (frame.PortraitContainer and frame.PortraitContainer.portrait) or _G.GearVaultFramePortrait
        if portrait then portrait:SetTexture('Interface\\Icons\\INV_Chest_Plate03') end
    end
    frame:SetMovable(true); frame:EnableMouse(true); frame:RegisterForDrag('LeftButton')
    frame:SetScript('OnDragStart',function(self) self:StartMoving() end)
    frame:SetScript('OnDragStop',function(self)
        self:StopMovingOrSizing(); local point,_,relative,x,y=self:GetPoint(1); db.position={point=point,relative=relative,x=x,y=y}; stabilizeLayers(); anchorBankCache()
    end)
    if frame.SetTitle then frame:SetTitle('GearVault') elseif frame.TitleText then frame.TitleText:SetText('GearVault') else
        local title=frame:CreateFontString(nil,'OVERLAY','GameFontNormal'); title:SetPoint('TOP',0,-6); title:SetText('GearVault')
    end
    if frame.CloseButton then frame.CloseButton:SetScript('OnClick',function() frame:Hide() end) end
    local pos=db.position
    if type(pos)=='table' and type(pos.x)=='number' and type(pos.y)=='number' then
        frame:SetPoint(pos.point or 'CENTER',UIParent,pos.relative or 'CENTER',pos.x,pos.y)
    else frame:SetPoint('CENTER',UIParent,'CENTER',-170,0) end
    tinsert(UISpecialFrames,'GearVaultFrame')
    StaticPopupDialogs.GEARVAULT_IMPORT={text=T('Remplacer les pièces principales de %s par ton équipement porté ?','Replace %s main gear with currently equipped items?'),button1=ACCEPT,button2=CANCEL,timeout=0,whileDead=true,hideOnEscape=true,OnAccept=function(self,data) import(data) end}
    for i,role in ipairs(roles) do
        local p=CreateFrame('Frame',nil,frame); p.GearVaultOwned=true; p:SetSize(140,568); p:SetPoint('TOPLEFT',frame,'TOPLEFT',12+(i-1)*145,-36)
        p:SetFrameLevel(contentLevel())
        if p.SetClipsChildren then p:SetClipsChildren(false) end
        if i>1 then
            local divider=p:CreateTexture(nil,'ARTWORK'); divider:SetPoint('TOPLEFT',-3,-10); divider:SetPoint('BOTTOMLEFT',-3,6)
            divider:SetWidth(1); divider:SetColorTexture(.65,.48,.25,.38)
        end
        p.buttons={}; p.cosmetics={}; panels[role]=p
        local title=p:CreateFontString(nil,'ARTWORK','GameFontNormalLarge'); title:SetPoint('TOP',0,-8); title:SetText(role); title:SetTextColor(unpack(roleColors[i]))
        p.score=p:CreateFontString(nil,'ARTWORK','GameFontHighlightSmall'); p.score:SetPoint('TOP',0,-29)
        for col,slots in ipairs({paperLeft,paperRight}) do
            for row,slot in ipairs(slots) do
                local x,y=PAPER_X+(col-1)*2*PAPER_STEP,PAPER_Y-(row-1)*PAPER_STEP
                if cosmeticSlots[slot] then p.cosmetics[#p.cosmetics+1]=makeCosmetic(p,slot,x,y)
                else p.buttons[#p.buttons+1]=makeButton(p,role,slot,false,x,y) end
            end
        end
        for j,slot in ipairs(paperWeapons) do
            p.buttons[#p.buttons+1]=makeButton(p,role,slot,false,PAPER_X+(j-1)*PAPER_STEP,WEAPON_Y)
        end
        local label=p:CreateFontString(nil,'ARTWORK','GameFontNormalSmall'); label:SetPoint('TOP',0,-437); label:SetText('Alternatives')
        for j=1,3 do p.buttons[#p.buttons+1]=makeButton(p,role,j,true,PAPER_X+(j-1)*PAPER_STEP,ALT_Y) end
        local imp=CreateFrame('Button',nil,p,'UIPanelButtonTemplate'); imp:SetSize(120,22); imp:SetPoint('TOP',0,-498); imp:SetText(T('Importer','Import'))
        imp:SetScript('OnClick',function()
            if next(db.sets[role].slots) then StaticPopup_Show('GEARVAULT_IMPORT',role,nil,role) else import(role) end
        end)
        p.imp=imp
        local function transferButton(label,action,x)
            local b=CreateFrame('Button',nil,p,'UIPanelButtonTemplate'); b:SetSize(64,22); b:SetPoint('TOPLEFT',x,-522); b:SetText(label)
            b:SetScript('OnClick',function() local api=smartSort(); if api then api.TransferSet(role,action) end end)
            b:SetScript('OnEnter',function(self)
                GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:AddLine(label)
                GameTooltip:AddLine(action=='withdraw' and T('Banque vers sacs : ensemble et alternatives.','Bank to bags: set and alternatives.') or T('Sacs vers banque : ensemble et alternatives.','Bags to bank: set and alternatives.'),1,1,1,true)
                GameTooltip:AddLine(T('Les pièces portées restent équipées.','Equipped pieces stay equipped.'),.8,.8,.8,true)
                if not smartSort() then GameTooltip:AddLine(T('SmartSort requis pour le transfert.','SmartSort required for transfers.'),.8,.8,.8,true) end
                if not bankOpen then GameTooltip:AddLine(T('Ouvre la banque personnelle.','Open the personal bank.'),.8,.8,.8,true) end
                GameTooltip:Show()
            end)
            b:SetScript('OnLeave',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
            return b
        end
        p.withdraw=transferButton(T('Sortir','Withdraw'),'withdraw',5)
        p.deposit=transferButton(T('Ranger','Deposit'),'deposit',71)
        p.transferLine=p:CreateFontString(nil,'ARTWORK','GameFontHighlightSmall'); p.transferLine:SetPoint('TOP',0,-548); p.transferLine:SetWidth(134); p.transferLine:SetWordWrap(false)
        local hit=CreateFrame('Frame',nil,p); hit:SetPoint('TOPLEFT',3,-546); hit:SetSize(134,18); hit:EnableMouse(true)
        hit:SetScript('OnEnter',function(self) local st=transferStatus[role]; if st and st.detail then GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:AddLine(st.detail,1,1,1,true); GameTooltip:Show() end end)
        hit:SetScript('OnLeave',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    end
    local hint=frame:CreateFontString(nil,'ARTWORK','GameFontHighlightSmall'); hint:SetPoint('BOTTOMLEFT',16,13); hint:SetText(T('Glisser-déposer · Clic droit : retirer','Drag and drop · Right click: remove'))
    local pvp=CreateFrame('Button',nil,frame,'UIPanelButtonTemplate'); pvp:SetSize(90,22); pvp:SetPoint('BOTTOMRIGHT',-13,8)
    cacheToggle=CreateFrame('Button',nil,frame,'UIPanelButtonTemplate'); cacheToggle:SetSize(72,20)
    -- Align the two title-bar controls by their vertical centers.
    if frame.CloseButton then
        cacheToggle:SetPoint('RIGHT',frame.CloseButton,'LEFT',-4,0)
    else
        cacheToggle:SetPoint('TOPRIGHT',frame,'TOPRIGHT',-34,0)
    end
    cacheToggle:SetFrameStrata(frame:GetFrameStrata())
    cacheToggle:SetFrameLevel(math.max(frame:GetFrameLevel()+15,frame.CloseButton and frame.CloseButton:GetFrameLevel()+2 or 0))
    local function updateCacheToggle()
        cacheToggle:SetText(T('Banque','Bank'))
        cacheToggle:SetButtonState(db.showBankCache and 'PUSHED' or 'NORMAL', db.showBankCache)
    end
    cacheToggle:SetScript('OnClick',function()
        db.showBankCache=not db.showBankCache
        updateCacheToggle(); updateBankCache()
    end)
    local function layout()
        panels.PvP:SetShown(db.showPvP)
        frame:SetWidth(db.showPvP and 599 or 454)
        pvp:SetText(db.showPvP and 'PvP  −' or 'PvP  +')
        updateCacheToggle()
        stabilizeLayers(); anchorBankCache(); updateHighlights(); updateBankCache()
    end
    pvp:SetScript('OnClick',function() db.showPvP=not db.showPvP; layout() end)
    layout()
    frame:SetScript('OnShow',function()
        stabilizeLayers()
        if scanDirty and not sorting and not GetCursorInfo() then scan() else refresh() end
    end)
    frame:SetScript('OnHide',function() if cache then cache:Hide() end; if GameTooltip:IsShown() then local owner=GameTooltip:GetOwner(); if owner and owner.role and panels[owner.role] and owner:GetParent()==panels[owner.role] then GameTooltip:Hide() end end end)
    frame:Hide(); refresh()
end
local function capture(bag,slot)
    if not db or sorting then return end
    local link=cursorItem(); local r=byPosition[posKey(bag,slot)]
    origin=(link and r and sameLink(link,r.link)) and copy(r) or nil
    updateHighlights()
end
-- Bank decorations are passive, never modify clicks, slots, or sorting.
local bankMarks=setmetatable({},{__mode='k'})
local bankHooks=setmetatable({},{__mode='k'})
local paintQueued=false
local function schedulePaint()
    if not bankOpen or sorting or paintQueued then return end
    paintQueued=true
    C_Timer.After(.15,function() paintQueued=false; if bankOpen and not sorting and paintBank then paintBank() end end)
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
local function getBankMark(b)
    local mark=bankMarks[b]
    if not mark then
        mark=CreateFrame('Frame',nil,b); mark.GearVaultOwned=true
        mark:EnableMouse(false); mark:SetPoint('TOPRIGHT',b,'TOPRIGHT',-2,-2); mark:SetHeight(12)
        mark:SetFrameLevel(b:GetFrameLevel()+5)
        local bg=mark:CreateTexture(nil,'BACKGROUND'); bg:SetAllPoints(); bg:SetColorTexture(0,0,0,.83)
        mark.text=mark:CreateFontString(nil,'OVERLAY','GameFontNormalSmall'); mark.text:SetPoint('CENTER',0,0)
        bankMarks[b]=mark
    end
    return mark
end
local roleLetters={'|cffff856fD|r','|cff80db8aH|r','|cff80baffT|r','|cffd19affP|r'}
local function bankMembership(r)
    local parts={}
    for i,role in ipairs(roles) do
        local s=db.sets[role]; local found=false
        for _,group in ipairs({s.slots,s.alts}) do
            for _,x in pairs(group) do
                -- If both GUIDs exist, never label a different copy. With no GUID,
                -- require the complete item link and a unique resolved location.
                if r.guid and x.guid then found=r.guid==x.guid
                elseif sameLink(r.link,x.link) then
                    local status,match=lookup(x)
                    found=status=='bank' and match and match.bag==r.bag and match.slot==r.slot
                end
                if found then break end
            end
            if found then break end
        end
        if found then parts[#parts+1]=roleLetters[i] end
    end
    return table.concat(parts),#parts
end
paintBank=function()
    if not db then return end
    if not bankOpen then for _,m in pairs(bankMarks) do m:Hide() end; return end
    -- During a drag, the bank API can temporarily report an empty origin.
    if sorting or GetCursorInfo() then return end
    local validBags={}; for _,bag in ipairs(bagIDs(true)) do validBags[bag]=true end
    local seen={}
    local function visit(b,depth)
        if not b or b.GearVaultOwned or b.SmartSortOwned or seen[b] or depth>12 or not b.IsVisible or not b:IsVisible() then return end
        seen[b]=true
        local bag,slot=buttonPos(b,validBags)
        if bag then
            local link=call(C_Container.GetContainerItemLink,bag,slot)
            local r=key(link) and makeRecord(link,itemGUID(bag,slot),'bank',bag,slot)
            local label,n
            if r then label,n=bankMembership(r) end
            if n and n>0 then
                local mark=getBankMark(b); mark:SetWidth(math.max(12,n*9+3)); mark.text:SetText(label); mark:Show()
            elseif bankMarks[b] then bankMarks[b]:Hide() end
        end
        if b.GetChildren then for _,child in ipairs({b:GetChildren()}) do visit(child,depth+1) end end
    end
    for _,root in ipairs(bankRoots()) do visit(root,0) end
    for b,m in pairs(bankMarks) do if not seen[b] or not buttonPos(b,validBags) then m:Hide() end end
end
hookBank=function()
    for _,root in ipairs(bankRoots()) do
        if not bankHooks[root] then
            bankHooks[root]=true
            if root.HookScript then pcall(root.HookScript,root,'OnShow',schedulePaint) end
            for _,method in ipairs({'UpdateItems','Refresh','Update','RefreshItems','UpdateItemButtons','UpdateItemLayout','GenerateItemSlotsForSelectedTab','RefreshAllItemsForSelectedTab'}) do
                if type(root[method])=='function' then pcall(hooksecurefunc,root,method,schedulePaint) end
            end
        end
    end
end
local function makeMinimap()
    if not Minimap then return end
    local b=CreateFrame('Button','GearVaultMinimapButton',Minimap)
    b:SetSize(32,32); b:SetFrameStrata('MEDIUM'); b:SetFrameLevel(Minimap:GetFrameLevel()+8)
    local icon=b:CreateTexture(nil,'ARTWORK'); icon:SetSize(20,20); icon:SetPoint('CENTER'); icon:SetTexture('Interface\\Icons\\INV_Chest_Plate03')
    local border=b:CreateTexture(nil,'OVERLAY'); border:SetSize(53,53); border:SetPoint('TOPLEFT'); border:SetTexture('Interface\\Minimap\\MiniMap-TrackingBorder')
    b:SetHighlightTexture('Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight')
    local function place()
        local a=math.rad(db.minimapAngle); local radius=Minimap:GetWidth()/2+5
        b:ClearAllPoints(); b:SetPoint('CENTER',Minimap,'CENTER',math.cos(a)*radius,math.sin(a)*radius)
    end
    b:RegisterForClicks('LeftButtonUp'); b:RegisterForDrag('LeftButton')
    b:SetScript('OnClick',function() toggleFrame() end)
    b:SetScript('OnDragStart',function(self)
        self:SetScript('OnUpdate',function()
            local x,y=GetCursorPosition(); local scale=Minimap:GetEffectiveScale(); local cx,cy=Minimap:GetCenter()
            if not cx or not cy or not scale or scale==0 then return end
            local dx,dy=x/scale-cx,y/scale-cy
            if math.atan2 then db.minimapAngle=math.deg(math.atan2(dy,dx))
            elseif dx~=0 then db.minimapAngle=math.deg(math.atan(dy/dx))+(dx<0 and 180 or 0)
            else db.minimapAngle=dy>=0 and 90 or -90 end
            place()
        end)
    end)
    b:SetScript('OnDragStop',function(self) self:SetScript('OnUpdate',nil) end)
    b:SetScript('OnHide',function(self) self:SetScript('OnUpdate',nil) end)
    b:SetScript('OnEnter',function(self) GameTooltip:SetOwner(self,'ANCHOR_LEFT'); GameTooltip:AddLine('GearVault'); GameTooltip:AddLine(T('Clic : ouvrir / fermer','Click: open / close'),1,1,1); GameTooltip:Show() end)
    b:SetScript('OnLeave',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    place()
end
toggleFrame=function()
    if not db then return end
    if not frame then makeFrame() end
    if frame:IsShown() then
        frame:Hide()
    else
        bankOpenedVault=false
        frame:Show()
    end
end
local events=CreateFrame('Frame')
for _,e in ipairs({'PLAYER_LOGIN','PLAYER_ENTERING_WORLD','PLAYER_EQUIPMENT_CHANGED','BAG_UPDATE_DELAYED','BAG_UPDATE','BANKFRAME_OPENED','BANKFRAME_CLOSED','PLAYERBANKSLOTS_CHANGED','PLAYERBANKBAGSLOTS_CHANGED','BANK_TAB_SLOTS_CHANGED','PLAYERBANKTAB_SLOTS_CHANGED','GET_ITEM_INFO_RECEIVED','ITEM_DATA_LOAD_RESULT','CURSOR_CHANGED','PLAYER_REGEN_DISABLED','PLAYER_REGEN_ENABLED'}) do pcall(events.RegisterEvent,events,e) end
events:SetScript('OnEvent',function(_,event,id,success)
    if event=='PLAYER_LOGIN' then
        init(); makeMinimap()
        if GV.InitCompare then
            local ok,err=pcall(GV.InitCompare,function() return db end,metadata,lookup,roles,roleColors)
            if not ok then msg(T("Comparaison indisponible : ","Comparison unavailable: ")..tostring(err)) end
        end
        if C_Container and C_Container.PickupContainerItem then pcall(hooksecurefunc,C_Container,'PickupContainerItem',capture) end
        if PickupInventoryItem then pcall(hooksecurefunc,'PickupInventoryItem',function(slot) capture(nil,slot) end) end
        queue()
    elseif not db then return
    elseif event=='BANKFRAME_OPENED' then
        local firstOpen=not bankOpen
        bankOpen=true; bankReady=false
        if not frame then makeFrame() end
        if firstOpen then
            bankOpenedVault=not frame:IsShown()
            if bankOpenedVault then frame:Show() end
        end
        updateBankCache(); hookBank(); queue()
        C_Timer.After(.7,function() if bankOpen then hookBank(); queue(); schedulePaint() end end)
        C_Timer.After(1.8,function() if bankOpen then hookBank(); queue(); schedulePaint() end end)
    elseif event=='BANKFRAME_CLOSED' then
        bankOpen=false; bankReady=false
        transferStatus={}; updateTransferControls()
        if bankOpenedVault and frame then frame:Hide() end
        bankOpenedVault=false; updateBankCache(); paintBank(); queue()
    elseif event=='CURSOR_CHANGED' then
        if sorting then return end
        if not GetCursorInfo() then origin=nil; if scanDirty then queue() end end
        updateHighlights(); updateTransferControls()
    elseif event=='GET_ITEM_INFO_RECEIVED' or event=='ITEM_DATA_LOAD_RESULT' then
        -- Global item events also originate from Auctionator and other addons.
        local pending=id and pendingIDs[id]
        if pending then pendingIDs[id]=nil end
        if id and success~=false and (pending or trackedIDs[id] or unresolvedIDs[id]) then queue() end
    elseif event=='PLAYER_REGEN_DISABLED' or event=='PLAYER_REGEN_ENABLED' then updateHighlights(); updateTransferControls()
    elseif event=='PLAYERBANKSLOTS_CHANGED' or event=='PLAYERBANKBAGSLOTS_CHANGED' or event=='BANK_TAB_SLOTS_CHANGED' or event=='PLAYERBANKTAB_SLOTS_CHANGED' then
        if bankOpen then queue() end
    else queue() end
end)
SLASH_GEARVAULT1='/gv'; SLASH_GEARVAULT2='/gearvault'
SlashCmdList.GEARVAULT=toggleFrame

-- Optional versioned integration. No SmartSort implementation in GearVault.
local api=smartSort()
if api then
    api.RegisterPresetProvider({
        GetSets=function() return db and db.sets end,
        ResolveItem=lookup,
        BankReady=function() return bankReady end,
        OnTransferStatus=GV.SetTransferStatus,
        OnBusyChanged=function(active)
            sorting=active
            if not db then return end
            updateTransferControls()
            if active then origin=nil; updateHighlights()
            else queue() end
        end,
    })
end

if GV.BankCacheTest then GV.BankCacheTest({layout=cacheLayoutFor,geometry=cacheGeometry,readBag=readBag}) end
