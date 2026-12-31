local _, P = ...
-- PB1: scope;date;report;fight;player;spec;zone;boss;mode;seconds;DPS;ilvl;parse;active
local function number(s, max)
    local n = tonumber(s)
    if n and n >= 0 and n <= max then return n end
end

local raids={hyjal=true,["hyjal summit"]=true,["sommet d'hyjal"]=true,["sommet d’hyjal"]=true,
    onyxia=true,["onyxia's lair"]=true,["repaire d'onyxia"]=true,["repaire d’onyxia"]=true,["barrow deeps"]=true}
local classes={PALADIN="Paladin",PRIEST="Prêtre",WARRIOR="Guerrier",DRUID="Druide",
    HUNTER="Chasseur",WARLOCK="Démoniste",SHAMAN="Chaman",ROGUE="Voleur",MAGE="Mage"}
local function norm(s)
    return (s:gsub("[A-Z]",string.lower):gsub("’","'"):gsub("É","é"))
end
local function zone(s)
    local key=norm(s)
    if not raids[key] then return key end
    if key=="barrow deeps" then return 1 end
    return key:find("onyxia",1,true) and 3 or 2
end

local aliases={
    ["sylvestris et voltombre"]="sylvestris chandelaube",
    ["prêtresse de l'éclipse"]="anara noroît",
}
local function boss(r)
    local key=norm(r.boss)
    return zone(r.zone)==2 and aliases[key] or key
end

