local _,V=...
local C=C_Container
local events=CreateFrame("Frame")
local merchant,button,dialog,queue,timer
local legacyOwner
local entries,offset={},0
local function msg(s) print("|cffffd100SmartSort|r • "..s) end
local function allowed()
    return merchant and MerchantFrame and MerchantFrame:IsShown()
        and (not MerchantFrame.selectedTab or MerchantFrame.selectedTab==1)
        and not InCombatLockdown() and not GetCursorInfo()
        and not V.SortBridge.isSorting()
        and SmartSortDB and SmartSortDB.smartSort and SmartSortDB.smartSort.locks
end
local function protected(b,s,info,guid)
    local cfg=SmartSortDB and SmartSortDB.smartSort or GearVaultDB and GearVaultDB.smartSort
    local locks=cfg and cfg.locks or {}
    if locks[b..":"..s] then return true end
    local function matches(r)
        if r.guid and guid and r.guid==guid then return true end
        return r.id==info.itemID or tonumber((r.link or r.key or ""):match("item:(%d+)"))==info.itemID
    end
    for _,r in pairs(locks) do if matches(r) then return true end end
    for _,set in pairs(GearVaultDB and GearVaultDB.sets or {}) do
        for _,list in ipairs({set.slots or {},set.alts or {}}) do
            for _,r in pairs(list) do if matches(r) then return true end end
        end
    end
end
SmartSortAPI.IsProtected=protected
function V.SaleActive() return queue~=nil or (dialog and dialog:IsShown()) or false end
SmartSortAPI.IsSelling=V.SaleActive
local goldIcon = [[|TInterface\MoneyFrame\UI-GoldIcon:11:11|t]]
local silverIcon = [[|TInterface\MoneyFrame\UI-SilverIcon:11:11|t]]
local copperIcon = [[|TInterface\MoneyFrame\UI-CopperIcon:11:11|t]]
local function moneyText(n)
    if n==nil then return "—" end
    local cents=math.floor(n*100+.5)
    local g,s,c=math.floor(cents/1000000),math.floor(cents/10000)%100,cents%10000
    local copper=("%.2f"):format(c/100):gsub("0+$",""):gsub("[.,]$",""):gsub("%.",",")
    if n>0 and cents==0 then copper="<0,01" end
    return (g>0 and g..goldIcon.." " or "")..((s>0 or g>0) and s..silverIcon.." " or "")..copper..copperIcon
end
local function read(b,s)
    local info=C.GetContainerItemInfo(b,s)
    if not info or info.isLocked or info.hasNoValue or info.isBound or not info.hyperlink or not info.itemID then return end
    local price=V.SalePrices[info.itemID]
    if not price or price<=0 then return end
    local loc=ItemLocation:CreateFromBagAndSlot(b,s)
    if C_Item.IsBound and C_Item.IsBound(loc) then return end
    if info.isBound==nil and not C_Item.IsBound then return end
    local guid=C_Item.GetItemGUID(loc)
    if type(guid)~="string" or guid=="" or protected(b,s,info,guid) then return end
    if C.GetContainerItemQuestInfo then
        local q=C.GetContainerItemQuestInfo(b,s)
        if q and (q.isQuestItem or (q.questID or 0)>0 or q.isActive) then return end
    end
    local n=info.stackCount or 1
    return {bag=b,slot=s,guid=guid,id=info.itemID,link=info.hyperlink,n=n,price=n*price,checked=true}
