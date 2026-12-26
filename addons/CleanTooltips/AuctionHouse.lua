-- Presentation only: keep Auctionator's original handlers and scan data.
local bar, pending, applying
local hidden = setmetatable({}, {__mode='k'})
local hooked = setmetatable({}, {__mode='k'})
local source, options, scan, progress, status
local cancelPage
local watchedPages = setmetatable({}, {__mode="k"})
local function refreshVisibility()
    if not bar then return end
    local visible = not (cancelPage and cancelPage:IsShown())
    bar.scan:SetShown(visible)
    bar.percent:SetShown(visible)
end
local function text(o)
    if not o or not o.GetText then return '' end
    local s = o:GetText()
    if (issecretvalue and issecretvalue(s)) or type(s) ~= 'string' then return '' end
    return s:gsub('|c%x%x%x%x%x%x%x%x',''):gsub('|r','')
end
local function walk(f, visit)
    visit(f)
    if f.GetRegions then for _, r in ipairs({f:GetRegions()}) do visit(r) end end
    if f.GetChildren then for _, c in ipairs({f:GetChildren()}) do walk(c,visit) end end
end
local function refresh()
    if not bar then return end
    for _, pair in ipairs({{bar.options,options},{bar.scan,scan}}) do
        local b, original = pair[1], pair[2]
        if original then
            b:SetText(text(original))
            b:SetEnabled(not original.IsEnabled or original:IsEnabled())
        end
    end
    local pct = progress and text(progress):match('(%d+[%.,]?%d*%s*%%)')
    if not pct and status then
        local lo, hi = status:GetMinMaxValues()
        local v = status:GetValue()
        if hi > lo then pct = ('%d%%'):format(math.floor(100*(v-lo)/(hi-lo)+0.5)) end
    end
    bar.percent:SetText(pct or '')
end
local function watch(o, method)
    if not o or not o[method] then return end
    hooked[o] = hooked[o] or {}
    if hooked[o][method] then return end
    hooked[o][method] = true
    hooksecurefunc(o,method,refresh)
end
local function hide(tab)
    if not tab or hidden[tab] then return end
    if tab.IsProtected and tab:IsProtected() then return end
    hidden[tab] = true
    tab:Hide()
    tab:HookScript('OnShow',function(self)
        if hidden[self] and not InCombatLockdown() then self:Hide() end
    end)
end
local function createBar(ah)
    if bar then return end
    bar = CreateFrame('Frame',nil,ah)
    bar:SetSize(284,24)
    bar:SetPoint('BOTTOMRIGHT',ah,'BOTTOMRIGHT',-12,5)
    bar:SetFrameLevel(ah:GetFrameLevel()+20)
    bar.percent = bar:CreateFontString(nil,'OVERLAY','GameFontNormalSmall')
    bar.percent:SetWidth(48)
    bar.percent:SetJustifyH('RIGHT')
    bar.percent:SetPoint('RIGHT',bar,'RIGHT',0,0)
    bar.scan = CreateFrame('Button',nil,bar,'UIPanelButtonTemplate')
    bar.scan:SetSize(146,22)
    bar.scan:SetPoint('RIGHT',bar.percent,'LEFT',-5,0)
    bar.options = CreateFrame('Button',nil,bar,'UIPanelButtonTemplate')
    bar.options:SetSize(80,22)
    bar.options:SetPoint('RIGHT',bar.scan,'LEFT',-4,0)
    bar.options:SetScript('OnClick',function() if options then options:Click(); refresh() end end)
    bar.scan:SetScript('OnClick',function() if scan then scan:Click(); refresh() end end)
end
local function apply()
    if applying or InCombatLockdown() then return end
    local ah = AuctionHouseFrame
    if not ah or not ah:IsShown() or not LibStub then return end
    local lib = LibStub('LibAHTab-1-0',true)
    local tabs = lib and lib.internalState and lib.internalState.Tabs
    if type(tabs) ~= 'table' then return end
    local main, cancel, discard = nil,nil,{}
    for _,tab in ipairs(tabs) do
        local label = text(tab):lower()
        local name = (tab:GetName() or ''):lower()
        local isAtr = name:find('auctionator',1,true) or label=='auctionator'
        if isAtr then
            if label=='auctionator' then main=tab
            elseif label=='annulation' or label=='cancelling' or label=='canceling' then cancel=tab
            elseif label=='achats' or label=='shopping' or label=='ventes' or label=='selling' then discard[#discard+1]=tab end
        end
    end
    if not main or not main.frameRef or not cancel then return end
    applying=true
    source=main.frameRef
    local newOptions,newScan,newProgress,newStatus
    walk(source,function(o)
        local t=text(o):lower()
        local name=(o.GetName and o:GetName() or ''):lower()
        if o.IsObjectType and o:IsObjectType('Button') then
            if t=='options' or t=='option' then newOptions=o end
            if t=='analyse complète' or t=='full scan' or t=='full scan now' or name:find('fullscanbutton',1,true) then newScan=o end
        elseif o.IsObjectType and o:IsObjectType('FontString') then
            if t:match('%d+[%.,]?%d*%s*%%') or name:find('progress',1,true) then newProgress=o end
        elseif o.IsObjectType and o:IsObjectType('StatusBar') then newStatus=o end
    end)
    -- Do not remove access to the original page if discovery failed.
    if not newOptions or not newScan then applying=false; return end
    options,scan=newOptions,newScan
    progress=newProgress or progress
    status=newStatus or status
    createBar(ah)
    for _,b in ipairs({options,scan}) do
        for _,m in ipairs({'SetText','SetEnabled','Enable','Disable'}) do watch(b,m) end
    end
    if progress then watch(progress,'SetText') end
    if status then watch(status,'SetValue'); watch(status,'SetMinMaxValues') end
    -- Keep native tab indices and LibAHTab registrations intact.
    local native=ah.Tabs
    if type(native)=='table' and native[2] and native[3] then
        local label=text(native[3]):lower()
        if label=='ventes' or label=='auctions' or label=='my auctions' then hide(native[3]) end
        if not (cancel.IsProtected and cancel:IsProtected()) then
            cancel:ClearAllPoints()
            cancel:SetPoint('TOPLEFT',native[2],'TOPRIGHT',3,0)
        end
    end
    for _,tab in ipairs(discard) do hide(tab) end
    hide(main)
    cancelPage = cancel.frameRef
    if cancelPage and not watchedPages[cancelPage] then
        watchedPages[cancelPage] = true
        cancelPage:HookScript("OnShow", refreshVisibility)
        cancelPage:HookScript("OnHide", refreshVisibility)
    end
    bar:Show()
    refreshVisibility()
    refresh()
    applying=false
end
local function schedule()
    if pending then return end
    pending=true
    C_Timer.After(0,function() pending=false; apply() end)
end
local events=CreateFrame('Frame')
for _,event in ipairs({'ADDON_LOADED','AUCTION_HOUSE_SHOW','PLAYER_REGEN_ENABLED','AUCTION_HOUSE_BROWSE_RESULTS_UPDATED'}) do events:RegisterEvent(event) end
events:SetScript('OnEvent',function(_,event)
    schedule()
    if event=='AUCTION_HOUSE_SHOW' then C_Timer.After(0.25,schedule) end
end)
