local _, M=...
local floor,ceil,max=math.floor,math.ceil,math.max
local BUCKET=600 -- At most one observation per item per ten-minute interval.
local function median(values)
    if #values==0 then return nil end
    table.sort(values)
    local i=floor((#values+1)/2)
    return #values%2==1 and values[i] or (values[i]+values[i+1])/2
end
-- Entries are unit prices and quantities. A single aggregated level is accepted
-- only as a low-confidence observation when captured via Auctionator.
function M.Depth(rows)
    if type(rows)~="table" then return end
    local levels,total={},0
    for _,r in pairs(rows) do
        if type(r)~="table" then return end
        local p,q=M.Number(r.price),M.Number(r.available)
        if not p or p<=0 or not q or q<=0 or q~=floor(q) then return end
        levels[#levels+1]={p,q}; total=total+q
    end
    if total<=0 then return end
    table.sort(levels,function(a,b) return a[1]<b[1] end)
    local target=ceil(total*0.10)
    local remain,cost=target,0
    for _,r in ipairs(levels) do
        local take=math.min(remain,r[2]); cost=cost+take*r[1]; remain=remain-take
        if remain==0 then break end
    end
    return cost/target,total,levels[1][1],#levels
end
local function market()
    local variables=Auctionator and Auctionator.Variables
    local realm=variables and M.Call(variables.GetConnectedRealmRoot) or (GetRealmName and GetRealmName())
    local faction=UnitFactionGroup and UnitFactionGroup("player")
    if not realm or realm=="" or not faction then return end
    local region=GetCurrentRegion and GetCurrentRegion() or 0
    local key=tostring(region)..":"..realm..":"..faction
    MiniChartDB=MiniChartDB or {markets={}}
    MiniChartDB.markets=MiniChartDB.markets or {}
    MiniChartDB.markets[key]=MiniChartDB.markets[key] or {}
    return MiniChartDB.markets[key]
end
local function itemKey(k)
    if type(k)=="number" then return tostring(k) end
    if type(k)=="string" then return k:match("^(%d+)$") or k:match("^item:(%d+)$") end
end
local function summarize(buckets)
    local strong,weak={},{}
    local qs,nq,n,strongQ,strongN=0,0,0,0,0
    for _,r in pairs(buckets) do
        n=n+1
        local list=r[3]>=2 and strong or weak
        list[#list+1]=r[1]
        if r[2]~=nil then
            qs=qs+r[2]; nq=nq+1
            if r[3]>=2 then strongQ=strongQ+r[2]; strongN=strongN+1 end
        end
    end
    local p=median(#strong>0 and strong or weak)
    if not p then return end
    return {price=p,quantity=strongN>0 and strongQ/strongN or (nq>0 and qs/nq or nil),samples=n,depthSamples=#strong,source=#strong>0 and "depth" or "minimum"}
end
function M.Observe(key,price,qty,quality,stamp,db,day)
    key=itemKey(key); price=M.Number(price); qty=M.Number(qty)
    if not key or not price or price<=0 or not qty or qty<=0 then return end
    db=db or market(); day=day or M.Today(); local now=stamp or time()
    if not db or not day or day<(M.FirstLiveDay() or math.huge) then return end
    local item=db[key] or {days={}}; db[key]=item
    if item.openDay~=day then
        if item.openDay and item.buckets then item.days[item.openDay]=summarize(item.buckets) end
        item.openDay=day; item.buckets={}
    end
    local bucket=floor(now/BUCKET); local old=item.buckets[bucket]
    -- Prefer complete depth over a minimum-only feed. Equal quality replaces,
    -- never adds weight to repeated events or repeated scans in the same slot.
    if old and old[3]>quality then return end
    item.buckets[bucket]={price,qty,quality}
end
function M.Stored(id)
    local db=market(); local item=db and db[itemKey(id)]
    local out={}
    if not item then return out end
    for day,r in pairs(item.days) do if r then out[day]=r end end
    if item.openDay and item.buckets then out[item.openDay]=summarize(item.buckets) end
    return out
end
local hooked=setmetatable({},{__mode="k"})
function M.InstallScanHook()
    local db=Auctionator and Auctionator.Database
    if not db or hooked[db] or type(db.ProcessScan)~="function" or not hooksecurefunc then return end
    -- Auctionator's internal ProcessScan receives itemIndexes: {dbKey ->
    -- {{price=unitPrice, available=quantity}, ...}}. Observe after processing.
    local ok=pcall(hooksecurefunc,db,"ProcessScan",function(_,indexes)
        if type(indexes)~="table" then return end
        -- Do not let a changed internal Auctionator format break its scan.
        pcall(function()
            local stamp=time()
            local dest,day=market(),M.Today()
            if not dest or not day then return end
            for k,rows in pairs(indexes) do
                if itemKey(k) then
                    local p,q,lowest,levels=M.Depth(rows)
                    if p then M.Observe(k,p,q,levels>1 and 2 or 1,stamp,dest,day) end
                end
            end
        end)
    end)
    if ok then hooked[db]=true end
end
local live={}
function M.CaptureCommodity(id)
    id=M.Number(id); if not id or id<=0 then return end
    local a=C_AuctionHouse
    if not a or M.Call(a.HasFullCommoditySearchResults,id)~=true then live[id]=nil; return end
    local n=M.Number(M.Call(a.GetNumCommoditySearchResults,id))
    local total=M.Number(M.Call(a.GetCommoditySearchResultsQuantity,id))
    if not n or n<=0 or not total or total<=0 then live[id]=nil; return end
    local rows={}
    for i=1,n do
        local r=M.Call(a.GetCommoditySearchResultInfo,id,i)
        if type(r)~="table" then live[id]=nil; return end
        rows[i]={price=r.unitPrice,available=r.quantity}
    end
    local p,q,lowest=M.Depth(rows)
    -- Reject incomplete pages and inconsistent snapshots.
    if not p or q~=total then live[id]=nil; return end
    live[id]={price=p,quantity=q,lowest=lowest}
    M.Observe(id,p,q,3)
end
-- Item searches use exact item keys. Only the unsuffixed base item may
-- feed the existing base-ID history; variants are never mixed into it here.
function M.LiveItem(key, capture)
    local a=C_AuctionHouse
    if not a or type(key)~="table" then return end
    local id=M.Number(key.itemID)
    if not id or id<=0 then return end
    local n=M.Number(M.Call(a.GetNumItemSearchResults,key))
    if not n or n<=0 then return end
    local rows,lowest={},nil
    for i=1,n do
        local r=M.Call(a.GetItemSearchResultInfo,key,i)
        if type(r)=="table" then
            local p,q=M.Number(r.buyoutAmount),M.Number(r.quantity) or 1
            if p and p>0 and q>0 then
                p=p/q
                rows[#rows+1]={price=p,available=q}
                if not r.containsOwnerItem and not r.containsAccountItem then
                    lowest=lowest and math.min(lowest,p) or p
                end
            end
        end
    end
    local qty=M.Number(M.Call(a.GetItemSearchResultsQuantity,key))
    if capture and (key.itemSuffix or 0)==0 and (key.battlePetSpeciesID or 0)==0
        and M.Call(a.HasFullItemSearchResults,key)==true then
        local p,q=M.Depth(rows)
        if p and q==qty then M.Observe(id,p,q,3) end
    end
    return lowest,qty
end
function M.CurrentMarket(id,lowest,quantity)
    local r=live[id]
    if r and r.lowest==lowest and r.quantity==quantity then return r.price end
    -- A complete result may have arrived before the detail pane opened.
    if lowest and quantity then
        pcall(M.CaptureCommodity,id)
        r=live[id]
        if r and r.lowest==lowest and r.quantity==quantity then return r.price end
    end
end
function M.ClearLive() live={} end
local variables=Auctionator and Auctionator.Variables
if variables and type(variables.InitializeDatabase)=="function" and hooksecurefunc then
    pcall(hooksecurefunc,variables,"InitializeDatabase",M.InstallScanHook)
end
local f=CreateFrame("Frame")
for _,event in ipairs({"PLAYER_LOGIN","AUCTION_HOUSE_SHOW","AUCTION_HOUSE_CLOSED","COMMODITY_SEARCH_RESULTS_UPDATED","COMMODITY_SEARCH_RESULTS_ADDED","COMMODITY_SEARCH_RESULTS_RECEIVED","ITEM_SEARCH_RESULTS_UPDATED","ITEM_SEARCH_RESULTS_ADDED"}) do pcall(f.RegisterEvent,f,event) end
f:SetScript("OnEvent",function(_,event,id)
    if event=="PLAYER_LOGIN" or event=="AUCTION_HOUSE_SHOW" then M.InstallScanHook()
    elseif event=="AUCTION_HOUSE_CLOSED" then M.ClearLive()
    elseif event=="ITEM_SEARCH_RESULTS_UPDATED" or event=="ITEM_SEARCH_RESULTS_ADDED" then
        if type(id)=="table" then pcall(M.LiveItem,id,true) end
    elseif M.Number(id) then pcall(M.CaptureCommodity,id) end
end)
