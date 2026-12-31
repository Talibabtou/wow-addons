local _,P=...
-- Old snapshots stay readable without keeping a Lua hash table per fight.
function P.packSpells(values)
    if type(values)~="table" then return values end
    local pairsList={}
    for id,amount in pairs(values) do
        if type(id)~="number" or type(amount)~="number" then return values end
        pairsList[#pairsList+1]=("%.0f=%.17g"):format(id,amount)
    end
    return table.concat(pairsList,";")
end
function P.unpackSpells(values)
    if type(values)~="string" then return values end
    local out={}
    for id,amount in values:gmatch("(%-?%d+)=([^;]+)") do
        out[tonumber(id)]=tonumber(amount)
    end
    return out
end
-- GetInstanceInfo map IDs (not Warcraft Logs zone IDs). Inclusive Forever ranges.
local levels={
    [3065]={13,20}, [389]={13,18}, [43]={15,24}, [2999]={15,22},
    [36]={17,26}, [33]={20,30}, [48]={24,32}, [34]={24,32},
    [2998]={26,33}, [2959]={28,35}, [90]={29,38}, [47]={29,38},
    [189]={30,46}, [2970]={35,42}, [129]={37,46}, [3039]={40,47},
    [70]={41,51}, [209]={44,54}, [349]={46,55}, [2994]={48,55},
    [109]={50,60}, [230]={52,60}, [429]={54,60}, [229]={55,60},
    [2974]={55,60}, [3001]={58,60}, [289]={58,60}, [329]={58,60},
}
local wings={[302]={30,38},[303]={33,41},[304]={36,44},[305]={38,46}}
function P.allowed(kind,id,level,wing)
    if kind~="party" and kind~="raid" then return false end
    if not level or level<1 then return false,"Niveau du personnage indisponible." end
    if kind=="raid" then return level==60,level~=60 and "Raid réservé au niveau 60." or nil end
    local range=(id==189 and wings[wing]) or levels[id]
    if not range then return false,"Donjon inconnu ("..tostring(id)..") : capture suspendue." end
    if level<range[1] or level>range[2] then
        return false,("Hors tranche %d–%d. Aucun relevé."):format(range[1],range[2])
    end
    return true
end

-- One visit per entry. Layout: start, map, zone, level, equipped, mode,
-- class, elapsed, wins, wipes, known boss damage, measured seconds, measured wins.
function P.visit(zone,kind,id,level,wing,mode,class,now,resume)
    local db=P.db
    local ok,reason=P.allowed(kind,id,level,wing)
    local last=db.visits[db.current]
    if last and (not ok or last[2]~=id or not resume) then
        if not db.paused then last[8]=math.max(0,now-last[1]) end
        db.current=nil
        last=nil
    end
    db.paused=nil
    if not ok then
        if reason then db.status=reason end
        return
    end
    if not last then
        last={now,id,zone,level,P.level or 0,mode,class,0,0,0,0,0,0}
        local expired=db.visits[#db.visits-9]
        if expired and expired.trash then expired.trash.spells=P.packSpells(expired.trash.spells) end
        last.kind=kind
        db.visits[#db.visits+1]=last
        db.current=#db.visits
        db.status="Capture active · "..zone.." · niveau "..level
    end
    return db.current
end

-- A positional tuple per local boss. Only aggregate spell amounts are retained.
function P.record(r)
    local db=P.db
    local v=db.visits[r.visit]
    local index=r.win and 9 or 10
    v[index]=v[index]+1
    v[8]=math.max(v[8],time()-v[1])
    local tuple={r.visit,r.id,r.boss,r.stamp,r.duration,r.win,r.spec,r.level or 0,
        r.playerLevel,r.mode,r.day,r.player}
    db.bosses[#db.bosses+1]=tuple
    r.tuple=tuple
    local expired=db.bosses[#db.bosses-30]
    if expired then expired.spells=P.packSpells(expired.spells) end
end
function P.measured(r)
    local v=P.db.visits[r.visit]
    r.tuple[7],r.tuple[13]=r.spec,r.amount
    if r.win then
        v[11],v[12],v[13]=v[11]+r.amount,v[12]+r.duration,v[13]+1
    end
end
function P.unpackBoss(t,out)
    local v=P.db.visits[t[1]]
    local r=out or {}
    r.visit,r.id,r.boss,r.stamp,r.duration,r.win=t[1],t[2],t[3],t[4],t[5],t[6]
    r.spec,r.level,r.playerLevel,r.mode=t[7],t[8]>0 and t[8] or nil,t[9],t[10]
    r.day,r.player,r.dps=t[11],t[12],t[13] and t[13]/t[5]
    r.source,r.scope,r.amount,r.spells="WoW","P",t[13],t.spells
    r.zone,r.class,r.map=v[3],v[7],v[2]
    return r
end
function P.dungeon(v)
    return v.kind=="party" or (not v.kind and (v.global~=nil or levels[v[2]]~=nil))
end
function P.visitRow(i,v)
    local duration=P.db.current==i and math.max(0,time()-v[1]) or v[8]
    local bossDps=v[12]>0 and v[11]/v[12] or nil
    local g=v.global
    local dps=bossDps
    if g then dps=g.seconds>0 and g.damage/g.seconds or nil end
    return {day=date("%Y-%m-%d",v[1]),stamp=v[1],zone=v[3],boss=v[3],player=v[7],
        level=v[5]>0 and v[5] or nil,playerLevel=v[4],run=v,scope="V",
        duration=duration,dps=dps,bossDps=bossDps,win=true,
        elapsedDps=g and g.count>0 and duration>0 and g.damage/duration or nil}
end
