local addon,P = ...
local events=CreateFrame("Frame")
local pull, pending
local function plain(x)
    if not (issecretvalue and issecretvalue(x)) then return x end
end
local function safe(fn,...)
    if not fn then return end
    local ok,a,b=pcall(fn,...)
    if ok then return plain(a),plain(b) end
end
local function gear()
    local _,equipped=safe(GetAverageItemLevel)
    if type(equipped)=="number" and equipped>0 then return math.floor(equipped+.5) end
    local sum,n=0,0
    for i=1,18 do
        if i~=4 then
            local link=safe(GetInventoryItemLink,"player",i)
            if link then
                local lvl=safe(C_Item and C_Item.GetDetailedItemLevelInfo or GetDetailedItemLevelInfo,link)
                if not lvl or lvl<=0 then return end
                sum,n=sum+lvl,n+1
            end
        end
    end
    if n>=12 then return math.floor(sum/n+.5) end
end
local function breakdown(id,unit)
    local guid=plain(unit.sourceGUID) or UnitGUID("player")
    if not guid then return end
    local source=C_DamageMeter.GetCombatSessionSourceFromID(id,Enum.DamageMeterType.DamageDone,guid)
    local totals={}
    for _,spell in ipairs(plain(source.combatSpells) or {}) do
        local key,value=plain(spell.spellID),plain(spell.totalAmount)
        if type(key)=="number" and type(value)=="number" and value>0 then
            totals[key]=(totals[key] or 0)+value
        end
    end
    if next(totals) then return totals end
end
local function spells(id,unit)
    local ok,result=pcall(breakdown,id,unit)
    if ok then return result end
end
local generation=0
local function sum(values)
    local n=0
    for _,amount in pairs(values or {}) do n=n+amount end
    return n
end
-- Some sessions publish a total before their spell list. Only merge the
-- increase in coverage for this session, never its damage total again.
local function recover(id,unit,total,previous,target,attempt,epoch)
    if attempt>4 or total<=sum(previous) or not C_DamageMeter.GetCombatSessionSourceFromID then return end
    C_Timer.After(attempt,function()
        if generation~=epoch then return end
        local fresh=not InCombatLockdown() and spells(id,unit)
        if fresh and sum(fresh)>sum(previous) and sum(fresh)<=total then
            local dest=P.unpackSpells(target.spells) or {}
            for k,n in pairs(previous or {}) do
                local remaining=(dest[k] or 0)-n
                dest[k]=remaining>0 and remaining or nil
            end
            for k,n in pairs(fresh) do dest[k]=(dest[k] or 0)+n end
            target.spells=dest
            previous=fresh
            if P.refresh then P.refresh() end
        end
        recover(id,unit,total,previous,target,attempt+1,epoch)
    end)
end
local function lookup(r)
    local api=C_DamageMeter
    if not api or not Enum or not Enum.DamageMeterType then return end
    local list=plain(api.GetAvailableCombatSessions())
    local hit,session
    for _,s in ipairs(list or {}) do
        local id,name=plain(s.sessionID),plain(s.name)
        if id and name==r.boss and not P.known[id] then
            local data=plain(api.GetCombatSessionFromID(id,Enum.DamageMeterType.DamageDone))
            local t=data and (plain(data.durationSeconds) or plain(s.durationSeconds))
            if t and t>0 and math.abs(t-r.duration)<=math.max(4,r.duration*.05) then
                if hit then return end
                hit,session=data,id
            end
        end
    end
    if not hit then return end
    for _,unit in ipairs(plain(hit.combatSources) or {}) do
        if plain(unit.isLocalPlayer) then
            local amount=plain(unit.totalAmount)
            if type(amount)=="number" and amount>=0 then
                return amount,plain(unit.specIconID),spells(session,unit),session,unit
            end
        end
    end
end
local function update()
    if P.refresh then P.refresh() end
end
local function read(r,attempt)
    if pending~=r then return end
    if not InCombatLockdown() then
        local ok,amount,icon,details,session,unit=pcall(lookup,r)
        if ok and amount then
            r.amount,r.dps=amount,amount/r.duration
            r.tuple.spells=details
            if r.spec=="?" and icon and icon>0 then r.spec=r.class.." #"..icon end
            P.measured(r)
            pending=nil
            recover(session,unit,amount,details,r.tuple,1,generation)
            local success,list=pcall(C_DamageMeter.GetAvailableCombatSessions)
            if success and plain(list) then
                for _,s in ipairs(list) do
                    local id=plain(s.sessionID)
                    if id then P.known[id]=true end
                end
            end
            P.db.status="Dernier combat enregistré par le compteur."
            update()
            return
        end
    end
    if attempt<5 then
        C_Timer.After(2,function() read(r,attempt+1) end)
    else
        pending=nil
        P.db.status="Session absente, ambiguë ou protégée. DPS laissé vide."
        update()
    end
