local _, R = ...
R.version = '0.1.0'
R.schema = 1
R.roles = { 'DPS', 'Tank', 'Heal' }
R.statuses = { 'Disponible', 'Incertain', 'Indisponible' }
R.selections = { 'Titulaire', 'Bench', 'Non sélectionné', 'En attente' }
function R.secret(v) return type(issecretvalue)=='function' and issecretvalue(v) end
local function clean(v) if not R.secret(v) then return v end end
function R.call(fn, ...) if type(fn) ~= 'function' then return nil end local ok,a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p = pcall(fn,...) if ok then return clean(a),clean(b),clean(c),clean(d),clean(e),clean(f),clean(g),clean(h),clean(i),clean(j),clean(k),clean(l),clean(m),clean(n),clean(o),clean(p) end end
function R.now() return R.call(GetServerTime) or time() end
function R.trim(s) return (tostring(s or ''):gsub('^%s+',''):gsub('%s+$','')) end
function R.text(s,max) return type(s)=='string' and #s<=max and not s:find('[%z\1-\31\127]') end
function R.int(n,lo,hi) return type(n)=='number' and n==math.floor(n) and n>=lo and n<=hi end
function R.one(s,t) for _,v in ipairs(t) do if s==v then return true end end return false end
function R.copy(x) if type(x)~='table' then return x end local o={} for k,v in pairs(x) do o[k]=R.copy(v) end return o end
function R.hash(s) local h=5381 for i=1,#s do h=(h*33+s:byte(i))%2147483647 end return string.format('%08x',h) end
function R.name(s) if type(s)~='string' then return nil end s=R.trim(s); if s=='' then return nil end s=s:gsub('%-.*$',''):gsub('%s+',' '); return s:lower() end
function R.member(s) return R.members and R.members[R.name(s)] end
function R.display(s) local m=R.member(s); return m and m.name or (s or '?'):gsub('%-.*$','') end
function R.officer(s) local m=R.member(s); return m and type(m.rank)=='number' and m.rank<=1 or false end
function R.guildRefresh()
  if R.call(InCombatLockdown) then return end
  local guild,_,rank,gRealm=R.call(GetGuildInfo,'player'); local first,last=R.call(UnitFullName,'player'); R.realm=(R.call(GetNormalizedRealmName) or R.call(GetRealmName) or ''):gsub('%s','')
  local name=R.call(GetUnitName,'player',false) or (first and (first..((last and last~='') and ' '..last or '')))
  R.me=R.name(name); R.members={}
  if not guild or not R.me then R.guild=nil; R.state=nil; return end
  local key=(guild..'@'..((gRealm and gRealm~='' and gRealm or R.realm):gsub('%s',''))..':'..(R.call(UnitFactionGroup,'player') or '?')):lower()
  if R.guild~=key then R.guild=key; if R.resetSync then R.resetSync() end end
  local root=RaidRosterDB; if type(root)~='table' or root.schema~=1 then R.state=nil; return end
  root.guilds[key]=root.guilds[key] or {records={},seen={},acked={},calendar={},serial=0}; R.state=root.guilds[key]
  local count=R.call(GetNumGuildMembers) or 0
  for i=1,math.min(count,2000) do
    local n,_,ri,_,cl,_,_,_,online,_,class=R.call(GetGuildRosterInfo,i)
    local id=R.name(n)
    if id then R.members[id]={name=n,rank=ri,class=class or cl,online=online==true}; if online then R.state.seen[id]=R.now() else local y,mo,d,h=R.call(GetGuildRosterLastOnline,i); if type(y)=='number' and type(mo)=='number' and type(d)=='number' and type(h)=='number' and y+mo+d+h>0 then R.members[id].approxSeen=R.now()-((y*365+mo*30+d)*24+h)*3600 end end end
  end
  R.members[R.me]=R.members[R.me] or {name=name,rank=rank,class=select(2,R.call(UnitClass,'player')),online=true}
  R.state.seen[R.me]=R.now()
end
function R.dateOK(s)
  if type(s)~='string' then return end local y,m,d,h,mi=s:match('^(%d%d%d%d)%-(%d%d)%-(%d%d) (%d%d):(%d%d)$'); y,m,d,h,mi=tonumber(y),tonumber(m),tonumber(d),tonumber(h),tonumber(mi)
  if not y or not R.int(y,2025,2100) or not R.int(m,1,12) or not R.int(h,0,23) or not R.int(mi,0,59) then return end
  local days=({31,(y%4==0 and (y%100~=0 or y%400==0)) and 29 or 28,31,30,31,30,31,31,30,31,30,31})[m]; if not R.int(d,1,days) then return end return y,m,d,h,mi
