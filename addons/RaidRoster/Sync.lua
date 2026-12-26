local _,R=...
local prefix='RaidRoster1'
local S={queue={},inbox={},peers={},seq=0,sent=0,received=0,rejected=0,errors=0}; R.sync=S
local function enc(x) return tostring(x):gsub('%%','%%25'):gsub('|','%%7C') end
local function dec(x) return (x:gsub('%%(%x%x)',function(h) return string.char(tonumber(h,16)) end)) end
local function split(s) local t={} for x in (s..'|'):gmatch('(.-)|') do t[#t+1]=dec(x) end return t end
function R.encode(r) local t={r.kind,r.id,r.subject,r.owner,r.rev,r.at}; for _,k in ipairs(R.fields[r.kind]) do t[#t+1]=r.v[k] end for i,x in ipairs(t) do t[i]=enc(x) end return table.concat(t,'|') end
function R.decode(s)
 if #s>3000 then return end local t=split(s); local f=R.fields[t[1]]; if not f or #t~=6+#f then return end
 local r={kind=t[1],id=t[2],subject=t[3],owner=t[4],rev=tonumber(t[5]),at=tonumber(t[6]),v={}}
 for i,k in ipairs(f) do local v=t[i+6]; r.v[k]=(k=='tanks' or k=='heals' or k=='dps' or k=='eventRev') and tonumber(v) or v end
 if R.validate(r) then return r end
end
function R.resetSync() S.queue={}; S.inbox={}; S.peers={}; S.last=nil; S.lastContact=nil; S.requestAt=nil; S.requested={}; S.replyAt={}; S.pending=false; S.guild=nil; S.deferred={}; S.registered=S.registered or false end
R.resetSync()
local function pump()
 S.pending=false
 if not R.guild or #S.queue==0 then return end
 if R.call(InCombatLockdown) then return end
 local q=S.queue[1]; if q.guild~=R.guild then table.remove(S.queue,1) else
  local f=C_ChatInfo and C_ChatInfo.SendAddonMessage; if not f then S.errors=S.errors+1; S.queue={}; return end
  local ok,res=pcall(f,prefix,q.msg,q.channel,q.target); local success=Enum and Enum.SendAddonMessageResult and Enum.SendAddonMessageResult.Success
  if ok and (res==nil or res==true or res==0 or (success~=nil and res==success)) then table.remove(S.queue,1); S.sent=S.sent+1
  else q.tries=(q.tries or 0)+1; S.errors=S.errors+1; S.lastError=tostring(res); if q.tries>=4 then table.remove(S.queue,1) end end
 end
 if #S.queue>0 then S.pending=true; C_Timer.After((q.tries or 0)>0 and 1 or .18,pump) end
end
function R.pump() if not S.pending and #S.queue>0 then S.pending=true; C_Timer.After(.05,pump) end end
local function packet(msg,target)
 if not R.guild or not S.registered or #S.queue>=12000 or #msg>240 then return false end
 S.queue[#S.queue+1]={msg=msg,channel=target and 'WHISPER' or 'GUILD',target=target and target:gsub('%-.*$','') or nil,guild=R.guild}; R.pump(); return true
end
local function send(kind,data,target)
 if not R.guild then return end
 local tag=R.hash(R.guild); S.seq=S.seq+1; local id=tostring(S.seq)..'-'..R.hash(data); local n=math.max(1,math.ceil(#data/165)); if n>20 or #S.queue+n>12000 then return end
 for i=1,n do packet(table.concat({'1',tag,kind,id,i,n,data:sub((i-1)*165+1,i*165)},'|'),target) end
end
function R.broadcast(r) send('D',R.encode(r)) end
local function sendAll(target)
 local all={}; for _,kind in ipairs({'roster','event','member','rsvp','select'}) do for _,r in ipairs(R.list(kind)) do all[#all+1]=r end end
 for _,r in ipairs(all) do send('D',R.encode(r),target) end
end
function R.requestSync()
 if not R.state or not S.registered then return end
 if S.requestAt and R.now()-S.requestAt<8 then return end S.requestAt=R.now(); S.requested={}
 send('H','hello'); for k,r in pairs(R.state.records) do if r.owner==R.me and R.state.acked[k]~=r.rev then R.broadcast(r) end end
 if R.changed then R.changed() end
end
local function ack(r,sender) if R.name(sender)==r.owner then send('A',R.encode(r),sender:gsub('%-.*$','')) end end
local function applyRecord(r,sender)
 local ok,why=R.apply(r,R.name(sender)); if ok then S.last=R.now(); ack(r,sender); return true end
 if why=='invalid/rights/parent' and (r.kind=='member' or r.kind=='select') and not R.get(r.kind=='member' and 'roster' or 'event',r.id) then if #S.deferred<500 then S.deferred[#S.deferred+1]={r=r,sender=sender} end; return end
 if why~='older' then S.rejected=S.rejected+1; S.lastError=why end
end
local function dispatch(kind,data,sender,channel)
 local who=R.name(sender); S.peers[who]=R.now(); S.lastContact=R.now(); R.state.seen[who]=R.now(); if kind=='H' then
  if not S.replyAt[who] or R.now()-S.replyAt[who]>=8 then S.replyAt[who]=R.now(); send('P','present',sender) end
 elseif kind=='P' then
  local count=0 for _ in pairs(S.requested) do count=count+1 end
  if S.requestAt and R.now()-S.requestAt<20 and count<3 and not S.requested[who] then S.requested[who]=true; send('Q','records',sender) end
 elseif kind=='Q' then
  local key='q:'..who; if not S.replyAt[key] or R.now()-S.replyAt[key]>=15 then S.replyAt[key]=R.now(); sendAll(sender) end
 elseif kind=='D' then
  local r=R.decode(data); if not r then S.rejected=S.rejected+1; return end
  if (channel=='GUILD' and who~=r.owner) or (channel=='WHISPER' and who~=r.owner and not S.requested[who]) then S.rejected=S.rejected+1; return end
  local applied=applyRecord(r,sender)
  if applied and (r.kind=='roster' or r.kind=='event') then local old=S.deferred; S.deferred={}; for _,x in ipairs(old) do applyRecord(x.r,x.sender) end end
 elseif kind=='A' then
  local r=R.decode(data); local current=r and R.get(r.kind,r.id,r.subject); if current and current.owner==R.me and R.equal(current,r) then R.state.acked[R.key(r.kind,r.id,r.subject)]=r.rev; S.last=R.now() end
 end
 if R.changed then R.changed() end
end
function R.receive(p,msg,channel,sender)
 if R.secret(p) or R.secret(msg) or R.secret(channel) or R.secret(sender) then return end
 if R.call(InCombatLockdown) then if p==prefix then S.missed=true end return end
 if p~=prefix or not R.state or (channel~='GUILD' and channel~='WHISPER') or not R.member(sender) or R.name(sender)==R.me or type(msg)~='string' or #msg>240 then return end
 local version,tag,kind,id,i,n,data=msg:match('^(%d+)|(%x+)|([HPQDA])|([%w%-]+)|(%d+)|(%d+)|(.*)$'); i,n=tonumber(i),tonumber(n)
 if version~='1' or tag~=R.hash(R.guild) or not R.int(n,1,20) or not R.int(i,1,n) then S.rejected=S.rejected+1; return end
 local k=R.name(sender)..':'..id..':'..kind; local count=0; for key,x in pairs(S.inbox) do if R.now()-x.at>90 then S.inbox[key]=nil else count=count+1 end end
 local x=S.inbox[k]; if not x then if count>=128 then return end x={n=n,at=R.now(),parts={},count=0}; S.inbox[k]=x end
 if x.n~=n then S.inbox[k]=nil; return end if not x.parts[i] then x.parts[i]=data; x.count=x.count+1 elseif x.parts[i]~=data then S.inbox[k]=nil; return end
 if x.count==n then S.inbox[k]=nil; local payload=table.concat(x.parts); if id:match('%-(%x+)$')~=R.hash(payload) then S.rejected=S.rejected+1; return end S.received=S.received+1; dispatch(kind,payload,sender,channel) end
end
function R.initSync() local fn=C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix; if fn then local ok,res=pcall(fn,prefix); local success=Enum and Enum.RegisterAddonMessagePrefixResult and Enum.RegisterAddonMessagePrefixResult.Success; S.registered=ok and (res==nil or res==true or res==0 or (success~=nil and res==success)); S.registration=tostring(res) end end
