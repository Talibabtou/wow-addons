local now,cash,used=0,0,{}
local function noop() end
local m={SetScript=function(f,k,v) f[k]=v end,IsShown=function(f)return f.show end,Show=function(f) f.show=true end, Hide=function(f) f.show=false;if rawget(f,'OnHide') then f:OnHide() end end,
GetLeft=function()return 300 end,GetFrameLevel=function()return 1 end,IsVisible=function()return true end,CreateFontString=function()return CreateFrame()end}
local frames={}
function CreateFrame(_,name,parent)
 local o=setmetatable({parent=parent},{__index=function(_,k)return m[k] or noop end})
 frames[#frames+1]=o
 if name then _G[name]=o end;return o
end
GetCursorInfo=noop;GetLocale=function()return 'frFR' end
InCombatLockdown=function()return false end
SlashCmdList={};UISpecialFrames={};Enum={BagIndex={ReagentBag=5}}
MerchantFrame={IsShown=function()return true end}
BagItemSearchBox=CreateFrame()
function GetTime()return now end
function GetMoney()return cash end
local wake
C_Timer={After=noop,NewTimer=function(t,cb)wake=cb;return {Cancel=function()wake=nil end} end}
local bags={}
local function item(b,s,id)
 bags[b..':'..s]={hyperlink='item:'..id,itemID=id,isBound=false,stackCount=2}
end
local function reset()
 bags={};item(0,1,25);item(0,2,35);item(0,3,36);item(0,4,5530);item(5,1,37);item(5,2,35);item(0,5,39);bags['0:5'].isBound=true
end
reset()
ItemLocation={CreateFromBagAndSlot=function(_,b,s)return b..':'..s end}
C_Item={GetItemGUID=function(l)return 'guid'..l end}
C_Container={GetContainerNumSlots=function(b)return 5 end,
 GetContainerItemInfo=function(b,s)return bags[b..':'..s]end,
 GetContainerItemID=function(b,s)local r=bags[b..':'..s];return r and r.itemID end,
 UseContainerItem=function(b,s)used[#used+1]=b..':'..s end}
local h
local ss={SmartSortTest=function(x) h=x end}
local function loadaddon(name,v)
 for line in io.lines('addons/'..name..'/'..name..'.toc') do
 if line:match('%.lua$') then assert(loadfile('addons/'..name..'/'..line))(name,v) end
 end
end
loadaddon('SmartSort',ss)
h.init()
local seller=frames[#frames]
local function event(e)seller:OnEvent(e) end
local locks=SmartSortDB.smartSort.locks
locks['0:2']={key='item:35'}
GearVaultDB={sets={Tank={alts={{link='item:36'}}}}}
GoodDealsSalePace={default={revision=2,delay=.16}}
event('PLAYER_LOGIN');assert(SmartSortSalePace.default.delay==.16 and SmartSortSalePace.default~=GoodDealsSalePace.default)
event('MERCHANT_SHOW')
local function preview()
 SlashCmdList.SMARTSORTSALE()
 local f=SmartSortSalePreview
 assert(f:IsShown() and SmartSortAPI.IsBusy() and SmartSortAPI.IsSelling())
 assert(not h.scopeAllowed('bags') and not h.scopeAllowed('bank'))
 assert(f.rows[1].row.id==25 and f.rows[2].row.id==37 and f.rows[2].row.reagent and not rawget(f.rows[3],'row'))
 return f
end
local f=preview()
assert(#used==0)
f.sell:OnClick()
assert(#used==1 and used[1]=='0:1')
now=.02;bags['0:1']=nil;wake();assert(#used==1)
cash=14;now=.04;event('PLAYER_MONEY');wake();assert(#used==1)
now=.1;wake();assert(#used==2 and used[2]=='5:1')
bags['5:1']=nil;cash=cash+14;now=.14;wake()
assert(not SmartSortAPI.IsBusy() and SmartSortSalePace.default.delay<.16)
reset();f=preview();locks['0:1']={key='item:25'};f.sell:OnClick();assert(#used==2 and not SmartSortAPI.IsBusy());locks['0:1']=nil
f=preview();f.rows[1]:OnClick();f.sell:OnClick();assert(used[3]=='5:1')
now=4;wake();assert(#used==3 and SmartSortSalePace.default.failed and not SmartSortAPI.IsBusy())
f=preview();f.sell:OnClick();event('MERCHANT_CLOSED');assert(not wake and not SmartSortAPI.IsBusy() and #used==4)
event('MERCHANT_SHOW');f=preview();event('PLAYER_REGEN_DISABLED');assert(not SmartSortAPI.IsBusy())
ss.SortBridge.sorting(true);SlashCmdList.SMARTSORTSALE();assert(not f:IsShown());ss.SortBridge.sorting(false)
print("PASS: protections, reagent bag, cadence, interruption and timeout")
