local now,queue,ev
function GetTime() return now end
function GetLocale() return "frFR" end
function InCombatLockdown() return false end
function GetCursorInfo() end
function IsAltKeyDown() return false end
function CreateFrame() return {RegisterEvent=function()end,SetScript=function(_,k,f) if k=="OnEvent" then ev=f end end} end
SlashCmdList={}
MerchantFrame={IsShown=function()return true end}
GameTooltip={IsOwned=function()return false end}
ContainerFrameCombinedBags={IsVisible=function()return true end,GetChildren=function()end,IsShown=MerchantFrame.IsShown}
C_Container={GetContainerNumSlots=function(b)return b==0 and 80 or 0 end,PickupContainerItem=function()error("pickup") end}
C_Timer={After=function(t,f) queue[#queue+1]={now+t,f} end}
local function run(t)
 while #queue>0 do
 table.sort(queue,function(a,b)return a[1]<b[1]end)
 if queue[1][1]>t then break end
 local r=table.remove(queue,1);now=r[1];r[2]()
 end
 now=t
end
local function read(dir)
 now=0;queue={};SmartSortDB=nil
 local h
 local ss={SmartSortTest=function(x) h=x end}
 local path=dir.."/SmartSort/"
 assert(loadfile(path.."Core.lua"))("SmartSort",ss)
 local file=io.open(path.."SmartSort.lua");local src=file:read("*a");file:close()
 scans=0;layout=0;uis=0
 src=src:gsub('local function snapshot%([^\n]+','%0 scans=scans+1'):gsub('local function rebuildVisibleSlots%(%)','%0 layout=layout+1'):gsub('refreshUI=function%(%)','%0 uis=uis+1')
 assert(load(src))("SmartSort",ss)
 h.init();SmartSortDB.smartSort.autoOpen=true
 local key={}
 local w={SetShown=function()end,IsVisible=function()return true end}
 local children={}
 for i=1,80 do
 local f={slot=i,IsVisible=w.IsVisible,GetCenter=function()return i*36,500 end,GetEffectiveScale=function()return 1 end}
 children[i]=f
 h.widgets[f]={lock=w,click=w,glow=w}
 end
 ss.SortBridge.buttonPos=function(f) if f.slot then return 0,f.slot end end
 ContainerFrameCombinedBags.GetChildren=function() return table.unpack(children) end
 h.sortButtons[key]={scope="bags",shade=w,indicator=w,overlay=w}
 local sold=0
 C_Container.GetContainerItemInfo=function(b,i)
 if b==0 and (i==1 or i>30+sold) then return {itemID=50000+i,hyperlink='|Hitem:'..(50000+i)..':0|h[x]|h',quality=0,stackCount=1} end end
 GetItemInfo=function()return 'x',nil,0,1,nil,nil,nil,1,'',nil,nil,15,0 end
 SmartSortDB.smartSort.locks['0:1']={key=assert(ss.SortBridge.key(C_Container.GetContainerItemInfo(0,1).hyperlink)),id=50001}
 ev(nil,'MERCHANT_SHOW');run(2)
 print(dir,'open',scans,layout,uis,h.states.bags)
 scans=0;layout=0;uis=0
 for i=1,50 do
 run(2+i*.4);sold=i;ev(nil,'ITEM_LOCK_CHANGED');ev(nil,'BAG_UPDATE');ev(nil,'MERCHANT_UPDATE');ev(nil,'BAG_UPDATE_DELAYED')
 end
 run(25)
 print(dir,'sales',scans,layout,uis,h.states.bags)
 assert(scans==1 and layout==0, "inventory planning regression")
 assert(h.states.bags=='sorted')
 assert(SmartSortDB.smartSort.locks['0:1']); assert(h.widgets[children[1]].pinned); return h
end
read('addons')