end
local function baseline()
    local seen={}
    for _,s in ipairs(C_DamageMeter.GetAvailableCombatSessions()) do
        local id=plain(s.sessionID)
        if id then seen[id]=true end
    end
    return seen
end
-- The dungeon total comes exclusively from individual meter sessions.
-- Boss tuples remain independent: a boss session is never summed twice.
local watch
local function startWatch(index,kind)
    watch=nil
    if not index or kind~="party" then return end
    local v=P.db.visits[index]
    v.global=v.global or {damage=0,seconds=0,count=0,partial=v[8]>0 or v[9]+v[10]>0}
    local ok,ids=pcall(baseline)
    watch={index=index,total=v.global,seen=ok and ids or nil,revision=0}
    if not ok or InCombatLockdown() then v.global.partial=true end
end

local function collect(w)
    if InCombatLockdown() then return false end
    if not w.seen then
        w.seen=baseline()
        w.total.partial=true
        return false
    end
    local meter=C_DamageMeter
    local list=plain(meter.GetAvailableCombatSessions())
    if not list then return false end
    local incomplete=false
    local sum=w.total
    for _,s in ipairs(list) do
        local id=plain(s.sessionID)
        if not id then
            incomplete=true
        elseif not w.seen[id] then
            local data=plain(meter.GetCombatSessionFromID(id,Enum.DamageMeterType.DamageDone))
            local seconds=data and (plain(data.durationSeconds) or plain(s.durationSeconds))
            local amount,player
            if type(seconds)=="number" and seconds>0 then
                for _,source in ipairs(plain(data.combatSources) or {}) do
                    if plain(source.isLocalPlayer) then
                        amount=plain(source.totalAmount)
                        player=source
                        break
                    end
                end
            end
            if type(amount)=="number" and amount>=0 then
                w.seen[id]=true
                sum.damage=sum.damage+amount
                sum.seconds=sum.seconds+seconds
                sum.count=sum.count+1
                w.found=true
                local v=P.db.visits[w.index]
                local boss=w.encounter or pull~=nil
                for i=#P.db.bosses,1,-1 do
                    local t=P.db.bosses[i]
                    if t[1]<w.index then break end
                    if t[1]==w.index and t[3]==plain(s.name) then boss=true break end
                end
                if not boss then
                    v.trash=v.trash or {damage=0,seconds=0,spells={}}
                    local trash=v.trash
                    trash.damage=trash.damage+amount
                    trash.seconds=trash.seconds+seconds
                    local parts=spells(id,player)
                    for key,value in pairs(parts or {}) do
                        trash.spells[key]=(trash.spells[key] or 0)+value
                    end
                    recover(id,player,amount,parts,trash,1,generation)
                end
            else
                incomplete=true
            end
        end
    end
    return w.found and not incomplete
end

local function flush(w,revision,attempt)
    if w~=watch or w.revision~=revision or w.index~=P.db.current then return end
    local ok,complete=pcall(collect,w)
    if ok and complete then
        w.waiting=false
    elseif attempt<3 then
        C_Timer.After(1,function() flush(w,revision,attempt+1) end)
        return
    else
        w.waiting=false
        w.total.partial=true
    end
    update()
end
local function finishWatch()
    if not watch then return end
    if watch.waiting or watch.fighting then
        local ok,complete=pcall(collect,watch)
        if not ok or not complete or watch.fighting then watch.total.partial=true end
    end
    watch=nil
end

local function prepare()
    if InCombatLockdown() or pull or pending then return end
    local ok,seen=pcall(baseline)
    P.known=ok and seen or {}
    P.level=gear()
end
local function owner(name)
    if type(name)~="string" then return false end
    local function match(s)
        return s:lower():gsub("[%s%-]","")==P.owner
    end
    if match(name) then return true end
    local short,realm=name:match("^(.+)%-([^%-]+)$")
    return short and realm==safe(GetNormalizedRealmName) and match(short)
end
function P.restore(manual)
    if not P.seed or (P.db.seeded and not manual) then return end
    if not manual and not (owner(safe(UnitName,"player")) or owner(safe(UnitFullName,"player"))
        or owner(safe(GetUnitName,"player",false))) then return end
    local rows,err=P.parse(P.seed)
    if not rows then P.seedError=err return end
    P.add(rows)
    P.seedError=nil
    P.db.seeded=true
