local _,R=...
local U={page='Raids',selected={},role='DPS'}; R.ui=U
local function text(p,s,x,y,w,font) local f=p:CreateFontString(nil,'OVERLAY',font or 'GameFontNormal'); f:SetPoint('TOPLEFT',p,'TOPLEFT',x,y); if w then f:SetWidth(w); f:SetJustifyH('LEFT') end f:SetText(s or ''); return f end
local function button(p,s,w,h,fn) local b=CreateFrame('Button',nil,p,'UIPanelButtonTemplate'); b:SetSize(w,h or 24); b:SetText(s); b:SetScript('OnClick',fn); return b end
local function place(b,p,x,y) b:ClearAllPoints(); b:SetPoint('TOPLEFT',p,'TOPLEFT',x,y); return b end
local function esc(s) return tostring(s or ''):gsub('|','||') end
local function cycle(t,v) for i,x in ipairs(t) do if x==v then return t[i%#t+1] end end return t[1] end
local function note(s) U.message=s or ''; if U.msg then U.msg:SetText(esc(U.message)) end end
local function result(r,why) if not r then note(why or 'Action refusée') else note('Enregistré localement · vérifier la synchronisation'); R.changed() end end
local function rowList(parent,x,y,w,h)
 local scroll=CreateFrame('ScrollFrame',nil,parent,'UIPanelScrollFrameTemplate'); scroll:SetPoint('TOPLEFT',parent,'TOPLEFT',x,y); scroll:SetSize(w-22,h)
 local content=CreateFrame('Frame',nil,scroll); content:SetSize(w-24,1); scroll:SetScrollChild(content)
 local L={scroll=scroll,content=content,rows={},w=w-24,n=0}
 function L:clear() self.n=0; for _,r in ipairs(self.rows) do r:Hide() end end
 function L:add(a,b,actions,color)
  self.n=self.n+1; local i=self.n; local r=self.rows[i]
  if not r then
   r=CreateFrame('Frame',nil,self.content); r:SetSize(self.w,43); r:SetPoint('TOPLEFT',self.content,'TOPLEFT',0,-(i-1)*45); local bg=r:CreateTexture(nil,'BACKGROUND'); bg:SetAllPoints(); bg:SetColorTexture(.15,.12,.08,i%2==0 and .65 or .35)
   r.a=text(r,'',6,-4,self.w-12,'GameFontNormal'); r.b=text(r,'',6,-23,self.w-12,'GameFontHighlightSmall'); r.buttons={}; self.rows[i]=r
  end
  local right=self.w-5; for _,b0 in ipairs(r.buttons) do b0:Hide() end
  for j=#(actions or {}),1,-1 do local ac=actions[j]; local b0=r.buttons[j] or button(r,'',80,22); r.buttons[j]=b0; b0:SetSize(ac[2] or 80,22); b0:SetText(ac[1]); b0:ClearAllPoints(); b0:SetPoint('RIGHT',r,'LEFT',right,0); b0:SetScript('OnClick',ac[3]); b0:SetEnabled(ac[4]~=false); b0:Show(); right=right-(ac[2] or 80)-3 end
  r.a:SetWidth(math.max(20,right-9)); r.b:SetWidth(math.max(20,right-9)); r.a:SetText(esc(a)); r.b:SetText(esc(b)); if color then r.a:SetTextColor(color.r,color.g,color.b) else r.a:SetTextColor(1,.82,.4) end r:Show(); self.content:SetHeight(math.max(1,self.n*45)); return r
 end
 function L:finish() self.content:SetHeight(math.max(1,self.n*45)); if self.scroll:GetVerticalScroll()>self.scroll:GetVerticalScrollRange() then self.scroll:SetVerticalScroll(self.scroll:GetVerticalScrollRange()) end end
 return L
end
local function form(title,fields,onSave)
 if U.form then U.form:Hide() end
 local p=CreateFrame('Frame',nil,U.frame,'BackdropTemplate'); U.form=p; p:SetFrameStrata('DIALOG'); p:SetFrameLevel(U.frame:GetFrameLevel()+30); p:SetSize(520,115+#fields*42); p:SetPoint('CENTER'); p:SetBackdrop({bgFile='Interface\\DialogFrame\\UI-DialogBox-Background',edgeFile='Interface\\DialogFrame\\UI-DialogBox-Border',edgeSize=24,insets={left=5,right=5,top=5,bottom=5}}); p:EnableMouse(true)
 text(p,title,20,-16,475,'GameFontNormalLarge'); local inputs={}
 for i,f in ipairs(fields) do local y=-48-(i-1)*42; text(p,f[1],20,y,190,'GameFontHighlight'); local e=CreateFrame('EditBox',nil,p,'InputBoxTemplate'); e:SetSize(280,24); e:SetPoint('TOPLEFT',p,'TOPLEFT',212,y+3); e:SetAutoFocus(false); e:SetMaxLetters(f[3] or 75); e:SetText(tostring(f[2] or '')); e:SetScript('OnEscapePressed',function(self) self:ClearFocus() end); inputs[i]=e end
 local err=text(p,'',20,-50-#fields*42,480,'GameFontHighlightSmall'); err:SetTextColor(1,.4,.35)
 place(button(p,'Enregistrer',125,24,function() local values={} for i,e in ipairs(inputs) do values[i]=R.trim(e:GetText()); e:ClearFocus() end local ok,why=onSave(values); if ok then p:Hide(); U.form=nil; R.changed() else err:SetText(esc(why or 'Données invalides')) end end),p,236,-78-#fields*42)
 place(button(p,'Annuler',100,24,function() p:Hide(); U.form=nil; R.changed() end),p,370,-78-#fields*42)
end
local function counts(a,i) return tonumber(a[i]),tonumber(a[i+1]),tonumber(a[i+2]) end
local function rosterForm(old)
 local v=old and old.v or {title='Roster '..(#R.list('roster')+1),tanks=2,heals=5,dps=13}
 form(old and 'Modifier le roster' or 'Nouveau roster',{{'Nom',v.title},{'Tanks',v.tanks,2},{'Healers',v.heals,2},{'DPS',v.dps,2}},function(a)
 local t,h,d=counts(a,2); local id=old and old.id or R.newID(); local r,why=R.mutate('roster',id,'',{title=a[1],tanks=t,heals=h,dps=d}); if r then U.selected.Rosters=id; result(r); return true end return false,why end)
end
local function eventForm(old,roster)
 local v=old and old.v or {title='',when=R.today()..' 20:30',finish='23:30',tanks=roster and roster.v.tanks or 2,heals=roster and roster.v.heals or 5,dps=roster and roster.v.dps or 13,req='',roster=roster and roster.id or '',cancelled='0'}
 form(old and 'Modifier le raid (heure serveur)' or 'Nouveau raid (heure serveur)',{{'Nom du raid',v.title},{'Date AAAA-MM-JJ HH:MM',v.when,16},{'Fin HH:MM',v.finish,5},{'Tanks',v.tanks,2},{'Healers',v.heals,2},{'DPS',v.dps,2},{'Compos obligatoires',v.req,600}},function(a)
 local t,h,d=counts(a,4); local id=old and old.id or R.newID(); local value={title=a[1],when=a[2],finish=a[3],tanks=t,heals=h,dps=d,req=a[7],roster=v.roster,cancelled=v.cancelled}; local r,why=R.mutate('event',id,'',value); if r then if not old and v.roster~='' then for _,m in ipairs(R.list('member',v.roster)) do if m.v.slot~='Retiré' then R.mutate('select',id,m.subject,{role=m.v.role,slot=m.v.slot,eventRev=r.rev}) end end end; U.page='Raids'; U.selected.Raids=id; U.nativeData=nil; U.search:SetText(''); result(r); return true end return false,why end)
end
local function action(s,w,fn,enabled) return {s,w,fn,enabled} end
local function selection(kind,id,subject,role,slot,event)
 local v={role=role,slot=slot}; if event then v.eventRev=event.rev end; result(R.mutate(kind,id,subject,v))
end
local function classColor(id) local m=R.member(id); return m and RAID_CLASS_COLORS and RAID_CLASS_COLORS[m.class] end
local function cap(v) return v.tanks+v.heals+v.dps end
local function owner(r) return r and R.officer(R.me) and r.owner==R.me end
local function labelRoster(id) local r=R.get('roster',id); return r and r.v.title or 'Raid ouvert' end
local function sortedMembers(set) local a={} for k in pairs(set) do a[#a+1]=k end table.sort(a,function(x,y) return R.display(x):lower()<R.display(y):lower() end); return a end
local function stateFor(r) if r.owner==R.me and R.state.acked[R.key(r.kind,r.id,r.subject)]~=r.rev then return ' · local' end return '' end
local function detail(s) U.detail:SetText(esc(s or '')) end
function R.render()
 if R.call(InCombatLockdown) or not U.frame or not U.frame:IsShown() or (U.form and U.form:IsShown()) then return end
 local L,D=U.left,U.right; L:clear(); D:clear(); U.new:Hide(); U.edit:Hide(); U.extra:Hide(); U.publish:Hide(); U.native:Hide(); U.search:Hide(); U.roleButton:Hide(); for _,b in ipairs(U.rsvp) do b:Hide() end; detail('')
 local S=R.sync; U.sync:SetText('Synchro'); U.footer:SetText(esc((R.guild and (R.display(R.me)..' · '..(R.officer(R.me) and 'Officier' or 'Membre')) or 'Aucune guilde')..'  |  Dernier échange : '..R.age(S.lastContact)..(S.lastContact and R.now()-S.lastContact>86400 and ' (à actualiser)' or '')..'  |  File : '..#S.queue));
 for _,b in ipairs(U.tabs) do b:SetEnabled(b.page~=U.page) end
 if not R.state then D:add('Aucune guilde disponible','Attends le chargement du roster natif.'); L:finish(); D:finish(); return end
 if U.page=='Rosters' then
  local records=R.list('roster'); if not U.selected.Rosters and records[1] then U.selected.Rosters=records[1].id end
  for _,r in ipairs(records) do L:add(r.v.title,(r.id==U.selected.Rosters and 'Sélectionné · ' or '')..cap(r.v)..' places'..stateFor(r),{action('Ouvrir',65,function() U.selected.Rosters=r.id; U.search:SetText(''); R.changed() end)}) end
  if R.officer(R.me) then U.new:SetText('+ Roster'); U.new:SetScript('OnClick',function() rosterForm() end); U.new:Show() end
  local r=R.get('roster',U.selected.Rosters or ''); if r then
   local isOwner=owner(r); local assigned={}; local n,b=0,0; for _,m in ipairs(R.list('member',r.id)) do if m.v.slot~='Retiré' then assigned[m.subject]=m; if m.v.slot=='Titulaire' then n=n+1 else b=b+1 end end end
   detail(r.v.title..'  ·  '..n..'/'..cap(r.v)..' titulaires · '..b..' bench\nCible : '..r.v.tanks..' Tank / '..r.v.heals..' Heal / '..r.v.dps..' DPS · Responsable : '..R.display(r.owner))
   if isOwner then U.edit:SetText('Modifier'); U.edit:SetScript('OnClick',function() rosterForm(r) end); U.edit:Show(); U.extra:SetText('+ Raid'); U.extra:SetScript('OnClick',function() eventForm(nil,r) end); U.extra:Show(); U.search:Show() end
   local filter=U.search:GetText():lower(); local set={}; for id in pairs(assigned) do set[id]=true end; if isOwner and filter~='' then for id in pairs(R.members) do if R.display(id):lower():find(filter,1,true) then set[id]=true end end end
   for _,id in ipairs(sortedMembers(set)) do if filter=='' or R.display(id):lower():find(filter,1,true) then local m=assigned[id]; local role=m and m.v.role or 'DPS'; local slot=m and m.v.slot or 'Retiré'; local acts={}
    if isOwner and R.member(id) then acts={action(role,53,function() selection('member',r.id,id,cycle(R.roles,role),slot=='Retiré' and 'Titulaire' or slot) end),action(slot=='Retiré' and 'Ajouter' or slot,82,function() selection('member',r.id,id,role,cycle({'Retiré','Titulaire','Bench'},slot)) end)} end
    D:add(R.display(id)..' · '..(m and role or 'Non membre'),(m and slot or 'Disponible pour ajout')..' · Vu : '..R.seenText(id),acts,classColor(id))
   end end
   if D.n==0 then D:add('Aucun membre affiché',isOwner and 'Recherche un membre de guilde pour l’ajouter.' or 'Le responsable doit ajouter les membres.') end
  end
 elseif U.page=='Raids' then
  local records=R.list('event'); local today=R.today(); if not U.selected.Raids then for _,r in ipairs(records) do if r.v.when:sub(1,10)>=today and r.v.cancelled=='0' then U.selected.Raids=r.id; break end end U.selected.Raids=U.selected.Raids or (records[1] and records[1].id) end
  for _,r in ipairs(records) do local n=0 for _,s in ipairs(R.list('select',r.id)) do if s.v.slot=='Titulaire' then n=n+1 end end L:add(r.v.title,(r.v.cancelled=='1' and 'Annulé · ' or '')..r.v.when..' · '..n..'/'..cap(r.v)..stateFor(r),{action('Ouvrir',65,function() U.selected.Raids=r.id; U.nativeData=nil; U.search:SetText(''); R.changed() end)}) end
  if R.officer(R.me) then U.new:SetText('+ Raid ouvert'); U.new:SetScript('OnClick',function() eventForm() end); U.new:Show() end
  local e=R.get('event',U.selected.Raids or ''); if e then local v=e.v; local isOwner=owner(e); local active=v.cancelled=='0'; local mine=R.get('rsvp',e.id,R.me); local mySel=R.get('select',e.id,R.me); local native=U.nativeData and U.nativeData.id==e.id and U.nativeData or nil
   detail(v.title..' · '..labelRoster(v.roster)..' · '..(active and R.calendarStatus(e) or 'ANNULÉ')..'\n'..v.when..'–'..v.finish..' (serveur) · '..cap(v)..' places · Ma réponse : '..(mine and mine.v.status or 'Sans réponse')..(mySel and ' / '..mySel.v.slot or '')..'\nCompos : '..(v.req~='' and v.req or 'Non définies'))
   if active then for i,b in ipairs(U.rsvp) do local status=R.statuses[i]; b:SetText(status); b:SetEnabled(true); b:SetScript('OnClick',function() result(R.mutate('rsvp',e.id,R.me,{status=status,role=U.role,eventRev=e.rev})) end); b:Show() end U.roleButton:SetText('Rôle : '..U.role); U.roleButton:SetScript('OnClick',function() U.role=cycle(R.roles,U.role); RaidRosterCharDB.role=U.role; R.changed() end); U.roleButton:Show() end
   if isOwner then U.edit:SetText('Modifier'); U.edit:SetScript('OnClick',function() eventForm(e) end); U.edit:Show(); U.extra:SetText(active and 'Annuler raid' or 'Rétablir'); U.extra:SetScript('OnClick',function() form(active and 'Annuler ce raid ?' or 'Rétablir ce raid ?',{{'Écrire OUI','',3}},function(a) if a[1]~='OUI' then return false,'Écrire OUI pour confirmer' end local nv=R.copy(v); nv.cancelled=active and '1' or '0'; local r,why=R.mutate('event',e.id,'',nv); if r then result(r); return true end return false,why end) end); U.extra:Show(); if active then U.publish:SetText('Publier calendrier'); U.publish:SetScript('OnClick',function() local ok,why=R.publish(e); note(why); R.changed() end); U.publish:Show() end end
   U.native:SetText('Lire réponses natives'); U.native:SetScript('OnClick',function() local data,why=R.nativeResponses(e); if data then U.nativeData={id=e.id,at=R.now(),data=data}; note('Réponses natives lues (locales, distinctes).') else note(why) end R.changed() end); U.native:Show()
   local members,rs,ss,rm={},{},{},{}; for _,r in ipairs(R.list('rsvp',e.id)) do rs[r.subject]=r; members[r.subject]=true end; for _,r in ipairs(R.list('select',e.id)) do ss[r.subject]=r; members[r.subject]=true end; if native then for id in pairs(native.data) do members[id]=true end end; members[R.me]=true
   if isOwner then U.search:Show(); local filter=U.search:GetText():lower(); if filter~='' then for id in pairs(R.members) do if R.display(id):lower():find(filter,1,true) then members[id]=true end end end end
   for _,id in ipairs(sortedMembers(members)) do local r,s,m=rs[id],ss[id],rm[id]; local role=s and s.v.role or r and r.v.role or m and m.v.role or 'DPS'; local slot=s and s.v.slot or 'En attente'; local acts={}; if isOwner and active and R.member(id) then acts={action(role,51,function() selection('select',e.id,id,cycle(R.roles,role),slot,e) end),action(slot,105,function() selection('select',e.id,id,role,cycle(R.selections,slot),e) end)} end
    local fresh=R.fresh(r,e); if not (R.member(id) and R.member(id).online) and (not R.lastSeen(id) or R.now()-R.lastSeen(id)>72*3600) then fresh=fresh..' · À contacter' end; local seen=R.seenText(id); local status=(r and r.v.status or 'Sans réponse')..' · '..slot; if r and r.owner==R.me and R.state.acked[R.key(r.kind,r.id,r.subject)]~=r.rev then status=status..' · local' end; if native and native.data[id] then status=status..' · Nat:'..native.data[id]..' ('..R.age(native.at)..')' end
    D:add(R.display(id)..' · '..status,'Vu : '..seen..' · '..fresh..(r and ' · réponse : '..R.age(r.at)..(r.via and r.via~=r.owner and ' (relayée)' or '') or '')..(s and s.v.eventRev~=e.rev and ' · sélection à revoir' or ''),acts,classColor(id))
   end
  end
 elseif U.page=='Diagnostic' then
  L:add('RaidRoster '..R.version,'Protocole 1 · Schéma 1'); L:add('Échanges réseau','Envoyés : '..S.sent..' · Reçus : '..S.received); L:add('Dernier contact / données',R.age(S.lastContact)..' / '..R.age(S.last)); L:add('Erreurs / rejets',S.errors..' / '..S.rejected..' · '..tostring(S.lastError or '—')); L:add('Enregistrement préfixe',tostring(S.registered)..' ('..tostring(S.registration)..')'); L:add('Identité',R.me or '?'); L:add('Guilde',R.guild or '?');
  for id,at in pairs(S.peers) do D:add(R.display(id),'Addon vu : '..R.age(at)) end
  for _,k in ipairs({'CreateGuildSignUpEvent','AddEvent','GetGuildEventInfo','EventGetInvite','OpenCalendar'}) do D:add('C_Calendar.'..k,type(C_Calendar and C_Calendar[k])=='function' and 'Disponible' or 'Absent') end
  local pending=0; for k,r in pairs(R.state.records) do if r.owner==R.me and R.state.acked[k]~=r.rev then pending=pending+1 end end D:add('Modifications non confirmées',tostring(pending)..' · conservées localement'); detail('Diagnostic : aucune écriture calendrier automatique.\nUn relais ne prouve pas l’identité de l’auteur ni la sauvegarde disque.')
 end
 L:finish(); D:finish()
end
function R.changed() if U.pending or not U.frame or not U.frame:IsShown() then return end U.pending=true; C_Timer.After(.15,function() U.pending=false; R.render() end) end
local function build()
 local f=CreateFrame('Frame','RaidRosterFrame',UIParent,'ButtonFrameTemplate'); U.frame=f; f:SetSize(940,680); f:SetPoint('CENTER'); f:SetMovable(true); f:EnableMouse(true); f:SetClampedToScreen(true); f:RegisterForDrag('LeftButton'); f:SetScript('OnDragStart',f.StartMoving); f:SetScript('OnDragStop',f.StopMovingOrSizing); f:SetFrameStrata('DIALOG'); if f.SetTitle then f:SetTitle('RaidRoster') elseif f.TitleText then f.TitleText:SetText('RaidRoster') end; if f.PortraitContainer then f.PortraitContainer:Hide() end; if f.portrait then f.portrait:Hide() end; if f.Inset then f.Inset:Hide() end
 f:Hide(); tinsert(UISpecialFrames,'RaidRosterFrame'); f:SetScript('OnHide',function() if U.form then U.form:Hide(); U.form=nil end end)
 U.tabs={}; for i,p in ipairs({'Raids','Rosters','Diagnostic'}) do local b=place(button(f,p,105,26,function() U.page=p; U.search:SetText(''); R.changed() end),f,20+(i-1)*110,-34); b.page=p; U.tabs[i]=b end
 U.calendar=place(button(f,'Calendrier WoW',136,26,function() if type(ToggleCalendar)=='function' then R.call(ToggleCalendar) else R.call(C_Calendar and C_Calendar.OpenCalendar); note('Ouvre le calendrier via la minimap.') end end),f,680,-34)
 U.sync=place(button(f,'Synchro',95,26,function() R.requestSync(); note('Synchronisation demandée (si des pairs sont connectés).') end),f,822,-34)
 U.new=place(button(f,'+ Raid',150,25),f,20,-67); U.edit=place(button(f,'Modifier',96,25),f,358,-67); U.extra=place(button(f,'+ Raid',105,25),f,458,-67); U.publish=place(button(f,'Publier calendrier',155,25),f,567,-67); U.native=place(button(f,'Lire réponses natives',171,25),f,732,-67)
 U.detail=text(f,'',358,-99,545,'GameFontHighlight'); U.detail:SetHeight(76); U.detail:SetJustifyV('TOP'); U.detail:SetWordWrap(true)
 U.search=CreateFrame('EditBox',nil,f,'InputBoxTemplate'); U.search:SetSize(180,23); U.search:SetPoint('TOPLEFT',f,'TOPLEFT',718,-181); U.search:SetAutoFocus(false); U.search.placeholder=U.search:CreateFontString(nil,'OVERLAY','GameFontDisableSmall'); U.search.placeholder:SetPoint('LEFT',8,0); U.search.placeholder:SetText('Chercher un membre'); U.search:SetScript('OnTextChanged',function(self) self.placeholder:SetShown(self:GetText()==''); R.changed() end); U.search:SetScript('OnEscapePressed',function(self) self:ClearFocus() end); U.search:SetScript('OnEnterPressed',function(self) self:ClearFocus() end); U.search:SetScript('OnEditFocusGained',function() note('Recherche d’un membre de guilde par nom.') end)
 U.rsvp={}; for i,s in ipairs(R.statuses) do U.rsvp[i]=place(button(f,s,102,24),f,358+(i-1)*105,-210) end; U.roleButton=place(button(f,'Rôle : DPS',110,24),f,677,-210)
 U.left=rowList(f,20,-100,320,518); U.right=rowList(f,358,-242,560,376)
 U.msg=text(f,'',20,-627,897,'GameFontHighlightSmall'); U.footer=text(f,'',20,-649,897,'GameFontDisableSmall'); U.footer:SetTextColor(.8,.8,.8)
 if RaidRosterCharDB and R.one(RaidRosterCharDB.role,R.roles) then U.role=RaidRosterCharDB.role end
end
function R.open(page) if not U.frame then build() end; if page then U.page=page end; if not U.frame:IsShown() then U.frame:Show() end; R.guildRefresh(); R.requestSync(); R.render() end
function R.toggle() if U.frame and U.frame:IsShown() then U.frame:Hide() else R.open() end end
function R.attachGuild()
 if R.call(InCombatLockdown) then return end
 for _,name in ipairs({'CommunitiesFrame','GuildFrame'}) do local p=_G[name]; if p and not p.RaidRosterLauncher then local ok=pcall(function() local b=button(p,'Raids',76,22,function() R.toggle() end); b:SetPoint('TOPRIGHT',p,'TOPRIGHT',-34,-4); b:SetFrameLevel(p:GetFrameLevel()+8); p.RaidRosterLauncher=b end); if not ok then R.guildButtonError=true end end end
end
