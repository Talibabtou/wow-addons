local _,SS=...
local B=SS.SortBridge
local FR=GetLocale()=='frFR'
local function T(fr,en) return FR and fr or en end
local function msg(_) end -- Silent: retain existing control flow without chat output.
local C=C_Container
local function safe(fn,...)
    if type(fn)~='function' then return end
    local ok,a,b,c,d,e,f,g,h,i,j,k,l,m=pcall(fn,...)
    if ok and not (issecretvalue and issecretvalue(a)) then return a,b,c,d,e,f,g,h,i,j,k,l,m end
end
local function pos(b,s) return tostring(b)..':'..s end
local labels={permanent=T('Objets permanents','Permanent items'),tools=T('Outils de métiers','Profession tools'),potions=T('Potions','Potions'),elixirs=T('Élixirs et flacons','Elixirs and flasks'),food=T('Nourriture et boissons','Food and drink'),enhance=T('Améliorations et bandages','Enhancements and bandages'),gear=T('Équipements GearVault','GearVault equipment'),DPS='DPS',Heal='Heal',Tank='Tank',PvP='PvP',shared=T('Équipements partagés','Shared equipment'),quest=T('Objets de quête','Quest items'),craft=T('Composants et recettes','Materials and recipes'),gap=T('ESPACE LIBRE','FREE SPACE'),othergear=T('Équipements non référencés','Unassigned equipment'),misc=T('Divers','Miscellaneous'),junk=T('Objets gris','Junk')}
local defaults={bags={'permanent','tools','potions','elixirs','food','enhance','gear','quest','craft','gap','othergear','misc','junk'},bank={'DPS','Heal','Tank','PvP','shared','othergear','craft','potions','elixirs','food','enhance','permanent','tools','quest','misc','junk','gap'}}
local anatomy={INVTYPE_HEAD=1,INVTYPE_NECK=2,INVTYPE_SHOULDER=3,INVTYPE_CLOAK=4,INVTYPE_CHEST=5,INVTYPE_ROBE=5,INVTYPE_WRIST=6,INVTYPE_HAND=7,INVTYPE_WAIST=8,INVTYPE_LEGS=9,INVTYPE_FEET=10,INVTYPE_FINGER=11,INVTYPE_TRINKET=12,INVTYPE_WEAPON=13,INVTYPE_2HWEAPON=13,INVTYPE_WEAPONMAINHAND=13,INVTYPE_WEAPONOFFHAND=14,INVTYPE_SHIELD=14,INVTYPE_HOLDABLE=14,INVTYPE_RELIC=15,INVTYPE_RANGED=15,INVTYPE_RANGEDRIGHT=15}
local cfg,job,options,hover,refreshUI,openOptions,start,stop
local mode='bags'
local widgets=setmetatable({},{__mode='k'})
local sortButtons=setmetatable({},{__mode='k'})
local layoutHooks=setmetatable({},{__mode='k'})
local queueUI,clearHoverForSort,hideLockClicks,reconcileLocks,refreshVendorGuard,refreshBusyShields,restoreClickShields
local updateSortState, invalidateSortState, updateSortControls
local states, dirty = {}, {bags=true,bank=true}
local bagsVisible, autoPending = false, false
local autoReadyAt,autoWake = 0,false
local pendingItemIDs={}
local optionRun
local heldPin
local moveHints=setmetatable({},{__mode="k"})
local missingSince=setmetatable({},{__mode="k"})
local layoutDirty=true
local altClicksActive=false
local visibleSlots={}
local virtualGlows=setmetatable({},{__mode='k'})
local equippedGlows=setmetatable({},{__mode='k'})
local hoverRecords=setmetatable({},{__mode='k'})
local refreshHover
local scheduleStep, step
local lastSort={}
local equippedNames={[1]='Head',[2]='Neck',[3]='Shoulder',[15]='Back',[5]='Chest',[9]='Wrist',[10]='Hands',[6]='Waist',[7]='Legs',[8]='Feet',[11]='Finger0',[12]='Finger1',[13]='Trinket0',[14]='Trinket1',[16]='MainHand',[17]='SecondaryHand',[18]='Ranged'}
local function copy(a) local b={} for i,v in ipairs(a) do b[i]=v end return b end
local function init()
    local db=B.db(); if not db then return end
    db.smartSort=type(db.smartSort)=='table' and db.smartSort or {}
    cfg=db.smartSort
    cfg.locks=type(cfg.locks)=='table' and cfg.locks or {}
    for scope,order in pairs(defaults) do
        local old=cfg[scope]; local new,seen,allowed={},{},{}
        for _,k in ipairs(order) do allowed[k]=true end
        if type(old)=='table' then for _,k in ipairs(old) do if allowed[k] and not seen[k] then new[#new+1]=k; seen[k]=true end end end
        for _,k in ipairs(order) do if not seen[k] then new[#new+1]=k end end
        cfg[scope]=new
    end
    if cfg.merge==nil then cfg.merge=true end
    if cfg.autoOpen==nil then cfg.autoOpen=false end
    cfg.adaptiveSpeed=type(cfg.adaptiveSpeed)=='table' and cfg.adaptiveSpeed or {}
    cfg.adaptiveGood=type(cfg.adaptiveGood)=='table' and cfg.adaptiveGood or {}
end
local function itemAt(b,s)
    local info=safe(C.GetContainerItemInfo,b,s)
    if not info then if safe(C.GetContainerItemID,b,s) then return nil,'loading' end; return false end
    local link=info.hyperlink or safe(C.GetContainerItemLink,b,s)
    local k=B.key(link)
    if not k or not info.itemID then return nil,'loading' end
    return {bag=b,slot=s,id=info.itemID,link=link,key=k,count=info.stackCount or 1,locked=info.isLocked,quality=info.quality,bound=info.isBound,guid=B.guid(b,s)}
end
local function identity(a,b,stack)
    if not a or not b then return a==b end
    if a.key~=b.key then return false end
    if a.bound~=nil and b.bound~=nil and a.bound~=b.bound then return false end
    if not stack and a.guid and b.guid then return a.guid==b.guid end
    return true
end
local function equal(a,b)
    if a==false or b==false then return a==b end
    if not a or not b then return false end
    return identity(a,b,(a.max or b.max or 1)>1 or a.count>1 or b.count>1) and a.count==b.count
end
-- A pin follows its physical item, not the slot. Never prune on a transient
-- empty origin (cursor, bank acknowledgement, or an inventory refresh).
local function lockMatches(l,r)
    if not l or not r then return false end
    if l.guid and r.guid then return l.guid==r.guid end
    return l.key==r.key and (l.bound==nil or r.bound==nil or l.bound==r.bound)
end
local function isPinned(b,s,r)
    return lockMatches(cfg.locks[pos(b,s)],r)
end
local function splitPos(k)
    local b,s=k:match('^(-?%d+):(%d+)$'); return tonumber(b),tonumber(s)
end
-- Normal refresh reads only the pinned positions. Search the inventory by
-- GUID only when a pin has actually lost its original item. A post-pickup
-- destination hint also handles stacks and clients which omit GUIDs.
reconcileLocks=function()
    if not cfg or job or GetCursorInfo() then return true end
    heldPin=nil
    if not next(cfg.locks) then return true end
    local accessible={}
    for _,b in ipairs(B.bagIDs(false)) do accessible[b]=true end
    if B.bankOpen() then for _,b in ipairs(B.bagIDs(true)) do accessible[b]=true end end
    local old=cfg.locks; local out,missing={},{}; local unsettled=false
    local function equipmentSlot(k) return k and tonumber(k:match('^e:(%d+)$')) end
    local function read(k)
        if not k then return nil end
        local e=equipmentSlot(k)
        if e then
            local link=safe(GetInventoryItemLink,'player',e)
            local key=B.key(link)
            if key then return {key=key,link=link,id=tonumber(key:match('^item:(%d+)')),guid=B.guid(nil,e)} end
            if safe(GetInventoryItemID,'player',e) then return nil end
            return false
        end
        local b,s=splitPos(k)
        if not b or not accessible[b] then return nil end
        local n=safe(C.GetContainerNumSlots,b)
        if not n or n==0 then return nil end
        if s>n then return false end
        return itemAt(b,s)
    end
    local function place(k,l,r)
        if out[k] then return false end
        if r then l.guid=r.guid or l.guid; l.key=r.key; l.bound=r.bound; l.id=r.id or l.id end
        out[k]=l
        moveHints[l]=nil; missingSince[l]=nil
        return true
    end
    for k,l in pairs(old) do
        local b=splitPos(k); local e=equipmentSlot(k); local r=read(k); local hint=moveHints[l]; local dest=hint and read(hint.k)
        -- A merge can replace the source GUID. Only accept that on an
        -- explicitly observed destination, never on a random identical stack.
        local destMatch=dest and (lockMatches(l,dest) or (l.stack and l.key==dest.key))
        if not e and not accessible[b] and not hint then
            out[k]=l -- closed bank: no search or pruning
        elseif hint and hint.k and hint.k~=k and destMatch and not lockMatches(l,r) then
            place(hint.k,l,dest)
        elseif lockMatches(l,r) then
            -- A right-click bank move may be acknowledged asynchronously.
            place(k,l,r)
            if hint and hint.bank and GetTime()<hint.untilTime then moveHints[l]=hint end
        else
            missing[#missing+1]={k=k,l=l,equipped=e~=nil}
        end
    end
    local wanted,needFallback={},false
    for _,m in ipairs(missing) do
        local hint=moveHints[m.l]
        if m.l.guid then wanted[m.l.guid]=true end
        if not m.l.guid or (hint and hint.bank and m.l.stack) then needFallback=true end
    end
    local found,candidates={},{}
    local function consider(k,guid)
        if guid and wanted[guid] then found[guid]=k end
        if needFallback then
            local r=read(k)
            if r then candidates[#candidates+1]={k=k,r=r} end
        end
    end
    if next(wanted) or needFallback then
        for b in pairs(accessible) do
            for slot=1,(safe(C.GetContainerNumSlots,b) or 0) do consider(pos(b,slot),B.guid(b,slot)) end
        end
        for _,slot in ipairs(B.slots or {}) do consider('e:'..slot,B.guid(nil,slot)) end
    end
    local function fallback(m)
        local hint=moveHints[m.l]; local target,ambiguous
        for _,c in ipairs(candidates) do
            local e=equipmentSlot(c.k); local b=splitPos(c.k)
            local oppositeBank=hint and hint.bank and b and hint.targetBags[b]
            local before=oppositeBank and hint.before and hint.before[c.k]
            local bankMatch=oppositeBank and hint.before and c.r.key==m.l.key
                and (m.l.bound==nil or c.r.bound==nil or m.l.bound==c.r.bound)
                and (not before or c.r.count>before)
            local equipmentMove=not hint or not hint.bank
            equipmentMove=equipmentMove and not m.l.guid and ((m.equipped and not e) or (not m.equipped and e))
            if c.k~=m.k and not out[c.k] and not old[c.k] and (bankMatch or (equipmentMove and lockMatches(m.l,c.r))) then
                if target then ambiguous=true; break end
                target=c.k
            end
        end
        if not ambiguous then return target end
    end
    for _,m in ipairs(missing) do
        local k,l=m.k,m.l
        local hint=moveHints[l]
        local target=l.guid and found[l.guid]
        local inferred=false
        if not target and (not l.guid or (hint and hint.bank and l.stack)) then target=fallback(m); inferred=target~=nil end
        local r=target and read(target)
        if target and r and (lockMatches(l,r) or inferred) and place(target,l,r) then
            -- Equipped positions are persisted as e:<inventory slot>.
        else
            local hint=moveHints[l]; local now=GetTime()
            if hint and now>hint.untilTime then moveHints[l]=nil; hint=nil end
            if hint then unsettled=true end
            -- Equipment and bag events may arrive in different frames.
            -- Keep the old pin briefly instead of deleting it during that gap.
            missingSince[l]=missingSince[l] or now
            if (hint or read(k)==nil or now-missingSince[l]<2) and not out[k] then out[k]=l end
        end
    end
    cfg.locks=out
    return not unsettled
end
-- Only observe native pickup calls. Never replace protected game APIs.
local function observePickup(b,s)
    if not cfg or job then return end
    local k=pos(b,s); local before=cfg.locks[k]; local previous=heldPin
    local typ,id,link=GetCursorInfo(); local key=B.key(link)
    if previous then moveHints[previous]={k=k,untilTime=(safe(GetTime) or 0)+12} end
    heldPin=nil
    if typ=='item' and before and before~=previous and (key==before.key or (not key and id==before.id)) then
        heldPin=before
    elseif typ=='item' and previous and (key==previous.key or (not key and id==previous.id)) then
        heldPin=previous
    end
    if not typ and (before or previous or next(moveHints)) then
        reconcileLocks()
        if refreshUI and not InCombatLockdown() then refreshUI() end
    end
    if queueUI then queueUI(false) end
end
local function merchantOpen() return MerchantFrame and MerchantFrame:IsShown() end
local function cancelProtectedCursor()
    if not heldPin or not GetCursorInfo() then return false end
    safe(ClearCursor); return true
end
local function protectDelete(which)
    if (which=='DELETE_ITEM' or which=='DELETE_GOOD_ITEM' or which=='DELETE_QUEST_ITEM') and heldPin and GetCursorInfo() then
        safe(StaticPopup_Hide,which); cancelProtectedCursor()
    end
end
local junkGuard
refreshVendorGuard=function()
    local button=_G.MerchantSellAllJunkButton or (MerchantFrame and MerchantFrame.SellAllJunkButton)
    if not button or InCombatLockdown() then return end
    local protect=false
    if merchantOpen() and job then
        protect=true
    elseif merchantOpen() and cfg then
        local bags={}; for _,b in ipairs(B.bagIDs(false)) do bags[b]=true end
        for k,l in pairs(cfg.locks) do
            local b,slot=splitPos(k)
            if bags[b] then local r=itemAt(b,slot); if lockMatches(l,r) and (r.quality==0 or r.quality==nil) then protect=true; break end end
        end
    end
    if protect and not junkGuard then
        junkGuard=CreateFrame('Button',nil,button); junkGuard.SmartSortOwned=true
        junkGuard:SetAllPoints(button); junkGuard:SetFrameLevel(button:GetFrameLevel()+15)
        junkGuard:RegisterForClicks('AnyUp','AnyDown')
        junkGuard:SetScript('OnClick',function() end)
        junkGuard:SetScript('OnEnter',function(self)
            GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:SetText(T('Objet gris verrouillé : vente groupée bloquée.','Locked junk: bulk selling blocked.')); GameTooltip:Show()
        end)
        junkGuard:SetScript('OnLeave',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    end
    if junkGuard then junkGuard:SetShown(protect) end
end
local function metadata(r)
    local getter=C_Item and C_Item.GetItemInfo or GetItemInfo
    local name,_,q,level,_,_,_,max,equip,_,_,class,sub=safe(getter,r.link)
    if not name or not max or class==nil or sub==nil then
        pendingItemIDs[r.id]=true
        if C_Item and C_Item.RequestLoadItemDataByID then safe(C_Item.RequestLoadItemDataByID,r.id) end
        return false
    end
    r.name=name; r.quality=q or r.quality or 0; r.level=level or 0; r.max=max; r.equip=equip; r.class=class; r.sub=sub
    return true
end
local function membership(r)
    local found={}; if not r then return found end
    local sets=B.sets(); if not next(sets) then return found end
    for _,role in ipairs(B.roles) do
        local set=sets[role]
        for _,group in ipairs({set and set.slots or {},set and set.alts or {}}) do
            for _,x in pairs(group) do
                local k=B.key(x.link)
                if (r.guid and x.guid and r.guid==x.guid) or (not (r.guid and x.guid) and k and k==r.key) then
                    -- For duplicate links without GUIDs, only use a resolved unique physical copy.
                    local ok=r.guid and x.guid and r.guid==x.guid
                    if not ok then
                        local status,m=B.lookup(x)
                        ok=m and (status=='equipped' or status=='bag' or status=='bank') and m.bag==r.bag and m.slot==r.slot
                            and B.key(m.link)==r.key
                    end
                    if ok then found[role]=true; break end
                end
            end
            if found[role] then break end
        end
    end
    return found
end
local function countRoles(m) local n,last=0; for _,r in ipairs(B.roles) do if m[r] then n=n+1; last=r end end; return n,last end

local setTooltipCache={}
local function itemName(r)
    return r and r.link and r.link:match('|h%[(.-)%]|h') or nil
end
local function setMembers(r)
    local found={}
    if not r or not r.link or not C_TooltipInfo or not C_TooltipInfo.GetHyperlink then return found end
    local k=B.key(r.link) or r.link
    local cached=setTooltipCache[k]
    if cached~=nil then return cached end
    local ok,data=pcall(C_TooltipInfo.GetHyperlink,r.link)
    if not ok or type(data)~='table' or type(data.lines)~='table' then setTooltipCache[k]=found; return found end
    local active=false
    for _,line in ipairs(data.lines) do
        local raw=(line.leftText or ''):gsub('|c%x%x%x%x%x%x%x%x',''):gsub('|r','')
        raw=raw:gsub('^%s+',''):gsub('%s+$','')
        if raw:match('%(%d+/%d+%)$') then
            active=true
        elseif active then
            if raw=='' then break end
            if raw:match('^%(%d+%)') or raw:match('^%d+%s+Ensemble') or raw:match('^Set%s*:%s*') then break end
            found[raw]=true
        end
    end
    local name=itemName(r)
    if name then found[name]=true end
    setTooltipCache[k]=found
    return found
end
local function sameSetPiece(members,r)
    if not members or not next(members) or not r then return false end
    local n=itemName(r)
    return n and members[n] or false
end
local permanentIDs={[6948]=true,[11000]=true,[17690]=true,[18250]=true}
local toolIDs={[2901]=true,[7005]=true,[5956]=true,[6218]=true,[6339]=true,[11130]=true,[11145]=true,[16207]=true,[4470]=true,[6256]=true,[6365]=true,[6366]=true,[6367]=true,[12225]=true,[19022]=true,[19970]=true,[19972]=true}
local function category(r,scope)
    if r.quality==0 then return 'junk' end
    if permanentIDs[r.id] then return 'permanent' end
    if toolIDs[r.id] or r.class==5 then return 'tools' end
    local n,role=countRoles(membership(r))
    if n>0 then return scope=='bags' and 'gear' or (n>1 and 'shared' or role) end
    if r.class==12 then return 'quest' end
    if r.class==0 then
        if r.sub==1 then return 'potions' elseif r.sub==2 or r.sub==3 then return 'elixirs' elseif r.sub==5 then return 'food' elseif r.sub==6 or r.sub==7 then return 'enhance' end
        local name=r.name:lower()
        if name:find('potion',1,true) then return 'potions' end
        if name:find('élixir',1,true) or name:find('elixir',1,true) or name:find('flacon',1,true) or name:find('flask',1,true) then return 'elixirs' end
        if name:find('huile',1,true) or name:find('oil',1,true) or name:find('aiguiser',1,true) or name:find('sharpening',1,true) or name:find('bandage',1,true) or name:find('weightstone',1,true) or name:find('pierre de lest',1,true) then return 'enhance' end
        return 'food'
    end
    if r.class==8 then return 'enhance' end
    if r.class==2 or r.class==4 or anatomy[r.equip] then return 'othergear' end
    if r.class==3 or r.class==6 or r.class==7 or r.class==9 or r.class==10 or r.class==11 then return 'craft' end
    if r.class==13 then return 'permanent' end
    return 'misc'
end
local function validBags()
    local v={}; for _,b in ipairs(B.bagIDs(false)) do v[b]='bags' end
    if B.bankOpen() then for _,b in ipairs(B.bagIDs(true)) do v[b]='bank' end end
    return v
end
local function roots()
    local out=B.roots(); if ContainerFrameCombinedBags then out[#out+1]=ContainerFrameCombinedBags end
    return out
end
local function visitButtons(fn)
    local v=validBags(); local seen={}
    local function walk(f,depth)
        if not f or f.GearVaultOwned or f.SmartSortOwned or seen[f] or depth>12 or not f.IsVisible or not f:IsVisible() then return end
        seen[f]=true
        local b,s=B.buttonPos(f,v)
        if b and not f.isBag and not f.isBagSlot and s<=(safe(C.GetContainerNumSlots,b) or 0) then fn(f,b,s,v[b]) end
        if f.GetChildren then for _,child in ipairs({f:GetChildren()}) do walk(child,depth+1) end end
    end
    for _,f in ipairs(roots()) do walk(f,0) end
end
local function scopeAllowed(scope, ownCursor)
    if SS.SaleActive and SS.SaleActive() then return false,T('Vente en cours.','Sale in progress.') end
    if InCombatLockdown() then return false,T('Quitte le combat.','Leave combat.') end
    if scope=='bank' and not B.bankOpen() then return false,T('Ouvre ta banque personnelle.','Open your personal bank.') end
    local panel=(_G.BankFrame and _G.BankFrame.BankPanel) or _G.BankPanel
    if scope=='bank' and panel and panel.GetActiveBankType and Enum and Enum.BankType then
        local bt=safe(panel.GetActiveBankType,panel)
        if bt and bt~=Enum.BankType.Character then return false,T('Banque personnelle uniquement.','Personal bank only.') end
    end
    if GetCursorInfo() and not ownCursor then return false,T('Libère le curseur.','Clear the cursor.') end
    if MailFrame and MailFrame:IsShown() or TradeFrame and TradeFrame:IsShown() then
        return false,T('Ferme le courrier ou l’échange.','Close mail or trade.')
    end
    if scope=='bank' and (MerchantFrame and MerchantFrame:IsShown() or AuctionHouseFrame and AuctionHouseFrame:IsShown()) then
        return false,T('Ferme le marchand ou l’hôtel des ventes.','Close merchant or auction house.')
    end
    return true
end
local function isReagentBag(b)
    return Enum and Enum.BagIndex and b==Enum.BagIndex.ReagentBag
end
local function eligible(b,scope)
    -- The dedicated reagent bag is sorted within its own partition.
    local reagent=isReagentBag(b)
    if reagent and scope~='bags' then return false end
    local n=safe(C.GetContainerNumSlots,b)
    if not n or n==0 then return false end
    local _,family=safe(C.GetContainerNumFreeSlots,b)
    -- Other specialized bags stay excluded. The dedicated reagent bag
    -- accepts only moves within itself, irrespective of its reported family.
    if not reagent and family~=0 and not (family==nil and (b==0 or b==(BANK_CONTAINER or -1))) then return false end
    if b==0 and safe(C.GetBackpackAutosortDisabled) then return false end
    if Enum and Enum.BagSlotFlags and Enum.BagSlotFlags.DisableAutoSort and safe(C.GetBagSlotFlag,b,Enum.BagSlotFlags.DisableAutoSort) then return false end
    return true,n
end
local function snapshot(scope,cachedLayout,readOnly)
    local list,reagents,coords={},{},{}
    local function coord(f,b,s,sc)
        if sc==scope then local x,y=f:GetCenter(); if x and y then local scale=f:GetEffectiveScale(); coords[pos(b,s)]={x=x*scale,y=y*scale} end end
    end
    if cachedLayout then
        local valid=validBags()
        for f,w in pairs(visibleSlots) do
            if f:IsVisible() then local b,s=B.buttonPos(f,valid); if b then coord(f,b,s,valid[b]) end end
        end
    else visitButtons(coord) end
    for order,b in ipairs(B.bagIDs(scope=='bank')) do
        local ok,n=eligible(b,scope)
        local target=isReagentBag(b) and reagents or list
        if ok then for s=1,n do
            local r,err=itemAt(b,s)
            if err then return nil,T('Données d’objet en cours de chargement. Réessaie.','Item data loading. Try again.') end
            if r and r.locked and not readOnly then return nil,T('Un objet est occupé par le jeu. Réessaie.','An item is busy. Try again.') end
            if r then
                if not metadata(r) then return nil,T('Données d’objet en cours de chargement. Réessaie.','Item data loading. Try again.') end
                r.pin=isPinned(b,s,r) and cfg.locks[pos(b,s)] or nil
            end
            target[#target+1]={bag=b,slot=s,item=r,order=order,coord=coords[pos(b,s)]}
        end end
    end
    -- The bank can be paged: always sort across purchased tabs in physical display order,
    -- not the currently displayed page first. For bags, honor the actual visual grid.
    local function physicalOrder(a,b)
        if scope=='bank' then
            if a.order~=b.order then return a.order<b.order end
            return a.slot<b.slot
        end
        if a.coord and b.coord then
            local ay,by=math.floor(a.coord.y/4+.5),math.floor(b.coord.y/4+.5)
            if ay~=by then return ay>by end
            if a.coord.x~=b.coord.x then return a.coord.x<b.coord.x end
        elseif a.coord or b.coord then return a.coord~=nil end
        if a.order~=b.order then return a.order<b.order end
        return a.slot<b.slot
    end
    local function arrange(part)
        if scope=='bags' then
            local n=0
            for _,p in ipairs(part) do if p.coord then n=n+1 end end
            -- Never mix visual coordinates and fallback bag indices: the
            -- resulting permutation changes as the combined frame opens.
            if n>0 and n<#part then
                if ContainerFrameCombinedBags and ContainerFrameCombinedBags:IsVisible() then return false end
                for _,p in ipairs(part) do p.coord=nil end
            end
        end
        table.sort(part,physicalOrder)
        return true
    end
    if scope=='bags' and #list>0 and ContainerFrameCombinedBags and ContainerFrameCombinedBags:IsVisible() then
        -- Even zero coordinates can mean that FlareUI has not built its grid yet.
        local any=false; for _,p in ipairs(list) do if p.coord then any=true; break end end
        if not any then return nil,T('Disposition des sacs en cours de chargement.','Bag layout still loading.') end
    end
    if not arrange(list) or not arrange(reagents) then return nil,T('Disposition des sacs en cours de chargement.','Bag layout still loading.') end
    return list,nil,reagents
end
-- Pure deterministic planner: merge first, then build desired slot order. No game calls.
local function planMerge(list,available)
    local blocked=false
    for i,d in ipairs(list) do
        local a=d.item
        if a and not a.pin and a.max>1 and a.count<a.max then
            for j=i+1,#list do
                local b=list[j].item
                if b and not b.pin and b.max>1 and b.count<b.max and identity(a,b,true) then
                    if not available or (available(d) and available(list[j])) then return j,i,math.min(a.max-a.count,b.count) end
                    blocked=true
                end
            end
        end
    end
    return nil,nil,nil,blocked
end
-- Flexible blocks keep existing positions; gear is ordered by item level,
-- and preset gear by anatomy then item level. Group identical stacks without
-- imposing an alphabetical order on consumables or materials.
local function planOrder(list,order,scope)
    local rank={}; for i,k in ipairs(order) do rank[k]=i end
    local groups,at,ordered={},{},{}
    local function groupFor(r)
        local cat=category(r,scope)
        local pinned=not not r.pin
        local preset=cat=='gear' or cat=='shared' or cat=='DPS' or cat=='Heal' or cat=='Tank' or cat=='PvP'
        local anatomical=preset and (anatomy[r.equip] or 99) or 0
        local level=(preset or cat=='othergear') and (r.level or 0) or 0
        local k=(pinned and '1:' or '0:')..cat..':'..anatomical..':'..level
        local g=groups[k]
        if not g then
            g={rank=rank[cat] or 999,pinned=pinned,anatomical=anatomical,level=level,items={},key=k}
            groups[k]=g; ordered[#ordered+1]=g
        end
        return g
    end
    local empty={rank=rank.gap,pinned=false,anatomical=0,level=0,items={},key='empty'}
    ordered[#ordered+1]=empty
    for i,p in ipairs(list) do
        local g=p.item and groupFor(p.item) or empty
        at[i]=g; g.items[#g.items+1]=i
    end
    table.sort(ordered,function(a,b)
        if a.pinned~=b.pinned then return a.pinned end
        if a.rank~=b.rank then return a.rank<b.rank end
        if a.anatomical~=b.anatomical then return a.anatomical<b.anatomical end
        if a.level~=b.level then return a.level>b.level end
        return a.key<b.key
    end)
    local target,desired,used={},{},{}
    local n=0
    for _,g in ipairs(ordered) do
        for _=1,#g.items do n=n+1; target[n]=g end
    end
    -- Keep all already-valid positions, including any empty slots in the gap.
    for i,p in ipairs(list) do
        if at[i]==target[i] then desired[i]=p.item; used[i]=true end
    end
    -- Resolve reciprocal category mismatches first: one direct swap fixes two.
    for i,p in ipairs(list) do
        if not used[i] then
            for _,j in ipairs(target[i].items) do
                if j~=i and not used[j] and target[j]==at[i] then
                    desired[i]=list[j].item; desired[j]=p.item; used[i]=true; used[j]=true; break
                end
            end
        end
    end
    -- Remaining category cycles: fill targets with unused physical items.
    local assigned={}
    for i=1,#list do if used[i] then assigned[i]=true end end
    for i=1,#list do
        if not used[i] then
            for _,j in ipairs(target[i].items) do
                if not assigned[j] then desired[i]=list[j].item; assigned[j]=true; break end
            end
        end
    end
    -- Group identical stackable items inside each category/pin block. First
    -- reserve a contiguous range for each repeated stack type, preferring the
    -- range that already contains the most of its stacks. Keep singletons in
    -- their existing positions whenever possible. If fragmentation prevents a
    -- placement, fall back to stable first-appearance order for that block.
    local first=1
    for _,g in ipairs(ordered) do
        local size=#g.items
        if g~=empty and size>1 then
            local kinds,byKey,kindAt={},{},{}
            for i=first,first+size-1 do
                local r=desired[i]
                local k=(r.max or 1)>1 and (r.key..':'..tostring(r.bound)) or nil
                local kind=k and byKey[k]
                if not kind then
                    kind={indices={},first=i}; kinds[#kinds+1]=kind
                    if k then byKey[k]=kind end
                end
                kind.indices[#kind.indices+1]=i; kindAt[i]=kind
            end
            local repeated={}
            for _,kind in ipairs(kinds) do if #kind.indices>1 then repeated[#repeated+1]=kind end end
            if #repeated>0 then
                table.sort(repeated,function(a,b)
                    if #a.indices~=#b.indices then return #a.indices>#b.indices end
                    return a.first<b.first
                end)
                local occupied,placed,failed={},{},false
                for _,kind in ipairs(repeated) do
                    local count=#kind.indices
                    local best,score,distance
                    for i=first,first+size-count do
                        local free,hits=true,0
                        for j=i,i+count-1 do
                            if occupied[j] then free=false; break end
                            if kindAt[j]==kind then hits=hits+1 end
                        end
                        local dist=math.abs(i-kind.first)
                        if free and (not best or hits>score or (hits==score and dist<distance)) then best,score,distance=i,hits,dist end
                    end
                    if not best then failed=true; break end
                    for j=best,best+count-1 do occupied[j]=kind end
                end
                if failed then
                    occupied={}; local i=first
                    for _,kind in ipairs(kinds) do
                        for _=1,#kind.indices do occupied[i]=kind; i=i+1 end
                    end
                else
                    for _,kind in ipairs(kinds) do
                        if #kind.indices==1 and not occupied[kind.first] then occupied[kind.first]=kind end
                    end
                    local i=first
                    for _,kind in ipairs(kinds) do
                        if #kind.indices==1 and occupied[kind.first]~=kind then
                            while occupied[i] do i=i+1 end
                            occupied[i]=kind
                        end
                    end
                end
                -- Keep matching physical copies at the same indices first.
                local consumed={}
                for i=first,first+size-1 do
                    if occupied[i]==kindAt[i] then placed[i]=desired[i]; consumed[i]=true end
                end
                for i=first,first+size-1 do
                    if not placed[i] then
                        for _,j in ipairs(occupied[i].indices) do
                            if not consumed[j] then placed[i]=desired[j]; consumed[j]=true; break end
                        end
                    end
                end
                for i=first,first+size-1 do desired[i]=placed[i] end
            end
        end
        first=first+size
    end
    return desired
end
local function orderEqual(a,b)
    if a and b and (not not a.pin ~= not not b.pin) then return false end
    if a and b and (a.max or b.max or 1)>1 then return identity(a,b,true) end
    return equal(a,b)
end
-- Fill final item destinations, never walk empty slots forward one by one.
-- Prefer direct moves into an empty final destination, then resolve occupied cycles.
local function nextSwap(list,desired,available)
    local swapSrc,swapDst,missing,blocked
    -- Reverse insertion keeps the original ascending source preference.
    -- Keys narrow candidates only. Still check GUID, pin, binding and availability.
    local first,following={},{}
    for j=#list,1,-1 do
        local r=list[j].item
        if r and not orderEqual(r,desired[j]) then
            local k=r.key or false
            following[j]=first[k]
            first[k]=j
        end
    end
    for i,p in ipairs(list) do
        local target=desired[i]
        if target and not orderEqual(p.item,target) then
            local source,found
            local j=first[target.key or false]
            while j do
                local q=list[j]
                if j~=i and orderEqual(q.item,target) then
                    found=true
                    if not available or (available(p) and available(q)) then source=j; break end
                end
                j=following[j]
            end
            if not found then missing=true
            elseif not source then blocked=true
            elseif not p.item then return source,i
            elseif not swapSrc then swapSrc,swapDst=source,i end
        end
    end
    if missing then return nil,nil,'inconsistent' end
    if swapSrc then
        local a,b=list[swapSrc].item,list[swapDst].item
        if a and b and identity(a,b,true) and (a.max>1 or b.max>1) and (a.pin or b.pin) and (a.count<a.max and b.count<b.max) then
            local hasEmpty=false
            for i,p in ipairs(list) do
                if not p.item then
                    hasEmpty=true
                    if not available or available(p) then return swapDst,i end
                end
            end
            return nil,nil,hasEmpty and 'wait' or 'protected-stacks'
        end
        return swapSrc,swapDst
    end
    if blocked then return nil,nil,'wait' end
    for i,p in ipairs(list) do
        if not orderEqual(p.item,desired[i]) then return nil,nil,'inconsistent' end
    end
end
-- Same planner as the actual sorter: no simulated moves or protected API calls.
local function partitionState(list,scope)
    if cfg.merge and planMerge(list) then return 'needed' end
    local desired=planOrder(list,cfg[scope],scope)
    local si,_,err=nextSwap(list,desired)
    if err then return 'unknown' end
    return si and 'needed' or 'sorted'
end
local function inspectSortState(scope,cachedLayout)
    if not scopeAllowed(scope) then return 'unavailable' end
    local list,_,reagents=snapshot(scope,cachedLayout,true)
    if not list then return 'unknown' end
    local a,b=partitionState(list,scope),partitionState(reagents or {},scope)
    if a=='unknown' or b=='unknown' then return 'unknown' end
    return (a=='needed' or b=='needed') and 'needed' or 'sorted'
end
invalidateSortState=function(scope)
    if scope then dirty[scope]=true; states[scope]=nil
    else dirty.bags=true; dirty.bank=true; states.bags=nil; states.bank=nil end
end
local function clone(r,count) if count==0 then return false end; local x={}; for k,v in pairs(r) do x[k]=v end; x.count=count; return x end
local function canonicalMoveKey(k)
    if not k then return nil end
    -- Some bank cursor links omit trailing empty/zero fields.
    local previous
    repeat previous=k; k=k:gsub(':0*$', '') until previous==k
    return k
end
local function cursorMatches(r,relaxed)
    if not r then return false end
    local typ,id,link=GetCursorInfo()
    if typ~='item' then return false end
    local k=B.key(link)
    if k==r.key or (not link and id==r.id) then return true end
    if relaxed then return (not k and id==r.id) or (k~=nil and canonicalMoveKey(k)==canonicalMoveKey(r.key)) end
    return false
end
local function sameSlot(p,expected,strict,allowLocked)
    local r,err=itemAt(p.bag,p.slot)
    if err or (r and r.locked and not allowLocked) then return false end
    if r and expected and expected.guid and (strict or expected.pin) and r.guid~=expected.guid then return false end
    return equal(r,expected)
end
-- Inventory records can temporarily omit GUIDs even after the slot content is
-- visible. Only use key/count as a fallback for distinguishable items; never
-- accept a different known GUID or conflate two identical equipment copies.
local function moveSlot(m,p,expected,strict,allowLocked)
    if not m.relaxed then return sameSlot(p,expected,strict,allowLocked) end
    local r,err=itemAt(p.bag,p.slot)
    if err or r==nil or (r and r.locked and not allowLocked) then return false end
    if not r or not expected then return r==expected end
    if canonicalMoveKey(r.key)~=canonicalMoveKey(expected.key) or r.count~=expected.count then return false end
    if r.bound~=nil and expected.bound~=nil and r.bound~=expected.bound then return false end
    local stack=(expected.max or 1)>1 or expected.count>1
    if not stack or strict or expected.pin then
        if r.guid and expected.guid and r.guid~=expected.guid then return false end
        if expected.guid and not r.guid and m.a and m.b and canonicalMoveKey(m.a.key)==canonicalMoveKey(m.b.key) then return false end
    end
    return true
end
local function finalMove(m,j)
    return not GetCursorInfo() and moveSlot(m,m.src,m.ea,j.transfer,not j.transfer) and moveSlot(m,m.dst,m.eb,j.transfer,not j.transfer)
end
local function pickup(p) return pcall(C.PickupContainerItem,p.bag,p.slot) end
local function recover(r,relaxed)
    if r and cursorMatches(r,relaxed) then pcall(ClearCursor) end
end
stop=function(reason,completed)
    if not job then return end
    local previous=job
    if previous.bankMove then
        local m=previous.bankMove
        if not m.amount and (m.phase=='swapped' or m.phase=='placed') then
            local sk,dk=pos(m.src.bag,m.src.slot),pos(m.dst.bag,m.dst.slot)
            local ap,bp=cfg.locks[sk],cfg.locks[dk]
            if lockMatches(ap,m.a) then moveHints[ap]={k=dk,untilTime=GetTime()+12} end
            if lockMatches(bp,m.b) then moveHints[bp]={k=sk,untilTime=GetTime()+12} end
        end
        if m.owned then
            if m.phase=='swapped' and m.b and cursorMatches(m.b,m.relaxed) then recover(m.b,m.relaxed) else recover(m.owned,m.relaxed) end
        end
    end
    if previous.transfer and not previous.transferDone and SS.SetTransferStatus then
        local t=previous.transfer
        SS.SetTransferStatus(t.role,T('Arrêt ','Stopped ')..previous.moves..'/'..#t.plan,reason,true)
    end
    if not previous.transfer then
        lastSort[previous.scope]={duration=GetTime()-(previous.started or GetTime()),moves=previous.moves,wait=(previous.waitTotal or 0)+(previous.waitSince and GetTime()-previous.waitSince or 0),phase=(previous.bankMove and previous.bankMove.phase) or previous.waitPhase,location=previous.bankMove and (pos(previous.bankMove.src.bag,previous.bankMove.src.slot)..' → '..pos(previous.bankMove.dst.bag,previous.bankMove.dst.slot)),pace=previous.pace,retries=previous.retries,reason=not completed and reason or nil}
    end
    job=nil; B.sorting(false)
    if restoreClickShields then restoreClickShields() end
    if queueUI then queueUI(true) end
    if completed and not previous.transfer then states[previous.scope]='sorted'; dirty[previous.scope]=false end
    if updateSortControls then updateSortControls() end
    msg(reason or T('Rangement terminé.','Sorting complete.'))
end
-- Slots may remain locked or report the old state until a server reply.
-- Keep the transaction alive until cursor/contents acknowledge the action.
-- Retry a drop only after an observed lock clears with no observable effect.
local BANK_TIMEOUT=12
local function busySlot(p)
    if not p then return false end
    local r,err=itemAt(p.bag,p.slot)
    return err or (r and r.locked) or false
end
-- Learn a delay between completed transactions, independently per inventory.
-- An API call returning normally is not an acknowledgement.
local MIN_PACE,MAX_PACE,START_PACE=.015,.8,.06
local BANK_MIN_PACE,BANK_START_PACE=.015,.12
local function learn(j,failed)
    if j.transfer then return end
    if failed then
        j.pace=math.min(MAX_PACE,math.max(j.pace*1.6,j.pace+.035))
        j.good=0; j.retries=(j.retries or 0)+1
    else
        j.good=(j.good or 0)+1
        if j.good>=10 then j.pace=math.max(j.scope=='bank' and BANK_MIN_PACE or MIN_PACE,j.pace*.85); j.good=0 end
    end
    cfg.adaptiveSpeed[j.scope]=j.pace
    cfg.adaptiveGood[j.scope]=j.good
end
local function paceReady(j)
    return j.transfer or GetTime()>=(j.nextActionAt or 0)-.00001
end
local function unchanged(m,a)
    if a.carried then
        if not cursorMatches(a.carried,m.relaxed) then return false end
    elseif GetCursorInfo() then return false end
    return moveSlot(m,m.src,a.src,true,true) and moveSlot(m,m.dst,a.dst,true,true)
end
local function issue(j,m,slot,carried,fn)
    if j.transfer then return fn() end
    local src,se=itemAt(m.src.bag,m.src.slot)
    local dst,de=itemAt(m.dst.bag,m.dst.slot)
    if se or de or src==nil or dst==nil then return false end
    local now=GetTime()
    m.action={slot=slot,carried=carried,src=src,dst=dst,fn=fn,at=now,tries=1}
    -- No pacing inside an acknowledged transaction.
    -- pcall success alone does not mean the client accepted the operation.
    return fn()
end
local function checkAction(j,m)
    local a=m.action
    if not a then return 'ok' end
    -- A changed cursor or slot means we must never replay this action.
    -- Let the normal phase machine validate the resulting contents.
    local src,se=itemAt(m.src.bag,m.src.slot)
    local dst,de=itemAt(m.dst.bag,m.dst.slot)
    if se or de or src==nil or dst==nil then return 'wait' end
    if not unchanged(m,a) then
        -- Slot and cursor updates may arrive separately. Do not lose
        -- the retry record just because one slot has changed before the
        -- corresponding cursor acknowledgement. Never replay a partial state.
        if m.relaxed then
            local acknowledged
            if m.phase=='picked' then acknowledged=cursorMatches(m.a,true)
            elseif m.phase=='swapped' then acknowledged=cursorMatches(m.b,true)
            elseif m.phase=='placed' then acknowledged=not GetCursorInfo() end
            if not acknowledged then return 'wait' end
        end
        m.action=nil; return 'ok'
    end
    local now=GetTime()
    if now-a.at<math.max(.25,j.pace*2) then return 'wait' end
    -- A pending lock may indicate an accepted asynchronous call. Wait for
    -- both slots to settle before treating an unchanged action as refused.
    if not a.slowed then
        learn(j,true); a.slowed=true
        a.retryAt=now+j.pace; m.hadRetry=true
    end
    -- While holding an item the pickup origin can remain locked until
    -- the drop is accepted. Waiting for that unrelated lock deadlocks retries.
    local busy
    if m.relaxed then busy=busySlot(a.slot) else busy=busySlot(m.src) or busySlot(m.dst) end
    if busy or now<(a.retryAt or 0)-.00001 then return 'wait' end
    if a.tries>=7 then return 'refused' end
    if not unchanged(m,a) then m.action=nil; return 'ok' end
    a.at=now; a.tries=a.tries+1; a.slowed=nil
    a.retryAt=nil
    if not a.fn() then return 'refused' end
    return 'wait'
end
local function advancePhase(j)
    local m=j.bankMove
    if not m then return 'done' end
    local function phase(nextPhase,owned)
        m.phase=nextPhase; m.owned=owned; m.phaseStarted=GetTime(); m.deadline=m.phaseStarted+BANK_TIMEOUT
    end
    if GetTime()>m.deadline then return 'timeout' end
    -- A completed exchange can be acknowledged as a single update,
    -- including clients that return the displaced item directly to the origin.
    if m.relaxed and m.phase~='ready' and finalMove(m,j) then
        phase('placed',nil); m.action=nil
    end
    if not j.transfer then
        local result=checkAction(j,m)
        if result~='ok' then return result end
    end
    if m.phase=='ready' then
        if GetCursorInfo() then return 'changed' end
        if not moveSlot(m,m.src,m.a,j.transfer) or not moveSlot(m,m.dst,m.b,j.transfer) then
            -- The previous transaction may have unlocked its two slots before
            -- other slots have settled. Wait, without issuing another move.
            local a,ae=itemAt(m.src.bag,m.src.slot)
            local b,be=itemAt(m.dst.bag,m.dst.slot)
            if m.relaxed or ae or be or (a and a.locked) or (b and b.locked) then return 'wait' end
            return 'changed'
        end
        if j.transfer then
            if isPinned(m.dst.bag,m.dst.slot,m.b) then return 'changed' end
        else
            if (isPinned(m.src.bag,m.src.slot,m.a) and cfg.locks[pos(m.src.bag,m.src.slot)] or nil)~=m.a.pin then return 'changed' end
            if (isPinned(m.dst.bag,m.dst.slot,m.b) and cfg.locks[pos(m.dst.bag,m.dst.slot)] or nil)~=(m.b and m.b.pin or nil) then return 'changed' end
        end
        phase('picked',m.a)
        if not issue(j,m,m.src,nil,function()
            if m.amount and m.amount<m.a.count then
                return C.SplitContainerItem and pcall(C.SplitContainerItem,m.src.bag,m.src.slot,m.amount)
            end
            return pickup(m.src)
        end) then return 'refused' end
    elseif m.phase=='picked' then
        if not cursorMatches(m.a,m.relaxed) then
            if GetCursorInfo() then return 'changed' end
            return 'wait'
        end
        -- The cursor can update before its source slot. Do not issue the
        -- next operation until the source reflects the pickup.
        if m.relaxed then
            local remaining=false
            if m.amount then remaining=clone(m.a,m.a.count-m.amount) end
            -- Some clients retain a locked source ghost until the drop.
            -- The exact original item plus its lock and matching cursor is
            -- also a valid pickup acknowledgement, never a different item.
            if not moveSlot(m,m.src,remaining,false,true) then
                local source=itemAt(m.src.bag,m.src.slot)
                if not (source and source.locked and moveSlot(m,m.src,m.a,true,true)) then return 'wait' end
            end
        end
        if not moveSlot(m,m.dst,m.b,j.transfer,not j.transfer) then
            local b,err=itemAt(m.dst.bag,m.dst.slot)
            if m.relaxed or err or (b and b.locked) then return 'wait' end
            return 'changed'
        end
        phase(m.b and not m.amount and 'swapped' or 'placed',m.a)
        if not issue(j,m,m.dst,m.a,function() return pickup(m.dst) end) then return 'refused' end
        if m.phase=='swapped' and cursorMatches(m.b,m.relaxed) then m.owned=m.b end
    elseif m.phase=='swapped' then
        if not cursorMatches(m.b,m.relaxed) then
            if GetCursorInfo() and not cursorMatches(m.a,m.relaxed) then return 'changed' end
            return 'wait'
        end
        m.owned=m.b
        -- Visible contents, not a lingering lock on the other slot, are the
        -- prerequisite for returning the displaced item to the empty source.
        if not moveSlot(m,m.src,false,false,not j.transfer) or not moveSlot(m,m.dst,m.a,not not m.a.pin,not j.transfer) then return 'wait' end
        phase('placed',m.b)
        if not issue(j,m,m.src,m.b,function() return pickup(m.src) end) then return 'refused' end
    elseif m.phase=='placed' then
        if GetCursorInfo() then
            if not m.owned or not cursorMatches(m.owned,m.relaxed) then return 'changed' end
            return 'wait'
        end
        m.owned=nil
        local settled=finalMove(m,j)
        -- The cursor is empty and both exact resulting contents are visible.
        -- A lingering lock flag is not an outstanding cursor operation. Leave
        -- those slots alone until unlocked; the scheduler may use other slots.
        -- Transfers retain the old stricter acknowledgement rule.
        if settled then
            if not m.amount then
                local sk,dk=pos(m.src.bag,m.src.slot),pos(m.dst.bag,m.dst.slot)
                local ap,bp=cfg.locks[sk],cfg.locks[dk]
                ap=lockMatches(ap,m.a) and ap or nil
                bp=lockMatches(bp,m.b) and bp or nil
                local function land(k,pin,slot)
                    cfg.locks[k]=pin
                    if pin then
                        local r=itemAt(slot.bag,slot.slot)
                        if r then pin.guid=r.guid or pin.guid; pin.key=r.key; pin.bound=r.bound; pin.id=r.id end
                    end
                end
                land(sk,bp,m.src); land(dk,ap,m.dst)
            end
            if m.relaxed then
                -- Keep planned metadata/category/pin while adopting the exact
                -- link and GUID currently reported at the acknowledged slots.
                local function adopt(expected,p)
                    if not expected then return false end
                    local actual=itemAt(p.bag,p.slot)
                    if actual then
                        expected.key=actual.key; expected.link=actual.link
                        if actual.guid then expected.guid=actual.guid end
                    end
                    return expected
                end
                m.ea=adopt(m.ea,m.src); m.eb=adopt(m.eb,m.dst)
            end
            m.src.item=m.ea; m.dst.item=m.eb
            if not j.transfer then
                j.emptyGuards=j.emptyGuards or {}
                j.emptyGuards[m.src]=nil; j.emptyGuards[m.dst]=nil
                if not m.ea and m.eb then j.emptyGuards[m.src]=m.dst end
                if not m.eb and m.ea then j.emptyGuards[m.dst]=m.src end
            end
            j.bankMove=nil; j.moves=j.moves+1
            if not j.transfer then
                if not m.hadRetry then learn(j,false) end
                j.nextActionAt=GetTime()+j.pace
            end
            return 'done'
        end
        return 'wait'
    end
    return 'wait'
end
-- A synchronous pickup/drop should finish in the same frame. Only yield
-- when the actual cursor or slot state is awaiting acknowledgement.
-- Paint only the two slots involved in the current transaction. Saved pins
-- still move exclusively on acknowledgement; this is a visual preview.
local function paintMovePins(m,ap,bp,done)
    if not ap and not bp then return end
    local sk,dk=pos(m.src.bag,m.src.slot),pos(m.dst.bag,m.dst.slot)
    local a,b
    if done then a,b=cfg.locks[sk],cfg.locks[dk]
    elseif m.phase=='ready' or m.phase=='picked' then a,b=ap,bp
    elseif m.phase=='swapped' then b=ap
    elseif m.phase=='placed' then a,b=bp,ap end
    if m.action and unchanged(m,m.action) then
        if m.phase=='picked' then a,b=ap,bp
        elseif m.phase=='swapped' then a,b=nil,bp
        elseif m.phase=='placed' and m.b and not m.amount then a,b=nil,ap
        elseif m.phase=='placed' then a,b=nil,bp end
    end
    local valid=validBags()
    for f,w in pairs(visibleSlots) do
        if f:IsVisible() then
            local bag,slot=B.buttonPos(f,valid)
            if bag and slot then
                local k=pos(bag,slot)
                if k==sk or k==dk then
                    local pin=k==sk and a or (k==dk and b or nil)
                    local pinned=not not (pin and lockMatches(pin,itemAt(bag,slot)))
                    w.lock:SetShown(pinned); w.pinned=pinned; w.click:SetShown(job~=nil or pinned)
                end
            end
        end
    end
end
local function bankAdvance(j)
    for _=1,4 do
        local m=j.bankMove
        if not m then return 'done' end
        local previous=m.phase
        local ap=cfg.locks[pos(m.src.bag,m.src.slot)]
        local bp=cfg.locks[pos(m.dst.bag,m.dst.slot)]
        local result=advancePhase(j)
        if not m.amount then paintMovePins(m,ap,bp,result=='done') end
        if result~='wait' then return result end
        if m.phase==previous then return 'wait' end
    end
    return 'wait'
end
local function bankBegin(j,si,di,amount)
    local src,dst=j.list[si],j.list[di]; local a,b=src.item,dst.item
    if not a then return false end
    local ea,eb=b,a
    if amount then
        ea,eb=clone(a,a.count-amount),clone(b,b.count+amount)
    elseif b and identity(a,b,true) and (a.max>1 or b.max>1) and b.count<b.max then
        if a.count==a.max then src,dst=dst,src; a,b=b,a; ea,eb=b,a else return false end
    end
    j.bankMove={src=src,dst=dst,a=a,b=b,ea=ea,eb=eb,amount=amount,relaxed=not j.transfer,phase='ready',deadline=GetTime()+BANK_TIMEOUT}
    return true
end
local function bankFailure(result)
    if result=='timeout' then return T('Confirmation du serveur expirée. Rangement arrêté.','Server confirmation timed out. Sorting stopped.') end
    if result=='changed' then return T('Contenu ou curseur modifié. Rangement arrêté.','Contents or cursor changed. Sorting stopped.') end
    return T('Déplacement refusé par le jeu. Rangement arrêté.','Move refused by the game. Sorting stopped.')
end
-- Set transfers are explicit user actions, not sorting. The normal bank
-- transaction engine owns the cursor and waits for each acknowledged move.
local function transferPlan(role,direction)
    local set=B.sets()[role]
    if not set then return nil,T('Ensemble introuvable.','Set not found.') end
    local all,free={},{}
    local source=direction=='withdraw' and 'bank' or 'bags'
    local target=source=='bank' and 'bags' or 'bank'
    for _,scope in ipairs({'bags','bank'}) do
        for _,b in ipairs(B.bagIDs(scope=='bank')) do
            local n=safe(C.GetContainerNumSlots,b)
            if type(n)~='number' then return nil,T('Inventaire non disponible.','Inventory unavailable.') end
            local allowed=scope==target and not isReagentBag(b) and eligible(b,scope)
            for i=1,n do
                local r,err=itemAt(b,i)
                if err or (r and r.locked) then return nil,T('Inventaire en cours de chargement.','Inventory still loading.') end
                local slot={bag=b,slot=i,item=r,scope=scope}
                if r then all[#all+1]=slot
                elseif allowed and not cfg.locks[pos(b,i)] then free[#free+1]=slot end
            end
        end
    end
    local equipped=B.equipped()
    if not equipped then return nil,T('Équipement en cours de chargement.','Equipped items still loading.') end
    for _,r in ipairs(equipped) do
        all[#all+1]={scope='equipped',item={guid=r.guid,key=B.key(r.link),link=r.link}}
    end
    local plan,seen={},{}
    local skipped,already=0,0
    for _,group in ipairs({set and set.slots or {},set and set.alts or {}}) do
        local indices={}; for i in pairs(group) do indices[#indices+1]=i end; table.sort(indices)
        for _,i in ipairs(indices) do
            local saved=group[i]; local matches={}; local k=B.key(saved.link)
            for _,p in ipairs(all) do
                local r=p.item
                if (saved.guid and r.guid==saved.guid) or (not saved.guid and k and r.key==k) then matches[#matches+1]=p end
            end
            if #matches~=1 then return nil,T('Pièce absente ou ambiguë : ','Missing or ambiguous item: ')..(saved.name or saved.link or '?') end
            local p=matches[1]
            if not seen[p] then
                seen[p]=true
                if p.scope=='equipped' then skipped=skipped+1
                elseif p.scope==target then already=already+1
                elseif p.scope==source then
                    if p.item.count~=1 then return nil,T('Pile inattendue : transfert annulé.','Unexpected stack: transfer cancelled.') end
                    if #plan>=#free then return nil,T('Pas assez de places libres à destination.','Not enough free destination slots.') end
                    plan[#plan+1]={src=p,dst=free[#plan+1]}
                end
            end
        end
    end
    return {role=role,plan=plan,equipped=skipped,already=already}
end
local function transferDetail(t)
    return t.equipped..T(' pièce(s) portée(s) conservée(s), ',' equipped item(s) kept, ')..t.already..T(' déjà à destination.',' already at destination.')
end
local function transferNext(j)
    local t=j.transfer
    if j.moves>=#t.plan then
        j.transferDone=true
        if SS.SetTransferStatus then SS.SetTransferStatus(t.role,j.moves..T(' transféré(s)',' moved'),transferDetail(t),false) end
        stop(); return
    end
    local move=t.plan[j.moves+1]
    j.list={move.src,move.dst}
    if not bankBegin(j,1,2) then stop(bankFailure('refused')); return end
    local result=bankAdvance(j)
    if result~='wait' and result~='done' then stop(bankFailure(result)); return end
    if SS.SetTransferStatus then SS.SetTransferStatus(t.role,j.moves..'/'..#t.plan,T('Transfert en cours.','Transfer in progress.'),false) end
end
local function nextDelay(j)
    if not j.waiting then return 0 end
    if j.transfer then return .08 end
    local m=j.bankMove
    local wake=(m and m.action and m.action.retryAt) or (not m and j.nextActionAt)
    if wake and wake>GetTime() then
        return math.max(.001,math.min(.1,wake-GetTime()))
    end
    return .03
end
local function markWait(j,phase)
    if not j.waitSince then j.waitSince=GetTime() end
    j.waitPhase=phase; j.waiting=true
end
local function endWait(j)
    if j.waitSince then j.waitTotal=(j.waitTotal or 0)+GetTime()-j.waitSince end
    j.waitSince=nil; j.waiting=false
end
scheduleStep=function(j,immediate)
    if job~=j then return end
    if j.inBurst and not j.waiting then j.continueBurst=true; return end
    if immediate and j.waiting and j.waitPhase=='pace' and not paceReady(j) then immediate=false end
    local delay=immediate and 0 or nextDelay(j)
    if j.scheduled and (j.scheduled.delay==0 or delay~=0) then return end
    local ticket={delay=delay}; j.scheduled=ticket
    C_Timer.After(delay,function()
        if job~=j or j.scheduled~=ticket then return end
        j.scheduled=nil; step(j)
    end)
end
local function availableNow(j)
    local checked={}
    local guards=j.emptyGuards or {}
    local function available(p)
        if checked[p]~=nil then return checked[p] end
        checked[p]=false
        -- Do not infer that an empty slot is unusable from its partner's
        -- lock. Try the drop and use that lock only as a fallback retry hint.
        local partner=guards[p]
        if partner and not busySlot(partner) then guards[p]=nil end
        if not j.transfer then
            checked[p]=moveSlot({relaxed=true,a=p.item},p,p.item,false,false) and true or false
        else checked[p]=sameSlot(p,p.item) and true or false end
        if checked[p] then
            for empty,other in pairs(guards) do if other==p then guards[empty]=nil end end
        end
        return checked[p]
    end
    return available
end
local function allContentsMatch(j)
    for _,part in ipairs(j.parts or {j.list}) do
        for _,p in ipairs(part) do
            if not j.transfer then
                -- Same acknowledgement for both inventories; reject differing known GUIDs.
                if not moveSlot({relaxed=true,a=p.item},p,p.item,false,true) then return false end
            elseif not sameSlot(p,p.item,false,true) then return false end
        end
    end
    return not GetCursorInfo()
end
local function stepOnce(j)
    if job~=j then return end
    local ok,reason=scopeAllowed(j.scope,j.bankMove and j.bankMove.owned)
    if not ok then stop(T('Rangement interrompu : ','Sorting stopped: ')..reason); return end
    if j.bankMove then
        local result=bankAdvance(j)
        if result=='wait' then markWait(j,j.bankMove.phase); scheduleStep(j); return end
        if result~='done' then endWait(j); stop(bankFailure(result)); return end
        endWait(j)
    end
    if j.transfer then
        transferNext(j)
        if job==j then
            if j.bankMove then markWait(j,j.bankMove.phase) end
            scheduleStep(j)
        end
        return
    end
    if j.moves>(j.maxMoves or math.max(100,#j.list*4)) then stop(T('Limite de déplacements atteinte.','Move limit reached.')); return end
    local si,di,amount,blocked
    local available=availableNow(j)
    if not j.desired and cfg.merge then si,di,amount,blocked=planMerge(j.list,available) end
    if not si and not blocked then
        if not j.desired then j.desired=planOrder(j.list,cfg[j.scope],j.scope) end
        local err; si,di,err=nextSwap(j.list,j.desired,available)
        if err=='wait' then blocked=true
        elseif err then endWait(j); stop(T('Inventaire modifié ou piles protégées.','Inventory changed or protected stacks.')); return end
        if not si and not blocked then
            endWait(j)
            if j.reagents then
                j.list=j.reagents; j.reagents=nil; j.desired=nil
                scheduleStep(j,true); return
            end
            if not allContentsMatch(j) then stop(T('Inventaire modifié. Relance le rangement.','Inventory changed. Run sorting again.')); return end
            stop(T('Rangement terminé : ','Sorting complete: ')..j.moves..T(' déplacement(s).',' move(s).'),true); return
        end
    end
    if blocked then
        markWait(j,'slots')
        if GetTime()-j.waitSince>BANK_TIMEOUT then endWait(j); stop(bankFailure('timeout')); return end
        scheduleStep(j); return
    end
    if not paceReady(j) then
        markWait(j,'pace'); scheduleStep(j); return
    end
    endWait(j)
    if not bankBegin(j,si,di,amount) then stop(bankFailure('refused')); return end
    local result=bankAdvance(j)
    if result~='wait' and result~='done' then stop(bankFailure(result)); return end
    if result=='wait' then markWait(j,j.bankMove.phase) end
    scheduleStep(j)
end
-- Execute immediately acknowledged moves in short batches instead of paying a
-- frame boundary per move. Yield for actual acknowledgements or the budget.
step=function(j)
    if job~=j then return end
    if j.transfer then stepOnce(j); return end
    j.inBurst=true
    local began=debugprofilestop and debugprofilestop()
    for _=1,8 do
        j.continueBurst=false
        stepOnce(j)
        if job~=j or not j.continueBurst or j.waiting then break end
        if began and debugprofilestop()-began>=4 then break end
    end
    j.inBurst=false
    if job==j and j.continueBurst then scheduleStep(j,true) end
end
start=function(scope,automatic)
    if not cfg or job then return end
    local ok,reason=scopeAllowed(scope); if not ok then msg(reason); return end
    if not C or not C.PickupContainerItem then msg(T('API de déplacement indisponible.','Move API unavailable.')); return end
    if not reconcileLocks() then return end
    -- Preflight before displaying Tri or claiming the cursor. Use the same
    -- planner/order as the button-state check and permit read-only observation
    -- of temporary server locks for already sorted inventories.
    local list,err,reagents=snapshot(scope,not automatic and not layoutDirty,true)
    if not list then states[scope]='unknown'; dirty[scope]=false; updateSortControls(); msg(err); return end
    local a,b=partitionState(list,scope),partitionState(reagents or {},scope)
    if a=='sorted' and b=='sorted' then
        states[scope]='sorted'; dirty[scope]=false; updateSortControls(); return
    end
    if a=='unknown' or b=='unknown' then states[scope]='unknown'; dirty[scope]=false; updateSortControls(); return end
    local parts={list,reagents or {}}
    local maxMoves=math.max(100,(#list+#(reagents or {}))*4)
    if a=='sorted' then list=reagents; reagents=nil end
    if b=='sorted' then reagents=nil end
    if #list==0 then return end
    if options and options:IsShown() then options:Hide() end
    local minimum=scope=='bank' and BANK_MIN_PACE or MIN_PACE
    local initial=scope=='bank' and BANK_START_PACE or START_PACE
    local pace=math.max(minimum,math.min(MAX_PACE,tonumber(cfg.adaptiveSpeed[scope]) or initial))
    job={pace=pace,good=math.max(0,math.min(9,tonumber(cfg.adaptiveGood[scope]) or 0)),retries=0,scope=scope,list=list,reagents=reagents and #reagents>0 and reagents or nil,parts=parts,maxMoves=maxMoves,started=GetTime(),moves=0}; autoPending=false; B.sorting(true); clearHoverForSort(); refreshBusyShields(); if updateSortControls then updateSortControls() end; step(job)
end
SS.TransferSet=function(role,direction)
    if not cfg or job or (direction~='withdraw' and direction~='deposit') then return end
    local function fail(reason) if SS.SetTransferStatus then SS.SetTransferStatus(role,T('Non transféré','Not moved'),reason,true) end end
    local ok,reason=scopeAllowed('bank'); if not ok then fail(reason); return end
    if not B.bankReady() then fail(T('Banque en cours de chargement.','Bank still loading.')); return end
    if not reconcileLocks() then fail(T('Inventaire en cours de mise à jour.','Inventory updating.')); return end
    local t,err=transferPlan(role,direction); if not t then fail(err); return end
    if #t.plan==0 then if SS.SetTransferStatus then SS.SetTransferStatus(role,T('Déjà en place','Already there'),transferDetail(t),false) end; return end
    autoPending=false
    if options and options:IsShown() then options:Hide() end
    job={scope='bank',transfer=t,list={},moves=0}
    B.sorting(true); clearHoverForSort(); refreshBusyShields(); if updateSortControls then updateSortControls() end
    step(job)
end
-- Hover: highlight the union of all matching sets, including alternatives.
local function intersects(a,b) for k in pairs(a or {}) do if b[k] then return true end end return false end
local function virtualMembership(r)
    local out={}; if not r then return out end
    local k=B.key(r.link); if not k then return out end
    for _,role in ipairs(B.roles) do
        local s=B.sets()[role]
        for _,group in ipairs({s and s.slots or {},s and s.alts or {}}) do for _,x in pairs(group) do
            if (r.guid and x.guid and r.guid==x.guid) or (not (r.guid and x.guid) and k==B.key(x.link)) then out[role]=true; break end
        end end
    end
    return out
end
local function glowFor(f,store)
    local g=store[f]
    if not g then
        g=f:CreateTexture(nil,'OVERLAY',nil,7); g:SetAllPoints(f); g:SetTexture('Interface\\Buttons\\ButtonHilight-Square'); g:SetBlendMode('ADD'); g:SetVertexColor(1,.82,.25,.95); g:Hide(); store[f]=g
    end
    return g
end
local function clearHover(owner)
    if not hover or (owner and hover.owner~=owner) then return end
    hover=nil
    for _,w in pairs(widgets) do if w.glow then w.glow:Hide() end end
    for _,g in pairs(virtualGlows) do g:Hide() end
    for _,g in pairs(equippedGlows) do g:Hide() end
end
clearHoverForSort=clearHover
local function hoverItem(f,m)
    clearHover()
    if not next(m) or GetCursorInfo() or job then return end
    hover={owner=f,roles=m}
    if refreshHover then refreshHover() end
end
SS.RegisterHoverTarget=function(f,getRecord)
    if not f or type(getRecord)~='function' then return end
    hoverRecords[f]=getRecord
    if virtualGlows[f] then return end
    glowFor(f,virtualGlows)
    f:HookScript('OnEnter',function(self) hoverItem(self,setMembers(hoverRecords[self](self))) end)
    f:HookScript('OnLeave',function(self) clearHover(self) end)
    f:HookScript('OnHide',function(self) clearHover(self) end)
end
local function altLockActive()
    return IsAltKeyDown and IsAltKeyDown()
        and not (IsControlKeyDown and IsControlKeyDown())
        and not (IsShiftKeyDown and IsShiftKeyDown())
end
hideLockClicks=function()
    altClicksActive=false
    for _,w in pairs(visibleSlots) do w.click:SetShown(job~=nil or w.pinned or false) end
end
local function togglePin(b,s)
    if not cfg or job or InCombatLockdown() or GetCursorInfo() then return end
    local r=itemAt(b,s); if not r or r.locked then return end
    if isPinned(b,s,r,true) then cfg.locks[pos(b,s)]=nil
    else
        metadata(r)
        cfg.locks[pos(b,s)]={key=r.key,guid=r.guid,id=r.id,bound=r.bound,stack=(r.max or r.count)>1}
    end
    invalidateSortState(); refreshUI()
end
local function createWidget(f)
    local w={}; widgets[f]=w
    -- Passive icon plus a click shield for protected items.
    local layer=CreateFrame('Frame',nil,f); layer.SmartSortOwned=true; layer:SetAllPoints(f); layer:EnableMouse(false); layer:SetFrameLevel(f:GetFrameLevel()+8); w.layer=layer
    local icon=layer:CreateTexture(nil,'OVERLAY',nil,7); icon:SetSize(16,16); icon:SetPoint('TOPLEFT',f,'TOPLEFT',1,-1); icon:SetTexture('Interface\\AddOns\\SmartSort\\Textures\\Lock.tga'); icon:Hide(); w.lock=icon
    local g=layer:CreateTexture(nil,'OVERLAY',nil,6); g:SetAllPoints(f); g:SetTexture('Interface\\Buttons\\ButtonHilight-Square'); g:SetBlendMode('ADD'); g:SetVertexColor(1,.82,.25,.95); g:Hide(); w.glow=g
    local click=CreateFrame('Button',nil,f); click.SmartSortOwned=true; click:SetAllPoints(f); click:SetFrameLevel(f:GetFrameLevel()+12); click:RegisterForClicks('LeftButtonUp','RightButtonUp'); click:Hide(); w.click=click
    -- Compare.lua can resolve the actual physical item through the overlay.
    click.GetBagID=function() local b=B.buttonPos(f,validBags()); return b end
    click.GetID=function() local _,s=B.buttonPos(f,validBags()); return s or 0 end
    if click.RegisterForDrag then click:RegisterForDrag('LeftButton') end
    local function handle(_,button,drag)
        if (button~='LeftButton' and button~='RightButton') or not cfg or job or InCombatLockdown() then return end
        local valid=validBags(); local b,s=B.buttonPos(f,valid); if not b or not f:IsVisible() then return end
        local r=itemAt(b,s); local pinned=isPinned(b,s,r)
        local typ=GetCursorInfo()
        local modified=(IsControlKeyDown and IsControlKeyDown()) or (IsShiftKeyDown and IsShiftKeyDown())
        if button=='RightButton' then
            if not pinned or drag or typ or modified or (IsAltKeyDown and IsAltKeyDown()) or (SpellIsTargeting and SpellIsTargeting()) then return end
            if not B.bankOpen() or not scopeAllowed('bank') or merchantOpen() then return end
            -- Let the original bag/bank item button execute its native bank
            -- transfer, including client-specific bank tab routing. Never use
            -- an unrestricted UseContainerItem fallback outside the bank.
            local targets={}
            for id,scope in pairs(valid) do if scope~=valid[b] then targets[id]=true end end
            local pin=cfg.locks[pos(b,s)]
            local before
            if not pin.guid or pin.stack then
                before={}
                for id in pairs(targets) do
                    for slot=1,(safe(C.GetContainerNumSlots,id) or 0) do
                        local other=itemAt(id,slot)
                        if other and other.key==pin.key then before[pos(id,slot)]=other.count end
                    end
                end
            end
            moveHints[pin]={bank=true,targetBags=targets,before=before,untilTime=GetTime()+12}
            if type(f.Click)=='function' then safe(f.Click,f,'RightButton')
            else local handler=safe(f.GetScript,f,'OnClick'); if handler then safe(handler,f,'RightButton',false) end end
            invalidateSortState(); queueUI(false)
            return
        end
        if altLockActive() and not typ and not drag then togglePin(b,s); return end
        if not r and not (typ=='item' and w.pinned) then return end
        if modified and r and r.link and HandleModifiedItemClick and not drag then safe(HandleModifiedItemClick,r.link); return end
        -- The slot overlay can still be visible for one frame after a pickup.
        -- Do not swallow a legitimate drop back into that now-empty slot.
        if (not pinned and not (typ=='item' and w.pinned)) or merchantOpen() then return end
        if modified then return end
        if SpellIsTargeting and SpellIsTargeting() then return end
        if typ and typ~='item' then return end
        -- Manual movement stays available; right-click is only forwarded in
        -- the personal-bank context. Action bar and item-use APIs untouched.
        safe(C.PickupContainerItem,b,s)
    end
    click:SetScript('OnClick',function(self,button) handle(self,button,false) end)
    click:SetScript('OnDragStart',function(self) handle(self,'LeftButton',true) end)
    click:SetScript('OnReceiveDrag',function(self) if GetCursorInfo() then handle(self,'LeftButton',true) end end)
    click:SetScript('OnEnter',function(self)
        if job then return end
        local b,s=B.buttonPos(f,validBags()); if not b then return end
        GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); safe(GameTooltip.SetBagItem,GameTooltip,b,s); if not GameTooltip:IsShown() then GameTooltip:Show() end
        if IsShiftKeyDown and IsShiftKeyDown() then safe(GameTooltip_ShowCompareItem,GameTooltip) end
        hoverItem(self,setMembers(itemAt(b,s)))
    end)
    click:SetScript('OnLeave',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end; clearHover(self) end)
    f:HookScript('OnEnter',function(self)
        if not cfg or job then return end
        local b,s=B.buttonPos(self,validBags()); if not b then clearHover(); return end
        local r=itemAt(b,s); hoverItem(self,setMembers(r))
    end)
    f:HookScript('OnLeave',function(self) clearHover(self) end)
    f:HookScript('OnHide',function(self) w.click:Hide(); clearHover(self) end)
    f:HookScript('OnShow',function() if job then w.click:Show() end end)
    return w
end
local function equippedItem(slot)
    local link=safe(GetInventoryItemLink,'player',slot)
    local k=B.key(link); if k then return {link=link,key=k,guid=B.guid(nil,slot),slot=slot} end
end
local function hookEquipped()
    for slot,name in pairs(equippedNames) do
        local f=_G['Character'..name..'Slot']
        if f then
            if not equippedGlows[f] then
                local index=slot
                glowFor(f,equippedGlows)
                f:HookScript('OnEnter',function(self)
                    hoverItem(self,setMembers(equippedItem(index)))
                end)
                f:HookScript('OnLeave',function(self) clearHover(self) end)
                f:HookScript('OnHide',function(self) clearHover(self) end)
            end
            local r=equippedItem(slot)
            equippedGlows[f]:SetShown(hover~=nil and r and sameSetPiece(hover.roles,r) or false)
        end
    end
end
-- Hover is a read-only visual operation. Never rebuild a tooltip, update
-- click shields, reconcile locks or run the sort planner from this path.
refreshHover=function()
    if not hover then return end
    if not hover.owner:IsVisible() or GetCursorInfo() or job then clearHover(); return end
    local valid=validBags()
    for f,w in pairs(visibleSlots) do
        local r
        if f:IsVisible() then
            local b,s=B.buttonPos(f,valid)
            if b then r=itemAt(b,s) end
        end
        w.glow:SetShown(not not (r and sameSetPiece(hover.roles,r)))
    end
    for f,g in pairs(virtualGlows) do
        local r=f:IsVisible() and hoverRecords[f] and hoverRecords[f](f)
        g:SetShown(not not (r and sameSetPiece(hover.roles,r)))
    end
    for slot,name in pairs(equippedNames) do
        local f=_G['Character'..name..'Slot']
        local g=f and equippedGlows[f]
        if g then
            local r=f:IsVisible() and equippedItem(slot)
            g:SetShown(not not (r and sameSetPiece(hover.roles,r)))
        end
    end
end
local function positionSortIndicator(v)
    local search
    if v.scope=='bank' then
        local panel=(_G.BankFrame and _G.BankFrame.BankPanel) or _G.BankPanel
        local candidate=panel and panel.SearchBox
        if candidate and candidate.IsVisible and candidate:IsVisible() then search=candidate else search=_G.BankItemSearchBox end
    else
        search=_G.BagItemSearchBox or (_G.ContainerFrameCombinedBags and _G.ContainerFrameCombinedBags.SearchBox)
    end
    if search and (not search.IsVisible or not search:IsVisible()) then search=nil end
    local offset=-8
    local clear=search and (search.clearButton or search.ClearButton)
    if (type(clear)=='table' or type(clear)=='userdata') and clear.IsShown and clear:IsShown() then offset=-25 end
    if v.search==search and v.indicatorOffset==offset then return end
    v.search=search; v.indicatorOffset=offset
    v.indicator:ClearAllPoints()
    if search then v.indicator:SetPoint('RIGHT',search,'RIGHT',offset,0)
    else v.indicator:SetPoint('RIGHT',v.overlay,'LEFT',-4,0) end
end
local function attachSort(f,scope)
    if not f or (type(f)~='table' and type(f)~='userdata') or sortButtons[f] or not f.GetObjectType or f:GetObjectType()~='Button' then return end
    -- Overlay the exact native button rather than taint its original script or globally override SortBags/SortBank.
    local b=CreateFrame('Button',nil,f); b.SmartSortOwned=true; b:SetAllPoints(f); b:SetFrameLevel(f:GetFrameLevel()+10); b:RegisterForClicks('LeftButtonUp','RightButtonUp')
    local shade=b:CreateTexture(nil,'OVERLAY'); shade:SetAllPoints(b); shade:SetColorTexture(.12,.12,.12,.65); shade:Hide()
    -- Keep the overlay mouse-active while busy, so the native button below
    -- cannot receive clicks. Both buttons are inert until the job finishes.
    local indicator=b:CreateFontString(nil,'OVERLAY','GameFontNormalSmall')
    indicator:SetPoint('RIGHT',b,'LEFT',-4,0)
    indicator:SetText(T('Tri…','Sorting…')); indicator:SetTextColor(1,.82,.25); indicator:Hide()
    b:SetScript('OnClick',function(_,button)
        if job then return end
        if button=='RightButton' then openOptions(scope)
        elseif states[scope]~='sorted' or dirty[scope] then start(scope) end
    end)
    b:SetScript('OnEnter',function(self)
        GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:AddLine('SmartSort — '..(scope=='bank' and T('Banque','Bank') or T('Sacs','Bags')))
        if job then GameTooltip:AddLine(T('Opération en cours…','Operation in progress…'),1,.75,.3)
            GameTooltip:AddLine(string.format(T('%d déplacements · %.1f s','%d moves · %.1f s'),job.moves,GetTime()-(job.started or GetTime())),.75,.75,.75)
        else
            GameTooltip:AddLine(T('Clic : ranger · Clic droit : options','Click: sort · Right click: options'),1,1,1)
            if states[scope]=='sorted' and not dirty[scope] then GameTooltip:AddLine(T('Déjà rangé','Already sorted'),.65,.65,.65) end
            local last=lastSort[scope]
            if last then
                GameTooltip:AddLine(string.format(T('Dernier tri : %d dép. · %.1f s (attente %.1f s)','Last sort: %d moves · %.1f s (wait %.1f s)'),last.moves,last.duration,last.wait),.65,.65,.65)
                if last.pace then GameTooltip:AddLine(string.format(T('Vitesse apprise : %d ms · %d ralentissements','Learned interval: %d ms · %d slowdowns'),math.floor(last.pace*1000+.5),last.retries or 0),.65,.65,.65) end
                if last.reason then
                    GameTooltip:AddLine(last.reason,1,.65,.35,true)
                    if last.phase then GameTooltip:AddLine(T('Étape : ','Stage: ')..last.phase,.65,.65,.65) end
                    if scope=='bank' and last.location then GameTooltip:AddLine(T('Cases : ','Slots: ')..last.location,.65,.65,.65) end
                end
            end
        end
        GameTooltip:Show()
    end)
    b:SetScript('OnLeave',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    sortButtons[f]={overlay=b,scope=scope,shade=shade,indicator=indicator}
    positionSortIndicator(sortButtons[f])
end
local sortNames={AutoSortButton=true,SortButton=true,CleanupButton=true,CleanUpButton=true,SortBagsButton=true,SortBankButton=true,BagItemAutoSortButton=true,BankItemAutoSortButton=true,BankFrameAutoSortButton=true,BankFrameSortButton=true,BankAutoSortButton=true,BankFrameCleanUpButton=true,BankFrameCleanupButton=true}
local function discoverSort()
    -- FlareUI uses the same broom atlas for its filter buttons. Never match by atlas.
    attachSort(_G.BagItemAutoSortButton,'bags')
    for _,name in ipairs({'BankItemAutoSortButton','BankFrameAutoSortButton','BankFrameSortButton','BankAutoSortButton','BankFrameCleanUpButton','BankFrameCleanupButton'}) do attachSort(_G[name],'bank') end
    local seen={}
    local function walk(f,scope,depth)
        if not f or f.GearVaultOwned or f.SmartSortOwned or seen[f] or depth>10 or not f.GetChildren or not f:IsVisible() then return end
        seen[f]=true
        for k in pairs(sortNames) do if f[k] then attachSort(f[k],scope) end end
        for _,child in ipairs({f:GetChildren()}) do
            local name=safe(child.GetDebugName,child) or safe(child.GetName,child) or ''
            local tail=name:match('([%w_]+)$') or ''
            if sortNames[tail] then attachSort(child,scope) end
            walk(child,scope,depth+1)
        end
    end
    walk(_G.BankFrame,'bank',0); walk(_G.BankFrame and _G.BankFrame.BankPanel,'bank',0); walk(_G.BankPanel,'bank',0)
    walk(_G.ContainerFrameCombinedBags,'bags',0)
    for i=1,NUM_CONTAINER_FRAMES or 13 do walk(_G['ContainerFrame'..i],'bags',0) end
end
local function hookLayouts()
    -- Observe Blizzard/FlareUI's completed layout; never resize or reposition a native slot.
    for _,f in ipairs(roots()) do
        if not layoutHooks[f] then
            layoutHooks[f]=true
            if f.HookScript then
                pcall(f.HookScript,f,'OnShow',function() queueUI(true) end)
                pcall(f.HookScript,f,'OnHide',function() queueUI(true) end)
            end
            local root=f
            for _,method in ipairs({'UpdateItemLayout','UpdateFrameSize','UpdateItems','GenerateItemSlotsForSelectedTab','RefreshAllItemsForSelectedTab'}) do
                local structural=method~='UpdateItems'
                if type(root[method])=='function' then pcall(hooksecurefunc,root,method,function()
                    if root:IsVisible() then queueUI(structural) end
                end) end
            end
        end
    end
end
updateSortControls=function()
    for _,v in pairs(sortButtons) do
        v.shade:SetShown(job~=nil or (not dirty[v.scope] and states[v.scope]~='needed'))
        local showing=job~=nil and not job.transfer and job.scope==v.scope
        if showing then positionSortIndicator(v) end
        v.indicator:SetShown(showing)
        -- Hide a stale tooltip only when busy state changes, not on every refresh.
        local busy=job~=nil
        if v.busy~=busy then
            v.busy=busy
            if GameTooltip:IsOwned(v.overlay) then GameTooltip:Hide() end
        end
    end
    if optionRun then
        local sorted=not dirty[mode] and states[mode]=='sorted'
        optionRun:SetText(sorted and T('Déjà rangé','Already sorted') or T('Ranger maintenant','Sort now'))
        optionRun:SetEnabled(not job and not sorted and scopeAllowed(mode) and true or false)
    end
end
local saleQuietAt=0
updateSortState=function()
    if not cfg or job then return end
    if SS.SaleActive and SS.SaleActive() then return end
    local visible={bags=false,bank=false}
    for f,w in pairs(visibleSlots) do if f:IsVisible() then visible[w.scope]=true end end
    -- Also detect the combined backpack on an empty inventory.
    if ContainerFrameCombinedBags and ContainerFrameCombinedBags:IsVisible() then visible.bags=true end
    if visible.bags and not bagsVisible then
        autoPending=cfg.autoOpen and true or false
        autoReadyAt=GetTime()+.20
    end
    if not visible.bags then autoPending=false end
    bagsVisible=visible.bags
    local interested={}
    for _,v in pairs(sortButtons) do if v.overlay:IsVisible() then interested[v.scope]=true end end
    if options and options:IsShown() then interested[mode]=true end
    -- Keep lock overlays responsive during sales. Only defer the full planner.
    if merchantOpen() and GetTime()<saleQuietAt and (autoPending or (interested.bags and dirty.bags)) then
        interested.bags=nil
        if not autoWake then
            autoWake=true
            C_Timer.After(saleQuietAt-GetTime()+.01,function()
                autoWake=false
                if autoPending or dirty.bags then queueUI(false) end
            end)
        end
        updateSortControls()
        return
    end
    if autoPending then interested.bags=nil end
    for scope in pairs(interested) do
        if dirty[scope] then
            states[scope]=inspectSortState(scope,true)
            dirty[scope]=false
        end
    end
    updateSortControls()
    if autoPending then
        local remaining=autoReadyAt-GetTime()
        if remaining>0 then
            if not autoWake then
                autoWake=true
                C_Timer.After(remaining+.01,function()
                    autoWake=false
                    if autoPending or dirty.bags then queueUI(false) end
                end)
            end
            return
        end
        -- start already performs a full read-only preflight, including reagent slots.
        autoPending=false
        if cfg.autoOpen and visible.bags and scopeAllowed('bags') then
            start('bags',true)
            if not job and states.bags=='unknown' then autoPending=true end
        end
    end
end
local function rebuildVisibleSlots()
        layoutDirty=false
        local nextSlots={}
        visitButtons(function(f,b,slot,scope)
            local w=widgets[f] or createWidget(f)
            w.bag,w.slot,w.scope=b,slot,scope
            nextSlots[f]=w
        end)
        for f,w in pairs(visibleSlots) do
            if not nextSlots[f] then w.pinned=false; w.lock:Hide(); w.click:Hide(); w.glow:Hide() end
        end
        visibleSlots=nextSlots
        discoverSort(); hookLayouts()
end
refreshBusyShields=function()
    if not job or InCombatLockdown() then return end
    rebuildVisibleSlots()
    altClicksActive=false
    for f,w in pairs(visibleSlots) do w.click:SetShown(f:IsVisible()) end
    refreshVendorGuard()
    updateSortControls()
end
restoreClickShields=function()
    -- Release ordinary slots synchronously, including on an aborted job.
    -- Reconcile any interrupted movement before restoring ordinary protection.
    if not GetCursorInfo() then reconcileLocks() end
    altClicksActive=false
    local valid=validBags()
    for f,w in pairs(visibleSlots) do
        local pinned=false
        if f:IsVisible() and w.bag and w.slot then
            local b,slot=B.buttonPos(f,valid)
            if b and cfg.locks[pos(b,slot)] then pinned=not not isPinned(b,slot,itemAt(b,slot)) end
        end
        w.pinned=pinned; w.lock:SetShown(pinned); w.click:SetShown(pinned)
    end
    refreshVendorGuard()
end
refreshUI=function()
    if not cfg or job or InCombatLockdown() then return end
    if layoutDirty then rebuildVisibleSlots(); hookEquipped() end
    reconcileLocks()
    local cursor=GetCursorInfo()
    local alt=not cursor and altLockActive()
    altClicksActive=not not alt
    local valid=validBags()
    for f,w in pairs(visibleSlots) do
        if f:IsVisible() then
            -- Recycled bank slots may represent a different tab after a layout change.
            local b,slot=B.buttonPos(f,valid)
            if b then
                w.bag,w.slot,w.scope=b,slot,valid[b]
                local k=pos(b,slot)
                local r
                -- Normal play only reads actually pinned slots. Hover needs item data.
                if cfg.locks[k] then r=itemAt(b,slot) end
                local pinned=cfg.locks[k] and isPinned(b,slot,r,not cursor) or false
                w.lock:SetShown(pinned); w.pinned=pinned
                -- Protect pinned items even without Alt.
                -- Avoid full item reads for unpinned slots just to show a click target.
                local occupied=r and true or (r==nil and alt and safe(C.GetContainerItemID,b,slot)~=nil)
                w.click:SetShown(pinned or (alt and occupied) or false)
            else w.pinned=false; w.lock:Hide(); w.click:Hide(); w.glow:Hide() end
        else w.click:Hide() end
    end
    refreshVendorGuard()
    updateSortState()
    if hover then refreshHover() end
end
local function buildOptions()
    options=CreateFrame('Frame','SmartSortOptionsFrame',UIParent,'ButtonFrameTemplate')
    options:SetSize(355,620); options:SetPoint('CENTER',UIParent,'CENTER',0,0); options:SetFrameStrata('DIALOG'); options:SetClampedToScreen(true)
    options:SetMovable(true); options:EnableMouse(true); options:RegisterForDrag('LeftButton'); options:SetScript('OnDragStart',options.StartMoving); options:SetScript('OnDragStop',options.StopMovingOrSizing)
    if options.SetTitle then options:SetTitle('SmartSort') elseif options.TitleText then options.TitleText:SetText('SmartSort') end
    if ButtonFrameTemplate_HideButtonBar then pcall(ButtonFrameTemplate_HideButtonBar,options) end
    if options.SetPortraitToAsset then pcall(options.SetPortraitToAsset,options,'Interface\\Icons\\INV_Misc_Bag_10') end
    tinsert(UISpecialFrames,'SmartSortOptionsFrame')
    local function button(text,w,x,y,fn)
        local b=CreateFrame('Button',nil,options,'UIPanelButtonTemplate'); b:SetSize(w,23); b:SetPoint('TOPLEFT',x,y); b:SetText(text); b:SetScript('OnClick',fn); return b
    end
    local rows={}; local repaint
    local bags=button(T('Sacs','Bags'),150,20,-42,function() mode='bags'; repaint() end)
    local bank=button(T('Banque','Bank'),150,178,-42,function() mode='bank'; repaint() end)
    local hint=options:CreateFontString(nil,'ARTWORK','GameFontHighlightSmall'); hint:SetPoint('TOPLEFT',20,-76); hint:SetWidth(315); hint:SetJustifyH('LEFT'); hint:SetText(T('Ordre de rangement : du haut vers le bas. Utilise les flèches pour déplacer les catégories.','Sorting order: top to bottom. Use the arrows to move categories.'))
    local function arrow(row,direction,x,fn)
        local b=CreateFrame('Button',nil,row,'UIPanelButtonTemplate'); b:SetSize(28,21); b:SetPoint('RIGHT',x,0)
        -- Draw the chevron using textures, not unsupported Unicode font glyphs.
        local pixels={}
        local sign=direction=='up' and 1 or -1
        for i=-4,4 do
            local t=b:CreateTexture(nil,'OVERLAY'); t:SetSize(2,2)
            t:SetPoint('CENTER',b,'CENTER',i,sign*(2-math.abs(i)))
            t:SetColorTexture(1,.82,.22,1); pixels[#pixels+1]=t
        end
        b:SetScript('OnClick',fn)
        return b,function(enabled)
            b:SetEnabled(enabled)
            local r,g,blue=1,.82,.22; if not enabled then r,g,blue=.45,.45,.45 end
            for _,t in ipairs(pixels) do t:SetColorTexture(r,g,blue,1) end
        end
    end
    for i=1,17 do
        local index=i
        local row=CreateFrame('Frame',nil,options); row:SetSize(315,22); row:SetPoint('TOPLEFT',20,-112-(i-1)*23)
        local text=row:CreateFontString(nil,'ARTWORK','GameFontHighlightSmall'); text:SetPoint('LEFT',3,0); text:SetWidth(245); text:SetJustifyH('LEFT')
        local function move(delta) local a=cfg[mode]; local j=index+delta; if j>=1 and j<=#a then a[index],a[j]=a[j],a[index]; invalidateSortState(mode); repaint() end end
        local up,setUp=arrow(row,'up',-30,function() move(-1) end)
        local down,setDown=arrow(row,'down',0,function() move(1) end)
        rows[i]={frame=row,text=text,up=up,down=down,setUp=setUp,setDown=setDown}
    end
    local merge=CreateFrame('CheckButton',nil,options,'UICheckButtonTemplate'); merge:SetSize(24,24)
    local mt=options:CreateFontString(nil,'ARTWORK','GameFontHighlightSmall'); mt:SetPoint('LEFT',merge,'RIGHT',3,0); mt:SetText(T('Fusionner les piles incomplètes','Merge partial stacks'))
    merge:SetScript('OnClick',function(self) cfg.merge=self:GetChecked() and true or false; invalidateSortState(); updateSortState() end)
    local auto=CreateFrame('CheckButton',nil,options,'UICheckButtonTemplate'); auto:SetSize(24,24)
    local at=options:CreateFontString(nil,'ARTWORK','GameFontHighlightSmall'); at:SetPoint('LEFT',auto,'RIGHT',3,0); at:SetText(T('Ranger les sacs à leur ouverture','Sort bags on open'))
    auto:SetScript('OnClick',function(self) cfg.autoOpen=self:GetChecked() and true or false; autoPending=false end)
    local lockHint=options:CreateFontString(nil,'ARTWORK','GameFontDisableSmall'); lockHint:SetWidth(315); lockHint:SetJustifyH('LEFT'); lockHint:SetText(T('Alt + clic gauche : verrouiller / déverrouiller un objet.','Alt + left click: lock / unlock an item.'))
    local reset=button(T('Réinitialiser ordre','Reset order'),150,20,-540,function() cfg[mode]=copy(defaults[mode]); invalidateSortState(mode); repaint() end)
    local run=button(T('Ranger maintenant','Sort now'),150,178,-540,function() start(mode) end)
    optionRun=run
    repaint=function()
        bags:UnlockHighlight(); bank:UnlockHighlight(); if mode=='bags' then bags:LockHighlight() else bank:LockHighlight() end
        local order=cfg[mode]
        for i,r in ipairs(rows) do
            local k=order[i]; r.frame:SetShown(k~=nil)
            if k then r.text:SetText(i..'. '..labels[k]); r.text:SetTextColor(k=='gap' and 1 or .9,k=='gap' and .77 or .9,k=='gap' and .25 or .9); r.setUp(i>1); r.setDown(i<#order) end
        end
        local footer=-112-#order*23-10
        merge:ClearAllPoints(); merge:SetPoint('TOPLEFT',20,footer); merge:SetChecked(cfg.merge)
        auto:ClearAllPoints(); auto:SetPoint('TOPLEFT',20,footer-25); auto:SetChecked(cfg.autoOpen)
        auto:SetShown(mode=='bags'); at:SetShown(mode=='bags')
        local offset=mode=='bags' and 25 or 0
        lockHint:ClearAllPoints(); lockHint:SetPoint('TOPLEFT',20,footer-30-offset)
        reset:ClearAllPoints(); reset:SetPoint('TOPLEFT',20,footer-57-offset)
        run:ClearAllPoints(); run:SetPoint('TOPLEFT',178,footer-57-offset)
        options:SetHeight(-footer+96+offset)
        updateSortState()
    end
    options:SetScript('OnShow',repaint)
    options.repaint=repaint; options:Hide()
end
openOptions=function(scope)
    if not cfg or InCombatLockdown() or job then return end
    if not options then buildOptions() end
    mode=scope or mode; options:Show(); options.repaint()
end
SLASH_SMARTSORT1='/smartsort'; SLASH_SMARTSORT2='/gvsort'
SlashCmdList.SMARTSORT=function(arg)
    arg=(arg or ''):lower():match('^%s*(.-)%s*$')
    if arg=='bags' or arg=='sacs' then start('bags') elseif arg=='bank' or arg=='banque' then start('bank')
    elseif arg=='stop' then stop(T('Rangement arrêté.','Sorting stopped.'))
    else openOptions(B.bankOpen() and 'bank' or 'bags') end
end
local queued,busyLayoutQueued=false,false
queueUI=function(layout)
    if layout==true then
        layoutDirty=true; invalidateSortState()
        if autoPending then autoReadyAt=GetTime()+.20 end
    end
    if job then
        if layout==true and not busyLayoutQueued then
            busyLayoutQueued=true
            C_Timer.After(0,function()
                busyLayoutQueued=false
                if job and layoutDirty then refreshBusyShields() end
            end)
        end
        return
    end
    if queued then return end; queued=true
    C_Timer.After(.25,function() queued=false; refreshUI() end)
end
SS.SortInventoryRefreshed=function() invalidateSortState(); if cfg then queueUI(false) end end
local events=CreateFrame('Frame')
for _,e in ipairs({'PLAYER_LOGIN','PLAYER_ENTERING_WORLD','BAG_UPDATE','BAG_UPDATE_DELAYED','ITEM_LOCK_CHANGED','BAG_OPEN','BAG_CLOSED','USE_COMBINED_BAGS_CHANGED','BANKFRAME_OPENED','BANKFRAME_CLOSED','PLAYERBANKSLOTS_CHANGED','PLAYERBANKBAGSLOTS_CHANGED','BANK_TAB_SLOTS_CHANGED','PLAYERBANKTAB_SLOTS_CHANGED','PLAYER_REGEN_DISABLED','PLAYER_REGEN_ENABLED','CURSOR_CHANGED','MODIFIER_STATE_CHANGED','PLAYER_EQUIPMENT_CHANGED','ADDON_LOADED','MERCHANT_SHOW','MERCHANT_CLOSED','MERCHANT_UPDATE','GET_ITEM_INFO_RECEIVED','ITEM_DATA_LOAD_RESULT','MAIL_SHOW','MAIL_CLOSED','TRADE_SHOW','TRADE_CLOSED','AUCTION_HOUSE_SHOW','AUCTION_HOUSE_CLOSED'}) do pcall(events.RegisterEvent,events,e) end
events:SetScript('OnEvent',function(_,event,arg,success)
    if event=='BANKFRAME_OPENED' then B.setBankOpen(true) elseif event=='BANKFRAME_CLOSED' then B.setBankOpen(false) end
    if event=='PLAYER_LOGIN' then
        init(); queueUI(true)
        if C and C.PickupContainerItem then pcall(hooksecurefunc,C,'PickupContainerItem',observePickup) end
        if type(StaticPopup_Show)=='function' then pcall(hooksecurefunc,'StaticPopup_Show',protectDelete) end
        if type(ClearCursor)=='function' then pcall(hooksecurefunc,'ClearCursor',function()
            if not job and heldPin and not GetCursorInfo() then reconcileLocks(); queueUI(false) end
        end) end
        for _,name in ipairs({'UpdateContainerFrameAnchors','ContainerFrame_GenerateFrame'}) do if type(_G[name])=='function' then pcall(hooksecurefunc,name,function() queueUI(true) end) end end
    elseif not cfg then return
    elseif event=='GET_ITEM_INFO_RECEIVED' or event=='ITEM_DATA_LOAD_RESULT' then
        if arg and pendingItemIDs[arg] then pendingItemIDs[arg]=nil; if success~=false then invalidateSortState(); queueUI(false) end end
    elseif event=='MERCHANT_SHOW' or event=='MERCHANT_CLOSED' or event=='MERCHANT_UPDATE' then
        if event=='MERCHANT_SHOW' then cancelProtectedCursor() end
        -- Vendor stock changes do not replace bag widgets. BAG_UPDATE handles contents.
        refreshVendorGuard()
        if event~='MERCHANT_UPDATE' then
            saleQuietAt=0
            queueUI(false)
        end
    elseif event=='BANKFRAME_CLOSED' then
        if job and job.scope=='bank' then stop(T('Banque fermée : rangement arrêté.','Bank closed: sorting stopped.')) end
        clearHover(); queueUI(true)
    elseif event=='PLAYER_REGEN_DISABLED' then
        autoPending=false; invalidateSortState(); updateSortControls()
        if job then stop(T('Combat : rangement arrêté.','Combat: sorting stopped.')) end
        clearHover(); hideLockClicks(); if options then options:Hide() end
    elseif event=='MODIFIER_STATE_CHANGED' then
        -- Modifier transitions must be synchronous so the very next click is correct.
        if job then return end
        if InCombatLockdown() or GetCursorInfo() then hideLockClicks()
        elseif altLockActive() or altClicksActive then refreshUI() end
    elseif event=='CURSOR_CHANGED' then
        if job then if job.waiting then scheduleStep(job,true) end; return end
        invalidateSortState()
        if GetCursorInfo() then autoPending=false; updateSortControls(); hideLockClicks(); clearHover()
        else if altLockActive() then refreshUI() end; queueUI(false) end
    elseif event=='BAG_UPDATE' or event=='BAG_UPDATE_DELAYED' or event=='ITEM_LOCK_CHANGED' or event=='PLAYER_EQUIPMENT_CHANGED' or event=='PLAYERBANKSLOTS_CHANGED' or event=='PLAYERBANKBAGSLOTS_CHANGED' or event=='BANK_TAB_SLOTS_CHANGED' or event=='PLAYERBANKTAB_SLOTS_CHANGED' then
        if not job and merchantOpen() then saleQuietAt=GetTime()+.45 end
        invalidateSortState(); queueUI(false)
        if job and job.waiting then scheduleStep(job,true) end
    else
        queueUI(true)
        if event=='BANKFRAME_OPENED' then C_Timer.After(.7,function() queueUI(true) end); C_Timer.After(1.8,function() queueUI(true) end) end
    end
end)
-- Expose pure helpers only to an opt-in test harness, never as gameplay globals.
if SS.SmartSortTest then SS.SmartSortTest({planMerge=planMerge,planOrder=planOrder,nextSwap=nextSwap,equal=equal,category=category,init=init,defaults=defaults,bankBegin=bankBegin,bankAdvance=bankAdvance,step=step,start=start,snapshot=snapshot,discoverSort=discoverSort,sortButtons=sortButtons,scopeAllowed=scopeAllowed,eligible=eligible, membership=membership, virtualMembership=virtualMembership, widgets=widgets, virtualGlows=virtualGlows, reconcileLocks=reconcileLocks, observePickup=observePickup, protectDelete=protectDelete, isPinned=isPinned,inspectSortState=inspectSortState,updateSortState=updateSortState,invalidateSortState=invalidateSortState,states=states,transferPlan=transferPlan,attachSort=attachSort,createWidget=createWidget,positionSortIndicator=positionSortIndicator,stop=stop,updateSortControls=updateSortControls,nextDelay=nextDelay,lastSort=lastSort,job=function() return job end,refreshUI=refreshUI,refreshBusyShields=refreshBusyShields,restoreClickShields=restoreClickShields,queueUI=queueUI}) end
