local _, M = ...
local floor, max, min = math.floor, math.max, math.min
function M.Number(v)
    if issecretvalue and issecretvalue(v) then return nil end
    local n = tonumber(v)
    if n and n == n and n > -math.huge and n < math.huge then return n end
end
function M.Call(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, a = pcall(fn, ...)
    if ok and not (issecretvalue and issecretvalue(a)) then return a end
end
function M.Today(latest)
    local a = Auctionator
    local epoch = a and a.Constants and M.Number(a.Constants.SCAN_DAY_0)
    if epoch and epoch > 0 then return max(latest or 0, floor((time()-epoch)/86400)) end
    return latest
end
local LAUNCH=1793833200
function M.FirstLiveDay()
    local epoch=Auctionator and Auctionator.Constants and M.Number(Auctionator.Constants.SCAN_DAY_0)
    if epoch and epoch>0 then return math.ceil((LAUNCH-epoch)/86400) end
end
function M.Normalize(rows)
    local byDay, latest = {}, nil
    local cutoff=M.FirstLiveDay()
    for _, row in pairs(rows or {}) do
        if type(row) == "table" then
            local day, price = M.Number(row.rawDay), M.Number(row.minSeen)
            if day and price and price > 0 and (not cutoff or day>=cutoff) then
                local qty = M.Number(row.available)
                local upper=M.Number(row.maxSeen)
                local reference=upper and upper>=price and (price+upper)/2 or price
                local entry = {day=day, price=reference, quantity=qty and qty >= 0 and qty or nil, date=row.date, source="legacy", low=price, high=upper}
                if not byDay[day] or price < byDay[day].price then byDay[day] = entry end
                latest = latest and max(latest, day) or day
            end
        end
    end
    return byDay, latest
end
function M.StartDay(byDay,today,period)
    if not today then return nil end
    local first=M.FirstLiveDay() or -math.huge
    if period=="all" then
        local found=today
        for day in pairs(byDay) do found=min(found,day) end
        return max(first,found)
    end
    return max(today-period+1,first)
end
function M.Series(byDay, today, period)
    local points, signature = {}, {}
    if not today then return points, "empty" end
    for day=M.StartDay(byDay,today,period),today do
        local e=byDay[day]
        if e then
            local sum, n=0,0
            for d=day-6,day do
                if byDay[d] then sum=sum+byDay[d].price; n=n+1 end
            end
            local p={day=day,price=e.price,quantity=e.quantity,date=e.date,mean=sum/n,samples=n,source=e.source,observations=e.samples,depthSamples=e.depthSamples}
            points[#points+1]=p
            signature[#signature+1]=table.concat({day,e.price,e.quantity or "?",p.mean,n,e.source or "?",e.samples or 0,e.depthSamples or 0},":")
        end
    end
    return points, table.concat(signature,";")
end
function M.Read(itemID)
    local a=Auctionator
    local db=a and a.Database
    if not M.FirstLiveDay() then return {},nil,"Date historique indisponible" end
    local keys,seen={},{}
    local function add(k)
        if (type(k)=="string" or type(k)=="number") and not seen[k] then keys[#keys+1]=k; seen[k]=true end
    end
    local u=a and a.Utilities
    if u then add(M.Call(u.BasicDBKeyFromLink,"item:"..itemID)) end
    add(tostring(itemID)); add(itemID)
    local data,latest={},nil
    if db and type(db.GetPriceHistory)=="function" then
        for _,key in ipairs(keys) do
            local rows=M.Call(db.GetPriceHistory,db,key)
            if type(rows)=="table" then
                data,latest=M.Normalize(rows)
                if latest then break end
            end
        end
    end
    for day,r in pairs(M.Stored(itemID)) do
        if r.price and day>=M.FirstLiveDay() then
            -- Local observations are better than the historical extremes.
            local prior=data[day]
            data[day]={day=day,price=r.source=="minimum" and r.samples==1 and prior and prior.price or r.price,quantity=r.quantity,date=prior and prior.date,
                source=r.source=="minimum" and r.samples==1 and prior and "legacy" or r.source,samples=r.samples,depthSamples=r.depthSamples}
            latest=latest and max(latest,day) or day
        end
    end
    return data,M.Today(latest),not latest and "Aucun historique disponible" or nil
end
function M.Mean7(byDay,today)
    if not today then return nil end
    local sum,n=0,0
    for day=today-6,today do
        local r=byDay[day]
        if r then sum=sum+r.price; n=n+1 end
    end
    if n>0 then return sum/n end
end
function M.Money(n)
    n=floor(n+0.5)
    local parts={}
    local function coin(v,kind)
        if v>0 then parts[#parts+1]=v.."|TInterface\\MoneyFrame\\UI-"..kind.."Icon:12:12:0:0|t" end
    end
    coin(floor(n/10000),"Gold"); coin(floor(n/100)%100,"Silver"); coin(n%100,"Copper")
    if #parts==0 then return "0|TInterface\\MoneyFrame\\UI-CopperIcon:12:12:0:0|t" end
    return table.concat(parts," ")
end
function M.Axis(n)
    local icon,size,text
    if n>=10000 then
        text=string.format("%.2f",n/10000)
        icon="Gold"; size=10
    elseif n>=100 then
        text=string.format("%.2f",n/100)
        icon="Silver"; size=10
    else
        text=tostring(floor(n+0.5))
        icon="Copper"; size=10
    end
    if icon~="Copper" then text=text:gsub("0+$",""):gsub("%.$","") end
    return text.."|TInterface\\MoneyFrame\\UI-"..icon.."Icon:"..size..":"..size..":0:0|t"
end
function M.Delta(current,previous)
    if current==nil or not previous or previous<=0 then return "—" end
    local d=(current/previous-1)*100
    local col=d>0.05 and "|cff69d77e" or (d< -0.05 and "|cfff07869" or "|cffcccccc")
    return col..string.format("%+.1f%%",d).."|r"
end
function M.Live(id)
    local a=C_AuctionHouse
    if not a then return nil,nil end
    local n=M.Number(M.Call(a.GetNumCommoditySearchResults,id))
    if not n or n<=0 then return nil,nil end
    local row=M.Call(a.GetCommoditySearchResultInfo,id,1)
    local price=type(row)=="table" and M.Number(row.unitPrice) or nil
    local qty=M.Number(M.Call(a.GetCommoditySearchResultsQuantity,id))
    return price,qty
end
