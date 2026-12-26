local _,R=...
local f=CreateFrame('Frame'); local ready=false; local pending=false
local function guildRequest() if not R.call(InCombatLockdown) then R.call(C_GuildInfo and C_GuildInfo.GuildRoster); R.guildRefresh() end end
local function refresh() if pending then return end pending=true; C_Timer.After(.5,function() pending=false; if ready then local before=R.members or {}; R.guildRefresh(); R.attachGuild(); R.changed(); if R.state and (not R.sync.requestAt or R.now()-R.sync.requestAt>=60) then for id,m in pairs(R.members or {}) do if id~=R.me and m.online and not (before[id] and before[id].online) then R.requestSync(); break end end end end end) end
local function init()
 if ready then return end; ready=true
 if RaidRosterDB==nil then RaidRosterDB={schema=1,guilds={}} end
 if type(RaidRosterDB)=='table' and RaidRosterDB.schema==1 then RaidRosterDB.guilds=RaidRosterDB.guilds or {} end
 RaidRosterCharDB=RaidRosterCharDB or {}; R.initSync(); guildRequest(); R.attachGuild(); if type(ToggleGuildFrame)=='function' and type(hooksecurefunc)=='function' then pcall(hooksecurefunc,'ToggleGuildFrame',function() C_Timer.After(0,R.attachGuild) end) end; C_Timer.After(3,function() guildRequest(); R.requestSync() end); C_Timer.After(12,function() R.guildRefresh(); R.requestSync() end)
 SLASH_RAIDROSTER1='/rr'; SLASH_RAIDROSTER2='/raidroster'; SlashCmdList.RAIDROSTER=function(msg) msg=R.trim(msg):lower(); if msg=='diag' then R.open('Diagnostic') elseif msg=='sync' then R.requestSync(); R.open('Diagnostic') else R.toggle() end end
end
f:SetScript('OnEvent',function(_,event,...)
 if event=='PLAYER_LOGIN' then init() elseif not ready then return
 elseif event=='CHAT_MSG_ADDON' then R.receive(...)
 elseif event=='PLAYER_REGEN_ENABLED' then R.pump(); refresh(); if R.sync.missed then R.sync.missed=false; C_Timer.After(2,function() R.requestSync() end) end
 elseif event=='ADDON_LOADED' then R.attachGuild(); C_Timer.After(0,R.attachGuild)
 elseif event=='PLAYER_GUILD_UPDATE' or event=='GUILD_ROSTER_UPDATE' or event=='PLAYER_ENTERING_WORLD' then local old=R.guild; refresh(); if event~='GUILD_ROSTER_UPDATE' then C_Timer.After(1,function() guildRequest(); R.requestSync() end) end
 else R.changed() end
end)
for _,e in ipairs({'PLAYER_LOGIN','ADDON_LOADED','PLAYER_GUILD_UPDATE','GUILD_ROSTER_UPDATE','PLAYER_ENTERING_WORLD','PLAYER_REGEN_ENABLED','CHAT_MSG_ADDON','CALENDAR_UPDATE_EVENT_LIST','CALENDAR_UPDATE_GUILD_EVENTS','CALENDAR_UPDATE_INVITE_LIST','CALENDAR_OPEN_EVENT','CALENDAR_CLOSE_EVENT','CALENDAR_ACTION_PENDING','CALENDAR_UPDATE_ERROR'}) do pcall(f.RegisterEvent,f,e) end
