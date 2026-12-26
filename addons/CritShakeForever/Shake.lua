-- Independent camera effect. Does not identify the attacker.
CritShakeEngine={}
local S=CritShakeEngine
local frame=CreateFrame('Frame')
local yaw,last,age=0,-100,0
local current
S.stats={camera=0,failed=0}
local function Move(value)
 if type(FlipCameraYaw)~='function' then return false end
 local ok=pcall(FlipCameraYaw,value-yaw)
 if ok then yaw=value else S.stats.failed=S.stats.failed+1 end
 return ok
end
function S.Stop()
 if yaw~=0 then Move(0) end;frame:SetScript('OnUpdate',nil);current=nil
end
function S.Trigger(style,test,critical)
 if not test and (not style.shakeEnabled or not critical) then return false end
 local now=GetTime()
 if current or (not test and now-last<(style.shakeCooldown or .35)) then return false end
 if type(FlipCameraYaw)~='function' then return false end
 current={strength=style.shakeStrength or .8,duration=style.shakeDuration or .22};last=now;age=0;S.stats.camera=S.stats.camera+1
 frame:SetScript('OnUpdate',function(_,dt)
  age=age+dt
  if age>=current.duration then S.Stop();return end
  local fade=1-age/current.duration
  if not Move(math.sin(age*95)*current.strength*fade) then S.Stop() end
 end)
 return true
end
local events=CreateFrame('Frame');events:RegisterEvent('PLAYER_ENTERING_WORLD');events:RegisterEvent('PLAYER_LOGOUT');events:SetScript('OnEvent',S.Stop)
