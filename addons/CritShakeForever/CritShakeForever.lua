local defaults={shakeEnabled=true,shakeStrength=1.5,shakeDuration=.25,shakeCooldown=.5,showMinimap=true,minimapAngle=225}
local db, panel, minimapButton, enabledCheck, minimapCheck
local function RefreshIcon()
 if not minimapButton then return end
 local a=math.rad(db.minimapAngle); local r=Minimap:GetWidth()/2+5
 minimapButton:ClearAllPoints();minimapButton:SetPoint("CENTER",Minimap,"CENTER",math.cos(a)*r,math.sin(a)*r)
 minimapButton:SetShown(db.showMinimap);minimapButton.icon:SetDesaturated(not db.shakeEnabled)
end
local soloMatcher=CritShakeSoloMatcher
local engine=CritShakeEngine
local pending={}
local stats={events=0,wounds=0,critical=0,protected=0,matched=0,fallback=0,triggered=0,rejected=0,suppressed=0}
local lastFlag='none'
local lastSolo=-100
local lastTarget=nil
local function TargetGUID()
 if not UnitGUID then return nil end
 local ok,v=pcall(UnitGUID,'target'); if ok and (not issecretvalue or not issecretvalue(v)) then return v end
end
local function FallbackAllowed()
 if not UnitIsUnit or not UnitExists or not UnitExists('targettarget') then return false end
 local ok,v=pcall(UnitIsUnit,'targettarget','player')
 return ok and (not issecretvalue or not issecretvalue(v)) and v==true
end
local function Public(v) return not issecretvalue or not issecretvalue(v) end
local function Clear() soloMatcher.Clear(); pending={}; lastSolo=-100; lastTarget=nil end
local function Allowed()
 if UnitIsTapDenied then local ok,v=pcall(UnitIsTapDenied,'target'); if ok and Public(v) and v==true then return false end end
 return true
