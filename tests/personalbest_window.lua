local P={}
for _,file in ipairs({"Runs","Model","AllStars","Window"}) do
    SlashCmdList={}
    assert(loadfile("addons/PersonalBest/"..file..".lua"))("PersonalBest",P)
end
local all={}
local function nothing() end
local function obj(kind,name,parent)
    local self={scripts={},parent=parent,text="",visible=true}
    all[#all+1]=self
    function self:SetScript(k,v) self.scripts[k]=v end
    function self:SetText(v) self.text=v end
    function self:GetText() return self.text end
    function self:IsShown() return self.visible end
    function self:SetShown(x) self.visible=x end
    function self:Hide() self.visible=false end
    function self:Show() self.visible=true end
    function self:GetFrameLevel() return 3 end
    function self:CreateFontString() return obj("Font",nil,self) end
    function self:CreateTexture() return obj("Texture",nil,self) end
    function self:GetNormalTexture() return self end
    self.GetPushedTexture=self.GetNormalTexture
    self.GetHighlightTexture=self.GetNormalTexture
    return setmetatable(self,{__index=function(_,k) if k:match("^[A-Z]") then return nothing end end})
end
UISpecialFrames={}
UIParent={}
CreateFrame=obj
C_Spell={GetSpellInfo=nothing}
P.restore=nothing
P.db={rows={},visits={},bosses={}}
P.sources={test={[1]=500}}
P.sourceNames={[1]="Mêlée"}
local r={source="WCL",zone="Hyjal",boss="Bandalar, gardien du sommet",player="Test",scope="P",
    spec="Vindicte",playerLevel=60,win=true,parse=40,dps=500,level=62,day="2026-03-02",class="PALADIN",duration=120,mode=20,key="test"}
P.db.rows[1]=r
local old={}
for k,v in pairs(r) do old[k]=v end
old.day,old.parse,old.dps="2026-03-01",35,450
P.db.rows[2]=old
SlashCmdList.PERSONALBEST()
local function lookup(text)
    for _,v in ipairs(all) do if (not v.parent or not v.parent.parent or v.parent.parent.visible) and tostring(v.text):find(text,1,true) then return v end end
    error(text)
end
local function click(text)
    local b=lookup(text).parent
    assert(b.visible)
    b.scripts.OnClick(b)
end
lookup("+5,0 pts")
click("Dégâts par sort")
click("Comparer All Stars")
lookup("DPS · toi / n° 1")
click("Mes dégâts")
click("<  Retour")
local frame=all[1]
for i=3,3500 do P.db.rows[i]=old end
P.refresh()
assert(frame.scripts.OnUpdate)
local ticks=0
while frame.scripts.OnUpdate do frame.scripts.OnUpdate() ticks=ticks+1 assert(ticks<30) end
lookup("3500 combats")
P.refresh()
frame.scripts.OnHide()
assert(not frame.scripts.OnUpdate)
print("Window OK",ticks)
