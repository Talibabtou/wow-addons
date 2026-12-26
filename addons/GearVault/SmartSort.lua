local _,GV=...
local B=GV.SortBridge
local FR=GetLocale()=='frFR'
local function T(fr,en) return FR and fr or en end
local function msg(s) print('|cffffd36bGearVault / SmartSort:|r '..s) end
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
local cfg,job,options,lockMode,hover,refreshUI,openOptions,start,stop
local mode='bags'
local widgets=setmetatable({},{__mode='k'})
local sortButtons=setmetatable({},{__mode='k'})
local layoutHooks=setmetatable({},{__mode='k'})
local queueUI,clearHoverForSort
local layoutDirty=true
local visibleSlots={}
local virtualGlows=setmetatable({},{__mode='k'})
local equippedGlows=setmetatable({},{__mode='k'})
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
local function isPinned(b,s,r,prune)
    local k=pos(b,s); local l=cfg.locks[k]
    if not l then return false end
    if r and identity(l,r,l.stack) then return true end
    if prune and r~=nil then cfg.locks[k]=nil end
    return false
end
local function metadata(r)
    local getter=C_Item and C_Item.GetItemInfo or GetItemInfo
    local name,_,q,level,_,_,_,max,equip,_,_,class,sub=safe(getter,r.link)
    if not name or not max or class==nil or sub==nil then
        if C_Item and C_Item.RequestLoadItemDataByID then safe(C_Item.RequestLoadItemDataByID,r.id) end
        return false
    end
    r.name=name; r.quality=q or r.quality or 0; r.level=level or 0; r.max=max; r.equip=equip; r.class=class; r.sub=sub
    return true
end
local function membership(r)
    local found={}; if not r then return found end
    for _,role in ipairs(B.roles) do
        local set=B.db().sets[role]
        for _,group in ipairs({set.slots,set.alts}) do
            for _,x in pairs(group) do
                local k=B.key(x.link)
                if (r.guid and x.guid and r.guid==x.guid) or (not (r.guid and x.guid) and k==r.key) then
                    -- For duplicate links without GUIDs, only use a resolved unique physical copy.
                    local ok=r.guid and x.guid and r.guid==x.guid
                    if not ok then
                        local _,m=B.lookup(x)
                        ok=m and m.bag==r.bag and m.slot==r.slot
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
        if not f or f.GearVaultOwned or seen[f] or depth>12 or not f.IsVisible or not f:IsVisible() then return end
        seen[f]=true
        local b,s=B.buttonPos(f,v)
        if b and not f.isBag and not f.isBagSlot and s<=(safe(C.GetContainerNumSlots,b) or 0) then fn(f,b,s,v[b]) end
        if f.GetChildren then for _,child in ipairs({f:GetChildren()}) do walk(child,depth+1) end end
    end
    for _,f in ipairs(roots()) do walk(f,0) end
end
local function scopeAllowed(scope)
    if InCombatLockdown() then return false,T('Quitte le combat.','Leave combat.') end
    if scope=='bank' and not B.bankOpen() then return false,T('Ouvre ta banque personnelle.','Open your personal bank.') end
    local panel=(_G.BankFrame and _G.BankFrame.BankPanel) or _G.BankPanel
    if scope=='bank' and panel and panel.GetActiveBankType and Enum and Enum.BankType then
        local bt=safe(panel.GetActiveBankType,panel)
        if bt and bt~=Enum.BankType.Character then return false,T('Banque personnelle uniquement.','Personal bank only.') end
    end
    if GetCursorInfo() then return false,T('Libère le curseur.','Clear the cursor.') end
    if MerchantFrame and MerchantFrame:IsShown() or MailFrame and MailFrame:IsShown() or TradeFrame and TradeFrame:IsShown() or AuctionHouseFrame and AuctionHouseFrame:IsShown() then
        return false,T('Ferme le marchand, courrier, échange ou hôtel des ventes.','Close merchant, mail, trade or auction house.')
    end
    return true
