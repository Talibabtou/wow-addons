local _,R=...
local function api(k) return C_Calendar and C_Calendar[k] end
local function token(e) return ' [RR'..R.hash(e.id)..']' end
function R.calendarTitle(e)
 local s=e.v.title; local suffix=token(e); local max=62-#suffix
 if #s>max then local pos=max+1; while pos>1 and s:byte(pos)>=128 and s:byte(pos)<192 do pos=pos-1 end; s=s:sub(1,pos-1) end
 return s..suffix
end
function R.calendarFind(e)
 if R.call(InCombatLockdown) then return nil end
 local n=R.call(api('GetNumGuildEvents')); if type(n)~='number' then return nil end
 local found,duplicates; for i=1,math.min(n,1000) do local x=R.call(api('GetGuildEventInfo'),i); if x and type(x.title)=='string' and not R.secret(x.title) and x.title:sub(-#token(e))==token(e) then if found then duplicates=true end found=x end end
 return found,duplicates
end
function R.calendarStatus(e)
 local x,dupe=R.calendarFind(e); if dupe then return 'Doublon natif à vérifier' end
 if x then for _,k in ipairs({'year','month','monthDay','hour','minute'}) do if R.secret(x[k]) then return 'Calendrier non lisible' end end; local y,m,d,h,mi=R.dateOK(e.v.when); if e.v.cancelled=='1' or x.title~=R.calendarTitle(e) or x.year~=y or x.month~=m or x.monthDay~=d or x.hour~=h or x.minute~=mi then return 'Calendrier à corriger' end return 'Publié · vérifié localement' end
 local p=R.state.calendar[e.id]; if p then return 'Publication à vérifier (pas de relance auto)' end return 'Non vérifié / non publié'
end
function R.publish(e)
 if not e or e.owner~=R.me or not R.officer(R.me) or e.v.cancelled=='1' or R.call(InCombatLockdown) then return false,'Action indisponible' end
 local required={'CreateGuildSignUpEvent','EventSetTitle','EventSetDate','EventSetTime','EventSetDescription','AddEvent','CanAddEvent','IsEventOpen','IsActionPending','GetNumGuildEvents','GetGuildEventInfo'}
 for _,k in ipairs(required) do if type(api(k))~='function' then return false,'API manquante : '..k end end
 if R.calendarFind(e) then return false,'Événement déjà présent : modifier dans le calendrier natif.' end
 if R.state.calendar[e.id] then return false,'Tentative déjà enregistrée. Vérifier le calendrier avant toute nouvelle création.' end
 if R.call(api('IsEventOpen'))~=false or R.call(api('IsActionPending'))~=false then return false,'Ferme le détail du calendrier puis réessaie.' end
 if not R.call(api('CanAddEvent')) then return false,'Le calendrier refuse la création (droits ou chargement).' end
 local y,m,d,h,mi=R.dateOK(e.v.when)
 local ok,err=pcall(function()
  api('CreateGuildSignUpEvent')(); api('EventSetTitle')(R.calendarTitle(e)); api('EventSetDate')(m,d,y); api('EventSetTime')(h,mi)
  if api('EventSetType') and Enum and Enum.CalendarEventType and Enum.CalendarEventType.Raid then api('EventSetType')(Enum.CalendarEventType.Raid) end
  api('EventSetDescription')('RaidRoster | '..e.id..'\nFin : '..e.v.finish..' (heure serveur)\nConsommables : '..e.v.req)
  R.state.calendar[e.id]={attempt=R.now(),rev=e.rev}; api('AddEvent')()
 end)
 if not ok then return false,'Calendrier : '..tostring(err) end
 return true,'Demande envoyée. Vérifier dans le calendrier natif.'
end
function R.nativeResponses(e)
 local x=R.call(api('GetEventInfo')); if R.call(InCombatLockdown) or not x or R.secret(x.title) or type(x.title)~='string' or x.title:sub(-#token(e))~=token(e) then return nil,'Ouvre d’abord cet événement dans le calendrier natif.' end
 local n=R.call(api('GetNumInvites')); if type(n)~='number' then return nil,'Liste native indisponible.' end
 local out={}; local E=Enum and Enum.CalendarStatus or {}; local names={}; for k,v in pairs(E) do names[v]=k end
 for i=1,math.min(n,200) do local a=R.call(api('EventGetInvite'),i); if a and not R.secret(a.name) and not R.secret(a.inviteStatus) and a.name then out[R.name(a.name)]=names[a.inviteStatus] or tostring(a.inviteStatus or '?') end end
 return out
end
