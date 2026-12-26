-- Offline simulation, Lua 5.4. No WoW client.
local path=(arg and arg[1] or './')..'/'
local now=1797537600; local tick=0; local timers={}; local clients={}; local packets=0
local roster={{'Alfa Smith',0},{'Bravo Jones',2},{'Charlie Test',1}}
local native={}; local candidate=nil; local adds=0
local function later(delay,fn) timers[#timers+1]={at=tick+delay,fn=fn} end
local function run()
 local count=0; while #timers>0 do table.sort(timers,function(a,b)return a.at<b.at end); local t=table.remove(timers,1); tick=t.at; t.fn(); count=count+1; assert(count<100000,'timer runaway') end
end
local function advance(s) now=now+s; tick=tick+s end
local function client(i,db)
 local e=setmetatable({},{__index=_G}); e._G=e; e.RaidRosterDB=db or {schema=1,guilds={}}; e.RaidRosterCharDB={}; e.time=function()return now end; e.GetServerTime=e.time; e.date=os.date; e.InCombatLockdown=function()return false end
 e.GetGuildInfo=function()return 'Test Guild','Rank',roster[i][2],'Realm' end; e.UnitFullName=function()return roster[i][1]:match('^(%S+) (.+)$') end; e.GetUnitName=function()return roster[i][1] end; e.GetNormalizedRealmName=function()return 'Realm' end; e.UnitFactionGroup=function()return 'Horde' end; e.UnitClass=function()return 'Paladin','PALADIN' end
 e.GetNumGuildMembers=function()return #roster end; e.GetGuildRosterInfo=function(j)return roster[j][1]..'-','Rank',roster[j][2],60,'Paladin','','','',true,nil,'PALADIN' end
 e.C_Timer={After=later}; e.C_ChatInfo={RegisterAddonMessagePrefix=function()return 0 end,SendAddonMessage=function(p,msg,ch,target) packets=packets+1; assert(#msg<=240); for j,c in pairs(clients) do if j~=i and c.online and (ch=='GUILD' or target==roster[j][1]) then c.r.receive(p,msg,ch,roster[i][1]..'-') end end return 0 end}; e.Enum={CalendarEventType={Raid=0},CalendarStatus={SignedUp=1}}
 e.C_Calendar={GetNumGuildEvents=function()return #native end,GetGuildEventInfo=function(j)return native[j] end,CanAddEvent=function()return true end,IsActionPending=function()return false end,IsEventOpen=function()return false end,CreateGuildSignUpEvent=function()candidate={} end,EventSetTitle=function(x)candidate.title=x end,EventSetDate=function(m,d,y)candidate.year=y;candidate.month=m;candidate.monthDay=d end,EventSetTime=function(h,m)candidate.hour=h;candidate.minute=m end,EventSetDescription=function(d)candidate.description=d end,AddEvent=function()adds=adds+1;native[#native+1]=candidate end,GetEventInfo=function()return native[1] end,GetNumInvites=function()return 1 end,EventGetInvite=function()return {name='Bravo Jones',inviteStatus=1}end}
 local r={}; for _,f in ipairs({'Core.lua','Sync.lua','Calendar.lua'}) do assert(loadfile(path..f,'t',e))('RaidRoster',r) end; r.initSync(); r.guildRefresh(); local c={r=r,e=e,online=true}; clients[i]=c; return c
end
local A=client(1); local B=client(2); local C=client(3); C.online=false
local a,b,c=A.r,B.r,C.r
assert(a.me=='alfa smith' and b.me=='bravo jones' and a.member('Bravo Jones-').rank==2)
assert(a.guild==b.guild and a.officer(a.me) and not b.officer(b.me))
assert(not b.mutate('roster','invalid','',{title='X',tanks=1,heals=1,dps=1}))
local rid=a.newID(); assert(a.mutate('roster',rid,'',{title='Roster 1',tanks=2,heals=5,dps=13})); assert(a.mutate('member',rid,b.me,{role='DPS',slot='Titulaire'})); run()
assert(b.get('roster',rid).v.title=='Roster 1'); assert(b.get('member',rid,b.me).v.slot=='Titulaire'); assert(a.state.acked[a.key('roster',rid,'')]==1)
local eid=a.newID(); local ev={title='Hyjal épreuve',when='2026-12-20 20:30',finish='23:30',roster=rid,tanks=2,heals=5,dps=13,req=string.rep('Potion % | ',35),cancelled='0'}
assert(a.mutate('event',eid,'',ev)); run(); assert(b.get('event',eid).v.req==ev.req)
assert(b.mutate('rsvp',eid,b.me,{status='Disponible',role='DPS',eventRev=1})); run(); assert(a.get('rsvp',eid,b.me).v.status=='Disponible')
assert(not b.mutate('rsvp',eid,a.me,{status='Disponible',role='DPS',eventRev=1})); assert(a.mutate('select',eid,b.me,{slot='Bench',role='DPS',eventRev=1})); run(); assert(b.get('select',eid,b.me).v.slot=='Bench')
assert(a.publish(a.get('event',eid))); assert(adds==1); assert(not a.publish(a.get('event',eid))); assert(a.calendarStatus(a.get('event',eid)):match('Publié')); assert(a.nativeResponses(a.get('event',eid))[b.me]=='SignedUp')
-- Offline changes and relay: author A leaves, B relays to C.
A.online=false; C.online=true; advance(100); c.requestSync(); run(); assert(c.get('event',eid).v.title==ev.title); assert(c.get('rsvp',eid,b.me).v.status=='Disponible'); assert(c.get('select',eid,b.me).v.slot=='Bench')
A.online=true; B.online=false; C.online=false; advance(100); ev.when='2026-12-21 20:30'; assert(a.mutate('event',eid,'',ev)); run(); assert(a.fresh(a.get('rsvp',eid,b.me),a.get('event',eid)):match('modifié')); assert(a.calendarStatus(a.get('event',eid))=='Calendrier à corriger'); assert(not a.publish(a.get('event',eid)))
-- A reconnects and resends unacked revision; no old snapshot rollback.
B.online=true; advance(100); a.requestSync(); b.requestSync(); run(); assert(b.get('event',eid).rev==2); local old=a.copy(b.get('event',eid)); old.rev=1; assert(not b.apply(old,'alfa smith'))
-- cancel tombstone revision survives relay/reload
 ev.cancelled='1'; assert(a.mutate('event',eid,'',ev)); run(); assert(b.get('event',eid).v.cancelled=='1'); assert(not b.apply(old,a.me))
 local saved=B.e.RaidRosterDB; B=client(2,saved); b=B.r; assert(b.get('event',eid).v.cancelled=='1'); assert(b.get('rsvp',eid,b.me).v.status=='Disponible')
-- invalid dates, schema, malformed chunks, no phantom data
 assert(not a.dateOK('2026-02-29 20:30')); assert(a.dateOK('2028-02-29 20:30')); assert(not a.dateOK('2026-12-20 25:30')); assert(not a.decode('x|z')); assert(not a.decode(string.rep('x',3100)))
 local n=a.sync.rejected; a.receive('RaidRoster1','1|wrong|D|1-ffff|1|1|garbage','GUILD','Bravo Jones-'); assert(a.sync.rejected==n+1)
 advance(73*3600); assert(b.fresh(b.get('rsvp',eid,b.me),b.get('event',eid)):match('revalider')); assert(a.age(nil)=='Inconnue')
 print('PASS: identity, permissions, roster, long fragmented event, RSVP, bench, native calendar, duplicate protection, offline relay, stale revision, cancellation, reload, malformed messages; packets='..packets)
-- Mock frame API smoke test (not a visual rendering or client test).
local function frame(parent)
 local o={parent=parent,visible=true,scripts={},value='',level=1}
 local mt={__index=function(t,k)
   if k=='CreateFontString' or k=='CreateTexture' then return function(self) return frame(self) end end
   if k=='SetScript' then return function(self,event,fn) self.scripts[event]=fn end end
   if k=='SetText' then return function(self,v) self.value=v; if self.scripts.OnTextChanged then self.scripts.OnTextChanged(self) end end end
   if k=='GetText' then return function(self)return self.value end end
   if k=='SetShown' then return function(self,v) self.visible=v end end
   if k=='Show' then return function(self)self.visible=true end end
   if k=='Hide' then return function(self)self.visible=false end end
   if k=='IsShown' then return function(self)return self.visible end end
   if k=='GetFrameLevel' then return function(self)return self.level end end
   if k=='GetVerticalScroll' or k=='GetVerticalScrollRange' then return function()return 0 end end
   if k=='PortraitContainer' or k=='portrait' or k=='Inset' or k=='RaidRosterLauncher' then return nil end
   return function()end
 end}
 return setmetatable(o,mt)
end
A.e.CreateFrame=function(_,_,parent) return frame(parent) end; A.e.UIParent=frame(); A.e.CommunitiesFrame=frame(); A.e.UISpecialFrames={}; A.e.tinsert=table.insert
assert(loadfile(path..'UI.lua','t',A.e))('RaidRoster',a)
a.open(); run(); assert(a.ui.frame:IsShown()); assert(a.ui.left.n>=1); a.open('Rosters'); run(); assert(a.ui.right.n>=1); a.open('Diagnostic'); run(); assert(a.ui.right.n>=1); a.attachGuild(); assert(A.e.CommunitiesFrame.RaidRosterLauncher); print('PASS: UI frame construction, raid/roster/diagnostic views, guild launcher (mock UI).')