end
local casts=CreateFrame('Frame')
local castOK=pcall(casts.RegisterUnitEvent,casts,'UNIT_SPELLCAST_SUCCEEDED','player')
if not castOK then castOK=pcall(casts.RegisterEvent,casts,'UNIT_SPELLCAST_SUCCEEDED') end
casts:SetScript('OnEvent',function(_,_,unit,guid,id)
 if db and db.shakeEnabled and Public(unit) and unit=='player' then soloMatcher.RememberCast(id,GetTime()) end
end)
local swings=CreateFrame('Frame')
local swingOK=pcall(swings.RegisterEvent,swings,'PLAYER_SWING')
swings:SetScript('OnEvent',function() if db and db.shakeEnabled then soloMatcher.RememberSwing(GetTime()) end end)
local target=CreateFrame('Frame')
local targetOK=pcall(target.RegisterUnitEvent,target,'UNIT_COMBAT','target')
if not targetOK then targetOK=pcall(target.RegisterEvent,target,'UNIT_COMBAT') end
target:SetScript('OnEvent',function(_,_,unit,eventType,flags,amount,schoolMask)
 if not db or not db.shakeEnabled or not Public(unit) or unit~='target' then return end
 stats.events=stats.events+1
 if not Public(eventType) then stats.protected=stats.protected+1;return end
 if eventType~='WOUND' then return end
 stats.wounds=stats.wounds+1
 if Public(amount) and (type(amount)~='number' or amount<=0) then return end
 local school=Public(schoolMask) and schoolMask or nil
 local critical=false
 if Public(flags) then
  lastFlag=type(flags)=='string' and flags or type(flags)
  critical=type(flags)=='string' and flags:upper():find('CRIT',1,true)~=nil
 else stats.protected=stats.protected+1;lastFlag='protected' end
 if critical then stats.critical=stats.critical+1 end
 local now=GetTime();local guid=TargetGUID();local allowed=Allowed()
 local solo=FallbackAllowed() and allowed
 if solo then lastSolo=now;lastTarget=guid end
 if not solo and guid and guid==lastTarget and now-lastSolo<=.5 and allowed then solo=true end
 local hit={critical=critical,school=school,time=now,solo=solo}
 if #pending<100 then pending[#pending+1]=hit end
end)
local update=CreateFrame('Frame')
update:SetScript('OnUpdate',function()
 if not db or not db.shakeEnabled then return end
 local now=GetTime()
 if FallbackAllowed() and Allowed() then lastSolo=now;lastTarget=TargetGUID() end
 while pending[1] and now-pending[1].time>=.08 do
  local hit=table.remove(pending,1)
  local id,name,auto,actionTime,melee=soloMatcher.Match(hit.time,hit.school)
  local matched=(id or auto) and actionTime and math.abs(hit.time-actionTime)<=(melee and .6 or 2.0) and Allowed()
  local fallback=hit.solo
  if matched then stats.matched=stats.matched+1
  elseif fallback then stats.fallback=stats.fallback+1
  else stats.rejected=stats.rejected+1 end
  if hit.critical and (matched or fallback) then
   if engine.Trigger(db,false,true) then stats.triggered=stats.triggered+1 else stats.suppressed=stats.suppressed+1 end
  end
 end
end)
local function Build()
 panel=CreateFrame('Frame','CritShakeForeverPanel',UIParent,'BackdropTemplate')
 panel:SetSize(380,390);panel:SetPoint('CENTER');panel:SetFrameStrata('DIALOG');panel:SetClampedToScreen(true)
 panel:SetBackdrop({bgFile='Interface\\Buttons\\WHITE8X8',edgeFile='Interface\\Tooltips\\UI-Tooltip-Border',edgeSize=14,insets={left=3,right=3,top=3,bottom=3}})
 panel:SetBackdropColor(.045,.055,.075,.98);panel:SetBackdropBorderColor(.45,.5,.6,1)
 panel:EnableMouse(true);panel:SetMovable(true);panel:RegisterForDrag('LeftButton');panel:SetScript('OnDragStart',panel.StartMoving);panel:SetScript('OnDragStop',panel.StopMovingOrSizing)
 local title=panel:CreateFontString(nil,'OVERLAY','GameFontNormalLarge');title:SetPoint('TOPLEFT',20,-18);title:SetText('CritShake Forever')
 local close=CreateFrame('Button',nil,panel,'UIPanelCloseButton');close:SetPoint('TOPRIGHT',-3,-3)
 local checks,sliders={},{}
 local function Check(key,label,y)
  local c=CreateFrame('CheckButton',nil,panel,'UICheckButtonTemplate');c:SetPoint('TOPLEFT',17,y)
  local t=c:CreateFontString(nil,'OVERLAY','GameFontHighlight');t:SetPoint('LEFT',c,'RIGHT',3,0);t:SetText(label)
  c:SetChecked(db[key]);c:SetScript('OnClick',function(self) db[key]=not not self:GetChecked();if not db.shakeEnabled then Clear();engine.Stop() end;RefreshIcon() end);checks[key]=c; if key=="shakeEnabled" then enabledCheck=c elseif key=="showMinimap" then minimapCheck=c end
 end
 Check('shakeEnabled','Enable camera shake',-47)
 Check('showMinimap','Show minimap icon',-79)
 local function Slider(key,label,min,max,step,y,fmt)
  local s=CreateFrame('Slider','CritShakeForever_'..key,panel,'OptionsSliderTemplate');s:SetPoint('TOPLEFT',25,y);s:SetSize(330,18);s:SetMinMaxValues(min,max);s:SetValueStep(step);s:SetObeyStepOnDrag(true)
  local n=s:GetName();_G[n..'Low']:SetText(tostring(min));_G[n..'High']:SetText(tostring(max))
  local function Refresh(v) _G[n..'Text']:SetText(label..': '..string.format(fmt,v)) end
  s:SetValue(db[key]);Refresh(db[key]);s:SetScript('OnValueChanged',function(_,v) db[key]=v;Refresh(v) end);sliders[key]=s
 end
 Slider('shakeStrength','Strength',.1,3,.1,-130,'%.1f')
 Slider('shakeDuration','Duration (s)',.1,.8,.05,-186,'%.2f')
 Slider('shakeCooldown','Minimum interval (s)',.1,3,.1,-242,'%.1f')
 local status=panel:CreateFontString(nil,'OVERLAY','GameFontHighlightSmall');status:SetPoint('BOTTOM',0,13);status:SetText('Native damage text untouched')
 local function Button(label,x,w,fn)
  local b=CreateFrame('Button',nil,panel,'UIPanelButtonTemplate');b:SetSize(w,26);b:SetPoint('BOTTOMLEFT',x,34);b:SetText(label);b:SetScript('OnClick',fn)
 end
 Button('Test shake',20,200,function() if engine.Trigger(db,true) then status:SetText('Test triggered') else status:SetText('Camera shake unavailable or busy') end end)
 Button('Reset',230,125,function() for k,v in pairs(defaults) do db[k]=v end;for k,c in pairs(checks) do c:SetChecked(db[k]) end;for k,s in pairs(sliders) do s:SetValue(db[k]) end;engine.Stop();RefreshIcon();status:SetText('Defaults restored') end)
 tinsert(UISpecialFrames,'CritShakeForeverPanel');panel:Hide()