end
local seed=P.restore
local function visit(resume)
    local zone,kind,difficulty,_,_,_,_,map=GetInstanceInfo()
    local level=safe(UnitLevel,"player")
    local wing=plain(map)==189 and safe(C_Map and C_Map.GetBestMapForUnit,"player")
    local _,class=UnitClass("player")
    local idx=P.visit(plain(zone) or "?",plain(kind),plain(map),level,wing,
        plain(difficulty) or 0,plain(class) or "?",time(),resume)
    if not watch or watch.index~=idx then startWatch(idx,plain(kind)) end
    return idx,level
end
events:RegisterEvent("ADDON_LOADED")
events:SetScript("OnEvent",function(self,event,...)
    if event=="ADDON_LOADED" then
        if (...)~=addon then return end
        self:UnregisterEvent(event)
        PersonalBestDB=PersonalBestDB or {version=1,rows={}}
        P.db=PersonalBestDB
        for _,r in ipairs(P.db.rows) do P.complete(r) end
        P.db.visits=P.db.visits or {}
        P.db.bosses=P.db.bosses or {}
        seed()
        P.known={}
        for _,e in ipairs({"PLAYER_ENTERING_WORLD","PLAYER_LEAVING_WORLD","PLAYER_EQUIPMENT_CHANGED","ENCOUNTER_START","ENCOUNTER_END","PLAYER_REGEN_ENABLED",
            "PLAYER_REGEN_DISABLED","DAMAGE_METER_RESET"}) do
            pcall(self.RegisterEvent,self,e)
        end
    elseif event=="ENCOUNTER_START" then
        local id,name,diff,size=...
        if watch then watch.encounter=true end
        pull=nil
        local idx,lvl=visit(true)
        if not idx then return end
        if pending then P.db.status="Combat suivant commencé avant la lecture." pending=nil end
        local _,class=UnitClass("player")
        local spec=safe(GetSpecialization)
        local _,label=safe(GetSpecializationInfo,spec)
        pull={visit=idx,playerLevel=lvl,id=plain(id),boss=plain(name),mode=plain(diff) and plain(size) and (diff.." / "..size) or "?",
            day=date("%Y-%m-%d"),stamp=time(),source="WoW",scope="P",class=class or "?",
            player=plain(UnitName("player")) or "?",spec=label or "?",level=P.level,
            zone=plain(GetInstanceInfo()) or "?",start=GetTime()}
    elseif event=="ENCOUNTER_END" then
        local id,_,_,_,win=...
        local r=pull
        pull=nil
        if not r then return end
        if not r.id or plain(id)~=r.id or not r.boss or not plain(win) then
            P.db.status="Rencontre incomplète ou protégée."
            update()
            return
        end
        r.duration=math.max(1,math.floor(GetTime()-r.start+.5))
        r.start=nil
        r.win=win==1
        P.record(r)
        pending=r
        P.db.status="Lecture du compteur en attente…"
        C_Timer.After(1,function() read(r,1) end)
        update()
    elseif event=="DAMAGE_METER_RESET" then
        generation=generation+1
        if watch then
            watch.total.partial=true
            watch.seen={}
        end
    elseif event=="PLAYER_REGEN_DISABLED" then
        if not watch then return end
        if not visit(true) then return end
        if watch.waiting then watch.total.partial=true end
        watch.revision=watch.revision+1
        watch.encounter=pull~=nil
        watch.fighting=true
        watch.found=false
        watch.waiting=false
    elseif event=="PLAYER_REGEN_ENABLED" then
        if watch and (watch.fighting or pending) then
            local w=watch
            w.fighting=false
            w.waiting=true
            local revision=w.revision
            C_Timer.After(.35,function() flush(w,revision,1) end)
        end
        if not pull and pending then C_Timer.After(11,prepare) end
    elseif event=="PLAYER_LEAVING_WORLD" then
        if pending and not InCombatLockdown() then read(pending,5) end
        finishWatch()
        generation=generation+1
        local v=P.db.visits[P.db.current]
        if v then
            v[8]=math.max(0,time()-v[1])
            P.db.paused=true
        end
    elseif event=="PLAYER_ENTERING_WORLD" then
        local _,reload=...
        finishWatch()
        pull=nil
        seed()
        prepare()
        visit(reload or not P.db.paused)
        update()
    else
        if not InCombatLockdown() then P.level=gear() end
    end
end)
