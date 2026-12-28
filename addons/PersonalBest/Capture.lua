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
local function lookup(r)
    local api=C_DamageMeter
    if not api or not Enum or not Enum.DamageMeterType then return end
    local list=plain(api.GetAvailableCombatSessions())
    local hit
    for _,s in ipairs(list or {}) do
        local id,name=plain(s.sessionID),plain(s.name)
        if id and name==r.boss and not P.known[id] then
            local data=plain(api.GetCombatSessionFromID(id,Enum.DamageMeterType.DamageDone))
            local t=data and (plain(data.durationSeconds) or plain(s.durationSeconds))
            if t and t>0 and math.abs(t-r.duration)<=math.max(4,r.duration*.05) then
                if hit then return end
                hit=data
            end
        end
    end
    if not hit then return end
    for _,unit in ipairs(plain(hit.combatSources) or {}) do
        if plain(unit.isLocalPlayer) then
            local amount=plain(unit.totalAmount)
            if type(amount)=="number" and amount>=0 then
                return amount,plain(unit.specIconID)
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
        local ok,amount,icon=pcall(lookup,r)
        if ok and amount then
            r.amount,r.dps=amount,amount/r.duration
            if icon and icon>0 then r.spec=r.class.." #"..icon end
            P.measured(r)
            pending=nil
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
local function prepare()
    if InCombatLockdown() or pull or pending then return end
    local ok,seen=pcall(baseline)
    P.known=ok and seen or {}
    P.level=gear()
end
local function seed()
    if not P.seed or P.db.seeded then return end
    local name=plain(UnitName("player")) or ""
    if name:lower():gsub("[%s%-]","")~=P.owner then return end
    local rows=P.parse(P.seed)
    if rows then P.add(rows) P.db.seeded=true end
end
local function visit(resume)
    local zone,kind,difficulty,_,_,_,_,map=GetInstanceInfo()
    local level=safe(UnitLevel,"player")
    local wing=plain(map)==189 and safe(C_Map and C_Map.GetBestMapForUnit,"player")
    local _,class=UnitClass("player")
    local idx=P.visit(plain(zone) or "?",plain(kind),plain(map),level,wing,
        plain(difficulty) or 0,plain(class) or "?",time(),resume)
    return idx,level
end
events:RegisterEvent("ADDON_LOADED")
events:SetScript("OnEvent",function(self,event,...)
    if event=="ADDON_LOADED" then
        if (...)~=addon then return end
        self:UnregisterEvent(event)
        PersonalBestDB=PersonalBestDB or {version=1,rows={}}
        P.db=PersonalBestDB
        P.db.visits=P.db.visits or {}
        P.db.bosses=P.db.bosses or {}
        seed()
        P.known={}
        for _,e in ipairs({"PLAYER_ENTERING_WORLD","PLAYER_LEAVING_WORLD","PLAYER_EQUIPMENT_CHANGED","ENCOUNTER_START","ENCOUNTER_END","PLAYER_REGEN_ENABLED"}) do
            pcall(self.RegisterEvent,self,e)
        end
    elseif event=="ENCOUNTER_START" then
        local id,name,diff,size=...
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
    elseif event=="PLAYER_REGEN_ENABLED" then
        if not pull and pending then C_Timer.After(11,prepare) end
    elseif event=="PLAYER_LEAVING_WORLD" then
        local v=P.db.visits[P.db.current]
        if v then
            v[8]=math.max(0,time()-v[1])
            P.db.paused=true
        end
    elseif event=="PLAYER_ENTERING_WORLD" then
        local _,reload=...
        pull=nil
        seed()
        prepare()
        visit(reload or not P.db.paused)
        update()
    else
        if not InCombatLockdown() then P.level=gear() end
    end
end)