-- Only tuple references, never persisted. Captures append in chronological order.
local indexed,byBoss,count
local function history(id)
    local list=P.db.bosses
    if indexed~=list or #list<count then indexed,byBoss,count=list,{},0 end
    for i=count+1,#list do
        local t=list[i]
        if t[2] then
            local bucket=byBoss[t[2]] or {}
            bucket[#bucket+1]=t
            byBoss[t[2]]=bucket
        end
    end
    count=#list
    return byBoss[id] or {}
end
function P.personalBest(r)
    local best
    local function consider(v)
        if not v.win or not v.dps or v.scope~="P" or v.player~=r.player or v.spec~=r.spec
            or v.playerLevel~=r.playerLevel or v.mode~=r.mode or v.source~=r.source
            or v.class and r.class and v.class~=r.class then return end
        if r.source=="WoW" then
            if r.map~=v.map or r.id~=v.id then return end
        elseif zone(v.zone)~=zone(r.zone) or boss(v)~=boss(r) or v.metric~=r.metric then return end
        local score=v.parse or -1
        if not best or score>(best.parse or -1) or score==(best.parse or -1) and v.dps>best.dps then best=v end
    end
    if r.source=="WoW" then
        local scratch={}
        for _,t in ipairs(history(r.id)) do
            local prior=best
            consider(P.unpackBoss(t,scratch))
            if best~=prior then scratch=prior or {} end
        end
    else
        for _,v in ipairs(P.db.rows) do consider(v) end
    end
    return best
end

-- Only the displayed label carries the WCL marker. Keep scores numeric for comparisons.
function P.parseLabel(score,provisional)
    if score==nil then return "" end
    return (provisional and "~" or "")..score
end

function P.topRecord(r)
    local z=zone(r.zone)
    if type(z)~="number" or r.playerLevel~=60 then return end
    local spec=norm(r.spec)
    if spec=="combat farouche" then spec="farouche" end
    if spec=="disciple" then spec="discipline" end
    local id
    for i,name in pairs(P.specs) do
        local class,title=name:match("^(.-) · (.+)$")
        if norm(title)==spec and (not r.class or classes[r.class]==class) then
            if id then return end
            id=i
        end
    end
    if not id then return end
    -- Local captures and PB1 imports only measure damage.
    for index=z,6,3 do
        for _,row in ipairs(P.boards[index]) do
            if row[1]==id then
                for i,hit in ipairs(row[6]) do
                    if norm(P.encounters[hit[1]])==boss(r) then
                        local data=P.starSources and P.starSources[index.."-"..id.."-"..i]
                        return {parse=hit[3],provisional=hit.provisional,dps=hit[2],level=hit[4] or (data and data.dps==hit[2] and data.level or nil),spec=id,index=index,
                            sourceData=data and not data.healing and data.dps==hit[2] and data or nil,
                            player=P.names and P.names[index] and P.names[index][id]}
                    end
                end
            end
        end
    end
end

function P.logsURL(index,spec)
    local z=3003-(index-1)%3
    local base="https://fr.forever.warcraftlogs.com/"
    local id=spec and P.profileIDs and P.profileIDs[index] and P.profileIDs[index][spec]
    if id then return base.."character/id/"..id.."?mode=detailed&zone="..z..(index>=7 and "&metric=hps" or "&metric=dps") end
    if index>=7 then return base.."zone/rankings/"..z.."?boss=-1&metric=hps" end
    local role=({"DPS","Tanks","Healers"})[math.ceil(index/3)]
    return base.."zone/rankings/"..z.."?class="..role.."&boss=-1"
end

function P.importDungeon(r,known)
    if raids[norm(r.zone)] then return false end
    if r.playerLevel and r.playerLevel<60 then return true end
    if known then return known[norm(r.zone)]==true end
    for _,v in ipairs(P.db.visits) do
        if P.dungeon(v) and norm(v[3])==norm(r.zone) then return true end
    end
    return false
end

function P.noteDungeon(known,v)
    if P.dungeon(v) then known[norm(v[3])]=true end
end

function P.complete(r)
    if r.source=="WCL" and not r.playerLevel and raids[norm(r.zone)] then
        r.playerLevel=60
        r.inferredLevel=true
    end
end

-- Numeric indices refer to compact boss tuples.
-- Imports still use their original record. No detail tables in the sort buffer.
function P.listRecord(item)
    if type(item)~="number" then
        if item.visit then return P.visitRow(item.visit,P.db.visits[item.visit]) end
        return item.r
    end
    return P.unpackBoss(P.db.bosses[item])
end

local function order(key,ascending)
    local bosses=P.db.bosses
    local function fields(item)
        if type(item)~="number" then
            if item.visit then return item.day,item.day,item.stamp,0,item.n end
            local r=item.r
            return r[key],r.day,r.stamp or 0,0,item.n
        end
        local t=bosses[item]
        local value
        if key=="day" then value=t[11]
        elseif key=="level" and t[8]>0 then value=t[8]
        elseif key=="boss" then value=t[3]
        elseif key=="dps" and t[13] then value=t[13]/t[5] end
        return value,t[11],t[4],1,item
    end
    local function before(a,b)
        local x,da,ta,ka,ia=fields(a)
        local y,db,tb,kb,ib=fields(b)
        if x~=y then
            if x==nil then return false end
            if y==nil then return true end
            if ascending then return x<y end
            return x>y
        end
        if da~=db then return da>db end
        if ta~=tb then
            if key=="day" and ascending then return ta<tb end
            return ta>tb
        end
        if ka~=kb then return ka<kb end
        return ia<ib
    end
    return before
end

-- Keep the unseen rows in a heap. Build it in bounded slices, then extract
-- only the pages that have actually been requested.
function P.pageOrder(list,key,ascending)
    local before=order(key,ascending)
    local n=#list
    local cursor=math.floor(n/2)
    local function sink(i)
        local value=list[i]
        while i*2<=n do
            local child=i*2
            if child<n and before(list[child+1],list[child]) then child=child+1 end
            if not before(list[child],value) then break end
            list[i]=list[child]
            i=child
        end
        list[i]=value
    end
    return function(budget)
        while cursor>0 and budget>0 do
            sink(cursor)
            cursor=cursor-1
            budget=budget-1
        end
        return cursor==0
    end,function(index)
        -- Sorted prefix is stored backwards at the end of the same array.
        local pos=#list-index+1
        if pos<1 then return end
        while n>=pos do
            list[1],list[n]=list[n],list[1]
            n=n-1
            if n>1 then sink(1) end
        end
        return list[pos]
    end
end

function P.sortRows(list,key,ascending)
    local before=order(key,ascending)
    -- Single chronological streams, including old imports, often only need reversal.
    if key=="day" and #list>1 then
        local reverse=before(list[2],list[1])
        for i=3,#list do
            if before(list[i],list[i-1])~=reverse then return table.sort(list,before) end
        end
        if reverse then
            for i=1,math.floor(#list/2) do
                local j=#list+1-i
                list[i],list[j]=list[j],list[i]
            end
        end
        return
    end
    table.sort(list,before)
end

function P.parse(text)
    if #text > 32000 then return nil, "Lot trop long (32 000 octets maximum)." end
    local batch = {}
    for line in text:gmatch("[^\r\n]+") do
        local f = {}
        for v in (line..";"):gmatch("(.-);") do f[#f+1] = v end
        local err = "Ligne "..(#batch+1).." invalide. Format PB1 attendu."
        if (#f ~= 14 and #f ~= 15 and #f ~= 17) or line:find("[%c|]") then return nil, err end
        for i,v in ipairs(f) do
            if #v > 100 or (i <= 11 and not v:match("%S")) then return nil,err end
        end
        local y,m,d = f[2]:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)$")
        y,m,d = tonumber(y),tonumber(m),tonumber(d)
        local days = {31,28,31,30,31,30,31,31,30,31,30,31}
        if y and y%4==0 and (y%100~=0 or y%400==0) then days[2]=29 end
        if not days[m] or d<1 or d>days[m] or not f[1]:match("^[PG]$")
            or not f[3]:match("^%w+$") or not f[4]:match("^%d+$") then return nil,err end
        if f[15] and f[15]~="rapport" and f[15]~="historique" then return nil,err end
        if f[17] and (not f[16]:match("^[A-Z]+$") or not f[17]:match("^%d+$")
            or not number(f[17],60) or tonumber(f[17])<1) then return nil,err end
        local r = {class=f[16],playerLevel=tonumber(f[17]),metric=f[15] or "historique",scope=f[1],day=f[2],report=f[3],fight=f[4],player=f[5],spec=f[6],
            zone=f[7],boss=f[8],mode=f[9],duration=number(f[10],86400),dps=number(f[11],1e9),
            level=number(f[12],2000),parse=number(f[13],100),active=number(f[14],100),
            source="WCL",win=true}
        if not r.duration or r.duration<1 or not r.dps or (f[12]~="" and not r.level)
            or (f[13]~="" and not r.parse) or (f[14]~="" and not r.active) then return nil,err end
        P.complete(r)
        r.key = table.concat({"WCL",r.report,r.fight,r.player},";")
        batch[#batch+1] = r
    end
    if #batch==0 then return nil,"Colle d’abord un lot PB1." end
    return batch
end

function P.add(rows, preview)
    local seen,fresh,events = {},{},{}
    local collisions=0
    local function signature(r)
        return table.concat({r.day,r.player,r.zone,r.boss,r.duration},";")
    end
    for _,r in ipairs(P.db.rows) do
        seen[r.key]=true
        if r.win then events[signature(r)]=r.report or "WoW" end
    end
    for _,r in ipairs(rows) do
        if not seen[r.key] then
            local id=signature(r)
            if r.win and events[id] and events[id]~=r.report then collisions=collisions+1 end
            if r.win then events[id]=r.report or "WoW" end
            fresh[#fresh+1]=r
            seen[r.key]=true
        end
    end
    if not preview then
        for _,r in ipairs(fresh) do P.db.rows[#P.db.rows+1]=r end
    end
    return #fresh, #rows-#fresh, collisions
end

function P.compare(r,peers)
    if not r.win or not r.dps or not r.level or r.level<=0 or not r.playerLevel
        or not r.class or r.class=="?" or r.spec=="?" or r.mode=="?" then return end
    local samples,parses = {},{}
    local function consider(s)
        local cohort=peers and s.scope=="G" and s.player~=r.player
        local earlier=s.day<r.day or (s.day==r.day and s.stamp and r.stamp and s.stamp<r.stamp)
        if (cohort or (not peers and s.scope==r.scope and s.player==r.player and earlier))
            and s.win and s.dps and s.level and s.level>0 and s.source==r.source
            and s.class==r.class and s.playerLevel==r.playerLevel and s.spec==r.spec
            and s.mode==r.mode and s.map==r.map and s.id==r.id
            and s.zone==r.zone and s.boss==r.boss and math.abs(s.level-r.level)<=1 then
            samples[#samples+1]=s.dps
            if not peers and r.parse and s.parse and r.metric==s.metric then
                parses[#parses+1]=s.parse
            end
        end
    end
    if r.source=="WoW" then
        if peers then return end
        local scratch={}
        for _,t in ipairs(history(r.id)) do
            consider(P.unpackBoss(t,scratch))
        end
    else
        for _,s in ipairs(P.db.rows) do consider(s) end
    end
    local function median(values)
        local n=#values
        if n==0 then return end
        table.sort(values)
        return (values[math.ceil(n/2)]+values[math.floor(n/2)+1])/2
    end
    return median(samples),#samples,median(parses),#parses
end

-- Merge ranks of one named spell for comparison only. Keep the original table intact.
function P.spellComparison(entries,reference,total)
    if not reference or reference.healing or not reference.dps or reference.dps<=0
        or not reference.packed or not total or total<=0 then return end
    local out,byName={},{}
    local function get(id,name,icon)
        if id==0 or id==1 or id==6603 then name="Mêlée" end
        local key=(name=="Familier" or name=="Non détaillé") and name..id or name
        local row=byName[key]
        if not row then
            row={name,id=id,icon=icon,amount=0,rate=0}
            byName[key]=row
            out[#out+1]=row
        end
        return row
    end
    for _,a in ipairs(entries) do
        local row=get(a.id,a[1],a.icon)
        row.amount=row.amount+a.amount
        row.mine=true
    end
    for id,value in pairs(P.unpackSpells(reference.packed)) do
        local row=get(id,P.starNames[id] or ("Sort "..id))
        row.rate=row.rate+value/10
        row.theirs=true
    end
    for _,a in ipairs(out) do
        a.share=100*a.amount/total
        a.other=100*a.rate/reference.dps
    end
    table.sort(out,function(a,b)
        if a.amount~=b.amount then return a.amount>b.amount end
        return a.rate>b.rate
    end)
    return out
end