end
local function eligible(b)
    -- The crafting bag is a separate FlareUI section, never part of the ordinary grid.
    if Enum and Enum.BagIndex and b==Enum.BagIndex.ReagentBag then return false end
    local n=safe(C.GetContainerNumSlots,b)
    if not n or n==0 then return false end
    local _,family=safe(C.GetContainerNumFreeSlots,b)
    -- Only general-purpose bags. Never move an item into a specialized bag.
    if family~=0 and not (family==nil and (b==0 or b==(BANK_CONTAINER or -1))) then return false end
    if b==0 and safe(C.GetBackpackAutosortDisabled) then return false end
    if Enum and Enum.BagSlotFlags and Enum.BagSlotFlags.DisableAutoSort and safe(C.GetBagSlotFlag,b,Enum.BagSlotFlags.DisableAutoSort) then return false end
    return true,n
end
local function snapshot(scope)
    local list,coords={},{}
    visitButtons(function(f,b,s,sc)
        if sc==scope then local x,y=f:GetCenter(); if x and y then local scale=f:GetEffectiveScale(); coords[pos(b,s)]={x=x*scale,y=y*scale} end end
    end)
    for order,b in ipairs(B.bagIDs(scope=='bank')) do
        local ok,n=eligible(b)
        if ok then for s=1,n do
            local r,err=itemAt(b,s)
            if err then return nil,T('Données d’objet en cours de chargement. Réessaie.','Item data loading. Try again.') end
            if r and r.locked then return nil,T('Un objet est occupé par le jeu. Réessaie.','An item is busy. Try again.') end
            if not isPinned(b,s,r,true) then
                if r and not metadata(r) then return nil,T('Données d’objet en cours de chargement. Réessaie.','Item data loading. Try again.') end
                list[#list+1]={bag=b,slot=s,item=r,order=order,coord=coords[pos(b,s)]}
            end
        end end
    end
    -- The bank can be paged: always sort across purchased tabs in physical display order,
    -- not the currently displayed page first. For bags, honor the actual visual grid.
    table.sort(list,function(a,b)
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
    end)
    return list
end
-- Pure deterministic planner: merge first, then build desired slot order. No game calls.
local function planMerge(list)
    for i,d in ipairs(list) do
        local a=d.item
        if a and a.max>1 and a.count<a.max then
            for j=i+1,#list do
                local b=list[j].item
                if b and b.max>1 and b.count<b.max and identity(a,b,true) then return j,i,math.min(a.max-a.count,b.count) end
            end
        end
    end
end
local function planOrder(list,order,scope)
    local rank={}; for i,k in ipairs(order) do rank[k]=i end
    local items={}; for i,p in ipairs(list) do if p.item then local r=p.item; r.cat=category(r,scope); r.initial=i; items[#items+1]=r end end
    table.sort(items,function(a,b)
        local ar,br=rank[a.cat] or 999,rank[b.cat] or 999
        if ar~=br then return ar<br end
        local aa,ba=anatomy[a.equip] or 99,anatomy[b.equip] or 99
        if aa~=ba then return aa<ba end
        if a.class~=b.class then return a.class<b.class end
        if a.sub~=b.sub then return a.sub<b.sub end
        if aa~=99 and a.level~=b.level then return a.level>b.level end
        if a.name~=b.name then return a.name<b.name end
        if a.id~=b.id then return a.id<b.id end
        if a.key~=b.key then return a.key<b.key end
        if a.count~=b.count then return a.count>b.count end
        return a.initial<b.initial
    end)
    local desired={}; local n=0
    for _,r in ipairs(items) do if (rank[r.cat] or 999)<rank.gap then n=n+1; desired[n]=r end end
    for _=1,#list-#items do n=n+1; desired[n]=false end
    for _,r in ipairs(items) do if (rank[r.cat] or 999)>rank.gap then n=n+1; desired[n]=r end end
    return desired
end
local function orderEqual(a,b)
    if a and b and (a.max or b.max or 1)>1 then return identity(a,b,true) end
    return equal(a,b)
end
local function nextSwap(list,desired)
    for i,p in ipairs(list) do
        if not orderEqual(p.item,desired[i]) then
            for j=i+1,#list do if orderEqual(list[j].item,desired[i]) then return i,j end end
            return nil,nil,'inconsistent'
        end
    end
end
local function clone(r,count) if count==0 then return false end; local x={}; for k,v in pairs(r) do x[k]=v end; x.count=count; return x end
local function cursorMatches(r)
    local typ,id,link=GetCursorInfo()
    return typ=='item' and (B.key(link)==r.key or (not link and id==r.id))
end
local function sameSlot(p,expected)
    local r,err=itemAt(p.bag,p.slot)
    if err or r and r.locked then return false end
    return equal(r,expected)
end
local function pickup(p) return pcall(C.PickupContainerItem,p.bag,p.slot) end
local function recover(r)
    if r and cursorMatches(r) then pcall(ClearCursor) end
end
stop=function(reason)
    if not job then return end
    job=nil; B.sorting(false); if queueUI then queueUI(true) end
    msg(reason or T('Rangement terminé.','Sorting complete.'))
end
local function operation(j,si,di,amount)
    local src,dst=j.list[si],j.list[di]; local a,b=src.item,dst.item
    if not a then src,dst=dst,src; a,b=b,a end
    if not a or not sameSlot(src,a) or not sameSlot(dst,b) or isPinned(src.bag,src.slot,a,false) or isPinned(dst.bag,dst.slot,b,false) then return false end
    local ea,eb
    if amount then
        if amount<a.count then
            if not C.SplitContainerItem or not pcall(C.SplitContainerItem,src.bag,src.slot,amount) then return false end
        elseif not pickup(src) then return false end
        if not cursorMatches(a) then recover(a); return false end
        if not pickup(dst) or GetCursorInfo() then recover(a); return false end
        ea=clone(a,a.count-amount); eb=clone(b,b.count+amount)
    else
        -- Equal-link stack moves can merge; planner should have merged first. Never risk a swap that merges unexpectedly.
        if b and identity(a,b,true) and (a.max>1 or b.max>1) and b.count<b.max then
            if a.count==a.max then src,dst=dst,src; a,b=b,a else return false end
        end
        if not pickup(src) or not cursorMatches(a) then recover(a); return false end
        if not pickup(dst) then recover(a); return false end
        if b then
            if not cursorMatches(b) then recover(a); return false end
            if not pickup(src) or GetCursorInfo() then recover(b); return false end
        elseif GetCursorInfo() then recover(a); return false end
        ea,eb=b,a
    end
    j.pending={src=src,dst=dst,a=ea,b=eb,deadline=GetTime()+3}
    return true
end
local function step(j)
    if job~=j then return end
    local ok,reason=scopeAllowed(j.scope)
    if not ok then stop(T('Rangement interrompu : ','Sorting stopped: ')..reason); return end
    if j.pending then
        local p=j.pending
        if sameSlot(p.src,p.a) and sameSlot(p.dst,p.b) then
            p.src.item=p.a; p.dst.item=p.b; j.pending=nil; j.moves=j.moves+1
        elseif GetTime()>p.deadline then stop(T('Déplacement non confirmé. Relance le rangement.','Move not confirmed. Run sorting again.')); return
        else C_Timer.After(.12,function() step(j) end); return end
    end
    if j.moves>math.max(100,#j.list*4) then stop(T('Limite de déplacements atteinte.','Move limit reached.')); return end
    local si,di,amount
    if not j.desired and cfg.merge then si,di,amount=planMerge(j.list) end
    if not si then
        if not j.desired then j.desired=planOrder(j.list,cfg[j.scope],j.scope) end
        local err; si,di,err=nextSwap(j.list,j.desired)
        if err then stop(T('Inventaire modifié. Relance le rangement.','Inventory changed. Run sorting again.')); return end
        if not si then
            for _,p in ipairs(j.list) do if not sameSlot(p,p.item) then stop(T('Inventaire modifié. Relance le rangement.','Inventory changed. Run sorting again.')); return end end
            stop(T('Rangement terminé : ','Sorting complete: ')..j.moves..T(' déplacement(s).',' move(s).')); return
        end
    end
    if not operation(j,si,di,amount) then stop(T('Déplacement refusé ou inventaire modifié. Relance le rangement.','Move refused or inventory changed. Run sorting again.')); return end
    C_Timer.After(.12,function() step(j) end)
end
start=function(scope)
    if not cfg then return end
    if job then stop(T('Rangement arrêté.','Sorting stopped.')); return end
    local ok,reason=scopeAllowed(scope); if not ok then msg(reason); return end
    if not C or not C.PickupContainerItem then msg(T('API de déplacement indisponible.','Move API unavailable.')); return end
    local list,err=snapshot(scope); if not list then msg(err); return end
    if #list==0 then msg(T('Aucun emplacement libre de verrouillage dans les sacs ordinaires.','No unlocked general-purpose slots.')); return end
    lockMode=false; if options and options:IsShown() then options:Hide() end
    job={scope=scope,list=list,moves=0}; B.sorting(true); clearHoverForSort(); step(job)
end
-- Hover: union of all matching sets; alternatives are highlighted but not counted as main gear.
local function intersects(a,b) for k in pairs(a or {}) do if b[k] then return true end end return false end
local function virtualMembership(r)
    local out={}; if not r then return out end
    for _,role in ipairs(B.roles) do
        local s=B.db().sets[role]
        for _,group in ipairs({s.slots,s.alts}) do for _,x in pairs(group) do
            if (r.guid and x.guid and r.guid==x.guid) or (not (r.guid and x.guid) and B.key(r.link)==B.key(x.link)) then out[role]=true; break end
        end end
    end
    return out
end
local function setSummary(role)
    local s=B.db().sets[role]; local total,defined,owned,carried,last,unknown,missing=0,0,0,0,0,0,0
    local two=s.slots[16] and s.slots[16].equip=='INVTYPE_2HWEAPON'
    for _,slot in ipairs(B.slots) do
        if slot~=17 or not two then
            total=total+1; local r=s.slots[slot]
            if r then
                defined=defined+1; local st=B.lookup(r)
                if st=='equipped' or st=='bag' then carried=carried+1; owned=owned+1
                elseif st=='bank' then owned=owned+1
                elseif st=='banklast' then last=last+1
                elseif st=='missing' then missing=missing+1 else unknown=unknown+1 end
            end
        end
    end
    return total,defined,owned,carried,last,unknown,missing
end
local function appendSummary(owner,m)
    if not GameTooltip or not GameTooltip:IsOwned(owner) or not GameTooltip:IsShown() then return end
    local heading=T('GearVault — Ensembles','GearVault — Sets')
    if GameTooltip.GetName and GameTooltip.NumLines then
        local name=GameTooltip:GetName()
        if name then for i=1,GameTooltip:NumLines() do
            local line=_G[name..'TextLeft'..i]; if line and line:GetText()==heading then return end
        end end
    end
    GameTooltip:AddLine(heading,1,.82,.4)
    for i,role in ipairs(B.roles) do if m[role] then
        local total,defined,owned,carried,last,unknown,missing=setSummary(role)
        local state
        if defined<total then state=T('incomplet','incomplete')
        elseif owned==total then state=T('complet','complete')
        elseif owned+last==total then state=T('complet (dernier relevé)','complete (last seen)')
        elseif missing>0 then state=T('pièces manquantes','missing pieces')
        else state=T('à confirmer','unconfirmed') end
        local c=B.colors[i]
        GameTooltip:AddDoubleLine(role..' : '..defined..'/'..total,state,c[1],c[2],c[3],defined==total and .6 or 1,defined==total and 1 or .75,.6)
        local detail=T('Sur toi : ','Carried: ')..carried..'/'..total
        if owned-carried>0 then detail=detail..T(' · Banque : ',' · Bank: ')..(owned-carried) end
        if last>0 then detail=detail..T(' · Banque (cache) : ',' · Bank (cached): ')..last end
        if unknown>0 then detail=detail..T(' · Incertain : ',' · Unconfirmed: ')..unknown end
        if missing>0 then detail=detail..T(' · Absent : ',' · Missing: ')..missing end
        GameTooltip:AddLine(detail,.75,.75,.75,true)
    end end
    GameTooltip:Show()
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
    if not next(m) or GetCursorInfo() or lockMode or job then return end
    hover={owner=f,roles=m}
    if refreshUI then refreshUI() end
    appendSummary(f,m)
end
local function togglePin(b,s)
    if job or InCombatLockdown() or GetCursorInfo() then return end
    local r=itemAt(b,s); if not r then return end
    if isPinned(b,s,r,true) then cfg.locks[pos(b,s)]=nil
    else
        metadata(r)
        cfg.locks[pos(b,s)]={key=r.key,guid=r.guid,stack=(r.max or r.count)>1}
    end
    refreshUI()
end
local function createWidget(f)
    local w={}; widgets[f]=w
    -- Passive lock icon; it does not intercept clicks in normal play.
    local layer=CreateFrame('Frame',nil,f); layer.GearVaultOwned=true; layer:SetAllPoints(f); layer:EnableMouse(false); layer:SetFrameLevel(f:GetFrameLevel()+8); w.layer=layer
    local icon=layer:CreateTexture(nil,'OVERLAY',nil,7); icon:SetSize(12,12); icon:SetPoint('BOTTOMRIGHT',f,'BOTTOMRIGHT',-1,1); icon:SetTexture('Interface\\Buttons\\LockButton-Locked-Up'); icon:Hide(); w.lock=icon
    local g=layer:CreateTexture(nil,'OVERLAY',nil,6); g:SetAllPoints(f); g:SetTexture('Interface\\Buttons\\ButtonHilight-Square'); g:SetBlendMode('ADD'); g:SetVertexColor(1,.82,.25,.95); g:Hide(); w.glow=g
    local click=CreateFrame('Button',nil,f); click.GearVaultOwned=true; click:SetAllPoints(f); click:SetFrameLevel(f:GetFrameLevel()+12); click:RegisterForClicks('LeftButtonUp','RightButtonUp'); click:Hide(); w.click=click
    click:SetHighlightTexture('Interface\\Buttons\\ButtonHilight-Square','ADD')
    click:SetScript('OnClick',function() if lockMode then togglePin(w.bag,w.slot) end end)
    click:SetScript('OnEnter',function(self)
        GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:AddLine(T('SmartSort — Position','SmartSort — Position'))
        GameTooltip:AddLine(T('Cliquer pour verrouiller / déverrouiller','Click to lock / unlock'),1,1,1); GameTooltip:Show()
    end)
    click:SetScript('OnLeave',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    f:HookScript('OnEnter',function(self)
        if not cfg or job or lockMode then return end
        local b,s=B.buttonPos(self,validBags()); if not b then return end
        local r=itemAt(b,s); if r then hoverItem(self,membership(r)) end
    end)
    f:HookScript('OnLeave',function(self) clearHover(self) end)
    f:HookScript('OnHide',function(self) clearHover(self) end)
    return w
end
local function hookVirtual()
    for role,p in pairs(B.panels) do for _,f in ipairs(p.buttons) do
        if not virtualGlows[f] then
            glowFor(f,virtualGlows)
            f:HookScript('OnEnter',function(self)
                local set=B.db().sets[self.role]; local r=self.alt and set.alts[self.slot] or (not self.alt and set.slots[self.slot])
                if r then hoverItem(self,virtualMembership(r)) end
            end)
            f:HookScript('OnLeave',function(self) clearHover(self) end)
            f:HookScript('OnHide',function(self) clearHover(self) end)
        end
    end end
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
                f:HookScript('OnEnter',function(self) local r=equippedItem(index); if r then hoverItem(self,membership(r)) end end)
                f:HookScript('OnLeave',function(self) clearHover(self) end)
                f:HookScript('OnHide',function(self) clearHover(self) end)
            end
            local r=equippedItem(slot)
            equippedGlows[f]:SetShown(hover~=nil and r and intersects(hover.roles,membership(r)) or false)
        end
    end
end
local function attachSort(f,scope)
    if not f or (type(f)~='table' and type(f)~='userdata') or sortButtons[f] or not f.GetObjectType or f:GetObjectType()~='Button' then return end
    -- Overlay the exact native button rather than taint its original script or globally override SortBags/SortBank.
    local b=CreateFrame('Button',nil,f); b.GearVaultOwned=true; b:SetAllPoints(f); b:SetFrameLevel(f:GetFrameLevel()+10); b:RegisterForClicks('LeftButtonUp','RightButtonUp')
    b:SetScript('OnClick',function(_,button) if button=='RightButton' then openOptions(scope) else start(scope) end end)
    b:SetScript('OnEnter',function(self)
        GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:AddLine('SmartSort — '..(scope=='bank' and T('Banque','Bank') or T('Sacs','Bags')))
        GameTooltip:AddLine(T('Clic : ranger · Clic droit : options','Click: sort · Right click: options'),1,1,1)
        if job then GameTooltip:AddLine(T('Cliquer pour arrêter','Click to stop'),1,.75,.3) end
        GameTooltip:Show()
    end)
    b:SetScript('OnLeave',function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end end)
    sortButtons[f]={overlay=b,scope=scope}
end
local sortNames={AutoSortButton=true,SortButton=true,CleanupButton=true,CleanUpButton=true,SortBagsButton=true,SortBankButton=true,BagItemAutoSortButton=true,BankItemAutoSortButton=true,BankFrameAutoSortButton=true,BankFrameSortButton=true,BankAutoSortButton=true,BankFrameCleanUpButton=true,BankFrameCleanupButton=true}
local function discoverSort()
    -- FlareUI uses the same broom atlas for its filter buttons. Never match by atlas.
    attachSort(_G.BagItemAutoSortButton,'bags')
    for _,name in ipairs({'BankItemAutoSortButton','BankFrameAutoSortButton','BankFrameSortButton','BankAutoSortButton','BankFrameCleanUpButton','BankFrameCleanupButton'}) do attachSort(_G[name],'bank') end
    local seen={}
    local function walk(f,scope,depth)
        if not f or f.GearVaultOwned or seen[f] or depth>10 or not f.GetChildren or not f:IsVisible() then return end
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
            if f.HookScript then pcall(f.HookScript,f,'OnShow',function() queueUI(true) end) end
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
refreshUI=function()
    if not cfg or job or InCombatLockdown() then return end
    if layoutDirty then
        layoutDirty=false
        local nextSlots={}
        visitButtons(function(f,b,slot,scope)
            local w=widgets[f] or createWidget(f)
            w.bag,w.slot,w.scope=b,slot,scope
            nextSlots[f]=w
        end)
        for f,w in pairs(visibleSlots) do
            if not nextSlots[f] then w.lock:Hide(); w.click:Hide(); w.glow:Hide() end
        end
        visibleSlots=nextSlots
        discoverSort(); hookLayouts(); hookEquipped()
    end
    hookVirtual()
    local cursor=GetCursorInfo()
    local valid=validBags()
    for f,w in pairs(visibleSlots) do
        if f:IsVisible() then
            -- Recycled bank slots may represent a different tab after a layout change.
            local b,slot=B.buttonPos(f,valid)
            if b then
                w.bag,w.slot,w.scope=b,slot,valid[b]
                local k=pos(b,slot)
                local locking=lockMode==true and w.scope==mode
                local r
                -- Normal play only reads actually pinned slots. Hover and lock mode need item data.
                if cfg.locks[k] or locking or hover then r=itemAt(b,slot) end
                local pinned=cfg.locks[k] and isPinned(b,slot,r,not cursor) or false
                w.lock:SetShown(pinned)
                w.click:SetShown(locking and r~=nil and r~=false)
                w.glow:SetShown(hover~=nil and r and intersects(hover.roles,membership(r)) or false)
            else w.lock:Hide(); w.click:Hide(); w.glow:Hide() end
        end
    end
    if hover then
        for f,g in pairs(virtualGlows) do
            local set=B.db().sets[f.role]; local r=f.alt and set.alts[f.slot] or (not f.alt and set.slots[f.slot])
            g:SetShown(r and intersects(hover.roles,virtualMembership(r)) or false)
        end
        hookEquipped()
    end
end
local function buildOptions()
    options=CreateFrame('Frame','GearVaultSmartSortOptions',UIParent,'ButtonFrameTemplate')
    options:SetSize(355,620); options:SetPoint('CENTER',UIParent,'CENTER',0,0); options:SetFrameStrata('DIALOG'); options:SetClampedToScreen(true)
    options:SetMovable(true); options:EnableMouse(true); options:RegisterForDrag('LeftButton'); options:SetScript('OnDragStart',options.StartMoving); options:SetScript('OnDragStop',options.StopMovingOrSizing)
    if options.SetTitle then options:SetTitle('SmartSort') elseif options.TitleText then options.TitleText:SetText('SmartSort') end
    if ButtonFrameTemplate_HideButtonBar then pcall(ButtonFrameTemplate_HideButtonBar,options) end
    if options.SetPortraitToAsset then pcall(options.SetPortraitToAsset,options,'Interface\\Icons\\INV_Misc_Bag_10') end
    tinsert(UISpecialFrames,'GearVaultSmartSortOptions')
    local function button(text,w,x,y,fn)
        local b=CreateFrame('Button',nil,options,'UIPanelButtonTemplate'); b:SetSize(w,23); b:SetPoint('TOPLEFT',x,y); b:SetText(text); b:SetScript('OnClick',fn); return b
    end
    local rows={}; local repaint
    local bags=button(T('Sacs','Bags'),150,20,-42,function() mode='bags'; lockMode=false; repaint(); refreshUI() end)
    local bank=button(T('Banque','Bank'),150,178,-42,function() mode='bank'; lockMode=false; repaint(); refreshUI() end)
    local hint=options:CreateFontString(nil,'ARTWORK','GameFontHighlightSmall'); hint:SetPoint('TOPLEFT',20,-76); hint:SetWidth(315); hint:SetJustifyH('LEFT'); hint:SetText(T('Ordre physique, du haut vers le bas. Déplace les catégories avec les flèches.','Physical order, top to bottom. Move categories with the arrows.'))
    for i=1,17 do
        local index=i
        local row=CreateFrame('Frame',nil,options); row:SetSize(315,22); row:SetPoint('TOPLEFT',20,-112-(i-1)*23)
        local text=row:CreateFontString(nil,'ARTWORK','GameFontHighlightSmall'); text:SetPoint('LEFT',3,0); text:SetWidth(245); text:SetJustifyH('LEFT')
        local up=CreateFrame('Button',nil,row,'UIPanelButtonTemplate'); up:SetSize(28,21); up:SetPoint('RIGHT',-30,0); up:SetText('▲')
        local down=CreateFrame('Button',nil,row,'UIPanelButtonTemplate'); down:SetSize(28,21); down:SetPoint('RIGHT',0,0); down:SetText('▼')
        local function move(delta) local a=cfg[mode]; local j=index+delta; if j>=1 and j<=#a then a[index],a[j]=a[j],a[index]; repaint() end end
        up:SetScript('OnClick',function() move(-1) end); down:SetScript('OnClick',function() move(1) end)
        rows[i]={frame=row,text=text,up=up,down=down}
    end
    local merge=CreateFrame('CheckButton',nil,options,'UICheckButtonTemplate'); merge:SetSize(24,24); merge:SetPoint('TOPLEFT',20,-510)
    local mt=options:CreateFontString(nil,'ARTWORK','GameFontHighlightSmall'); mt:SetPoint('LEFT',merge,'RIGHT',3,0); mt:SetText(T('Fusionner les piles incomplètes','Merge partial stacks'))
    merge:SetScript('OnClick',function(self) cfg.merge=self:GetChecked() and true or false end)
    local lock=button('',150,20,-540,function() lockMode=not lockMode; clearHover(); repaint(); refreshUI() end)
    button(T('Réinitialiser ordre','Reset order'),150,178,-540,function() cfg[mode]=copy(defaults[mode]); repaint() end)
    button(T('Ranger maintenant','Sort now'),308,20,-570,function() start(mode) end)
    repaint=function()
        bags:SetEnabled(mode~='bags'); bank:SetEnabled(mode~='bank')
        local order=cfg[mode]
        for i,r in ipairs(rows) do
            local k=order[i]; r.frame:SetShown(k~=nil)
            if k then r.text:SetText(i..'. '..labels[k]); r.text:SetTextColor(k=='gap' and 1 or .9,k=='gap' and .77 or .9,k=='gap' and .25 or .9); r.up:SetEnabled(i>1); r.down:SetEnabled(i<#order) end
        end
        merge:SetChecked(cfg.merge); lock:SetText(lockMode and T('Terminer verrouillage','Finish locking') or T('Verrouiller objets','Lock items'))
    end
    options:SetScript('OnShow',repaint)
    options:SetScript('OnHide',function() lockMode=false; if refreshUI then refreshUI() end end)
    options.repaint=repaint; options:Hide()
end
openOptions=function(scope)
    if not cfg or InCombatLockdown() or job then return end
    if not options then buildOptions() end
    mode=scope or mode; lockMode=false; options:Show(); options.repaint(); refreshUI()
end
SLASH_GEARVAULTSORT1='/gvsort'; SLASH_GEARVAULTSORT2='/smartsort'
SlashCmdList.GEARVAULTSORT=function(arg)
    arg=(arg or ''):lower():match('^%s*(.-)%s*$')
    if arg=='bags' or arg=='sacs' then start('bags') elseif arg=='bank' or arg=='banque' then start('bank')
    elseif arg=='stop' then stop(T('Rangement arrêté.','Sorting stopped.'))
    else openOptions(B.bankOpen() and 'bank' or 'bags') end
end
local queued=false
queueUI=function(layout)
    if layout==true then layoutDirty=true end
    if job or queued then return end; queued=true
    C_Timer.After(.25,function() queued=false; refreshUI() end)
end
GV.SortInventoryRefreshed=function() queueUI(false) end
local events=CreateFrame('Frame')
for _,e in ipairs({'PLAYER_LOGIN','PLAYER_ENTERING_WORLD','BAG_UPDATE','BAG_UPDATE_DELAYED','BAG_OPEN','BAG_CLOSED','USE_COMBINED_BAGS_CHANGED','BANKFRAME_OPENED','BANKFRAME_CLOSED','PLAYERBANKSLOTS_CHANGED','PLAYERBANKBAGSLOTS_CHANGED','BANK_TAB_SLOTS_CHANGED','PLAYERBANKTAB_SLOTS_CHANGED','PLAYER_REGEN_DISABLED','PLAYER_REGEN_ENABLED','CURSOR_CHANGED','PLAYER_EQUIPMENT_CHANGED','ADDON_LOADED'}) do pcall(events.RegisterEvent,events,e) end
events:SetScript('OnEvent',function(_,event)
    if event=='PLAYER_LOGIN' then
        init(); queueUI(true)
        if GameTooltip and GameTooltip.HookScript then
            local tooltipQueued=false
            local function tooltipRefresh()
                local h=hover; if not h or tooltipQueued or job then return end
                tooltipQueued=true
                C_Timer.After(0,function()
                    tooltipQueued=false
                    if hover==h and not job then appendSummary(h.owner,h.roles) end
                end)
            end
            pcall(GameTooltip.HookScript,GameTooltip,'OnTooltipCleared',tooltipRefresh)
            pcall(GameTooltip.HookScript,GameTooltip,'OnTooltipSetItem',tooltipRefresh)
            if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType and Enum.TooltipDataType.Item then
                pcall(TooltipDataProcessor.AddTooltipPostCall,Enum.TooltipDataType.Item,function(t) if t==GameTooltip then tooltipRefresh() end end)
            end
        end
        for _,name in ipairs({'UpdateContainerFrameAnchors','ContainerFrame_GenerateFrame'}) do if type(_G[name])=='function' then pcall(hooksecurefunc,name,function() queueUI(true) end) end end
    elseif not cfg then return
    elseif event=='BANKFRAME_CLOSED' then
        if job and job.scope=='bank' then stop(T('Banque fermée : rangement arrêté.','Bank closed: sorting stopped.')) end
        clearHover(); if lockMode and mode=='bank' then lockMode=false; if options and options:IsShown() then options.repaint() end end; queueUI(true)
    elseif event=='PLAYER_REGEN_DISABLED' then
        if job then stop(T('Combat : rangement arrêté.','Combat: sorting stopped.')) end
        clearHover(); lockMode=false; for _,w in pairs(widgets) do w.click:Hide() end; if options then options:Hide() end
    elseif event=='CURSOR_CHANGED' then
        if job then return end
        if GetCursorInfo() then clearHover() else queueUI(false) end
    elseif event=='BAG_UPDATE' or event=='BAG_UPDATE_DELAYED' or event=='PLAYER_EQUIPMENT_CHANGED' or event=='PLAYERBANKSLOTS_CHANGED' or event=='PLAYERBANKBAGSLOTS_CHANGED' or event=='BANK_TAB_SLOTS_CHANGED' or event=='PLAYERBANKTAB_SLOTS_CHANGED' then
        queueUI(false)
    else
        queueUI(true)
        if event=='BANKFRAME_OPENED' then C_Timer.After(.7,function() queueUI(true) end); C_Timer.After(1.8,function() queueUI(true) end) end
    end
end)
-- Expose pure helpers only to an opt-in test harness, never as gameplay globals.
if GV.SmartSortTest then GV.SmartSortTest({planMerge=planMerge,planOrder=planOrder,nextSwap=nextSwap,equal=equal,category=category,setSummary=setSummary,init=init,defaults=defaults,operation=operation,step=step,start=start,snapshot=snapshot,discoverSort=discoverSort,sortButtons=sortButtons,scopeAllowed=scopeAllowed,eligible=eligible}) end
