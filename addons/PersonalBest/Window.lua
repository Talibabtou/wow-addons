local _,P=...
local frame
local function build()
    local f=CreateFrame("Frame","PersonalBestWindow",UIParent,"BackdropTemplate")
    frame=f
    f:SetSize(1000,574)
    if UIParent.GetWidth then f:SetScale(math.min(1,UIParent:GetWidth()/1020,UIParent:GetHeight()/590)) end
    f:SetPoint("CENTER")
    f:SetFrameStrata("DIALOG")
    f:EnableMouse(true)
    f:SetMovable(true)
    f:SetClampedToScreen(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart",f.StartMoving)
    f:SetScript("OnDragStop",f.StopMovingOrSizing)
    table.insert(UISpecialFrames,"PersonalBestWindow")
    local gold,white,muted,teal="ffd36a","f0f0f0","b6bac1","e0e4ea"
    local function color(o,c)
        local a,b,d=c:match("^(..)(..)(..)$")
        o:SetTextColor(tonumber(a,16)/255,tonumber(b,16)/255,tonumber(d,16)/255)
    end
    local function box(p,x,y,w,h,r,g,b)
        local t=p:CreateTexture(nil,"BACKGROUND")
        t:SetPoint("TOPLEFT",x,-y)
        t:SetSize(w,h)
        t:SetColorTexture(r,g,b,1)
        return t
    end
    local function label(p,x,y,w,text,c,font,align)
        local t=p:CreateFontString(nil,"OVERLAY",font or "GameFontHighlight")
        t:SetPoint("TOPLEFT",x,-y)
        t:SetSize(w,20)
        t:SetJustifyH(align or "LEFT")
        t:SetWordWrap(false)
        color(t,c or white)
        t:SetText(text)
        return t
    end
    local function button(p,x,y,w,h,text)
        local b=CreateFrame("Button",nil,p)
        b:SetPoint("TOPLEFT",x,-y)
        b:SetSize(w,h)
        b.bg=box(b,0,0,w,h,.065,.07,.08)
        if text then
            b:SetNormalTexture("Interface\\Buttons\\UI-Panel-Button-Up")
            b:GetNormalTexture():SetTexCoord(0,.625,0,.6875)
            b:GetNormalTexture():SetDesaturated(true)
            b:GetNormalTexture():SetVertexColor(.49,.49,.49)
            b:SetPushedTexture("Interface\\Buttons\\UI-Panel-Button-Down")
            b:GetPushedTexture():SetTexCoord(0,.625,0,.6875)
            b:GetPushedTexture():SetDesaturated(true)
            b:GetPushedTexture():SetVertexColor(.46,.46,.46)
        end
        b:SetHighlightTexture("Interface\\Buttons\\UI-Listbox-Highlight2")
        b:GetHighlightTexture():SetAlpha(.14)
        if text then b.caption=label(b,0,(h-20)/2,w,text,gold,nil,"CENTER") end
        return b
    end
    local function paint(b,active)
        if b.caption then
            b:GetNormalTexture():SetDesaturated(not active)
            local light=active and .89 or .44
            b:GetNormalTexture():SetVertexColor(light,light,light)
            color(b.caption,active and gold or white)
        elseif active then b.bg:SetColorTexture(.14,.18,.23,1)
        else b.bg:SetColorTexture(.065,.07,.08,1) end
    end
    f:SetBackdrop({bgFile="Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile="Interface\\DialogFrame\\UI-DialogBox-Border",edgeSize=26,
        tile=true,tileSize=32,insets={left=5,right=5,top=5,bottom=5}})
    f:SetBackdropColor(.65,.65,.65,1)
    box(f,12,48,976,1,.28,.29,.32)
    box(f,12,540,976,1,.28,.29,.32)
    label(f,20,16,215,"PersonalBest",gold,"GameFontNormalLarge")
    local close=CreateFrame("Button",nil,f,"UIPanelCloseButton")
    close:SetPoint("TOPRIGHT",-4,-6)
    local mode,offset,chosen=1,0,nil
    local tabs,buttons={},{}
    local body=CreateFrame("Frame",nil,f)
    body:SetAllPoints()
    local imp=CreateFrame("Frame",nil,f)
    imp:SetAllPoints()
    imp:Hide()
    local query=CreateFrame("EditBox",nil,body,"InputBoxTemplate")
    query:SetSize(212,26)
    query:SetPoint("TOPLEFT",28,-61)
    query:SetAutoFocus(false)
    query:SetMaxLetters(60)
    query:SetScript("OnEscapePressed",function(self) self:ClearFocus() end)
    label(body,254,64,270,"Filtrer par boss, instance ou joueur",muted,"GameFontHighlightSmall")
    local count=label(body,520,64,456,"",teal,nil,"RIGHT")
    local function panels(parent)
        box(parent,20,99,490,22,.10,.11,.13)
        local inset=CreateFrame("Frame",nil,parent,"BackdropTemplate")
        inset:SetPoint("TOPLEFT",522,-99)
        inset:SetSize(458,432)
        inset:SetFrameLevel(math.max(0,parent:GetFrameLevel()-1))
        inset:SetBackdrop({bgFile="Interface\\Tooltips\\UI-Tooltip-Background",
            edgeFile="Interface\\Tooltips\\UI-Tooltip-Border",edgeSize=14,
            insets={left=3,right=3,top=3,bottom=3}})
        inset:SetBackdropColor(.027,.031,.04,1)
        inset:SetBackdropBorderColor(.5,.52,.56,1)
        for _,y in ipairs({137,216,349}) do
            local rule=box(parent,542,y,418,1,.27,.29,.32)
            rule:SetDrawLayer("ARTWORK")
        end
    end
    panels(body)
    local sortKey,ascending="day",false
    local headers={}
    for i,def in ipairs({{"day","Date",20,53},{"parse","Parse",74,55},{"boss","Rencontre",130,219},
        {"dps","DPS",350,82},{"level","iLvl",433,77}}) do
        local b=button(body,def[3],99,def[4],22)
        b.key,b.title=def[1],def[2]
        b.text=label(b,0,1,def[4],"",gold,"GameFontHighlightSmall","CENTER")
        headers[i]=b
    end
    local detail={}
    for i,y in ipairs({108,148,177,230,263,291,318,365,397,427,460,491}) do
        detail[i]=label(body,546,y,410,"",({gold,white,muted,teal,white,white,muted,gold,white,teal,muted,muted})[i],
            (i==4 or i==1) and "GameFontNormalLarge" or "GameFontHighlight")
    end
    local prev=button(body,20,500,42,25,"<")
    local nextPage=button(body,69,500,42,25,">")
    local total=0
    local page=label(body,125,502,183,"",muted)
    local status=label(f,20,542,735,"",muted,"GameFontHighlightSmall")
    local function fmt(v)
        return v and (("%.1f"):format(v):gsub("%.",",")) or "—"
    end
    local function scoreColor(score)
        if not score then return muted end
        return score>=95 and "ff8000" or score>=75 and "a335ee"
            or score>=50 and "3399ff" or score>=25 and "1eff00" or "c0c0c0"
    end
    local compare=CreateFrame("Frame",nil,body)
    compare:SetAllPoints()
    local title=label(compare,544,108,416,"",gold,"GameFontNormalLarge")
    local score=label(compare,544,145,192,"",white,"GameFontNormalLarge")
    local stats=label(compare,737,145,221,"",white,nil,"RIGHT")
    local meta=label(compare,544,177,416,"",muted)
    local function section(y)
        return {label(compare,544,y,418,"",gold),label(compare,544,y+30,135,"",white,"GameFontNormalLarge"),
            label(compare,680,y+30,280,"",white,nil,"RIGHT"),label(compare,544,y+61,416,"",muted)}
    end
    local personal,world=section(229),section(362)
    local trend=label(compare,544,319,417,"",muted,"GameFontHighlightSmall")
    local extra=label(compare,544,456,417,"",muted,"GameFontHighlightSmall")
    local function values(r)
        return fmt(r.dps).." DPS"..(r.level and ("    ·    iLvl "..r.level) or "")
    end
    local function change(n,text)
        local tint=n>0 and "64df89" or n<0 and "ff7474" or muted
        return "|cff"..tint..text.."|r"
    end
    local function showReference(fields,name,r,v)
        fields[1]:SetText(name)
        fields[2]:SetText(v and (v.parse and "Parse "..P.parseLabel(v.parse,v.provisional) or "DPS") or "")
        color(fields[2],scoreColor(v and v.parse))
        fields[3]:SetText(v and values(v) or "")
        local diff={}
        if v and r.dps and v.dps then
            diff[1]=change(r.dps-v.dps,(("%+.1f DPS"):format(r.dps-v.dps):gsub("%.",",")))
        end
        if v and r.level and v.level then diff[#diff+1]=change(r.level-v.level,("%+d iLvl"):format(r.level-v.level)) end
        fields[4]:SetText(#diff>0 and ("Ton écart    "..table.concat(diff,"    ·    ")) or "")
    end
    local art=box(compare,535,103,432,112,0,0,0)
    art:SetAlpha(.32)
    art:SetTexCoord(0,1,.24,.76)
    local function showComparison(r)
        local zone=(r.zone or ""):lower()
        local file=zone:find("hyjal") and "HyjalSummitHome" or zone:find("onyxia") and "OnyxiasLairHome"
            or zone:find("barrow") and "BarrowDeepsHome"
        if file and C_AddOns and C_AddOns.GetAddOnInfo and C_AddOns.GetAddOnInfo("ForeverDungeonJournal") then
            art:SetTexture("Interface\\AddOns\\ForeverDungeonJournal\\Media\\"..file..".blp")
            art:Show()
        else art:Hide() end
        title:SetText(r.boss)
        score:SetText(r.parse and "Parse "..r.parse or "Sans parse")
        color(score,scoreColor(r.parse))
        stats:SetText(values(r))
        meta:SetText(r.spec.."   ·   "..r.day.."   ·   "..("%d:%02d"):format(math.floor(r.duration/60),r.duration%60)
            ..(r.active and "   ·   "..fmt(r.active).." % actif" or "")..(r.win and "" or "   ·   Échec"))
        local best=P.personalBest(r)
        local top=P.topRecord(r)
        local record=best and (best==r or (best.visit and best.visit==r.visit and best.stamp==r.stamp))
        if record then
            showReference(personal,r.parse and "Meilleur parse personnel" or "Meilleur DPS personnel",r,nil)
            personal[1]:SetText("|cff64df89"..personal[1]:GetText().."|r")
            personal[3]:SetText(r.zone)
        else
            showReference(personal,best and ("Record personnel    ·    "..best.day) or "Aucune victoire comparable",r,best)
        end
        local median,n,parse,pn=P.compare(r)
        local changes={}
        if parse and pn==n then
            local diff=r.parse-parse
            changes[1]=change(diff,("%+.1f pts"):format(diff):gsub("%.",","))
        end
        if median and median>0 then
            local diff=(r.dps/median-1)*100
            changes[#changes+1]=change(diff,("%+.1f %% DPS"):format(diff):gsub("%.",","))
        end
        trend:SetText(#changes>0 and ("Médiane · "..n.." victoire"..(n>1 and "s" or "").." à iLvl ±1    "..table.concat(changes,"   ")) or "")
        showReference(world,top and ("N° 1 All Stars    ·    "..(top.player or r.spec)) or "Aucun record All Stars pour ce combat",r,top)
        extra:SetText(top and ("Records du premier du raid sur ce boss   ·   "..P.asOf) or "")
    end

    local stars=CreateFrame("Frame",nil,f)
    stars:SetAllPoints()
    stars:Hide()
    panels(stars)
    local raid,role,first=1,1,1
    local raidNames={"Barrow Deeps","Hyjal Summit","Onyxia"}
    local roleNames={"DPS","Tanks","Soigneurs"}
    local raidBtns,roleBtns,lines={},{},{}
    local selected=1
    local colors={["Prêtre"]="ffffff",["Démoniste"]="ad91ed",Guerrier="c79c6e",Voleur="fff569",
        Chasseur="abd473",Chaman="489aff",Druide="ff9138",Mage="69ccf0",Paladin="f58cba"}
    local function points(row)
        return (("%.2f"):format(row[3]):gsub("%.",","))
    end
    local function rankLabel(row) return row[2]>0 and "#"..row[2] or ">100" end
    local function board(index) return P.boards[(role-1)*3+index] end
    local starPage=label(stars,128,502,660,"",muted)
    local summary={}
    for i,y in ipairs({108,146,227,264,298,361,388,412,436,177}) do
        summary[i]=label(stars,546,y,411,"",i==6 and gold or white,
            i==3 and "GameFontNormalLarge" or "GameFontHighlight")
    end
    local profile=CreateFrame("Frame",nil,f)
    profile:SetAllPoints()
    profile:Hide()
    local back=button(profile,20,60,146,30,"<  Classement")
    local player=label(profile,184,64,465,"",gold,"GameFontNormalLarge")
    local rank=label(profile,650,64,323,"",white,nil,"RIGHT")
    box(profile,20,103,470,413,.045,.05,.06)
    box(profile,502,103,477,413,.045,.05,.06)
    box(profile,20,103,470,31,.11,.12,.14)
    box(profile,502,103,477,31,.11,.12,.14)
    local encounterTitle=label(profile,33,108,284,"",gold)
    label(profile,326,108,66,"Parse",muted,nil,"RIGHT")
    local rateTitle=label(profile,399,108,78,"DPS",gold,nil,"RIGHT")
    local dispelTitle=label(profile,258,108,64,"Dissip.",muted,nil,"RIGHT")
    label(profile,516,108,445,"Équipement du profil",gold)
    label(profile,516,519,460,"Les objets peuvent différer de ceux portés lors des records.",muted,"GameFontHighlightSmall")
    local fights,gear={},{}
    for i=1,13 do
        local y=139+(i-1)*28
        fights[i]={label(profile,33,y,288,""),label(profile,326,y,66,"",muted,"GameFontNormalLarge","RIGHT"),
            label(profile,399,y,78,"",teal,nil,"RIGHT"),label(profile,260,y,62,"",white,nil,"RIGHT")}
    end
    local slots={"Tête","Cou","Épaules","Dos","Torse","Poignets","Mains","Taille","Jambes","Pieds","Doigt","Doigt","Bijou","Bijou","Arme","Main gauche","Distance"}
    local function itemLabel(b,id)
        if b.itemID~=id then return end
        local name,_,quality=C_Item.GetItemInfo(id)
        local tint=quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality]
        b.item:SetText(name or P.items[id] or ("Objet "..id))
        if tint then b.item:SetTextColor(tint.r,tint.g,tint.b) else color(b.item,muted) end
    end
    local function tooltip(b)
        local id=b.itemID
        local link="item:"..id..":"..b.enchant
        local tip=GameTooltip
        tip:SetOwner(b,"ANCHOR_RIGHT")
        tip:ClearLines()
        local info=C_Item.GetItemInfo
        local name,_,quality,_,_,_,_,_,_,_,_,_,_,_,_,set=info(id)
        if set==0 then set=nil end
        local tint=quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality] or {r=1,g=1,b=1}
        tip:AddLine(name or P.items[id] or ("Objet "..id),tint.r,tint.g,tint.b)
        tip:AddLine("ID "..id..(b.enchant>0 and ("     Enchantement "..b.enchant) or ""),.7,.78,.85)
        local data=C_TooltipInfo and C_TooltipInfo.GetHyperlink and C_TooltipInfo.GetHyperlink(link)
        local inSet=false
        local count,ready=0,true
        for _,piece in ipairs(b.ids) do
            local item,_,_,_,_,_,_,_,_,_,_,_,_,_,_,group=info(piece)
            if not item then ready=false end
            if set and set>0 and group==set then count=count+1 end
        end
        for i,line in ipairs(data and data.lines or {}) do
            local t=line.leftText or ""
            local heading,total=t:match("^(.-)%s*%(%d+%s*/%s*(%d+)%)")
            if heading then
                inSet=true
                tip:AddLine(heading.." ("..(ready and set and count or "?").."/"..total..")",1,.82,.25)
            elseif inSet then
                local need=tonumber(t:match("^%((%d+)%)"))
                if need then
                    local on=ready and set and count>=need
                    tip:AddLine(t,on and .35 or .58,on and 1 or .58,.58,true)
                elseif t:match("^Complet") or t:match("^Set:") then
                    tip:AddLine(t:gsub("^[^:]+:","Bonus •"),.72,.72,.72,true)
                end
            elseif i>1 and t~="" then
                local c=line.leftColor or {}
                tip:AddLine(t,c.r or 1,c.g or 1,c.b or 1,true)
            end
        end
        tip:Show()
    end
    for i=1,17 do
        local col=i<=9 and 0 or 1
        local b=button(profile,510+col*233,138+(i-1-col*9)*42,229,40)
        paint(b,false)
        b.icon=b:CreateTexture(nil,"ARTWORK")
        b.icon:SetPoint("TOPLEFT",3,-3)
        b.icon:SetSize(34,34)
        b.slot=label(b,44,1,180,"",muted,"GameFontHighlightSmall")
        b.item=label(b,44,18,181,"","e0c3ff","GameFontHighlightSmall")
        b:SetScript("OnEnter",tooltip)
        b:SetScript("OnLeave",function() GameTooltip:Hide() end)
        gear[i]=b
    end
    local function leader(row)
        local names=P.names and P.names[(role-1)*3+raid]
        return names and names[row[1]] or "Premier de la spé"
    end
    local link=CreateFrame("EditBox",nil,f,"InputBoxTemplate")
    link:SetSize(690,24)
    link:SetPoint("TOPLEFT",260,-539)
    link:SetAutoFocus(false)
    link:Hide()
    local function closeLink()
        link:ClearFocus()
        link:Hide()
    end
    link:SetScript("OnEscapePressed",closeLink)
    link:SetScript("OnEnterPressed",closeLink)
    local function copyURL(url)
        status:SetText("Ctrl+C pour copier   ·   Échap pour fermer")
        link:Show()
        link:SetText(url)
        link:SetFocus()
        link:HighlightText()
    end
    link:SetScript("OnHide",function() status:SetText("") end)
    button(stars,753,466,202,30,"Lien du classement"):SetScript("OnClick",function()
        copyURL(P.logsURL((role-1)*3+raid))
    end)
    button(profile,20,517,168,23,P.profileIDs and "Lien du profil" or "Lien du classement"):SetScript("OnClick",function()
        copyURL(P.logsURL((role-1)*3+raid,board(raid)[selected][1]))
    end)
    local topLink=button(compare,544,490,190,27,P.profileIDs and "Lien du profil" or "Lien du classement")
    topLink:SetScript("OnClick",function()
        local top=P.topRecord(chosen)
        if top then copyURL(P.logsURL(top.index,top.spec)) end
    end)

    local profileDamage=button(profile,296,517,192,23,"Dégâts par sort")
    local absent=label(profile,205,518,280,"Sans détail par sort",muted,"GameFontHighlightSmall")
    local fightData,fightName,reportURL
    local reportLink=button(profile,191,517,102,23,"Rapport")
    reportLink:SetScript("OnClick",function() if reportURL then copyURL(reportURL) end end)
    local function selectFight(selectedLine)
        closeLink()
        reportURL=P.reportLinks and P.reportLinks[selectedLine.key]
        reportLink:SetShown(reportURL~=nil and selectedLine.data~=nil)
        fightData,fightName=selectedLine.data,selectedLine[1]:GetText()
        for _,line in ipairs(fights) do line.active:SetShown(line==selectedLine and line.hit:IsShown()) end
        profileDamage:SetShown(fightData~=nil)
        absent:SetShown(not fightData)
        encounterTitle:SetText(fightData and (raidNames[raid].."   ·   "..("%d:%02d"):format(
            math.floor(fightData.duration/60),fightData.duration%60)..(fightData.level and "   ·   iLvl "..fightData.level or "")) or raidNames[raid])
    end
    for i,line in ipairs(fights) do
        local y=137+(i-1)*28
        line.active=box(profile,21,y,468,26,.17,.19,.22)
        line.active:SetDrawLayer("BORDER")
        local hit=CreateFrame("Button",nil,profile)
        hit:SetPoint("TOPLEFT",20,-y)
        hit:SetSize(470,26)
        hit:SetHighlightTexture("Interface\\Buttons\\UI-Listbox-Highlight2")
        hit:GetHighlightTexture():SetAlpha(.1)
        hit:SetScript("OnClick",function() selectFight(line) end)
        line.hit=hit
    end
    local function openProfile()
        fightData,fightName=nil,nil
        closeLink()
        local row=board(raid)[selected]
        stars:Hide()
        profile:Show()
        player:SetText(leader(row).."   ·   "..P.specs[row[1]])
        rank:SetText("Niv. "..row[7].."   ·   1er spé   ·   "..rankLabel(row).." "..roleNames[role].."   ·   "..points(row).." pts")
        rateTitle:SetText(role==3 and "HPS" or "DPS")
        dispelTitle:SetShown(role==3)
        encounterTitle:SetWidth(role==3 and 226 or 284)
        profileDamage.caption:SetText(role==3 and "Soins et dissipations" or "Dégâts par sort")
        local firstData
        for i,line in ipairs(fights) do
            local hit=row[6][i]
            local index=hit and i
            line.key=index and ((role-1)*3+raid).."-"..row[1].."-"..index
            local data=index and P.starSources and P.starSources[line.key]
            line.hit:SetShown(hit~=nil)
            line.data=nil
            if data and data.packed and data.packed~="" and data.dps==hit[2] and (data.healing==true)==(role==3) and data.duration>0 then
                line.data=data
                firstData=firstData or line
            end
            line[1]:SetText(hit and P.encounters[hit[1]] or "")
            line[2]:SetText(hit and P.parseLabel(hit[3],hit.provisional) or "")
            color(line[2],scoreColor(hit and hit[3]))
            line[3]:SetText(hit and fmt(hit[2]) or "")
            line[1]:SetWidth(role==3 and 225 or 288)
            line[4]:SetText(line.data and line.data.dispels or "")
            color(line[1],line.data and gold or white)
        end
        selectFight(firstData or fights[1])
        for i,b in ipairs(gear) do
            local id=row[5][i]
            b.itemID=id
            b:SetShown(id~=nil)
            if id then
                b.ids,b.enchant=row[5],row[8][i]
                local _,_,_,loc,icon=C_Item.GetItemInfoInstant(id)
                b.icon:SetTexture(icon or 134400)
                b.slot:SetText((_G[loc or ""] or (i==16 and #row[5]==16 and "Distance" or slots[i])))
                itemLabel(b,id)
                if Item and Item.CreateFromItemID then
                    Item:CreateFromItemID(id):ContinueOnItemLoad(function()
                        itemLabel(b,id)
                    end)
                end
            end
        end
    end
    local open=button(stars,545,466,202,30,"Profil, boss et équipement")
    open:SetScript("OnClick",openProfile)
    back:SetScript("OnClick",function() closeLink() profile:Hide() stars:Show() end)
    local function showStars()
        for i=1,3 do
            paint(raidBtns[i],i==raid)
            paint(roleBtns[i],i==role)
        end
        local data=board(raid)
        for i,line in ipairs(lines) do
            local index=first+i-1
            local row=data[index]
            line:SetShown(row~=nil)
            if row then
                local spec=P.specs[row[1]]
                paint(line,index==selected)
                line.rank:SetText(rankLabel(row))
                line.spec:SetText(spec)
                color(line.spec,colors[spec:match("^%S+")] or white)
                line.score:SetText(points(row))
                line.n:SetText(row[4])
            end
        end
        local row=data[selected]
        local name=P.specs[row[1]]
        summary[1]:SetText(name)
        color(summary[1],colors[name:match("^%S+")] or white)
        summary[2]:SetText(raidNames[raid].."   ·   "..roleNames[role])
        summary[3]:SetText(points(row).." points")
        color(summary[3],gold)
        summary[4]:SetText(row[2]>0 and "Meilleur rang mondial   "..rankLabel(row) or "Hors du top 100 mondial")
        summary[5]:SetText(row[4]..(row[4]==1 and " place" or " places").." dans le top 100")
        summary[6]:SetText("Meilleur rang de la spé par raid")
        for i,zone in ipairs(raidNames) do
            local result="hors top 100"
            for _,other in ipairs(board(i)) do
                if other[1]==row[1] then result=rankLabel(other).."   ·   "..points(other).." pts" break end
            end
            summary[6+i]:SetText(zone.."   "..result)
            color(summary[6+i],i==raid and gold or muted)
        end
        summary[10]:SetText(leader(row).."    ·    Niveau "..row[7])
        starPage:SetText(first.." – "..math.min(first+9,#data).." sur "..#data.." spécialisations  ")
        status:SetText("Warcraft Logs Forever   ·   "..P.asOf.."   ·   Top 100 mondial     ·     ~ Parse provisoire")
    end
    local function changeStars(start)
        if start<1 or start>#board(raid) then return end
        closeLink()
        first,selected=start,start
        showStars()
    end
    for i=1,3 do
        raidBtns[i]=button(stars,20+(i-1)*132,60,126,28,raidNames[i])
        roleBtns[i]=button(stars,540+(i-1)*148,60,142,28,roleNames[i])
        raidBtns[i]:SetScript("OnClick",function() raid=i changeStars(1) end)
        roleBtns[i]:SetScript("OnClick",function() role=i changeStars(1) end)
    end
    label(stars,26,100,55,"RANG",muted,"GameFontHighlightSmall")
    label(stars,85,100,213,"SPÉCIALISATION",muted,"GameFontHighlightSmall")
    label(stars,318,100,90,"POINTS",muted,"GameFontHighlightSmall","RIGHT")
    label(stars,415,100,84,"TOP 100",muted,"GameFontHighlightSmall","RIGHT")
    for i=1,10 do
        local b=button(stars,20,124+(i-1)*37,490,35)
        b.rank=label(b,6,7,50,"",gold)
        b.spec=label(b,65,7,249,"")
        b.score=label(b,315,7,73,"",white,nil,"RIGHT")
        b.n=label(b,411,7,68,"",muted,nil,"RIGHT")
        b:SetScript("OnClick",function() selected=first+i-1 showStars() openProfile() end)
        lines[i]=b
    end
    button(stars,20,500,42,26,"<"):SetScript("OnClick",function() changeStars(first-10) end)
    button(stars,69,500,42,26,">"):SetScript("OnClick",function() changeStars(first+10) end)
    local restore=button(body,115,228,300,32,"Charger mon historique privé")
    local spells=CreateFrame("Frame",nil,f)
    spells:SetAllPoints()
    spells:Hide()
    local returnTo,entries,firstSpell,estimated
    local caption=label(spells,184,64,780,"",gold,"GameFontNormalLarge")
    local footer=label(spells,26,507,480,"",muted)
    local columns={{66,235,"Source"},{500,118,"Part"},{632,170,"Dégâts"},{815,150,"DPS"}}
    local vs=button(spells,797,60,182,30,"Comparer All Stars")
    local original,reference,compared,secondsPlayed,myTotal
    local rows={}
    for i=0,14 do
        local y=102+i*26
        local row={bg=box(spells,20,y,960,25,.065,.07,.08)}
        if i>0 then
            row.track=box(spells,310,y+8,213,9,.14,.15,.17)
            row.track:SetDrawLayer("BORDER")
            row.bar=box(spells,310,y+8,213,9,.93,.74,.34)
            row.bar:SetDrawLayer("ARTWORK")
            row.other=box(spells,310,y+14,213,5,.44,.69,.94)
            row.other:SetDrawLayer("ARTWORK")
            row.other:Hide()
        end
        rows[i]=row
        for j,c in ipairs(columns) do
            row[j]=label(spells,c[1],y+3,c[2],i==0 and c[3] or "",i==0 and gold or white,nil,j==1 and "LEFT" or "RIGHT")
        end
        row.icon=spells:CreateTexture(nil,"ARTWORK")
        row.icon:SetPoint("TOPLEFT",29,-y-2)
        row.icon:SetSize(23,23)
    end
    local totals=label(spells,507,506,455,"",gold,nil,"RIGHT")
    local auxiliary={}
    for _,id in ipairs({8516,10608,10610,1260198,27655,350026,9910,15851,16549,16559,16560,13241,
        23063,1269282,1307940,1308131,1308132,1300240,17407,23687,-17490,439440}) do auxiliary[id]=true end
    local function barColor(id,name)
        if id==0 or id==1 or id==75 or id==6603 then return 1,1,1 end
        if id=="Non détaillé" then return .48,.5,.53 end
        if auxiliary[id] or name:find("Furie%-des%-vents") or name:find("Trait de flam")
            or name:find("Dynamite") or name:find("sapeur") or name:find("Fouet de flammes")
            or name:find("Toucher du tombeau") or name:find("Lumière dans l’obscurité") then
            return .74,.48,1
        end
        return .97,.78,.34
    end
    local function pageSpells(step)
        local start=firstSpell+step
        if start<1 or (start>#entries and start>1) then return end
        firstSpell=start
        for i=1,14 do
            local a=entries[start+i-1]
            local row=rows[i]
            row.bg:SetShown(a~=nil)
            row.track:SetShown(a~=nil)
            local dual=compared~=nil and entries==compared
            row.bar:SetShown(a~=nil and a.amount>0)
            row.other:SetShown(dual and a~=nil and a.rate>0)
            row.bar:SetHeight(dual and 5 or 9)
            if dual and a then
                local scale=213/compared.maximum
                row.bar:SetWidth(math.max(1,a.share*scale))
                row.other:SetWidth(math.max(1,a.other*scale))
            end
            if a then
                if not dual then row.bar:SetWidth(math.max(1,213*a.amount/math.max(1,entries[1].amount))) end
                row.bar:SetColorTexture(barColor(a.id,a[1]))
            end
            row.icon:SetTexture(a and a.icon or nil)
            for j=1,4 do row[j]:SetText(a and a[j] or "") end
        end
        footer:SetText(#entries==0 and "Détail des sorts absent de ce relevé." or
            (start.." – "..math.min(start+13,#entries).." sur "..#entries.."     ·     Molette"..(estimated and "     ·     Montants estimés" or "")))
    end
    local function switchSpells(dual)
        if dual and not compared then
            compared=P.spellComparison(original,reference,myTotal)
            if not compared then return end
            compared.maximum=1
            for _,a in ipairs(compared) do
                compared.maximum=math.max(compared.maximum,a.share,a.other)
                local spell=type(a.id)=="number" and a.id>1 and C_Spell.GetSpellInfo(a.id)
                a.icon=a.icon or spell and spell.iconID or 132223
                a[2]=a.mine and fmt(a.share).." %" or "—"
                a[3]=a.theirs and ("|cff70b0f0"..fmt(a.other).." %|r") or "—"
                a[4]=(a.mine and fmt(a.amount/secondsPlayed) or "—").." / "..(a.theirs and fmt(a.rate) or "—")
            end
        end
        entries,firstSpell=dual and compared or original,1
        rows[0][2]:SetText(dual and "Toi" or "Part")
        rows[0][3]:SetText(dual and "|cff70b0f0All Stars|r" or "Dégâts")
        rows[0][4]:SetText(dual and "DPS · toi / n° 1" or "DPS")
        vs.caption:SetText(dual and "Mes dégâts" or "Comparer All Stars")
        totals:SetText(dual and ("DPS    "..fmt(myTotal/secondsPlayed).." / "..fmt(reference.dps))
            or ("%.0f Dégâts     ·     %s DPS"):format(myTotal,fmt(myTotal/secondsPlayed)))
        pageSpells(0)
    end
    vs:SetScript("OnClick",function() switchSpells(entries==original) end)
    local function showSpells(parent,name,data)
        closeLink()
        returnTo=parent
        parent:Hide()
        spells:Show()
        entries,firstSpell={},1
        original,compared,reference=nil,nil,nil
        rows[0][2]:SetText("Part")
        vs.caption:SetText("Comparer All Stars")
        vs:Hide()
        caption:SetWidth(780)
        local rates=P.sources and data.key and P.sources[data.key]
        if data.packed then
            rates=P.unpackSpells(data.packed)
            for id,value in pairs(rates) do rates[id]=value/10 end
        end
        local unit=data.healing and "HPS" or "DPS"
        local amountName=data.healing and "Soins" or "Dégâts"
        rows[0][3]:SetText(amountName)
        rows[0][4]:SetText(unit)
        local total=data.damage or data.amount or 0
        local seconds=data.seconds or data.duration or 0
        estimated=rates~=nil
        if rates then total=data.dps*seconds end
        totals:SetText(total>0 and seconds>0 and (("%.0f %s     ·     %s %s"):format(total,amountName,fmt(total/seconds),unit)) or "")
        local info=data.healing and ("    ·    Dissipations   "..(data.dispels or "—")
            ..(data.overheal and "    ·    Sursoin   "..data.overheal or "")) or ""
        caption:SetText(name..(seconds>0 and ("    ·    "..fmt(total/seconds).." "..unit) or "")..info)
        local sum=0
        local function add(id,amount)
            local spell=type(id)=="number" and id>1 and C_Spell.GetSpellInfo(id)
            local title=(data.packed and P.starNames[id]) or (rates and P.sourceNames and P.sourceNames[id]) or spell and spell.name or (type(id)=="string" and id or (id==0 or id==1) and "Mêlée" or "Sort "..id)
            entries[#entries+1]={title,fmt(100*amount/total).." %",("%.0f"):format(amount),fmt(amount/seconds),
                icon=id~=1 and spell and spell.iconID or 132223,amount=amount,id=id}
            sum=sum+amount
        end
        if total>0 and seconds>0 then
            for id,amount in pairs(rates or P.unpackSpells(data.spells) or {}) do add(id,rates and amount*seconds or amount) end
            if not rates and sum>0 and total-sum>1 then add("Non détaillé",total-sum) end
        end
        table.sort(entries,function(a,b) return a.amount>b.amount end)
        if parent==body and data.scope=="P" and data.win and #entries>0 and sum>0 then
            local top=P.topRecord(data)
            if top and top.sourceData and top.sourceData.packed and top.sourceData.packed~="" and top.dps>0 then
                original,reference,secondsPlayed,myTotal=entries,top.sourceData,seconds,total
                caption:SetWidth(600)
                vs:Show()
            end
        end
        pageSpells(0)
    end
    button(spells,20,60,146,30,"<  Retour"):SetScript("OnClick",function()
        spells:Hide()
        returnTo:Show()
        if P.refresh then P.refresh() end
    end)
    local damageButton=button(body,318,500,190,26,"Dégâts par sort")
    damageButton:SetScript("OnClick",function()
        if chosen.run then showSpells(body,"Packs · "..chosen.zone,chosen.run.trash or {})
        else showSpells(body,chosen.boss,chosen) end
    end)

    profileDamage:SetScript("OnClick",function()
        if fightData then showSpells(profile,fightName,fightData) end
    end)
    local missing=label(body,318,502,190,"Sans détail par sort",muted,"GameFontHighlightSmall","RIGHT")
    local expanded=P.db.expanded==true
    local toggle=button(body,750,490,205,27,"Détails du combat")
    local cached,ordered
    local function render(reuse)
        f:SetScript("OnUpdate",nil)
        if not reuse then cached,ordered=nil,nil end
        closeLink()
        status:SetText(P.db.status or "")
        for i,b in ipairs(tabs) do paint(b,mode==i) end
        if spells:IsShown() then return end
        if mode==3 then return end
        if mode==5 then showStars() return end
        for _,h in ipairs(headers) do
            h:Show()
            paint(h,h.key==sortKey)
            local title=(h.key=="boss" and mode==4) and "Donjon / boss" or h.title
            h.text:SetText(title..(h.key==sortKey and (ascending and " ^" or " v") or ""))
        end
        local list=reuse and cached
        if not list then
            list={}
            local q=query:GetText():lower()
            local function include(r)
                if q=="" or (r.zone.." "..r.boss.." "..r.player):lower():find(q,1,true) then
                    list[#list+1]={r=r,n=#list+1}
                end
            end
            local visits,imports,bosses=P.db.visits,P.db.rows,P.db.bosses
            local known={}
            local visitLimit=(mode==4 or mode==1 and #imports>0) and #visits or 0
            local limit=(mode==1 or mode==4) and #bosses or 0
            local visit,import,index=0,0,0
            local buildOrder
            local function advance()
                if visit<visitLimit then
                    local last=math.min(visit+500,visitLimit)
                    for i=visit+1,last do
                        local v=visits[i]
                        if #imports>0 then P.noteDungeon(known,v) end
                        if mode==4 and P.dungeon(v) then
                            if q=="" and sortKey=="day" then
                                list[#list+1]={visit=i,n=#list+1,day=date("%Y-%m-%d",v[1]),stamp=v[1]}
                            else
                                include(P.visitRow(i,v))
                            end
                            if chosen and chosen.run==v then chosen=P.visitRow(i,v) end
                        end
                    end
                    visit=last
                    if visit<visitLimit then return false end
                end
                if import<#imports then
                    local last=math.min(import+500,#imports)
                    for i=import+1,last do
                        local r=imports[i]
                        if mode==2 and r.scope=="G" or r.scope=="P" and mode~=2
                            and P.importDungeon(r,known)==(mode==4) then include(r) end
                    end
                    import=last
                    if import<#imports then return false end
                end
                if index<limit then
                    local last=math.min(index+1500,limit)
                    for i=index+1,last do
                        local t=bosses[i]
                        local v=P.db.visits[t[1]]
                        if P.dungeon(v)==(mode==4) then
                            if q=="" or (v[3].." "..t[3].." "..t[12]):lower():find(q,1,true) then
                                list[#list+1]=i
                            end
                            if chosen and chosen.visit==t[1] and chosen.stamp==t[4] then chosen=P.unpackBoss(t) end
                        end
                    end
                    index=last
                    if index<limit then return false end
                end
                if #list<=512 then
                    P.sortRows(list,sortKey,ascending)
                    return true
                end
                if not buildOrder then buildOrder,ordered=P.pageOrder(list,sortKey,ascending) end
                return buildOrder(750)
            end
            if not advance() then
                total=0
                count:SetText("Tri en cours…")
                page:SetText("")
                for _,b in ipairs(buttons) do b:Hide() end
                for _,t in ipairs(detail) do t:SetText("") end
                restore:Hide()
                compare:Hide()
                toggle:Hide()
                damageButton:Hide()
                missing:Hide()
                f:SetScript("OnUpdate",function()
                    if advance() then
                        cached=list
                        render(true)
                    end
                end)
                return
            end
            cached=list
        end
        restore:SetShown(mode==1 and #list==0 and query:GetText()=="" and P.seed~=nil)
        total=#list
        count:SetText(#list..(mode==4 and " relevés" or " combats"))
        if offset>=#list then offset=0 end

        for i,b in ipairs(buttons) do
            local item
            if ordered then item=ordered(i+offset) else item=list[i+offset] end
            local r=item and P.listRecord(item)
            if not chosen then chosen=r end
            b.record=r
            b:SetShown(r~=nil)
            if r then
                paint(b,r==chosen or (r.visit and r.visit==chosen.visit and r.stamp==chosen.stamp))
                b.day:SetText(r.day:sub(9).."/"..r.day:sub(6,7))
                local score=r.parse
                b.parse:SetText(score or "")
                if score then
                    color(b.parse,score>=95 and "ff8000" or score>=75 and "a335ee"
                        or score>=50 and "3399ff" or score>=25 and "1eff00" or "b0b0b0")
                end
                b.title:SetText((r.run and "Global · " or r.win and "" or "Échec · ")..r.boss)
                b.sub:SetText(r.run and ("Niv. "..r.playerLevel.."   ·   "..r.run[9].." victoires") or (r.zone.."   ·   "..r.player))
                b.rate:SetText(fmt(r.dps)..(r.run and r.run.global and r.run.global.partial and "*" or ""))
                b.level:SetText(r.level or "—")
            end
        end
        page:SetText(#list>0 and ((offset+1).." – "..math.min(offset+7,#list).." sur "..#list) or "Aucun combat trouvé")
        local r=chosen
        local data=r and (r.run and r.run.trash or r)
        local parts=data and (data.spells or (P.sources and data.key and P.sources[data.key]))
        local available=type(parts)=="table" and next(parts)~=nil or type(parts)=="string" and parts~=""
        damageButton:SetShown(available)
        missing:SetShown(r~=nil and not available)
        damageButton.caption:SetText(r and r.run and "Dégâts des packs" or "Dégâts par sort")
        local personalMode=(mode==1 or mode==4) and r and not r.run or false
        compare:SetShown(personalMode and not expanded)
        toggle:SetShown(personalMode)
        toggle.caption:SetText(expanded and "Comparaisons" or "Détails du combat")
        color(detail[4],teal)
        for _,t in ipairs(detail) do t:SetText("") end
        if not r then
            detail[1]:SetText(mode==4 and "Aucune sortie" or mode==2 and "Historique de guilde" or "Historique personnel")
            if query:GetText()~="" then detail[2]:SetText("Essaie un autre filtre.")
            elseif mode==1 and P.seed then
                detail[2]:SetText("Lot privé disponible")
                detail[3]:SetText(P.seed:match("^P;[^;]+;[^;]+;[^;]+;([^;]+)") or "")
                detail[5]:SetText("À charger sur ce personnage")
                detail[6]:SetText("uniquement si c’est le tien.")
                if P.seedError then status:SetText(P.seedError) end
            else
                detail[2]:SetText(mode==2 and "Ajoute un lot dans Importer." or mode==4 and "Entre en instance de ton niveau." or "Aucun boss enregistré.")
            end
            return
        end
        if r.run then
            local v=r.run
            local info={r.zone,r.day.."   ·   Niveau "..r.playerLevel,
                ("Temps sur place   %d min %02d"):format(math.floor(r.duration/60),r.duration%60),
                fmt(r.dps).." DPS sur boss",v[9].." victoires   ·   "..v[10].." échecs",
                v[13].." victoires mesurées","iLvl initial   "..(r.level or "—"),"Méthode",
                "Dégâts cumulés sur les victoires","divisés par leur durée cumulée.",
                "Hors packs et temps de trajet.", ""}
            local g=v.global
            if g then
                info[4]=fmt(r.dps).." DPS en combat"
                info[5]=fmt(r.elapsedDps).." DPS sur toute la visite"
                info[6]=g.count.." segments   ·   "..math.floor(g.seconds+.5).." s de combat"
                info[7]=("%.0f dégâts   ·   iLvl %s"):format(g.damage,r.level or "—")
                if g.count==0 then info[7]="Dégâts indisponibles" end
                info[8]="Boss vaincus   ·   "..fmt(r.bossDps).." DPS"
                info[9]=v[13].."/"..v[9].." mesurés   ·   "..v[10].." échecs"
                info[10]=g.partial and "* Relevé partiel" or "Packs et boss inclus"
                info[11]="Visite = pauses et trajets inclus"
                info[12]=v.trash and ("Packs    "..fmt(v.trash.damage/v.trash.seconds).." DPS") or "Packs non mesurés"
            end
            for i,t in ipairs(detail) do t:SetText(info[i]) end
            return
        end
        if personalMode and not expanded then
            showComparison(r)
            topLink:SetShown(P.topRecord(r)~=nil)
            return
        end
        local median,n=P.compare(r)
        local guild,gn=P.compare(r,true)
        local delta=median and median>0 and ((r.dps/median-1)*100)
        local duration=("%d:%02d"):format(math.floor(r.duration/60),r.duration%60)
        local lines={r.boss,r.player.."   ·   "..r.spec.."   ·   "..r.zone,
            r.day.."   ·   "..(r.win and "Victoire" or "Échec").."   ·   "..r.source,
            (r.parse and "Parse "..r.parse or "Sans parse").."     |cffffffff"..fmt(r.dps).." DPS|r",
            "Durée   "..duration.."      Équipement   "..(r.level or "—").." iLvl",
            "Activité   "..(r.active and fmt(r.active).." %" or "—"),
            r.amount and ("Dégâts   "..("%.0f"):format(r.amount)) or r.dps and ("Montants estimés   "..("%.0f"):format(r.dps*r.duration)) or "",
            "À équipement proche   ·   iLvl ±1","","","",""}
        if median or guild then
            lines[9]=median and ("Médiane    "..fmt(median).." DPS sur "..n.." combat(s)") or ""
            lines[10]=delta and change(delta,("%+.1f %% sur la médiane"):format(delta)) or ""
            lines[11]=guild and ("Guilde    "..fmt(guild).." DPS ("..gn..")") or ""
        else
            local rates=P.sources and r.key and P.sources[r.key]
            local sources={}
            for id,value in pairs(rates or P.unpackSpells(r.spells) or {}) do
                local spell=type(id)=="number" and id>1 and C_Spell.GetSpellInfo(id)
                local name=(rates and P.sourceNames and P.sourceNames[id]) or spell and spell.name
                    or (id==1 or id==0) and "Mêlée" or tostring(id)
                sources[#sources+1]={name,rates and value or value/r.duration}
            end
            table.sort(sources,function(a,b) return a[2]>b[2] end)
            if #sources>0 and r.dps and r.dps>0 then
                lines[8]="Principales sources    ·    Part et DPS"
                for i=1,math.min(3,#sources) do
                    local name,value=sources[i][1],sources[i][2]
                    lines[8+i]=("|cffffffff%s %%|r     %s DPS     %s"):format(fmt(100*value/r.dps),fmt(value),name)
                end
            else
                lines[8]="Historique du boss"
                local best=P.personalBest(r)
                lines[9]=best and ("Record    "..fmt(best.dps).." DPS    ·    "..best.day) or "Aucune victoire comparable"
                lines[10]="Aucun relevé antérieur à iLvl ±1"
            end
        end
        color(detail[4],scoreColor(r.parse))
        for i,t in ipairs(detail) do t:SetText(lines[i]) end
    end
    toggle:SetScript("OnClick",function() closeLink() expanded=not expanded P.db.expanded=expanded render(true) end)
    for i=1,7 do
        local b=button(body,20,124+(i-1)*53,490,50)
        b.day=label(b,6,15,47,"",muted,"GameFontHighlightSmall")
        b.parse=label(b,57,15,47,"",white,"GameFontNormalLarge","CENTER")
        b.title=label(b,110,5,219,"",white)
        b.sub=label(b,110,24,219,"",muted,"GameFontHighlightSmall")
        b.rate=label(b,333,15,73,"",teal,nil,"RIGHT")
        b.level=label(b,424,15,46,"",white,nil,"RIGHT")
        b:SetScript("OnClick",function(self)
            closeLink()
            chosen=self.record
            render(true)
        end)
        buttons[i]=b
    end
    for _,h in ipairs(headers) do
        h:SetScript("OnClick",function(self)
            if sortKey==self.key then ascending=not ascending else ascending=self.key=="boss" end
            sortKey=self.key
            chosen,offset=nil,0
            render()
        end)
    end
    local function move(step)
        if total==0 then return end
        if step>0 and offset+7>=total then return end
        offset=math.max(0,offset+step)
        chosen=nil
        render(true)
    end
    restore:SetScript("OnClick",function() P.restore(true) render() end)
    f:EnableMouseWheel(true)
    f:SetScript("OnMouseWheel",function(_,delta)
        if delta==0 then return end
        if spells:IsShown() then pageSpells(delta>0 and -14 or 14) return end
        if mode==3 or profile:IsShown() then return end
        local direction=delta>0 and -1 or 1
        if mode==5 then changeStars(first+direction*10) else move(direction*7) end
    end)
    prev:SetScript("OnClick",function() move(-7) end)
    nextPage:SetScript("OnClick",function() move(7) end)
    query:SetScript("OnTextChanged",function() offset=0 chosen=nil render() end)
    label(imp,22,78,770,"Importer des victoires   /   format PB1",gold,"GameFontNormalLarge")
    label(imp,22,109,770,"Une ligne par joueur et par boss. Utilise P pour toi ou G pour la guilde. Les liens seuls ne suffisent pas.",white)
    label(imp,22,137,780,"P;date;rapport;combat;joueur;spé;instance;boss;mode;secondes;DPS;iLvl;parse;activité;historique;CLASSE;niveau",muted,"GameFontHighlightSmall")
    box(imp,20,171,780,202,.05,.055,.06)
    local scroll=CreateFrame("ScrollFrame",nil,imp,"UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT",30,-180)
    scroll:SetSize(735,182)
    local input=CreateFrame("EditBox",nil,scroll)
    input:SetSize(730,180)
    input:SetMultiLine(true)
    input:SetFontObject(ChatFontNormal)
    input:SetAutoFocus(false)
    input:SetScript("OnEscapePressed",function(self) self:ClearFocus() end)
    scroll:SetScrollChild(input)
    local msg=label(imp,22,385,770,"",teal)
    local preview=button(imp,20,420,150,32,"Vérifier")
    local confirm=button(imp,181,420,150,32,"Enregistrer")
    if P.seed and not P.db.seeded then
        local preset=button(imp,342,420,220,32,"Préremplir le lot privé")
        preset:SetScript("OnClick",function() input:SetText(P.seed) end)
    end
    local batch
    input:SetScript("OnTextChanged",function() batch=nil msg:SetText("") end)
    preview:SetScript("OnClick",function()
        local err
        batch,err=P.parse(input:GetText())
        if not batch then msg:SetText(err) return end
        local n,dup,warn=P.add(batch,true)
        if warn>0 then
            msg:SetText(warn.." doublon(s) possible(s) entre rapports. Vérifie les combats avant de confirmer.")
            return
        end
        msg:SetText(n.." ajout(s)   ·   "..dup.." doublon(s) ignoré(s)")
    end)
    confirm:SetScript("OnClick",function()
        if not batch then msg:SetText("Vérifie le lot avant de l’enregistrer.") return end
        local n=P.add(batch)
        batch=nil
        input:SetText("")
        input:ClearFocus()
        msg:SetText(n.." combat(s) ajouté(s).")
    end)
    for position,i in ipairs({1,4,2,5,3}) do
        local name=({"Raid","Guilde","Importer","Donjons","All Stars"})[i]
        local b=button(f,197+(position-1)*154,11,147,31,name)
        tabs[i]=b
        b:SetScript("OnClick",function()
            closeLink()
            spells:Hide()
            profile:Hide()

            mode=i
            chosen=nil
            offset=0
            query:ClearFocus()
            if query:GetText()~="" then query:SetText("") end
            input:ClearFocus()
            body:SetShown(mode~=3 and mode~=5)
            stars:SetShown(mode==5)
            imp:SetShown(mode==3)
            render()
        end)
    end
    P.refresh=function() if f:IsShown() then render() end end
    f:SetScript("OnShow",function() render() end)
    f:SetScript("OnHide",function()
        f:SetScript("OnUpdate",nil)
        cached,ordered=nil,nil
    end)
    render()
end
SLASH_PERSONALBEST1="/pbest"
SLASH_PERSONALBEST2="/personalbest"
SlashCmdList.PERSONALBEST=function()
    if not P.db then return end
    P.restore()
    if not frame then build() else frame:SetShown(not frame:IsShown()) end
end
