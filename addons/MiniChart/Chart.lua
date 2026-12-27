local _, M=...
local floor, min, max, abs, sqrt = math.floor, math.min, math.max, math.abs, math.sqrt
local BLUE={0.38,0.73,0.95}; local GOLD={0.98,0.76,0.24}; local GREY={0.50,0.58,0.63}
local function label(parent, font, color)
    local f=parent:CreateFontString(nil,"OVERLAY",font or "GameFontNormalSmall")
    if color then f:SetTextColor(unpack(color)) end
    return f
end
local function pooled(panel, kind)
    local pool=panel.pools[kind]; local i=pool.used+1; pool.used=i
    if not pool[i] then
        if kind=="label" then pool[i]=label(panel.plot,"GameFontNormalSmall",{0.67,0.65,0.61})
        elseif kind=="line" and panel.plot.CreateLine then pool[i]=panel.plot:CreateLine(nil,"ARTWORK")
        else pool[i]=panel.plot:CreateTexture(nil,kind=="bar" and "BACKGROUND" or "ARTWORK") end
    end
    local r=pool[i]; r:Show(); return r
end
local function clear(panel)
    for _,pool in pairs(panel.pools) do for i=1,pool.used do pool[i]:Hide() end; pool.used=0 end
end
local function rect(panel,x,y,w,h,color,alpha,kind)
    local t=pooled(panel,kind or "bar"); t:ClearAllPoints(); t:SetPoint("BOTTOMLEFT",panel.plot,"BOTTOMLEFT",x,y)
    t:SetSize(max(0.5,w),max(0.5,h)); t:SetColorTexture(color[1],color[2],color[3],alpha or 1)
    return t
end
local function line(panel,x1,y1,x2,y2,color,alpha,thick)
    local l=pooled(panel,"line"); thick=thick or 1
    if l.SetStartPoint then
        l:SetStartPoint("BOTTOMLEFT",x1,y1); l:SetEndPoint("BOTTOMLEFT",x2,y2)
        l:SetThickness(thick); l:SetColorTexture(color[1],color[2],color[3],alpha or 1)
    else
        local dx,dy=x2-x1,y2-y1; local len=sqrt(dx*dx+dy*dy)
        l:ClearAllPoints(); l:SetPoint("CENTER",panel.plot,"BOTTOMLEFT",(x1+x2)/2,(y1+y2)/2)
        l:SetSize(max(0.5,len),thick); l:SetColorTexture(color[1],color[2],color[3],alpha or 1)
        l:SetRotation(math.atan2 and math.atan2(dy,dx) or math.atan(dy/(dx==0 and 0.0001 or dx)))
    end
end
local function axis(panel,x,y,text,justify)
    local f=pooled(panel,"label"); f:ClearAllPoints(); f:SetPoint(justify or "LEFT",panel.plot,"BOTTOMLEFT",x,y); f:SetText(text)
end
local function dayText(day, today, row)
    if row and type(row.date)=="string" and row.date~="" then return row.date end
    local epoch=Auctionator and Auctionator.Constants and M.Number(Auctionator.Constants.SCAN_DAY_0)
    if epoch then return date("%d/%m",epoch+day*86400) end
    return string.format("J-%d",today-day)
end
function M.Create(parent, display, height, compact)
    local panel=CreateFrame("Frame",nil,parent); panel.ignoreInLayout=true
    if compact then
        panel:SetPoint("TOPRIGHT",display,"TOPRIGHT",-44,-5)
        panel:SetWidth(math.floor(display:GetWidth()*0.43))
    else
        panel:SetPoint("BOTTOMLEFT",display,"BOTTOMLEFT",12,9)
        panel:SetPoint("BOTTOMRIGHT",display,"BOTTOMRIGHT",-12,9)
    end
    panel:SetHeight(height)
    panel:SetFrameLevel(display:GetFrameLevel()+5); panel:EnableMouse(false)
    panel.pools={line={used=0},bar={used=0},label={used=0}}
    panel.period="all"
    panel.buttons={}
    local defs={{7,"7j"},{30,"30j"},{"all","Tout"}}
    for i,def in ipairs(defs) do
        local period,text=def[1],def[2]
        local b=CreateFrame("Button",nil,panel)
        b:SetSize(period=="all" and 34 or 26,14)
        if i==1 then b:SetPoint("TOPLEFT",panel,"TOPLEFT",1,0) else b:SetPoint("LEFT",panel.buttons[i-1],"RIGHT",6,0) end
        b.text=label(b,"GameFontNormalSmall")
        b.text:SetPoint("CENTER")
        b.text:SetText(text)
        b:SetScript("OnClick",function() panel.period=period; panel.signature=nil; M.Refresh() end)
        panel.buttons[i]=b
    end
    panel.plot=CreateFrame("Frame",nil,panel); panel.plot:SetPoint("TOPLEFT",0,-17); panel.plot:SetPoint("BOTTOMRIGHT",0,compact and 5 or 15); panel.plot:EnableMouse(true)
    panel.footer=label(panel,"GameFontNormalSmall",{0.78,0.75,0.69}); panel.footer:SetPoint("BOTTOM",0,0)
    panel.empty=label(panel.plot,"GameFontNormalSmall",{0.70,0.68,0.64}); panel.empty:SetPoint("CENTER")
    panel.measure=label(panel.plot,"GameFontNormalSmall"); panel.measure:Hide()
    panel.plot:SetScript("OnLeave",function(self) if GameTooltip:IsOwned(self) then GameTooltip:Hide() end; panel.hoverDay=nil end)
    panel.plot:SetScript("OnUpdate",function(self)
        if not panel.points or #panel.points==0 or not self:IsMouseOver() then return end
        local cx=GetCursorPosition(); local left=self:GetLeft(); if not left then return end
        local x=cx/self:GetEffectiveScale()-left
        local nearest,dist
        for _,p in ipairs(panel.points) do local d=abs(p.x-x); if not dist or d<dist then nearest,dist=p,d end end
        if not nearest or dist>max(8,(panel.plotWidth or 100)/max(1,panel.span-1)/2) then
            if GameTooltip:IsOwned(self) then GameTooltip:Hide() end; panel.hoverDay=nil; return
        end
        if panel.hoverDay==nearest.day and GameTooltip:IsOwned(self) then return end
        panel.hoverDay=nearest.day; GameTooltip:SetOwner(self,"ANCHOR_TOPRIGHT")
        GameTooltip:SetText(dayText(nearest.day,panel.today,nearest))
        GameTooltip:AddDoubleLine("Prix de référence",M.Money(nearest.price),1,1,1,1,1,1)
        GameTooltip:AddDoubleLine("SMA7",M.Money(nearest.mean),1,0.76,0.24,1,1,1)
        GameTooltip:AddDoubleLine("Offre",nearest.quantity and tostring(floor(nearest.quantity+0.5)) or "—",0.8,0.8,0.8,1,1,1)
        GameTooltip:Show()
    end)
    panel:Hide(); return panel
