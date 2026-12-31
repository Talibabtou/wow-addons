local P={}
local function loadPB(file)
    assert(loadfile("addons/PersonalBest/"..file..".lua"))("PersonalBest",P)
end
loadPB("Model")
loadPB("Runs")
loadPB("AllStars")
assert(#P.boards==9)
for _,data in ipairs(P.boards) do
    local count,last=0,0
    for _,r in ipairs(data) do
        assert(P.specs[r[1]] and r[3]>0 and ((r[2]>last and r[4]>0) or (r[2]==0 and r[4]==0 and count==100)))
        assert(r[7]==60 and #r[5]>0 and #r[6]>0)
        for _,id in ipairs(r[5]) do assert(P.items[id]) end
        for _,hit in ipairs(r[6]) do assert(P.encounters[hit[1]] and hit[2]>0 and hit[3]<=100) end
        last=r[2]
        count=count+r[4]
    end
    assert(count==100)
end
assert(P.allowed("party",43,15) and P.allowed("party",43,24))
for _,level in ipairs({14,25,60}) do assert(not P.allowed("party",43,level)) end
assert(not P.allowed("party",9999,60))
assert(not P.allowed("party",189,39,302))
assert(P.allowed("raid",249,60) and not P.allowed("raid",249,59))
assert(not P.allowed("pvp",43,20))
P.db={rows={},bosses={},visits={}}
local line="P;2026-03-01;ABC;1;Test;Spec;Zone;Boss;20;120;500;60;36;92;historique;PALADIN;60"
local lot=assert(P.parse(line.."\n"..line))
local n,d=P.add(lot,true)
assert(n==1 and d==1 and #P.db.rows==0)
assert(P.add(lot)==1 and P.add(lot)==0)
local _,_,warn=P.add(P.parse((line:gsub("ABC","DEF"))),true)
assert(warn==1)
assert(not P.parse(line.."\ninvalid"))
assert(not P.parse((line:gsub("03%-01","02-30"))))
assert(not P.parse((line:gsub("Test","|Tfoo"))))
local r=P.parse((line:gsub("03%-01","03-02")))[1]
assert(P.compare(r)==500)
local _,samples,parseMedian,parseCount=P.compare(r)
assert(samples==1 and parseMedian==36 and parseCount==1)
r.metric="rapport"
assert(select(3,P.compare(r))==nil)
r.metric="historique"
local peer=assert(P.parse((line:gsub("^P;","G;"):gsub("Test","Peer"):gsub("500","490"))))
P.add(peer)
assert(P.compare(r,true)==490)
assert(not P.compare(P.parse((line:gsub(";historique;PALADIN;60","")))[1]))
for k,v in pairs({class="PRIEST",playerLevel=59,mode="10",scope="G",zone="Other",spec="Other",level=63,source="WoW",win=false}) do
    local old=r[k]
    r[k]=v
    assert(P.compare(r)==nil)
    r[k]=old
end

local event={}
function event:RegisterEvent() end
function event:UnregisterEvent() end
function event:SetScript(_,fn) self.fire=fn end
function CreateFrame() return event end
local now=0
function time() return now end
GetTime=time
function date() return "2026-03-02" end
function UnitName() return "Test" end
function UnitClass() return "Test","TEST" end
local lvl=60
function UnitLevel() return lvl end
function GetInstanceInfo() return "Zone","party",1,nil,nil,nil,nil,43 end
function GetAverageItemLevel() return 62,61 end
function InCombatLockdown() return false end
C_Timer={After=function(_,fn) fn() end}
Enum={DamageMeterType={DamageDone=0}}
local sessions={}
local amount=30000
function issecretvalue(v) return v=="secret" end
C_DamageMeter={
    GetAvailableCombatSessions=function() return sessions end,
    GetCombatSessionFromID=function()
        return {durationSeconds=60,combatSources={{isLocalPlayer=true,totalAmount=amount,specIconID=42}}}
    end
}
function UnitGUID() return "player" end
function C_DamageMeter.GetCombatSessionSourceFromID(id)
    return {combatSpells={{spellID=1,totalAmount=1000},{spellID=1,totalAmount=2000},
        {spellID=2,totalAmount="secret"},{spellID=3,totalAmount=id==5 and 12000 or 27000}}}
end
loadPB("Capture")
event:fire("ADDON_LOADED","PersonalBest")
event:fire("PLAYER_ENTERING_WORLD")
assert(#P.db.visits==0)
event:fire("ENCOUNTER_START",1,"Boss",1,5)
event:fire("ENCOUNTER_END",1,"Boss",1,5,1)
assert(#P.db.bosses==0)
lvl=20
event:fire("PLAYER_ENTERING_WORLD")
event:fire("PLAYER_LEAVING_WORLD")
event:fire("PLAYER_ENTERING_WORLD",false,true)
assert(#P.db.visits==1)
local function run(id,name)
    event:fire("PLAYER_REGEN_DISABLED")
    event:fire("ENCOUNTER_START",1,"Boss",1,20)
    now=now+60
    sessions={{sessionID=id,name=name}}
    event:fire("ENCOUNTER_END",1,"Boss",1,20,1)
    event:fire("ENCOUNTER_END",1,"Boss",1,20,1)
    event:fire("PLAYER_REGEN_ENABLED")
    return P.unpackBoss(P.db.bosses[#P.db.bosses])
end
assert(run(1,"Boss").dps==500)
assert(not run(1,"Boss").dps)
assert(not run(2,"Other").dps)
amount="secret"
assert(not run(3,"Boss").dps)
assert(#P.db.bosses==4 and #P.db.rows==0)
assert(P.visitRow(1,P.db.visits[1]).dps==500)
amount=33000
local latest=run(4,"Boss")
assert(P.compare(latest)==500)
assert(P.visitRow(1,P.db.visits[1]).bossDps==525)
assert(P.db.visits[1].global.partial)
assert(P.db.visits[1].global.count==3)
event:fire("PLAYER_LEAVING_WORLD")
event:fire("PLAYER_ENTERING_WORLD",false,false)
assert(#P.db.visits==2)
local v=P.db.visits[2]
assert(not P.visitRow(2,v).dps)
-- Pre-entry session 4 is still there. A 15 s pack and a 60 s boss.
local original=C_DamageMeter.GetCombatSessionFromID
function C_DamageMeter.GetCombatSessionFromID(id)
    if id==5 then
        return {durationSeconds=15,combatSources={{totalAmount=90000},{isLocalPlayer=true,totalAmount=15000}}}
    end
    return original()
end
event:fire("PLAYER_REGEN_DISABLED")
now=now+15
sessions[2]={sessionID=5,name="Pack"}
event:fire("PLAYER_REGEN_ENABLED")
event:fire("PLAYER_REGEN_ENABLED")
assert(v.global.count==1 and v.global.damage==15000)
event:fire("PLAYER_LEAVING_WORLD")
event:fire("PLAYER_ENTERING_WORLD",false,true)
now=now+25
amount=30000
local originalSource=C_DamageMeter.GetCombatSessionSourceFromID
local delayed=true
C_DamageMeter.GetCombatSessionSourceFromID=function(id,...)
    if id==6 and delayed then delayed=false return {combatSpells={}} end
    return originalSource(id,...)
end
assert(run(6,"Boss").dps==500)
assert(not delayed)
C_DamageMeter.GetCombatSessionSourceFromID=originalSource
local packed=P.packSpells({[0]=1,[12345]=70000.75})
assert(type(packed)=="string" and P.unpackSpells(packed)[12345]==70000.75 and P.unpackSpells(packed)[0]==1)
local row=P.visitRow(2,v)
assert(v.trash.damage==15000 and v.trash.seconds==15 and v.trash.spells[1]==3000)
assert(not v.trash.spells[2] and P.unpackBoss(P.db.bosses[#P.db.bosses]).spells[3]==27000)
assert(row.bossDps==500 and row.dps==600 and row.elapsedDps==450)
assert(v.global.count==2 and not v.global.partial)
-- Leaving during the timer must flush once and invalidate the callback.
local callback
C_Timer.After=function(_,fn) callback=fn end
event:fire("PLAYER_REGEN_DISABLED")
now=now+60
sessions={{sessionID=7,name="Pack"}}
event:fire("PLAYER_REGEN_ENABLED")
event:fire("PLAYER_LEAVING_WORLD")
assert(v.global.count==3 and v.global.damage==75000)
event:fire("PLAYER_ENTERING_WORLD",false,false)
callback()
assert(P.db.visits[3].global.count==0 and v.global.count==3)
local old={0,43,"WC",20,30,1,"TEST",120,1,0,6000,60,1}
assert(P.visitRow(1,old).dps==100 and not old.global)
local main=PersonalBestDB
PersonalBestDB=nil
event:fire("ADDON_LOADED","PersonalBest")
assert(#P.db.visits==0 and #P.db.bosses==0 and #main.bosses==6)
P.seed=line
P.owner="test"
UnitName=function() return "Other" end
P.restore()
assert(#P.db.rows==0)
UnitFullName=function() return "Te-st" end
P.restore()
assert(#P.db.rows==1 and P.db.seeded)
P.restore(true)
assert(#P.db.rows==1)
P.db.rows={}
P.restore(true)
assert(#P.db.rows==1)
local example={source="WCL",zone="Hyjal"}
P.complete(example)
assert(example.playerLevel==60 and example.inferredLevel)
example={source="WCL",zone="Onyxia",playerLevel=51}
P.complete(example)
assert(example.playerLevel==51 and not example.inferredLevel)
example={source="WCL",zone="WC"}
P.complete(example)
assert(not example.playerLevel)
local sorted={{r={parse=35}},{r={}},{r={parse=80}}}
P.sortRows(sorted,"parse",false)
assert(sorted[1].r.parse==80 and not sorted[3].r.parse)
P.sortRows(sorted,"parse",true)
assert(sorted[1].r.parse==35 and not sorted[3].r.parse)
local history={}
for i=1,25 do history[i]={r={day="2026-01-01",stamp=i},n=i} end
P.sortRows(history,"day",false)
assert(history[1].n==25 and history[25].n==1)
P.sortRows(history,"day",true)
assert(history[1].n==1 and history[25].n==25)
history[2],history[5]=history[5],history[2]
P.sortRows(history,"day",false)
assert(history[21].n==5 and history[24].n==2)
local function fight(parse,dps,level)
    return {source="WCL",zone="Hyjal",boss="Bandalar, gardien du sommet",player="Test",scope="P",
        spec="Vindicte",playerLevel=60,win=true,parse=parse,dps=dps,level=level}
end
local selected,best=fight(30,600,62),fight(55,500,60)
local wipe=fight(99,800,64)
wipe.win=false
P.db.rows={selected,best,wipe}
assert(P.personalBest(selected)==best)
local star=P.topRecord(selected)
assert(star and star.spec==16 and star.index==2 and star.level>0)
assert(P.parseLabel(0,true)=="~0" and P.parseLabel(100,true)=="~100")
assert(P.parseLabel(nil,true)=="" and P.parseLabel(99,false)=="99")
local checked=false
for _,row in ipairs(P.boards[2]) do
    if row[1]==16 then
        local hit=row[6][1]
        local saved=hit.provisional
        hit.provisional=true
        local provisional=P.topRecord(selected)
        assert(provisional.provisional and provisional.parse==star.parse)
        assert(P.parseLabel(provisional.parse,provisional.provisional)=="~"..star.parse)
        hit.provisional=nil
        assert(not P.topRecord(selected).provisional)
        hit.provisional=saved
        checked=true
    end
end
assert(checked)
selected.boss="Prêtresse de l’éclipse"
assert(P.topRecord(selected))
selected.boss="Sylvestris et Voltombre"
assert(P.topRecord(selected))
selected.boss="Bandalar, gardien du sommet"
selected.spec="Sacré"
assert(not P.topRecord(selected))
selected.playerLevel=25
assert(not P.topRecord(selected))
assert(P.logsURL(9):find("3001?boss=-1&metric=hps",1,true))
selected.playerLevel,selected.class=60,"PALADIN"
assert(not P.topRecord(selected))
local covered,heals=0,0
for index,board in ipairs(P.boards) do
    for _,row in ipairs(board) do
        for i,boss in ipairs(row[6]) do
            local data=assert(P.starSources[index.."-"..row[1].."-"..i])
            assert(boss.provisional==nil or boss.provisional==true)
            assert(type(boss[3])=="number" and boss[3]>=0 and boss[3]<=100)
            assert(data.duration>0 and data.dps==boss[2] and data.level>0)
            local sum=0
            for id,amount in pairs(P.unpackSpells(data.packed)) do
                assert(P.starNames[id] and amount>=0)
                sum=sum+amount
            end
            assert(math.abs(sum/10-boss[2])<=1)
            assert((index>=7)==(data.healing==true))
            if data.healing then
                assert(data.dispels>=0)
                heals=heals+1
            end
            covered=covered+1
        end
    end
end
assert(covered>=600 and heals==115)
for raid=1,3 do
    local seen={}
    for index=raid,9,3 do
        for _,r in ipairs(P.boards[index]) do
            assert(not seen[r[1]])
            seen[r[1]]=true
        end
    end
    for id in pairs(P.specs) do assert(seen[id]) end
end
assert(star.sourceData and star.sourceData.dps==star.dps)
local mine={{"Mêlée",id=0,amount=40},{"Mêlée",id=6603,amount=10},{"Test",id=3,amount=50}}
local dual=P.spellComparison(mine,{packed="1=300;999999=700",dps=100},100)
assert(#dual==3 and #mine==3 and mine[1].amount==40)
for _,a in ipairs(dual) do
    if a[1]=="Mêlée" then assert(a.share==50 and a.other==30)
    elseif a[1]=="Test" then assert(a.mine and not a.theirs)
    else assert(not a.mine and a.other==70) end
end
assert(not P.spellComparison(mine,{healing=true,dps=10,packed="1=100"},100))
assert(not P.spellComparison(mine,nil,100))
local compact={}
P.db={visits={{0,1,"Raid",60,62,20,"PALADIN"}},bosses={},rows={}}
for i=1,2000 do
    local t={1,i%10,"Boss "..i%10,i,10,true,"Vindicte",i%5,60,20,"2026-01-01","Test",i%27}
    if i%7==0 then t[13]=nil end
    P.db.bosses[i]=t
    compact[i]=i
end
compact[2001]={r=selected,n=2001}
selected.day="2026-01-02"
for _,key in ipairs({"day","level","dps","parse","boss"}) do
    for _,asc in ipairs({true,false}) do
        local list,full={},{}
        for i,item in ipairs(compact) do
            list[i]=item
            full[i]={r=P.listRecord(item),n=i}
        end
        P.sortRows(full,key,asc)
        local build,get=P.pageOrder(list,key,asc)
        assert(not build(1))
        while not build(100) do end
        for i,expected in ipairs(full) do assert(get(i)==compact[expected.n]) end
        assert(not get(#list+1) and get(1)==compact[full[1].n])
    end
end
local latestBoss=P.listRecord(2000)
assert(P.personalBest(latestBoss).dps==2.6)
print("PersonalBest OK")

dofile("tests/personalbest_window.lua")