end
local function BuildMinimap()
 local b=CreateFrame('Button','CritShakeForeverMinimapButton',Minimap);minimapButton=b
 b:SetSize(32,32);b:SetFrameStrata('MEDIUM');b:SetFrameLevel(Minimap:GetFrameLevel()+8)
 local icon=b:CreateTexture(nil,'ARTWORK');icon:SetSize(20,20);icon:SetPoint('CENTER');icon:SetTexture('Interface\\Icons\\Ability_Warrior_BloodBath');b.icon=icon
 local border=b:CreateTexture(nil,'OVERLAY');border:SetSize(53,53);border:SetPoint('TOPLEFT');border:SetTexture('Interface\\Minimap\\MiniMap-TrackingBorder')
 b:SetHighlightTexture('Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight')
 b:RegisterForClicks('LeftButtonUp','RightButtonUp');b:RegisterForDrag('LeftButton')
 b:SetScript('OnClick',function(_,button)
  if button=='RightButton' then db.shakeEnabled=not db.shakeEnabled;enabledCheck:SetChecked(db.shakeEnabled);if not db.shakeEnabled then Clear();engine.Stop() end;RefreshIcon()
  else panel:SetShown(not panel:IsShown()) end
 end)
 b:SetScript('OnDragStart',function(self) self:SetScript('OnUpdate',function()
  local x,y=GetCursorPosition();local scale=Minimap:GetEffectiveScale();local cx,cy=Minimap:GetCenter();if not cx then return end
  db.minimapAngle=math.deg(math.atan2(y/scale-cy,x/scale-cx));RefreshIcon()
 end) end)
 b:SetScript('OnDragStop',function(self) self:SetScript('OnUpdate',nil) end)
 b:SetScript('OnEnter',function(self) GameTooltip:SetOwner(self,'ANCHOR_LEFT');GameTooltip:AddLine('CritShake Forever');GameTooltip:AddLine(db.shakeEnabled and 'Enabled' or 'Disabled');GameTooltip:AddLine('Left: settings / Right: toggle');GameTooltip:AddLine('Drag to move');GameTooltip:Show() end)
 b:SetScript('OnLeave',function() GameTooltip:Hide() end);RefreshIcon()
end
local events=CreateFrame('Frame');events:RegisterEvent('PLAYER_LOGIN');events:RegisterEvent('PLAYER_TARGET_CHANGED');events:RegisterEvent('PLAYER_ENTERING_WORLD')
events:SetScript('OnEvent',function(_,event)
 if event=='PLAYER_LOGIN' then
  CritShakeForeverDB=type(CritShakeForeverDB)=='table' and CritShakeForeverDB or {};db=CritShakeForeverDB
  for k,v in pairs(defaults) do if type(db[k])~=type(v) then db[k]=v end end
  db.deferMouselook=nil; db.shakeCritOnly=nil; db.soloFallback=nil
  db.shakeMode=nil
  Build();BuildMinimap()
 else Clear() end
end)
SLASH_CRITSHAKEFOREVER1='/critshake'
SlashCmdList.CRITSHAKEFOREVER=function(msg)
 if not db then return end
 if msg=='test' then print('CritShake: test',engine.Trigger(db,true) and 'triggered' or 'unavailable/busy')
 elseif msg=='minimap' then db.showMinimap=not db.showMinimap;minimapCheck:SetChecked(db.showMinimap);RefreshIcon()
 elseif msg=='status' then
  print('CritShake: cast/swing/target registration',castOK,swingOK,targetOK)
  print('Events',stats.events,'wounds',stats.wounds,'crits',stats.critical,'protected',stats.protected,'last flag',lastFlag)
  print('Mode','Classic (all contexts)','casts',soloMatcher.stats.casts,'swings',soloMatcher.stats.swings,'restricted casts',soloMatcher.stats.restricted)
  print('Accepted criticals without shake (cooldown/busy/unavailable)',stats.suppressed)
  print('Camera shakes',engine.stats.camera,'failed',engine.stats.failed)
  print('Matched',stats.matched,'fallback',stats.fallback,'rejected',stats.rejected,'shakes',stats.triggered)
 elseif msg=='debug reset' then for k in pairs(stats) do stats[k]=0 end;for k in pairs(soloMatcher.stats) do soloMatcher.stats[k]=0 end;for k in pairs(engine.stats) do engine.stats[k]=0 end;lastFlag='none';Clear();print('CritShake: diagnostics reset')
 elseif panel then panel:SetShown(not panel:IsShown()) end
end
