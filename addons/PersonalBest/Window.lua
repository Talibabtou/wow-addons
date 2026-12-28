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
    local gold,white,muted,teal="ffd36a","fff4db","cbbda2","a5e894"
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
        b.bg=box(b,0,0,w,h,.31,.065,.045)
        if text then
            box(b,0,0,w,1,.75,.49,.21)
            box(b,0,h-1,w,1,.48,.28,.10)
            b:SetPushedTexture("Interface\\Buttons\\UI-Panel-Button-Down")
        end
        b:SetHighlightTexture("Interface\\Buttons\\UI-Listbox-Highlight2")
        if text then b.caption=label(b,0,(h-20)/2,w,text,gold,nil,"CENTER") end
        return b
    end
    local function paint(b,active)
        if b.caption then
            if active then b.bg:SetColorTexture(.52,.105,.05,1)
            else b.bg:SetColorTexture(.19,.10,.065,1) end
            color(b.caption,active and white or gold)
        elseif active then b.bg:SetColorTexture(.32,.213,.081,1)
        else b.bg:SetColorTexture(.119,.093,.076,1) end
    end
    f:SetBackdrop({bgFile="Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile="Interface\\DialogFrame\\UI-DialogBox-Border",edgeSize=26,
        tile=true,tileSize=32,insets={left=5,right=5,top=5,bottom=5}})
    f:SetBackdropColor(.97,.84,.68,1)
    box(f,9,9,982,556,.065,.045,.032)
    box(f,12,48,976,1,.57,.37,.14)
    box(f,12,540,976,1,.45,.28,.12)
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
        box(parent,20,99,490,22,.20,.14,.08)
        box(parent,522,99,458,432,.38,.26,.12)
        box(parent,523,100,456,430,.074,.054,.04)
        box(parent,542,137,418,1,.42,.29,.12)
        box(parent,542,216,418,1,.42,.29,.12)
        box(parent,542,349,418,1,.42,.29,.12)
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
    local page=label(body,125,502,340,"",muted)
    local status=label(f,20,542,958,"",muted,"GameFontHighlightSmall")
    local function fmt(v)
        return v and (("%.1f"):format(v):gsub("%.",",")) or "—"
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
    box(profile,20,103,470,413,.09,.07,.05)
    box(profile,502,103,477,413,.09,.07,.05)
    box(profile,20,103,470,31,.22,.14,.08)
    box(profile,502,103,477,31,.22,.14,.08)
    local encounterTitle=label(profile,33,108,284,"",gold)
    label(profile,326,108,66,"Parse",muted,nil,"RIGHT")
    label(profile,399,108,78,"DPS",gold,nil,"RIGHT")
    label(profile,516,108,445,"Équipement du profil",gold)
    label(profile,516,519,460,"Les objets peuvent différer de ceux portés lors des records.",muted,"GameFontHighlightSmall")
    local fights,gear={},{}
    for i=1,13 do
        local y=139+(i-1)*28
        if i%2==0 then box(profile,21,y-2,468,26,.14,.11,.08) end
        fights[i]={label(profile,33,y,288,""),label(profile,326,y,66,"",muted,nil,"RIGHT"),
            label(profile,399,y,78,"",teal,nil,"RIGHT")}
    end
    for i=1,17 do
        local b=button(profile,510,137+(i-1)*22,461,21)
        paint(b,false)
        b.item=label(b,8,0,443,"","e0c3ff")
        b:SetScript("OnEnter",function(self)
            GameTooltip:SetOwner(self,"ANCHOR_RIGHT")
            GameTooltip:SetHyperlink("item:"..self.itemID)
            GameTooltip:Show()
        end)
        b:SetScript("OnLeave",function() GameTooltip:Hide() end)
        gear[i]=b
    end
    local function leader(row)
        local names=P.names and P.names[(role-1)*3+raid]
        return names and names[row[1]] or "Premier de la spé"
    end
    local function openProfile()
        local row=board(raid)[selected]
        stars:Hide()
        profile:Show()
        player:SetText(leader(row).."   ·   "..P.specs[row[1]])
        rank:SetText("Niv. "..row[7].."   ·   1er spé   ·   #"..row[2].." "..roleNames[role].."   ·   "..points(row).." pts")
        encounterTitle:SetText(raidNames[raid].."   ·   Meilleurs DPS")
        local results={}
        for _,entry in ipairs(row[6]) do results[entry[1]]=entry end
        for i,line in ipairs(fights) do
            local ref=board(raid)[1][6][i]
            local hit=ref and results[ref[1]]
            line[1]:SetText(ref and P.encounters[ref[1]] or "")
            line[2]:SetText(hit and hit[3] or "")
            line[3]:SetText(ref and fmt(hit and hit[2]) or "")
        end
        for i,b in ipairs(gear) do
            local id=row[5][i]
            b.itemID=id
            b:SetShown(id~=nil)
            if id then b.item:SetText(P.items[id]) end
        end
    end
    local open=button(stars,549,462,408,32,"Profil, boss et équipement")
    open:SetScript("OnClick",openProfile)
    back:SetScript("OnClick",function() profile:Hide() stars:Show() end)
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
                line.rank:SetText("#"..row[2])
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
        summary[4]:SetText("Meilleur rang mondial   #"..row[2])
        summary[5]:SetText(row[4]..(row[4]==1 and " place" or " places").." dans le top 100")
        summary[6]:SetText("Meilleur rang de la spé par raid")
        for i,zone in ipairs(raidNames) do
            local result="hors top 100"
            for _,other in ipairs(board(i)) do
                if other[1]==row[1] then result="#"..other[2].."   ·   "..points(other).." pts" break end
            end
            summary[6+i]:SetText(zone.."   "..result)
            color(summary[6+i],i==raid and gold or muted)
        end
        summary[10]:SetText(leader(row).."    ·    Niveau "..row[7])
        starPage:SetText(first.." – "..math.min(first+9,#data).." sur "..#data.." spécialisations  ")
        status:SetText("Warcraft Logs Forever   ·   "..P.asOf.."   ·   Top 100 par rôle, toutes régions")
    end
    local function changeStars(start)
        if start<1 or start>#board(raid) then return end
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
    local cached
    local function render(reuse)
        status:SetText(P.db.status or "")
        for i,b in ipairs(tabs) do paint(b,mode==i) end
        if mode==3 then return end
        if mode==5 then showStars() return end
        for _,h in ipairs(headers) do
            h:SetShown(mode~=4 or h.key~="parse")
            paint(h,h.key==sortKey)
            local title=(h.key=="boss" and mode==4) and "Instance" or h.title
            h.text:SetText(title..(h.key==sortKey and (ascending and " ^" or " v") or ""))
        end
        local list=reuse and cached
        if not list then
            list={}
            local q=query:GetText():lower()
            local function include(r)
                if (r.zone.." "..r.boss.." "..r.player):lower():find(q,1,true) then
                    list[#list+1]={r=r,n=#list+1}
                end
            end
            if mode==4 then
                for i,v in ipairs(P.db.visits) do
                    local row=P.visitRow(i,v)
                    include(row)
                    if chosen and chosen.run==v then chosen=row end
                end
            else
                for _,r in ipairs(P.db.rows) do
                    if r.scope==(mode==1 and "P" or "G") then include(r) end
                end
                if mode==1 then
                    for _,t in ipairs(P.db.bosses) do
                        local row=P.unpackBoss(t)
                        include(row)
                        if chosen and chosen.visit==t[1] and chosen.stamp==t[4] then chosen=row end
                    end
                end
            end
            P.sortRows(list,sortKey,ascending)
            cached=list
        end
        restore:SetShown(mode==1 and #list==0 and query:GetText()=="" and P.seed~=nil)
        total=#list
        count:SetText(#list..(mode==4 and " sorties" or " combats"))
        if offset>=#list then offset=0 end
        if not chosen then chosen=list[offset+1] and list[offset+1].r end
        for i,b in ipairs(buttons) do
            local item=list[i+offset]
            local r=item and item.r
            b.record=r
            b:SetShown(r~=nil)
            if r then
                paint(b,r==chosen)
                b.day:SetText(r.day:sub(9).."/"..r.day:sub(6,7))
                local score=r.parse
                b.parse:SetText(score or "")
                if score then
                    color(b.parse,score>=99 and "ff80be" or score>=95 and "ff9700" or score>=75 and "bc79ff"
                        or score>=50 and "55aaff" or score>=25 and "67e745" or "b0b0b0")
                end
                b.title:SetText((r.win and "" or "Échec · ")..r.boss)
                b.sub:SetText(r.run and ("Niv. "..r.playerLevel.."   ·   "..r.run[9].." victoires") or (r.zone.."   ·   "..r.player))
                b.rate:SetText(fmt(r.dps)..(r.run and r.run.global and r.run.global.partial and "*" or ""))
                b.level:SetText(r.level or "—")
            end
        end
        page:SetText(#list>0 and ((offset+1).." – "..math.min(offset+7,#list).." sur "..#list.."   ·   Molette pour défiler") or "Aucun combat trouvé")
        local r=chosen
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
                info[12]="Détail des boss dans Personnel"
            end
            for i,t in ipairs(detail) do t:SetText(info[i]) end
            return
        end
        local median,n=P.compare(r)
        local guild,gn=P.compare(r,true)
        local delta=median and median>0 and ((r.dps/median-1)*100)
        local level=r.playerLevel and ("   ·   Niv. "..r.playerLevel) or ""
        local lines={r.boss,r.player.."   ·   "..r.spec..level,r.zone.."   ·   "..r.day.."   ·   "..(r.win and "Victoire" or "Échec"),
            fmt(r.dps).." DPS"..(r.parse and ("     /     Parse "..r.parse) or ""),
            ("Durée    %d:%02d"):format(math.floor(r.duration/60),r.duration%60),
            r.level and ("Équipement    iLvl "..r.level) or "",
            r.active and ("Activité    "..fmt(r.active).." %") or "",
            "Sur ce boss",r.source=="WCL" and "Source    Warcraft Logs" or "Source    Compteur de jeu","","",""}
        if median or guild then
            lines[8]="À équipement proche    ·    iLvl ±1"
            lines[9]=median and ("Médiane    "..fmt(median).." DPS sur "..n.." combat(s)") or ""
            lines[10]=delta and ("%+.1f %% sur la médiane"):format(delta) or ""
            lines[11]=guild and ("Guilde    "..fmt(guild).." DPS ("..gn..")") or ""
        else
            local best,high,wins=nil,nil,0
            for _,entry in ipairs(list) do
                local v=entry.r
                if v.win and v.boss==r.boss and v.zone==r.zone and v.player==r.player and v.spec==r.spec
                    and v.playerLevel==r.playerLevel and v.source==r.source and v.mode==r.mode then
                    wins=wins+1
                    if v.dps and (not best or v.dps>best) then best=v.dps end
                    if v.parse and v.metric==r.metric and (not high or v.parse>high) then high=v.parse end
                end
            end
            lines[8]=wins>1 and ("Sur ce boss   ·   "..wins.." victoires") or "Relevé"
            if wins>1 and best then lines[10]="Meilleur DPS    "..fmt(best) end
            if wins>1 and high then lines[11]="Meilleur parse    "..high end
            if wins<=1 and r.report then
                local top,sum,count=nil,0,0
                for _,v in ipairs(P.db.rows) do
                    if v.report==r.report and v.player==r.player and v.zone==r.zone and v.scope==r.scope
                        and v.spec==r.spec and v.parse and v.metric==r.metric then
                        count,sum=count+1,sum+v.parse
                        if not top or v.parse>top.parse then top=v end
                    end
                end
                if count>1 then
                    lines[8]="Dans ce rapport   ·   "..count.." combats classés"
                    lines[9]="Parse moyen    "..fmt(sum/count)
                    lines[10]="Meilleur parse    "..top.parse.."   ·   "..top.boss
                    lines[11]=r.metric=="rapport" and "Warcraft Logs   ·   Parses du rapport" or "Warcraft Logs   ·   Parses historiques"
                elseif r.parse then
                    lines[10]=r.metric=="rapport" and "Parse du rapport" or "Parse historique"
                end
            end
        end
        if r.inferredLevel then lines[12]="Niveau déduit du raid" end
        for i,t in ipairs(detail) do t:SetText(lines[i]) end
    end
    for i=1,7 do
        local b=button(body,20,124+(i-1)*53,490,50)
        b.day=label(b,6,15,47,"",muted,"GameFontHighlightSmall")
        b.parse=label(b,57,15,47,"",white,nil,"CENTER")
        b.title=label(b,110,5,219,"",white)
        b.sub=label(b,110,24,219,"",muted,"GameFontHighlightSmall")
        b.rate=label(b,333,15,73,"",teal,nil,"RIGHT")
        b.level=label(b,424,15,46,"",white,nil,"RIGHT")
        b:SetScript("OnClick",function(self) chosen=self.record render(true) end)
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
        if step>0 and offset+7>=total then return end
        offset=math.max(0,offset+step)
        chosen=nil
        render(true)
    end
    restore:SetScript("OnClick",function() P.restore(true) render() end)
    f:EnableMouseWheel(true)
    f:SetScript("OnMouseWheel",function(_,delta)
        if delta==0 or mode==3 or profile:IsShown() then return end
        local direction=delta>0 and -1 or 1
        if mode==5 then changeStars(first+direction*10) else move(direction*7) end
    end)
    prev:SetScript("OnClick",function() move(-7) end)
    nextPage:SetScript("OnClick",function() move(7) end)
    query:SetScript("OnTextChanged",function() offset=0 chosen=nil render() end)
    label(imp,22,78,770,"Importer des victoires   /   format PB1",gold,"GameFontNormalLarge")
    label(imp,22,109,770,"Une ligne par joueur et par boss. Utilise P pour toi ou G pour la guilde. Les liens seuls ne suffisent pas.",white)
    label(imp,22,137,780,"P;date;rapport;combat;joueur;spé;instance;boss;mode;secondes;DPS;iLvl;parse;activité;historique;CLASSE;niveau",muted,"GameFontHighlightSmall")
    box(imp,20,171,780,202,.11,.08,.05)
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
    for i,name in ipairs({"Personnel","Guilde","Importer","Sorties","All Stars"}) do
        local b=button(f,197+(i-1)*154,11,147,31,name)
        tabs[i]=b
        b:SetScript("OnClick",function()
            profile:Hide()
            if i==4 and sortKey=="parse" then sortKey,ascending="day",false end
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
    f:SetScript("OnHide",function() cached=nil end)
    render()
end
SLASH_PERSONALBEST1="/pbest"
SLASH_PERSONALBEST2="/personalbest"
SlashCmdList.PERSONALBEST=function()
    if not P.db then return end
    P.restore()
    if not frame then build() else frame:SetShown(not frame:IsShown()) end
end