end
local compact
local function updateButton()
    if not button then return end
    if compact then
        button:SetText(queue and "X" or "|TInterface\\MoneyFrame\\UI-GoldIcon:14:14|t")
    else
        button:SetText(queue and ("Stop %d/%d"):format(queue.i,#queue) or "Tout vendre")
    end
end
local showPace
local function stop(reason)
    if timer then timer:Cancel(); timer=nil end
    if queue then
        msg(("%s • %d %s • %s"):format(reason,queue.done,queue.done==1 and "pile vendue" or "piles vendues",moneyText(queue.gain)))
        queue=nil
        V.SortInventoryRefreshed()
    end
    updateButton()
    showPace()
end
-- Separate from AH throttling. Measure the time to BOTH inventory and money
-- updates. Only one sale may be outstanding, even after a timeout.
local function pace()
    if type(SmartSortSalePace)~="table" then SmartSortSalePace={} end
    local realm=(GetNormalizedRealmName and GetNormalizedRealmName()) or (GetRealmName and GetRealmName()) or "default"
    local p=SmartSortSalePace[realm]
    if type(p)~="table" then p={}; SmartSortSalePace[realm]=p end
    if p.revision~=2 then
        -- Old delays included confirmation latency. Start fresh once per realm.
        p.delay=.08; p.streak=nil; p.revision=2
    end
    p.delay=math.min(.4,math.max(.015,tonumber(p.delay) or .08))
    return p
end
local function learn(p,elapsed,failed)
    if failed then
        p.delay=math.min(.4,math.max(.08,p.delay*1.5))
        p.failed=true
        return
    end
    p.failed=nil
    p.last=elapsed
    -- Confirmation already gates the next sale. Keep the floor slightly
    -- below observed latency and recover on the very first fast reply.
    local target=math.max(.015,math.min(.25,elapsed*.85))
    if target<p.delay then
        p.delay=math.max(target,p.delay*.5)
    else
        p.delay=p.delay+.25*(target-p.delay)
    end
end
showPace=function()
    if not button or not GameTooltip or GameTooltip:GetOwner()~=button then return end
    local p=pace()
    GameTooltip:ClearLines()
    GameTooltip:AddLine(queue and "Arrêter la vente" or "Tout vendre")
    if not queue then GameTooltip:AddLine("Voir les piles de tous les sacs avant confirmation.",1,1,1) end
    GameTooltip:AddLine(("Intervalle minimum • %d ms"):format(math.floor(p.delay*1000+.5)),1,.82,.25)
    if p.last then
        GameTooltip:AddLine(("Dernière confirmation • %d ms"):format(math.floor(p.last*1000+.5)),1,1,1)
    end
    if p.failed then GameTooltip:AddLine("Dernière tentative non confirmée",1,.5,.3) end
    GameTooltip:Show()
end
local step
local function schedule(q,delay)
    if timer then timer:Cancel() end
    timer=C_Timer.NewTimer(delay,function()
        if queue==q then timer=nil; q.woken=nil; step() end
    end)
end
step=function()
    local q=queue
    if not q then return end
    if not allowed() then stop("Vente interrompue"); return end
    local r=q[q.i]
    if not r then stop("Vente terminée"); return end
    local t=GetTime()
    if q.pending then
        local info=C.GetContainerItemInfo(r.bag,r.slot)
        local gain=GetMoney()-q.money
        local elapsed=t-q.pending
        if not info and not C.GetContainerItemID(r.bag,r.slot) and gain>0 then
            learn(q.pace,elapsed,false)
            showPace()
            q.nextAt=q.pending+q.pace.delay
            q.gain=q.gain+gain; q.done=q.done+1; q.i=q.i+1; q.pending=nil
            r=q[q.i]
            if not r then stop("Vente terminée"); return end
        elseif elapsed>=3 then
            learn(q.pace,elapsed,true)
            stop("Vente non confirmée, arrêt"); return
        else
            schedule(q,math.min(.10,.02+elapsed*.25)); return
        end
    end
    if q.nextAt and q.nextAt-t>.0001 then schedule(q,q.nextAt-t);return end
    local current=read(r.bag,r.slot)
    if not current or current.guid~=r.guid or current.id~=r.id or current.link~=r.link or current.n~=r.n then
        stop("Sac ou protection modifiés, arrêt"); return
    end
    q.money=GetMoney(); q.pending=GetTime()
    updateButton()
    schedule(q,.02)
    local ok,res=pcall(C.UseContainerItem,r.bag,r.slot)
    if not ok or res==false then
        learn(q.pace,0,true)
        if queue==q then stop("Vente refusée") end
    end
end
local function label(f,x,y,width)
    local t=f:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
    t:SetPoint("TOPLEFT",x,y); t:SetWidth(width); t:SetJustifyH("LEFT"); t:SetWordWrap(false)
    return t
end
local function btn(f,text,w)
    local b=CreateFrame("Button",nil,f,"UIPanelButtonTemplate")
    b:SetSize(w,23); b:SetText(text); return b
end
local function draw()
    local count,total=0,0
    for _,r in ipairs(entries) do
        if r.checked then count=count+1;total=total+r.price end
    end
    dialog.summary:SetText(("%d / %d piles • estimation %s"):format(count,#entries,moneyText(total)))
    dialog.sell:SetEnabled(count>0)
    for i,b in ipairs(dialog.rows) do
        local r=entries[offset+i]; b.row=r; b:SetShown(r~=nil)
        if r then
            b.name:SetText((r.checked and "|cff70ff80[+] |r" or "[  ] ")..(r.reagent and "|cffffd100[Compo]|r " or "")..r.n.." × "..r.link)
            b.cost:SetText(moneyText(r.price))
            b:SetAlpha(r.checked and 1 or .45)
        end
    end
    dialog.page:SetText(("%d / %d"):format(1+math.floor(offset/10),math.ceil(#entries/10)))
    dialog.prev:SetEnabled(offset>0); dialog.next:SetEnabled(offset+10<#entries)
end
local function move(d)
    if offset+d>=0 and offset+d<#entries then offset=offset+d; draw() end
end
local function makeDialog()
    local f=CreateFrame("Frame","SmartSortSalePreview",UIParent,"BackdropTemplate")
    f:SetScript("OnHide",function() V.SortInventoryRefreshed() end)
    dialog=f; f:SetSize(455,388);f:SetPoint("CENTER"); f:SetFrameStrata("FULLSCREEN_DIALOG"); f:EnableMouse(true)
    f:SetBackdrop({bgFile="Interface\\DialogFrame\\UI-DialogBox-Background",edgeFile="Interface\\DialogFrame\\UI-DialogBox-Border",edgeSize=24,insets={left=5,right=5,top=5,bottom=5}})
    f.rows={}
    label(f,18,-17,420):SetText("|cffffd100Vente au marchand • Cliquez sur une pile pour l’exclure|r")
    label(f,18,-38,424):SetText("Sacs et composants, même hors HV. Rachat limité.")
    for i=1,10 do
        local b=CreateFrame("Button",nil,f); f.rows[i]=b
        b:SetSize(422,23); b:SetPoint("TOPLEFT",16,-58-(i-1)*23)
        b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
        b.name=label(b,2,-5,300); b.cost=label(b,301,-5,117); b.cost:SetJustifyH("RIGHT")
        b:SetScript("OnClick",function(self) self.row.checked=not self.row.checked;draw() end)
    end
    f:EnableMouseWheel(true); f:SetScript("OnMouseWheel",function(_,d) move(d>0 and -10 or 10) end)
    f.summary=label(f,18,-301,420)
    f.prev=btn(f,"<",30); f.prev:SetPoint("BOTTOMLEFT",16,23); f.prev:SetScript("OnClick",function() move(-10) end)
    f.page=label(f,52,-349,55);f.page:SetJustifyH("CENTER")
    f.next=btn(f,">",30); f.next:SetPoint("BOTTOMLEFT",112,23); f.next:SetScript("OnClick",function() move(10) end)
    local cancel=btn(f,"Annuler",95); cancel:SetPoint("BOTTOMRIGHT",-170,23); cancel:SetScript("OnClick",function() f:Hide() end)
    f.sell=btn(f,"Confirmer la vente",149); f.sell:SetPoint("BOTTOMRIGHT",-16,23)
    f.sell:SetScript("OnClick",function()
        if queue or not allowed() then f:Hide(); return end
        local q={i=1,done=0,gain=0,pace=pace()}
        for _,r in ipairs(entries) do if r.checked then q[#q+1]=r end end
        f:Hide()
        if #q>0 then queue=q; step() end
    end)
    table.insert(UISpecialFrames,"SmartSortSalePreview")
end
local function preview()
    if legacyOwner then return end
    if queue then stop("Arrêt demandé"); return end
    if not allowed() then msg("Ouvrez l’onglet marchand, hors combat et hors tri, curseur libre."); return end
    if not C or not C.UseContainerItem or not C_Item or not C_Item.GetItemGUID or not ItemLocation then msg("Vente groupée indisponible sur ce client.");return end
    entries={}; offset=0
    local reagents=Enum and Enum.BagIndex and Enum.BagIndex.ReagentBag
    local function scan(b)
        for s=(C.GetContainerNumSlots(b) or 0),1,-1 do
            local r=read(b,s)
            if r then r.reagent=b==reagents;entries[#entries+1]=r end
        end
    end
    for _,b in ipairs(V.SortBridge.bagIDs(false)) do scan(b) end
    if #entries==0 then if dialog then dialog:Hide() end;msg("Aucune pile vendable et non protégée.");return end
    if not dialog then makeDialog() end
    draw(); dialog:Show()
end
local function attach()
    if not merchant then return end
    local bag=ContainerFrameCombinedBags
    if not bag or not bag:IsVisible() then bag=ContainerFrame1 end
    local search=BagItemSearchBox
    if not search or not search:IsVisible() then search=bag and bag.SearchBox end
    if not search or not search:IsVisible() then
        if button then button:Hide() end
        return
    end
    if not button then
        button=btn(search,"Tout vendre",100)
        button:SetScript("OnClick",preview)
        button:SetScript("OnEnter",function(self)
            GameTooltip:SetOwner(self,"ANCHOR_TOP")
            showPace()
        end)
        button:SetScript("OnLeave",function() GameTooltip:Hide() end)
    elseif button:GetParent()~=search then
        button:SetParent(search)
    end
    local left=bag and bag:IsVisible() and bag:GetLeft()
    local x=search:GetLeft()
    compact=not left or not x or x-left<124
    button:SetSize(compact and 28 or 100,22)
    updateButton()
    button:SetFrameLevel(search:GetFrameLevel()+5)
    button:ClearAllPoints()
    button:SetPoint("RIGHT",search,"LEFT",-8,0)
    button:Show()
end
for _,e in ipairs({"PLAYER_LOGIN","PLAYER_MONEY","BAG_UPDATE_DELAYED","MERCHANT_SHOW","MERCHANT_CLOSED","PLAYER_REGEN_DISABLED","BAG_OPEN","BAG_CLOSED","PLAYER_LEAVING_WORLD"}) do
    pcall(events.RegisterEvent,events,e)
end
events:SetScript("OnEvent",function(_,e)
    if e=="PLAYER_LOGIN" then
        -- All addons and their account variables are available at login.
        if type(SmartSortSalePace)~="table" then SmartSortSalePace={} end
        if type(GoodDealsSalePace)=="table" then
            for realm,p in pairs(GoodDealsSalePace) do
                if type(p)=="table" and p.revision==2 and SmartSortSalePace[realm]==nil then
                    SmartSortSalePace[realm]={revision=2,delay=tonumber(p.delay),last=tonumber(p.last),failed=p.failed and true or nil}
                end
            end
        end
        -- GoodDeals <= 1.4.1 still owns its own button. Never install two sellers.
        legacyOwner=SLASH_VENDORDEALSSALE1~=nil or SlashCmdList.VENDORDEALSSALE~=nil
        if legacyOwner then msg("Ancienne vente GoodDeals active. Mettez GoodDeals à jour pour transférer la vente.") end
        return
    end
    if legacyOwner then return end
    if e=="PLAYER_MONEY" or e=="BAG_UPDATE_DELAYED" then
        local q=queue
        if q and q.pending and not q.woken then
            q.woken=true
            schedule(q,0)
        end
    elseif e=="MERCHANT_SHOW" then merchant=true; attach(); C_Timer.After(.2,attach)
    elseif e=="BAG_OPEN" or e=="BAG_CLOSED" then if merchant then C_Timer.After(.05,attach) end
    elseif e=="PLAYER_REGEN_DISABLED" then stop("Combat"); if dialog then dialog:Hide() end
    else
        merchant=false; stop("Marchand fermé")
        if dialog then dialog:Hide() end
        if button then button:Hide() end
    end
end)
SLASH_SMARTSORTSALE1="/ssvente"
SLASH_SMARTSORTSALE2="/vdvente"
SlashCmdList.SMARTSORTSALE=preview