end
function R.today() local d=R.call(C_DateAndTime and C_DateAndTime.GetCurrentCalendarTime); if d then return string.format('%04d-%02d-%02d',d.year,d.month,d.monthDay) end return date('%Y-%m-%d') end
function R.key(kind,id,subject) return kind..':'..id..':'..(subject or '') end
local fields={roster={'title','tanks','heals','dps'},member={'role','slot'},event={'title','when','finish','roster','tanks','heals','dps','req','cancelled'},rsvp={'status','role','eventRev'},select={'slot','role','eventRev'}}
R.fields=fields
function R.validate(r)
 if type(r)~='table' or not fields[r.kind] or not R.text(r.id,100) or not r.id:match('^[%w%-]+$') or not R.text(r.owner,120) or not R.text(r.subject,120) or not R.int(r.rev,1,1000000000) or not R.int(r.at,1,4102444800) or type(r.v)~='table' then return false end
 local v=r.v
 if r.kind=='roster' or r.kind=='event' then
  if r.subject~='' or not R.text(v.title,75) or R.trim(v.title)=='' or not R.int(v.tanks,0,40) or not R.int(v.heals,0,40) or not R.int(v.dps,0,40) or v.tanks+v.heals+v.dps<1 or v.tanks+v.heals+v.dps>40 then return false end
  if r.kind=='event' then return R.dateOK(v.when)~=nil and type(v.finish)=='string' and v.finish:match('^%d%d:%d%d$')~=nil and R.dateOK(v.when:sub(1,10)..' '..v.finish)~=nil and R.text(v.roster,100) and R.text(v.req,600) and (v.cancelled=='0' or v.cancelled=='1') end
  return true
 end
 if r.subject=='' or not R.one(v.role,R.roles) then return false end
 if r.kind=='rsvp' then return r.owner==r.subject and R.one(v.status,R.statuses) and R.int(v.eventRev,1,1000000000) end
 if r.kind=='member' then return R.one(v.slot,{'Titulaire','Bench','Retiré'}) end
 return R.one(v.slot,R.selections) and R.int(v.eventRev,1,1000000000)
end
function R.get(kind,id,subject) return R.state and R.state.records[R.key(kind,id,subject)] end
function R.list(kind,id) local out={} if R.state then for _,r in pairs(R.state.records) do if r.kind==kind and (not id or r.id==id) then out[#out+1]=r end end end table.sort(out,function(a,b) return (a.v.when or a.v.title or a.subject)..a.id < (b.v.when or b.v.title or b.subject)..b.id end); return out end
function R.authorized(r)
 if r.kind=='rsvp' then return R.member(r.owner)~=nil end
 if not R.officer(r.owner) then return false end
 if r.kind=='member' or r.kind=='select' then local parent=R.get(r.kind=='member' and 'roster' or 'event',r.id); return parent and parent.owner==r.owner end
 return true
end
function R.equal(a,b) if not a or a.owner~=b.owner or a.rev~=b.rev or a.at~=b.at then return false end for _,k in ipairs(fields[a.kind]) do if a.v[k]~=b.v[k] then return false end end return true end
function R.apply(r,via)
 if not R.state or not R.validate(r) or r.at>R.now()+300 then return false,'invalid' end
 if not R.authorized(r) then return false,'invalid/rights/parent' end
 local key=R.key(r.kind,r.id,r.subject); local old=R.state.records[key]
 if old then if old.owner~=r.owner then return false,'owner conflict' end if old.rev>r.rev then return false,'older' end if old.rev==r.rev then if R.equal(old,r) then return true,'duplicate' end return false,'revision conflict' end end
 local n=0 for _ in pairs(R.state.records) do n=n+1 end if not old and n>=5000 then return false,'store full' end
 r=R.copy(r); r.via=via; R.state.records[key]=r
 if R.changed then R.changed() end return true,'applied'
end
function R.mutate(kind,id,subject,v)
 if R.call(InCombatLockdown) then return nil,'Action suspendue en combat.' end
 if not R.state then return nil,'Guilde indisponible' end subject=subject or ''; local old=R.get(kind,id,subject); if old and old.owner~=R.me then return nil,'Seul le responsable peut modifier.' end
 local r={kind=kind,id=id,subject=subject,owner=R.me,rev=old and old.rev+1 or 1,at=R.now(),v=v}
 local ok,why=R.apply(r,R.me); if not ok then return nil,why end
 R.state.acked[R.key(kind,id,subject)]=nil; if R.broadcast then R.broadcast(r) end return r
end
function R.newID() R.state.serial=R.state.serial+1; return R.hash(R.guild..R.me)..'-'..R.now()..'-'..R.state.serial..'-'..math.random(100000,999999) end
function R.lastSeen(id) local m=R.member(id); local t=R.state.seen[id]; local approx=m and m.approxSeen; if approx and (not t or approx>t) then return approx,true end return t,false end
function R.seenText(id) local m=R.member(id); if m and m.online then return 'En ligne' end local t,approx=R.lastSeen(id); return (approx and '~ ' or '')..R.age(t) end
function R.fresh(r,event) if not r then return 'Sans réponse' end if r.v.eventRev~=event.rev then return 'À revalider (raid modifié)' end if R.now()-r.at>72*3600 then return 'À revalider (ancienne)' end return 'Réponse récente' end
function R.age(t) if not t then return 'Inconnue' end local n=math.max(0,R.now()-t); if n<60 then return '< 1 min' elseif n<3600 then return math.floor(n/60)..' min' elseif n<86400 then return math.floor(n/3600)..' h' end return math.floor(n/86400)..' j' end
