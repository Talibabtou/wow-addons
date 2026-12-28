local _,P=...
local frame
local function build()
    local f=CreateFrame("Frame","PersonalBestWindow",UIParent)
    frame=f
    f:SetSize(820,502)
    f:SetPoint("CENTER")
    f:SetFrameStrata("DIALOG")
    f:EnableMouse(true)
    f:SetMovable(true)
    f:SetClampedToScreen(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart",f.StartMoving)
    f:SetScript("OnDragStop",f.StopMovingOrSizing)
    table.insert(UISpecialFrames,"PersonalBestWindow")
    local gold,white,muted,teal="f4c568","f1f3f5","acbccc","69d8c0"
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
        b.bg=box(b,0,0,w,h,.12,.17,.22)
        b:SetHighlightTexture("Interface\\Buttons\\UI-Listbox-Highlight2")
        if text then b.caption=label(b,0,(h-20)/2,w,text,gold,nil,"CENTER") end
        return b
    end
    local function paint(b,active)
        if active then b.bg:SetColorTexture(.13,.30,.32,1)
        else b.bg:SetColorTexture(.095,.135,.18,1) end
    end
    box(f,0,0,820,502,.055,.078,.11)
    box(f,0,0,820,2,.87,.65,.29)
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
    local count=label(body,520,64,278,"",teal,nil,"RIGHT")
    label(body,24,100,100,"DATE",muted,"GameFontHighlightSmall")
    label(body,104,100,230,"RENCONTRE",muted,"GameFontHighlightSmall")
    label(body,353,100,80,"DPS",muted,"GameFontHighlightSmall","RIGHT")
    label(body,444,100,54,"ILVL",muted,"GameFontHighlightSmall","RIGHT")
    box(body,526,103,1,325,.19,.25,.30)
    local detail={}
    for i,y in ipairs({105,134,157,191,218,241,266,303,328,354,383,408}) do
        detail[i]=label(body,546,y,258,"",({gold,white,muted,teal,white,white,muted,gold,white,teal,muted,muted})[i],
            i==4 and "GameFontNormalLarge" or "GameFontHighlight")
    end
    local prev=button(body,20,432,42,25,"<")
    local nextPage=button(body,69,432,42,25,">")
    local total=0
    local page=label(body,125,435,340,"",muted)
    local status=label(f,20,470,775,"",muted,"GameFontHighlightSmall")
    local function fmt(v)
        return v and (("%.1f"):format(v):gsub("%.",",")) or "—"
    end
    local function render()
        status:SetText(P.db.status or "Capture locale des boss   •   Aucun envoi en ligne")
        for i,b in ipairs(tabs) do paint(b,mode==i) end
        if mode==3 then return end
        local list={}
        local q=query:GetText():lower()
        for idx,r in ipairs(P.db.rows) do
            if r.scope==(mode==1 and "P" or "G") and
                (r.zone.." "..r.boss.." "..r.player):lower():find(q,1,true) then
                list[#list+1]={r=r,n=idx}
            end
        end
        table.sort(list,function(a,b)
            if a.r.day~=b.r.day then return a.r.day>b.r.day end
            return a.n<b.n
        end)
        total=#list
        count:SetText(#list.." combats")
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
                b.title:SetText((r.win and "" or "Échec · ")..r.boss)
                b.sub:SetText(r.zone.."   ·   "..r.player)
                b.rate:SetText(fmt(r.dps))
                b.level:SetText(r.level or "—")
            end
        end
        page:SetText(#list>0 and ((offset+1).." – "..math.min(offset+7,#list).." sur "..#list) or "Aucun combat trouvé")
        local r=chosen
        for _,t in ipairs(detail) do t:SetText("") end
        if not r then
            detail[1]:SetText(mode==2 and "Historique de guilde" or "Historique personnel")
            detail[2]:SetText("Ajoute des relevés via Importer.")
            return
        end
        local median,n=P.compare(r)
        local delta=median and median>0 and ((r.dps/median-1)*100)
        local lines={r.boss,r.player.."   ·   "..r.spec,r.day.."   ·   "..r.source,
            fmt(r.dps).." DPS",("Durée   %d:%02d     iLvl   %s"):format(math.floor(r.duration/60),r.duration%60,r.level or "—"),
            "Activité   "..(r.active and fmt(r.active).." %" or "—"),
            (r.metric=="rapport" and "Parse du rapport   " or "Parse historique   ")..(r.parse or "—").."     •     "..(r.win and "Victoire" or "Échec"),
            "À équipement proche",n and n>0 and ("Médiane   "..fmt(median).." DPS") or
            ((n==0 or (r.win and r.mode=="?")) and "Aucune référence comparable" or "Comparaison indisponible"),
            delta and ("%+.1f %% sur %d combat(s)"):format(delta,n) or "—",
            "Même boss et mode   ·   iLvl ±1",r.source=="WCL" and (r.report.."   ·   #"..r.fight) or ("Format   "..r.mode)}
        for i,t in ipairs(detail) do t:SetText(lines[i]) end
    end
    for i=1,7 do
        local b=button(body,20,124+(i-1)*43,490,40)
        b.day=label(b,6,10,68,"",muted)
        b.title=label(b,84,1,245,"",white)
        b.sub=label(b,84,18,245,"",muted,"GameFontHighlightSmall")
        b.rate=label(b,333,10,80,"",teal,nil,"RIGHT")
        b.level=label(b,424,10,54,"",white,nil,"RIGHT")
        b:SetScript("OnClick",function(self) chosen=self.record render() end)
        buttons[i]=b
    end
    local function move(step)
        if step>0 and offset+7>=total then return end
        offset=math.max(0,offset+step)
        chosen=nil
        render()
    end
    prev:SetScript("OnClick",function() move(-7) end)
    nextPage:SetScript("OnClick",function() move(7) end)
    query:SetScript("OnTextChanged",function() offset=0 chosen=nil render() end)
    label(imp,22,78,770,"Importer des victoires   /   format PB1",gold,"GameFontNormalLarge")
    label(imp,22,109,770,"Une ligne par joueur et par boss. Utilise P pour toi ou G pour la guilde. Les liens seuls ne suffisent pas.",white)
    label(imp,22,137,780,"P;AAAA-MM-JJ;rapport;combat;joueur;spé;instance;boss;mode;secondes;DPS;iLvl;parse;activité",muted)
    box(imp,20,171,780,202,.09,.13,.17)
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
    for i,name in ipairs({"Personnel","Guilde","Importer"}) do
        local b=button(f,315+(i-1)*148,11,140,31,name)
        tabs[i]=b
        b:SetScript("OnClick",function()
            mode=i
            chosen=nil
            offset=0
            query:ClearFocus()
            input:ClearFocus()
            body:SetShown(mode~=3)
            imp:SetShown(mode==3)
            render()
        end)
    end
    P.refresh=function() if f:IsShown() then render() end end
    f:SetScript("OnShow",render)
    render()
end
SLASH_PERSONALBEST1="/pbest"
SLASH_PERSONALBEST2="/personalbest"
SlashCmdList.PERSONALBEST=function()
    if not P.db then return end
    if not frame then build() else frame:SetShown(not frame:IsShown()) end
end
