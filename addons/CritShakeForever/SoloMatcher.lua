-- Independent timing-based estimator, inspired by WombatLog's documented approach.
-- This is not an exact combat-log replacement. Only public action metadata is used.
CritShakeSoloMatcher={}
local M=CritShakeSoloMatcher
local actions={}
M.stats={casts=0,swings=0,restricted=0,matched=0,automatic=0,fallback=0}
local function Public(v) return not issecretvalue or not issecretvalue(v) end
function M.Clear() actions={} end
function M.RememberCast(id,now)
 if not Public(id) or type(id)~='number' then M.stats.restricted=M.stats.restricted+1;return end
 if id==6603 then return end
 local name
 if C_Spell and C_Spell.GetSpellName then
  local ok,v=pcall(C_Spell.GetSpellName,id);if ok and Public(v) and type(v)=='string' then name=v end
 elseif GetSpellInfo then
  local ok,v=pcall(GetSpellInfo,id);if ok and Public(v) and type(v)=='string' then name=v end
 end
 actions[#actions+1]={time=now,id=id,name=name,auto=id==75 or id==5019}
 M.stats.casts=M.stats.casts+1
 if #actions>24 then table.remove(actions,1) end
end
function M.RememberSwing(now)
 actions[#actions+1]={time=now,auto=true,melee=true}
 M.stats.swings=M.stats.swings+1
 if #actions>24 then table.remove(actions,1) end
end
function M.Match(at,school)
 local chosen,best
 for i=#actions,1,-1 do
  local a=actions[i];local age=at-a.time
  if age>2.0 then table.remove(actions,i)
  elseif not a.used and age>=-.12 and age<=(a.melee and .6 or 2.0) and (not a.melee or school==1) then
   local score=math.abs(age)
   if not best or score<best then chosen=a;best=score end
  end
 end
 if not chosen then M.stats.fallback=M.stats.fallback+1;return end
 chosen.used=true
 if chosen.auto then M.stats.automatic=M.stats.automatic+1 else M.stats.matched=M.stats.matched+1 end
 return chosen.id,chosen.name,chosen.auto,chosen.time,chosen.melee
end
