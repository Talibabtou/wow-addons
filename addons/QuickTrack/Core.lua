local Q=C_QuestLog
local buttons=setmetatable({}, {__mode='k'})
local tracker
local function tracked(id)
 if not tracker and QuestieLoader then local ok,t=pcall(function() return QuestieLoader:ImportModule('QuestieTracker') end); if ok then tracker=t end end
 if tracker and tracker.IsTrackedByQuestie then
  local ok,value=pcall(tracker.IsTrackedByQuestie,id)
  if ok and value~=nil then return not not value end
 end
 return Q.GetQuestWatchType(id)~=nil
end
local function groups()
 local all, zones, current={}, {}, nil
 for i=1,Q.GetNumQuestLogEntries() do
  local v=Q.GetInfo(i)
  if v then
   if v.isHeader then current={}; zones[v.title]=current; zones[i]=current
   elseif v.questID and v.questID>0 and not v.isHidden then
    all[#all+1]=v.questID; if current then current[#current+1]=v.questID end
   end
  end
 end
 return all,zones
end
local function complete(ids)
 if #ids==0 then return false end
 for _,id in ipairs(ids) do if not tracked(id) then return false end end
 return true
end
local function apply(ids,remove)
 for _,id in ipairs(ids) do
  if remove then Q.RemoveQuestWatch(id) elseif not tracked(id) then Q.AddQuestWatch(id) end
 end
end
local function anyTracked(ids)
 for _,id in ipairs(ids) do if tracked(id) then return true end end
 return false
end
local function symbol(b,minus,r,g,blue)
 b.horizontal:SetColorTexture(r,g,blue,1)
 b.vertical:SetColorTexture(r,g,blue,1)
 b.vertical:SetShown(not minus)
 b.verticalShadow:SetShown(not minus)
end
local function updateButton(b,remove,scope)
 if remove then symbol(b,true,1,.28,.28) else symbol(b,false,.35,1,.35) end
end
local function button(parent,isFold)
 local b=CreateFrame('Button',nil,parent); b:SetSize(20,20); b:SetFrameLevel(parent:GetFrameLevel()+5)
 -- Equal, centered strokes avoid font glyph baseline and bearing differences.
 local function stroke(w,h)
  local shadow=b:CreateTexture(nil,'BACKGROUND'); shadow:SetSize(w+2,h+2); shadow:SetPoint('CENTER',b,'CENTER',0,0); shadow:SetColorTexture(0,0,0,.9)
  local t=b:CreateTexture(nil,'ARTWORK'); t:SetSize(w,h); t:SetPoint('CENTER',b,'CENTER',0,0)
  return t,shadow
 end
 b.horizontal=stroke(12,3)
 b.vertical,b.verticalShadow=stroke(3,12)
 return b
end
local global, fold, root, layoutSearch
local function allFolded()
 local count=0
 for i=1,Q.GetNumQuestLogEntries() do
  local v=Q.GetInfo(i)
  if v and v.isHeader then
   count=count+1
   if not v.isCollapsed then return false end
  end
 end
 return count>0
end
local function toggleFold()
 local expand=allFolded()
 local fn=expand and (Q.ExpandQuestHeader or ExpandQuestHeader) or (Q.CollapseQuestHeader or CollapseQuestHeader)
 if not fn then print('QuickTrack: quest header API unavailable'); return end
 -- Work backwards because collapsing headers can change log indices.
 for i=Q.GetNumQuestLogEntries(),1,-1 do
  local v=Q.GetInfo(i)
  if v and v.isHeader and (not not v.isCollapsed)==expand then
   local ok,err=pcall(fn,i)
   if not ok then print('QuickTrack: '..tostring(err)); return end
  end
 end
end
local function refresh()
 if not Q or not Q.GetInfo then return end
 local candidates={QuestMapFrame and QuestMapFrame.QuestsFrame, QuestLogFrame, ClassicQuestLog}
 local panel
 for _,p in pairs(candidates) do if p:IsVisible() then panel=p; break end end
 if not panel then if global then global:Hide() end; if fold then fold:Hide() end; for _,b in pairs(buttons) do b:Hide() end; return end
 local all,zones=groups()
 if root~=panel then
  if global then global:Hide() end; if fold then fold:Hide() end
  root=panel; layoutSearch=nil; global=button(panel); fold=button(panel)
  global:SetSize(18,18); fold:SetSize(18,18)
  global:SetScript('OnClick',function() local ids=groups(); apply(ids,anyTracked(ids)) end)
  fold:SetScript('OnClick',toggleFold)
 end
 -- Overlay controls inside the native search field; never change its anchors or width.
 local search=panel.SearchBox or panel.searchBox or panel.Search or _G.QuestLogSearchBox or (QuestMapFrame and QuestMapFrame.SearchBox)
 local top=panel:GetTop()
 if not search or not search.GetObjectType or not search:IsObjectType('EditBox') then
  local function findSearch(f,depth)
   if depth>7 or not f:IsVisible() then return end
   if f:IsObjectType('EditBox') then
    local _,cy=f:GetCenter()
    if cy and top and top-cy>=-5 and top-cy<=40 then return f end
   end
   for _,child in ipairs({f:GetChildren()}) do local found=findSearch(child,depth+1); if found then return found end end
  end
  search=findSearch(panel,0)
 end
 if search and search:IsVisible() then
  if layoutSearch~=search then
   global:ClearAllPoints(); fold:ClearAllPoints()
   fold:SetPoint('RIGHT',search,'RIGHT',-5,0)
   global:SetPoint('RIGHT',fold,'LEFT',-1,0)
   global:SetFrameLevel(search:GetFrameLevel()+5)
   fold:SetFrameLevel(search:GetFrameLevel()+5)
   layoutSearch=search
  end
  -- Keep the typed text clear of the overlay without changing the frame geometry.
  if search.GetTextInsets and search.SetTextInsets then
   local l,r,t,b=search:GetTextInsets()
   if r<43 then search:SetTextInsets(l,43,t,b) end
  end
 end
 updateButton(global,anyTracked(all),'All quests'); global:SetShown(search and search:IsVisible() or false)
 local collapsed=allFolded()
 symbol(fold,not collapsed,1,.82,0)
 fold:SetShown(search and search:IsVisible() or false)
 local seen={}
 local function inspect(f,depth)
  if depth>8 or not f:IsVisible() then return end
  if f==global or f==fold then return end
  local data=f.GetElementData and f:GetElementData() or nil
  local idx=f.questLogIndex or f.logIndex or (type(data)=='table' and (data.questLogIndex or data.logIndex or data.index))
  local info=type(idx)=='number' and Q.GetInfo(idx) or nil
  local ids=info and info.isHeader and zones[idx] or nil
  if not ids then
   local label=f.Text or f.text or f.Title or f.title or f.HeaderText
   local title=type(label)=='string' and label or (label and label.GetText and label:GetText()) or (f.GetText and f:GetText())
   if title and zones[title] then ids=zones[title] end
  end
  if ids and #ids>0 and f:GetWidth()>100 and f:GetHeight()<60 then
   local b=buttons[f]; if not b then b=button(f); buttons[f]=b; b:SetPoint('RIGHT',f,'RIGHT',-28,0) end
   seen[f]=true; updateButton(b,complete(ids),'Zone'); b:SetScript('OnClick',function() apply(ids,complete(ids)) end); b:Show(); return
  end
  for _,child in ipairs({f:GetChildren()}) do if child~=buttons[f] then inspect(child,depth+1) end end
 end
 inspect(panel,0)
 for f,b in pairs(buttons) do if not seen[f] then b:Hide() end end
end
local event=CreateFrame('Frame'); local elapsed=0
-- Lightweight polling while the log is visible handles recycled scroll rows.
event:SetScript('OnUpdate',function(_,dt) elapsed=elapsed+dt; if elapsed>=0.25 then elapsed=0; refresh() end end)
SLASH_QUICKTRACK1='/qqt'
SlashCmdList.QUICKTRACK=function(msg) if msg=='clear' then local ids=groups(); apply(ids,true) else print('QuickTrack: /qqt clear — untrack all quests') end end
