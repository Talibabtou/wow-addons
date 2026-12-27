local _, M=...
local frame=CreateFrame("Frame")
local panel,elapsed= nil,0
local priceDelta, stockDelta
local itemPanel
local function HideItem()
    if itemPanel then itemPanel:Hide(); itemPanel.signature=nil end
end
local function RefreshItem(ah)
    local buy=ah and ah.ItemBuyFrame
    local display=buy and buy.ItemDisplay
    local key=buy and buy.itemKey
    if not ah or not ah:IsVisible() or not buy or not buy:IsVisible() or not display or type(key)~="table" then HideItem(); return end
    local id=M.Number(key.itemID)
    if not id or id<=0 then HideItem(); return end
    local height=display:GetHeight()-10
    local width=math.floor(display:GetWidth()*0.43)
    if height<64 or width<160 then HideItem(); return end
    if not itemPanel then itemPanel=M.Create(display,display,height,true) end
    itemPanel:SetHeight(height); itemPanel:SetWidth(width)
    -- Reserve the chart area without moving the icon, favorite or auction list.
    if display.Name and display.Name.SetPoint then display.Name:SetPoint("RIGHT",display,"RIGHT",-width-52,1) end
    itemPanel:Show()
    local byDay,today,message=M.Read(id)
    local price=M.LiveItem(key,true)
    -- Capture may have populated the first observation.
    byDay,today,message=M.Read(id)
    local points,sig=M.Series(byDay,today,itemPanel.period)
    local signature=table.concat({id,itemPanel.period,today or "?",sig,message or "",itemPanel.plot:GetWidth(),itemPanel.plot:GetHeight()},"|")
    if signature~=itemPanel.signature then itemPanel.signature=signature; M.Draw(itemPanel,points,today,message,M.StartDay(byDay,today,itemPanel.period)) end
end
local function EnsureDeltas(buy,display)
    if not priceDelta then
        priceDelta=display:CreateFontString(nil,"OVERLAY","GameFontNormalLarge")
        priceDelta:SetJustifyH("RIGHT")
        stockDelta=buy:CreateFontString(nil,"OVERLAY","GameFontNormal")
        stockDelta:SetJustifyH("RIGHT")
    end
    priceDelta:ClearAllPoints()
    priceDelta:SetPoint("BOTTOMRIGHT",display.ItemDisplay,"BOTTOMRIGHT",-8,7)
    stockDelta:ClearAllPoints()
    stockDelta:SetPoint("RIGHT",buy,"TOPRIGHT",-147,-21)
end
local function UpdateDeltas(buy,display,id,byDay,today,price,qty)
    EnsureDeltas(buy,display)
    local yesterday=today and byDay[today-1]
    priceDelta:SetText(M.Delta(M.CurrentMarket(id,price,qty),yesterday and yesterday.price))
    stockDelta:SetText(M.Delta(qty,yesterday and yesterday.quantity))
    priceDelta:Show(); stockDelta:Show()
end
local function HideDeltas()
    if priceDelta then priceDelta:Hide(); stockDelta:Hide() end
end
function M.Refresh()
    local ah=AuctionHouseFrame
    RefreshItem(ah)
    local buy=ah and ah.CommoditiesBuyFrame
    local display=buy and buy.BuyDisplay
    if not ah or not ah:IsVisible() or not display or not display:IsVisible() or not display.BuyButton then
        HideDeltas(); if panel then panel:Hide(); panel.signature=nil end; return
    end
    local id=M.Number(M.Call(display.GetItemID,display))
    if not id or id<=0 then HideDeltas(); if panel then panel:Hide(); panel.signature=nil end; return end
    local buttonBottom=display.BuyButton:GetBottom(); local displayBottom=display:GetBottom()
    if not buttonBottom or not displayBottom or buttonBottom-displayBottom<80 then HideDeltas(); if panel then panel:Hide() end; return end
    local height=buttonBottom-displayBottom-17
    if not panel then panel=M.Create(buy,display,height) end
    if math.abs(panel:GetHeight()-height)>0.5 then panel:SetHeight(height) end
    panel:Show()
    local byDay,today,message=M.Read(id)
    local price,qty=M.Live(id)
    UpdateDeltas(buy,display,id,byDay,today,price,qty)
    local points,sig=M.Series(byDay,today,panel.period)
    local signature=table.concat({id,panel.period,today or "?",sig,message or "",panel.plot:GetWidth(),panel.plot:GetHeight()} ,"|")
    if signature~=panel.signature then panel.signature=signature; M.Draw(panel,points,today,message,M.StartDay(byDay,today,panel.period)) end
    M.Footer(panel,price,M.Mean7(byDay,today))
end
local function refresh() elapsed=0; M.Refresh() end
frame:RegisterEvent("AUCTION_HOUSE_SHOW"); frame:RegisterEvent("AUCTION_HOUSE_CLOSED")
frame:SetScript("OnEvent",function(self,event)
    if event=="AUCTION_HOUSE_CLOSED" then self:SetScript("OnUpdate",nil); HideItem(); HideDeltas(); if panel then panel:Hide(); panel.signature=nil end; return end
    self:SetScript("OnUpdate",function(_,dt) elapsed=elapsed+dt; if elapsed>=0.65 then refresh() end end)
    refresh()
end)