end
function M.Draw(panel,points,today,message,firstDay)
    clear(panel); panel.points=points; panel.today=today; panel.hoverDay=nil
    if GameTooltip:IsOwned(panel.plot) then GameTooltip:Hide() end
    local defs={7,30,"all"}
    for i,b in ipairs(panel.buttons) do
        local active=panel.period==defs[i]
        b.text:SetTextColor(active and 1 or 0.65,active and 0.82 or 0.65,0.45)
    end
    panel.empty:SetShown(#points==0); panel.empty:SetText(message or "Aucune donnée sur cette période")
    panel.footer:SetText("")
    if #points==0 then return end
    local w,h=panel.plot:GetWidth(),panel.plot:GetHeight()
    if w<100 or h<32 then return end

    local low,high,qtyMax=math.huge,0,0
    for _,p in ipairs(points) do low=min(low,p.price,p.mean); high=max(high,p.price,p.mean); qtyMax=max(qtyMax,p.quantity or 0) end
    local pad=max((high-low)*0.12,high*0.025,1); low=max(0,low-pad); high=high+pad

    local tickTexts={M.Axis(low), M.Axis((low+high)/2), M.Axis(high)}
    local measure=panel.measure; local maxLabelWidth=0
    for _,txt in ipairs(tickTexts) do measure:SetText(txt); maxLabelWidth=max(maxLabelWidth, measure:GetStringWidth() or 0) end

    local left=6
    local right=w-(12+maxLabelWidth)
    local bottom,top=3,h-5
    panel.span=max(1,today-firstDay+1)
    local pw,ph=right-left,top-bottom; panel.plotWidth=pw

    local function x(day) return left+(day-firstDay)*pw/max(1,panel.span-1) end
    local function y(v) return bottom+(v-low)/(high-low)*ph end

    for i=0,2 do
        local yy=bottom+i*ph/2
        rect(panel,left,yy,pw,1,GREY,0.20)
        axis(panel,right+10+maxLabelWidth/2,yy,tickTexts[i+1],"CENTER")
    end

    local prev
    for i,p in ipairs(points) do
        local xx=x(p.day); p.x=xx
        if p.quantity and qtyMax>0 and p.quantity>0 then local bw=max(0.5,min(10,pw/panel.span*0.65)); rect(panel,xx-bw/2,bottom,bw,ph*0.32*p.quantity/qtyMax,GREY,0.48) end
        if prev then
            if p.day==prev.day+1 then
                line(panel,prev.x,y(prev.price),xx,y(p.price),BLUE,0.24,2.6)
                line(panel,prev.x,y(prev.price),xx,y(p.price),BLUE,1,1.35)
            end
            line(panel,prev.x,y(prev.mean),xx,y(p.mean),GOLD,0.22,2.5)
            line(panel,prev.x,y(prev.mean),xx,y(p.mean),GOLD,1,1.25)
        end
        if (not prev or p.day>prev.day+1) and (not points[i+1] or points[i+1].day>p.day+1) then rect(panel,xx-1,y(p.price)-1,2,2,BLUE,1,"bar") end
        prev=p
    end

end
function M.Footer(panel,live,mean)
    if not mean then panel.footer:SetText(""); return end
    local function format(money)
        return "Actuel = "..(live and money(live) or "—").."   |cffaaaaaa/|r   SMA7 = "..money(mean).."   "..M.Delta(live,mean)
    end
    panel.footer:SetText(format(M.Money))
    if panel.GetWidth and panel.footer.GetStringWidth and panel.footer:GetStringWidth()>panel:GetWidth()-4 then
        panel.footer:SetText(format(M.Axis))
    end
end
