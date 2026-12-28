local P={}
local function loadPB(file)
    assert(loadfile("addons/PersonalBest/"..file..".lua"))("PersonalBest",P)
end
loadPB("Model")
P.db={rows={}}
local line="P;2026-03-01;ABC;1;Test;Spec;Zone;Boss;20;120;500;60;36;92"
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
for k,v in pairs({mode="10",scope="G",zone="Other",spec="Other",level=63,source="WoW",win=false}) do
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
function GetInstanceInfo() return "Zone" end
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
loadPB("Capture")
event:fire("ADDON_LOADED","PersonalBest")
event:fire("PLAYER_ENTERING_WORLD")
local function run(id,name)
    event:fire("ENCOUNTER_START",1,"Boss",1,20)
    now=now+60
    sessions={{sessionID=id,name=name}}
    event:fire("ENCOUNTER_END",1,"Boss",1,20,1)
    event:fire("ENCOUNTER_END",1,"Boss",1,20,1)
    event:fire("PLAYER_REGEN_ENABLED")
    return P.db.rows[#P.db.rows]
end
assert(run(1,"Boss").dps==500)
assert(not run(1,"Boss").dps)
assert(not run(2,"Other").dps)
amount="secret"
assert(not run(3,"Boss").dps)
assert(#P.db.rows==4)
print("PersonalBest OK")
