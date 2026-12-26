local _, GV = ...
local FR = GetLocale() == 'frFR'
local function T(fr,en) return FR and fr or en end
local function public(v) if issecretvalue and issecretvalue(v) then return nil end return v end
local function safe(fn,...)
    if type(fn) ~= 'function' then return nil end
    local ok,a,b,c,d,e=pcall(fn,...)
    if ok then return public(a),public(b),public(c),public(d),public(e) end
end
local function itemKey(link)
    return type(link)=='string' and (link:match('|H(item:[^|]+)|h') or link:match('^(item:[^|]+)$')) or nil
end
local function itemID(r) return r and tonumber((itemKey(r.link) or ''):match('^item:(%d+)')) end
local function same(a,b)
    if not a or not b then return false end
    if a.guid and b.guid then return a.guid==b.guid end
    return itemKey(a.link)~=nil and itemKey(a.link)==itemKey(b.link)
end
local function two(r) return r and r.equip=='INVTYPE_2HWEAPON' end
local function copy(t) local r={} for k,v in pairs(t) do r[k]=v end return r end
local slotsByType={INVTYPE_HEAD={1},INVTYPE_NECK={2},INVTYPE_SHOULDER={3},INVTYPE_CLOAK={15},INVTYPE_CHEST={5},INVTYPE_ROBE={5},INVTYPE_WRIST={9},INVTYPE_HAND={10},INVTYPE_WAIST={6},INVTYPE_LEGS={7},INVTYPE_FEET={8},INVTYPE_FINGER={11,12},INVTYPE_TRINKET={13,14},INVTYPE_2HWEAPON={16},INVTYPE_WEAPON={16},INVTYPE_WEAPONMAINHAND={16},INVTYPE_SHIELD={17},INVTYPE_HOLDABLE={17},INVTYPE_RELIC={18}}
local slotNames={[11]=T('Anneau 1','Ring 1'),[12]=T('Anneau 2','Ring 2'),[13]=T('Bijou 1','Trinket 1'),[14]=T('Bijou 2','Trinket 2')}
-- Pure planning: never changes a saved set or a physical item.
function GV.ComparePlan(s,candidate)
    local targets=slotsByType[candidate.equip]
    if not targets or not s or not s.slots then return nil end
    local slots=s.slots
    if not next(slots) and not next(s.alts or {}) then return nil end
    for _,r in pairs(slots) do
        if same(r,candidate) then return {kind='owned',item=r,exact=r.guid and candidate.guid and r.guid==candidate.guid} end
    end
    local alternative=false
    for _,r in pairs(s.alts or {}) do if same(r,candidate) then alternative=true; break end end
    if targets[1]==17 and two(slots[16]) then return {kind='needs1h',alternative=alternative} end
    if targets[1]==17 and not slots[16] then return {kind='needs1h',alternative=alternative,empty=not slots[17]} end
    -- A unique-equipped item may only replace the conflicting copy, even with a free slot.
    local conflicts={}
    if #targets==2 and candidate.unique then
        for _,slot in ipairs(targets) do
            local old=slots[slot]
            if old and (itemID(old)==itemID(candidate) or (candidate.uniqueCategory and candidate.uniqueCategory>0 and candidate.uniqueCategory==old.uniqueCategory)) then conflicts[#conflicts+1]=slot end
        end
    end
    local free={}
    for _,slot in ipairs(targets) do if not slots[slot] then free[#free+1]=slot end end
    local chosen=#conflicts>0 and conflicts or (#free>0 and free or targets)
    local rows={}
    for _,slot in ipairs(chosen) do
        local removed={}
        if slots[slot] then removed[#removed+1]=slots[slot] end
        if slot==16 and two(candidate) and slots[17] then removed[#removed+1]=slots[17] end
        local new=copy(slots); new[slot]=candidate
        if slot==16 and two(candidate) then new[17]=nil end
        rows[#rows+1]={slot=slot,removed=removed,new=new,free=#removed==0}
    end
    return {kind='compare',rows=rows,alternative=alternative}
end

local specs,order={},{}
local function stat(k,fr,en,unit)
    specs[k]={label=T(fr,en),unit=unit or ''}; order[#order+1]=k
end
stat('STR','Force','Str'); stat('AGI','Agi','Agi'); stat('STA','Endu.','Sta'); stat('INT','Int.','Int'); stat('SPI','Esprit','Spi')
stat('AP','PA','AP'); stat('RAP','PA dist.','Ranged AP'); stat('SP','P. sorts','SP'); stat('HEAL','Soins','Healing'); stat('DMG','Dég. sorts','Spell dmg'); stat('HOLY','Sacré','Holy'); stat('FIRE','Feu','Fire'); stat('FROST','Givre','Frost'); stat('NATURE','Nature','Nature'); stat('SHADOW','Ombre','Shadow'); stat('ARCANE','Arcanes','Arcane')
stat('CRIT_P','Crit.','Crit.','%'); stat('HIT_P','Toucher','Hit','%'); stat('SPELLCRIT_P','Crit. sorts','Spell crit','%'); stat('SPELLHIT_P','Toucher sorts','Spell hit','%'); stat('HASTE_P','Hâte','Haste','%'); stat('DODGE_P','Esquive','Dodge','%'); stat('PARRY_P','Parade','Parry','%'); stat('BLOCK_P','Blocage','Block','%'); stat('EXPERTISE_P','Expertise','Expertise','%')
stat('CRIT','Crit.','Crit.'); stat('HIT','Toucher','Hit'); stat('SPELLCRIT','Crit. sorts','Spell crit'); stat('SPELLHIT','Toucher sorts','Spell hit'); stat('HASTE','Hâte','Haste'); stat('SPELLHASTE','Hâte sorts','Spell haste'); stat('EXPERTISE','Expertise','Expertise'); stat('ARMOR','Armure','Armor'); stat('DEF','Défense','Defense'); stat('DODGE','Esquive','Dodge'); stat('PARRY','Parade','Parry'); stat('BLOCK','Blocage','Block'); stat('BLOCKVALUE','Valeur bloc.','Block value'); stat('MP5','MP5','MP5'); stat('HP5','PV/5s','HP/5s'); stat('HEALTH','PV','HP'); stat('MANA','Mana','Mana'); stat('PEN','Péné. sorts','Spell pen.'); stat('ARMORPEN','Péné. armure','Armor pen.'); stat('RESILIENCE','Résilience','Resilience'); stat('RESFIRE','Rés. feu','Fire res.'); stat('RESFROST','Rés. givre','Frost res.'); stat('RESNATURE','Rés. nature','Nature res.'); stat('RESSHADOW','Rés. ombre','Shadow res.'); stat('RESARCANE','Rés. arcanes','Arcane res.')
local aliases={STRENGTH='STR',AGILITY='AGI',STAMINA='STA',INTELLECT='INT',SPIRIT='SPI',ATTACK_POWER='AP',RANGED_ATTACK_POWER='RAP',SPELL_POWER='SP',SPELL_HEALING_DONE='HEAL',HEALING_DONE='HEAL',SPELL_DAMAGE_DONE='DMG',SPELL_DAMAGE='DMG',HOLY_DAMAGE='HOLY',FIRE_DAMAGE='FIRE',FROST_DAMAGE='FROST',NATURE_DAMAGE='NATURE',SHADOW_DAMAGE='SHADOW',ARCANE_DAMAGE='ARCANE',CRIT_RATING='CRIT',CRIT_MELEE_RATING='CRIT',HIT_RATING='HIT',HIT_MELEE_RATING='HIT',CRIT_SPELL_RATING='SPELLCRIT',SPELL_CRIT_RATING='SPELLCRIT',HIT_SPELL_RATING='SPELLHIT',SPELL_HIT_RATING='SPELLHIT',HASTE_RATING='HASTE',HASTE_MELEE_RATING='HASTE',HASTE_SPELL_RATING='SPELLHASTE',EXPERTISE_RATING='EXPERTISE',EXPERTISE='EXPERTISE',ARMOR='ARMOR',DEFENSE_SKILL_RATING='DEF',DEFENSE_RATING='DEF',DEFENSE_SKILL='DEF',DODGE_RATING='DODGE',PARRY_RATING='PARRY',BLOCK_RATING='BLOCK',BLOCK_VALUE='BLOCKVALUE',MANA_REGENERATION='MP5',HEALTH_REGEN='HP5',HEALTH='HEALTH',MANA='MANA',SPELL_PENETRATION='PEN',ARMOR_PENETRATION_RATING='ARMORPEN',RESILIENCE_RATING='RESILIENCE',FIRE_RESISTANCE='RESFIRE',FROST_RESISTANCE='RESFROST',NATURE_RESISTANCE='RESNATURE',SHADOW_RESISTANCE='RESSHADOW',ARCANE_RESISTANCE='RESARCANE'}
local function cleanText(s)
    if type(public(s))~='string' then return '' end
    return (s:gsub('|[cC]%x%x%x%x%x%x%x%x',''):gsub('|[rR]',''):gsub('\194\160',' '):gsub('\226\128\175',' '):gsub('^%s+',''):gsub('%s+$',''))
end
local function plain(s)
    return (cleanText(s):gsub('É','é'):gsub('È','è'):gsub('Ê','ê'):gsub('À','à'):gsub('Î','î'):lower())
end
local function num(s) return s and tonumber((s:gsub(',','.'))) end
local function formatNumber(v)
    if math.abs(v-math.floor(v+.5))<.0001 then return tostring(math.floor(v+.5)) end
    local s=string.format('%.2f',v):gsub('0+$',''):gsub('%.$','')
    return FR and (s:gsub('%.',',')) or s
end
local function tooltipData(link) return safe(C_TooltipInfo and C_TooltipInfo.GetHyperlink,link) end
local function effectType(text)
    local s=plain(text)
    if s:match('^utilis[^:]*%s*:') or s:match('^use%s*:') then return 'use' end
    if s:match('^équip[^:]*%s*:') or s:match('^equip%s*:') or s:match('^quand équipé%s*:') then return 'equip' end
    if s:match('^chances? quand[^:]*:') or s:match('^chances? de[^:]*:') or s:match('^chance on[^:]*:') or s:match('^chance to[^:]*:') then return 'proc' end
end
-- Only known unconditional stat descriptions are folded into the numeric comparison.
-- Unknown equip effects, conditional bonuses, on-use effects and procs stay verbatim.
local staticNames={}
local function names(k,...)
    for _,v in ipairs({...}) do staticNames[v]=k end
end
names('AP',"puissance d'attaque","attack power","la puissance d'attaque","votre puissance d'attaque")
names('RAP',"puissance d'attaque à distance","la puissance d'attaque à distance","votre puissance d'attaque à distance","ranged attack power")
names('SP','puissance des sorts','la puissance des sorts','votre puissance des sorts','spell power',
    'les dégâts et les soins produits par les sorts et effets magiques',
    'les dégâts et les soins prodigués par les sorts et effets magiques',
    'les dégâts et les soins des sorts et effets magiques',
    'les dégâts et les soins des sorts','les dégâts et soins des sorts','les dégâts et les soins produits par les sorts et effets','les dégâts et les soins infligés par les sorts et effets magiques',
    'les soins et les dégâts produits par les sorts et effets magiques',
    'damage and healing done by magical spells and effects','damage and healing done by spells and effects','spell damage and healing','healing and damage done by magical spells and effects')
names('HEAL','soins','les soins','la puissance des soins','soins des sorts','les soins des sorts','les soins prodigués','les soins prodigués par les sorts','les soins prodigués par les sorts et effets','les soins prodigués par les sorts et effets magiques','les soins produits par les sorts et effets','les soins produits par les sorts et effets magiques','healing','healing power','healing done by spells and effects','healing done by magical spells and effects','healing done by spells')
names('DMG','dégâts des sorts','les dégâts des sorts','les dégâts infligés par les sorts','les dégâts infligés par les sorts et effets magiques','les dégâts infligés par les sorts et effets','les dégâts produits par les sorts et effets magiques','les dégâts produits par les sorts et effets','spell damage','damage done by magical spells and effects','damage done by spells and effects','damage done by spells')
for _,school in ipairs({{'HOLY','sacré','holy'},{'FIRE','feu','fire'},{'FROST','givre','frost'},{'NATURE','nature','nature'},{'SHADOW','ombre','shadow'},{'ARCANE','arcane','arcane'}}) do
    local k,fr,en=unpack(school)
    local adj=fr=='sacré' and 'sacrés' or fr=='arcane' and 'des arcanes' or fr=='ombre' and "d'ombre" or 'de '..fr
    local spellAdj=adj
    names(k,'dégâts '..adj,'les dégâts '..adj,'les dégâts des sorts '..spellAdj,'les dégâts infligés par les sorts et effets '..spellAdj,'les dégâts infligés par les sorts '..spellAdj,en..' spell damage',en..' damage','damage done by '..en..' spells and effects')
end
names('STR','force','la force','votre force','strength'); names('AGI','agilité',"l'agilité",'votre agilité','agility')
names('STA','endurance',"l'endurance",'votre endurance','stamina'); names('INT','intelligence',"l'intelligence",'votre intelligence','intellect')
names('SPI','esprit',"l'esprit",'votre esprit','spirit'); names('ARMOR','armure',"l'armure",'votre armure','armor')
names('DEF','défense','la défense','votre défense','le score de défense','score de défense','defense','defense rating','defense skill')
for _,r in ipairs({{'RESFIRE','feu','fire'},{'RESFROST','givre','frost'},{'RESNATURE','nature','nature'},{'RESSHADOW','ombre','shadow'},{'RESARCANE','arcanes','arcane'}}) do
    local k,fr,en=unpack(r)
    names(k,'résistance '..fr,'résistance au '..fr,'résistance à la '..fr,'résistance aux '..fr,'résistance à '..fr,'à la résistance '..fr,'à la résistance au '..fr,'à la résistance aux '..fr,'résistance des '..fr,en..' resistance','resistance to '..en)
    aliases['RESISTANCE_'..en:upper()]=k
    aliases[en:upper()..'_RESIST']=k
end
names('RESSHADOW',"résistance à l'ombre","à la résistance à l'ombre")
names('RESNATURE','résistance à la nature','à la résistance à la nature')
names('CRIT','score de coup critique','le score de coup critique','votre score de coup critique','critical strike rating','crit rating')
names('HIT','score de toucher','le score de toucher','votre score de toucher','hit rating')
names('SPELLCRIT','score de critique des sorts','le score de critique des sorts','spell critical strike rating','spell crit rating')
names('SPELLHIT','score de toucher des sorts','le score de toucher des sorts','spell hit rating')
names('HASTE','score de hâte','le score de hâte','haste rating'); names('EXPERTISE','expertise',"l'expertise",'votre expertise','expertise rating')
names('CRIT_P','les chances de coup critique','vos chances de coup critique','vos chances de porter un coup critique','les chances de porter un coup critique','your chance to get a critical strike','chance to get a critical strike','critical strike chance','crit chance','critique')
names('HIT_P','les chances de toucher','vos chances de toucher','your chance to hit','chance to hit','hit chance','toucher')
names('SPELLCRIT_P','les chances de coup critique avec les sorts','vos chances de coup critique avec les sorts','your chance to get a critical strike with spells','spell critical strike chance')
names('SPELLHIT_P','les chances de toucher avec les sorts','vos chances de toucher avec les sorts','your chance to hit with spells','spell hit chance')
names('DODGE_P',"les chances d'esquiver","vos chances d'esquiver",'your chance to dodge','chance to dodge','esquive')
names('PARRY_P','les chances de parer','vos chances de parer','your chance to parry','chance to parry','parade')
names('BLOCK_P','les chances de bloquer','vos chances de bloquer','your chance to block','chance to block','blocage')
names('HASTE_P','hâte','la hâte','votre hâte','haste')
local function staticStat(text)
    local s=plain(text):gsub('’',"'"):gsub('%s+',' '):gsub('%.+$','')
    local kind=effectType(s)
    if kind and kind~='equip' then return end
    if kind=='equip' then s=s:gsub('^[^:]+:%s*','') end
    -- Mana-per-5 lines can appear as a pure stat or as a localized equip effect,
    -- and some French clients expose the plural marker literally.
    local mp5=s:match('rend%s+([%d.,]+).-[mM]ana.-5%s*s')
        or s:match('restores%s+([%d.,]+).-[mM]ana.-5%s*sec')
        or s:match('mana per 5 sec%.?%s*:?%s*([%d.,]+)')
    if mp5 then return 'MP5',num(mp5) end
    s=s:gsub(' au maximum$',''):gsub(' maximum$','')
    local label,v,unit=s:match('^augmente (.-) de ([%d.,]+)%s*(%%?)$')
    if not label then v,unit,label=s:match('^augmente de ([%d.,]+)%s*(%%?) (.+)$') end
    if not label then label,v,unit=s:match('^increases (.-) by up to ([%d.,]+)%s*(%%?)$') end
    if not label then label,v,unit=s:match('^increases (.-) by ([%d.,]+)%s*(%%?)$') end
    if not label then label,v,unit=s:match('^(.-) augmenté[e]?[s]? de %+?([%d.,]+)%s*(%%?)$') end
    if not label then v,unit,label=s:match('^%+([%d.,]+)%s*(%%?)%s+(.+)$') end
    if not label then return end
    label=label:gsub('^de la ', 'la '):gsub('^de ', ''):gsub("^d'", '')
    local k=staticNames[label]
    local n=num(v)
    if not k or not n then return end
    if unit=='%' and not k:match('_P$') then
        if specs[k..'_P'] then k=k..'_P' else return end
    elseif unit~='%' and k:match('_P$') then return end
    return k,n
end
local function readEffects(r,cache)
    local link=r.link
    if cache[link]~=nil then return cache[link] or nil end
    local data=tooltipData(link)
    if type(data)~='table' or type(public(data.lines))~='table' or #data.lines==0 then cache[link]=false; return nil end
    local effects={}
    for _,line in ipairs(data.lines) do
        local text=cleanText(line.leftText)
        local kind=effectType(text)
        if kind and not (kind=='equip' and staticStat(text)) then
            -- Keep the complete client text, including cooldowns, conditions and damage ranges.
            effects[#effects+1]={key=plain(text):gsub('%s+',' '),text=text}
        end
    end
    cache[link]=effects; return effects
end
local function effectDiff(candidate,removed,cache)
    local added=readEffects(candidate,cache)
    if not added then return nil end
    local old={}
    for _,r in ipairs(removed) do
        local effects=readEffects(r,cache)
        if not effects then return nil end
        for _,e in ipairs(effects) do old[#old+1]=e end
    end
    local matched,plus,minus={},{},{}
    for _,e in ipairs(added) do
        local found
        for i,b in ipairs(old) do if not matched[i] and e.key==b.key then found=i; break end end
        if found then matched[found]=true else plus[#plus+1]=e.text end
    end
    for i,e in ipairs(old) do if not matched[i] then minus[#minus+1]=e.text end end
    return plus,minus
end
GV.CompareEffectDiff=effectDiff
local function uniqueInfo(r)
    local cat,max=safe(C_Item and C_Item.GetItemUniqueness,r.link)
    if type(cat)=='number' and type(max)=='number' and max==1 then r.unique=true; r.uniqueCategory=cat; return end
    local data=tooltipData(r.link)
    if type(data)=='table' and type(public(data.lines))=='table' then
        for _,l in ipairs(data.lines) do
            local t=plain(l.leftText)
            if t=='unique' or t=='unique-equipped' or t=='unique équipé' or t=='unique-équipé' or t=='unique (1)' or t=='unique-equipped (1)' or t=='unique équipé (1)' then r.unique=true; return end
        end
    end
end
local function percentKey(s)
    local spell=s:find('sort',1,true) or s:find('spell',1,true)
    if s:find('crit',1,true) then return spell and 'SPELLCRIT' or 'CRIT' end
    if s:find('toucher',1,true) or s:find('hit',1,true) then return spell and 'SPELLHIT' or 'HIT' end
    if s:find('hâte',1,true) or s:find('haste',1,true) then return 'HASTE' end
    if s:find('esquive',1,true) or s:find('dodge',1,true) then return 'DODGE' end
    if s:find('parade',1,true) or s:find('parry',1,true) then return 'PARRY' end
    if s:find('blocage',1,true) or s:find('block',1,true) then return 'BLOCK' end
    if s:find('expertise',1,true) then return 'EXPERTISE' end
end
local function readStats(r,cache)
    local link=r.link
    if cache[link]~=nil then return cache[link] or nil end
    local raw=safe(C_Item and C_Item.GetItemStats,link) or safe(GetItemStats,link)
    if type(raw)~='table' then cache[link]=false; return nil end
    local out={values={}}
    for k,v in pairs(raw) do
        if type(public(k))=='string' and type(public(v))=='number' then
            local name=k:gsub('^ITEM_MOD_',''):gsub('_SHORT$','')
            local id=aliases[name] or aliases[name:gsub('^RESISTANCE_(%u+)$','%1_RESISTANCE')]
            if not id and type(_G[k])=='string' then
                local label=plain(_G[k]):gsub('’',"'"):gsub('%%[+%d%.]*[dfsi]',''):gsub('^%+%s*',''):gsub('^%s+',''):gsub('%s+$','')
                id=staticNames[label]
                if not id then
                    local school=name:match('^RESISTANCE_(%u+)$') or name:match('^(%u+)_RESISTANCE$')
                    if school then id=aliases[school..'_RESISTANCE'] end
                end
            end
            if id then
                -- Generic and melee aliases can represent the same API stat; avoid double counting.
                if out.values[id]==nil or math.abs(v)>math.abs(out.values[id]) then out.values[id]=v end
            elseif type(_G[k])=='string' and not k:find('EMPTY_SOCKET',1,true) then
                out.values[k]=v
            end
        end
    end
    local data=tooltipData(link)
    if type(data)=='table' and type(public(data.lines))=='table' then
        local pct,static={},{}
        for _,line in ipairs(data.lines) do
            local s=plain(line.leftText); local right=plain(line.rightText)
            local key,value=staticStat(s)
            if key then static[key]=(static[key] or 0)+value end
            -- Only direct static bonuses. Do not parse chance-on-hit or use effects as stats.
            local direct=s:match('^%s*%+') or s:match('^équipé%s*:') or s:match('^equip%s*:')
            if direct and not key and not effectType(s) and not s:find('chance quand',1,true) and not s:find('chance on',1,true) and not s:find('pendant',1,true) and not s:find(' for %d') and not s:find('cible',1,true) and not s:find('target',1,true) and not s:find('subir',1,true) and not s:find('taken',1,true) and not s:find('chance',1,true) and not s:find('probabilité',1,true) then
                local v=num(s:match('([%d.,]+)%s*%%'))
                local k=v and percentKey(s)
                if k then pct[k]=(pct[k] or 0)+v end
                -- School-specific flat damage and healing may not be exposed in item stats.
                local flat=num(s:match('(%d+)%s*%.?$')) or num(s:match('(%d+)%s+au maximum')) or num(s:match('up to%s+(%d+)')) or num(s:match('^%s*%+(%d+)'))
                if flat and not v then
                    local school
                    if s:find('dégât',1,true) or s:find('damage',1,true) then
                        for _,pair in ipairs({{'HOLY','sacré','holy'},{'FIRE','feu','fire'},{'FROST','givre','frost'},{'NATURE','nature','nature'},{'SHADOW','ombre','shadow'},{'ARCANE','arcane','arcane'}}) do
                            if s:find(T(pair[2],pair[3]),1,true) then school=pair[1]; break end
                        end
                    end
                    if school and not out.values[school] then out.values[school]=flat end
                end
            end
            local a,b=s:match('([%d.,]+)%s*[-–]+%s*([%d.,]+)%s+dégâts')
            if not a then a,b=s:match('([%d.,]+)%s*[-–]+%s*([%d.,]+)%s+damage') end
            if not a then a,b=s:match('^%s*dégâts%s*:%s*([%d.,]+)%s*[-–]+%s*([%d.,]+)') end
            if not a then a,b=s:match('^%s*damage%s*:%s*([%d.,]+)%s*[-–]+%s*([%d.,]+)') end
            if a and b and not out.min and not effectType(s) then out.min,out.max=num(a),num(b) end
            local speed=right:match('vitesse%s*:?%s*([%d.,]+)') or right:match('speed%s*:?%s*([%d.,]+)') or s:match('vitesse%s*:?%s*([%d.,]+)') or s:match('speed%s*:?%s*([%d.,]+)')
            if speed and not out.speed and not effectType(s) then out.speed=num(speed) end
        end
        for k,v in pairs(static) do
            if k:match('_P$') then
                out.values[k]=v; out.values[k:sub(1,-3)]=nil
            elseif out.values[k]==nil then out.values[k]=v end
        end
        -- Classic clients can expose a combined spell-power bonus as both healing and damage.
        -- When the tooltip explicitly identifies the combined amount, remove only API duplicates
        -- that match that amount (or that amount plus an explicitly listed specialized bonus).
        if static.SP then
            for _,k in ipairs({'HEAL','DMG'}) do
                local v,extra=out.values[k],static[k] or 0
                if v and math.abs(v-(static.SP+extra))<.0001 then
                    out.values[k]=extra~=0 and extra or nil
                end
            end
        end
        for k,v in pairs(pct) do
            if specs[k..'_P'] then
                if not static[k..'_P'] then out.values[k..'_P']=v end
                out.values[k]=nil
            end
        end
    end
    cache[link]=out; return out
end
local function colored(v,label,unit)
    return (v>0 and '|cff43e34c+' or '|cffff6666')..formatNumber(v)..(unit or '')..' '..label..'|r'
end
local function statDiff(candidate,removed,cache)
    local a=readStats(candidate,cache)
    if not a then return nil end
    local delta=copy(a.values); local oldWeapon
    for _,r in ipairs(removed) do
        local b=readStats(r,cache); if not b then return nil end
        for k,v in pairs(b.values) do delta[k]=(delta[k] or 0)-v end
        if b.speed and b.min then oldWeapon=b end
    end
    local parts,used={},{}
    for _,k in ipairs(order) do
        local v=delta[k]; used[k]=true
        if v and math.abs(v)>.0001 then parts[#parts+1]=colored(v,specs[k].label,specs[k].unit) end
    end
    local extra={}; for k,v in pairs(delta) do if not used[k] and math.abs(v)>.0001 then extra[#extra+1]=k end end; table.sort(extra)
    for _,k in ipairs(extra) do parts[#parts+1]=colored(delta[k],_G[k] or k,'') end
    if a.speed and a.speed>0 and a.min and a.max and oldWeapon and oldWeapon.speed>0 and oldWeapon.max then
        local d=(a.min+a.max)/(2*a.speed)-(oldWeapon.min+oldWeapon.max)/(2*oldWeapon.speed)
        if math.abs(d)>.0001 then parts[#parts+1]=colored(d,'DPS','') end
        if math.abs(a.speed-oldWeapon.speed)>.0001 then
            -- Faster/slower is a choice, not a green/red upgrade.
            parts[#parts+1]='|cffcccccc'..T('Vit. ','Spd ')..formatNumber(oldWeapon.speed)..' → '..formatNumber(a.speed)..' s|r'
        end
        if a.min~=oldWeapon.min or a.max~=oldWeapon.max then
            parts[#parts+1]='|cffcccccc'..T('Dég. ','Dmg ')..formatNumber(oldWeapon.min)..'–'..formatNumber(oldWeapon.max)..' → '..formatNumber(a.min)..'–'..formatNumber(a.max)..'|r'
        end
    end
    return parts
end
GV.CompareStatDiff=statDiff
local function name(r) return r.name or (r.link and r.link:match('|h%[(.-)%]|h')) or '?' end
local function location(r,lookup)
    local status=lookup(r)
    local marks={equipped='|cff65d879E|r',bag='|cff7ac2ffS|r',bank='|cffffc45cB|r',banklast='|cffb99a61B|r',missing='|cffff6666!|r',unknown='|cff999999?|r',ambiguous='|cff999999?|r'}
    if not FR then marks.bag='|cff7ac2ffI|r' end
    return ' ['..(marks[status] or marks.unknown)..']'
end
local function signed(v,label) return (v>0 and '|cff43e34c+' or v<0 and '|cffff6666' or '|cffaaaaaa')..formatNumber(v)..' '..label..'|r' end
local function scoreDelta(before,row,candidate)
    local a=GV.ScoreSet(before); local b=GV.ScoreSet(row.new)
    local parts={}
    if a and b then parts[#parts+1]=signed(b-a,'GS') end
    local old=before[row.slot]
    if candidate.level then
        if old and old.level then parts[#parts+1]=signed(candidate.level-old.level,'iLvl')
        else parts[#parts+1]='iLvl '..formatNumber(candidate.level) end
    end
    return table.concat(parts,'  ·  ')
end
local function buildRows(db,candidate,lookup,roles,colors)
    local result,cache,effectCache={},{},{}
    for i,role in ipairs(roles) do
        local s=db.sets[role]
        if s and s.slots and candidate.uniqueCategory and candidate.uniqueCategory>0 then
            -- Work on shallow copies so the comparison never writes to the saved wardrobe.
            local slots=copy(s.slots)
            for _,slot in ipairs(slotsByType[candidate.equip] or {}) do
                if slots[slot] then slots[slot]=copy(slots[slot]); uniqueInfo(slots[slot]) end
            end
            s={slots=slots,alts=s.alts}
        end
        local plan=GV.ComparePlan(s,candidate)
        if plan then
            local group={role=role,color=colors[i],lines={}}
            result[#result+1]=group
            local function line(text,right,kind) group.lines[#group.lines+1]={text=text,right=right,kind=kind} end
            if plan.kind=='owned' then line('|cffaaaaaa'..(plan.exact and T('Déjà dans l’ensemble','Already in set') or T('Même référence dans l’ensemble','Same item link in set'))..'|r'..location(plan.item,lookup))
            elseif plan.kind=='needs1h' then line('|cffaaaaaa'..(plan.empty and T('Emplacement libre · ','Empty slot · ') or '')..T('Arme à une main nécessaire','One-handed weapon required')..'|r')
            else
                local function effects(removed)
                    local plus,minus=effectDiff(candidate,removed,effectCache)
                    if not plus then line('|cffaaaaaa'..T('Effets non disponibles','Effects unavailable')..'|r'); return end
                    for _,v in ipairs(plus) do line('|cff43e34c+ '..v..'|r',nil,'effect') end
                    for _,v in ipairs(minus) do line('|cffff6666− '..v..'|r',nil,'effect') end
                end
                if #plan.rows==2 and plan.rows[1].free and plan.rows[2].free then
                    line('|cffaaaaaa'..T('Deux emplacements libres','Two empty slots')..'|r',scoreDelta(s.slots,plan.rows[1],candidate))
                    effects({})
                else
                    for _,row in ipairs(plan.rows) do
                        local label=slotNames[row.slot]
                        local prefix=label and label..' : ' or ''
                        if row.free then
                            line('|cffaaaaaa'..prefix..T('Emplacement libre','Empty slot')..'|r',scoreDelta(s.slots,row,candidate))
                            effects({})
                        else
                            local names={}; for _,r in ipairs(row.removed) do names[#names+1]=name(r)..location(r,lookup) end
                            line('|cffaaaaaa'..prefix..table.concat(names,' + ')..'|r',scoreDelta(s.slots,row,candidate))
                            if row.slot==16 and #row.removed>1 then
                                local off=s.slots[17]
                                line('|cffaaaaaa'..T('Main gauche retirée','Off hand removed')..(off and off.level and (' · iLvl '..formatNumber(off.level)) or '')..'|r')
                            end
                            local diff=statDiff(candidate,row.removed,cache)
                            if not diff then line('|cffaaaaaa'..T('Statistiques indisponibles','Stats unavailable')..'|r')
                            elseif #diff==0 then line('|cffaaaaaa'..T('Aucune différence chiffrée','No numerical difference')..'|r')
                            else
                                local plus,minus,neutral={},{},{}
                                for _,v in ipairs(diff) do
                                    local dest=v:find('|cff43e34c',1,true)==1 and plus or v:find('|cffff6666',1,true)==1 and minus or neutral
                                    dest[#dest+1]=v
                                end
                                for _,chunk in ipairs({plus,minus,neutral}) do
                                    if #chunk>0 then line(table.concat(chunk,'  ·  '),nil,'stats') end
                                end
                            end
                            effects(row.removed)
                        end
                    end
                end
            end
            if plan.alternative then line('|cffc5a36b'..T('Déjà en alternative','Already an alternative')..'|r') end
        end
    end
    return result
end
GV.BuildCompareRows=buildRows
local function mergeRows(rows)
    local merged,byKey={},{}
    for _,g in ipairs(rows) do
        local key={}
        for _,l in ipairs(g.lines) do key[#key+1]=(l.kind or '')..'\031'..l.text..'\031'..(l.right or '') end
        key=table.concat(key,'\030')
        local existing=byKey[key]
        if existing then existing.roles[#existing.roles+1]={name=g.role,color=g.color}
        else
            existing={roles={{name=g.role,color=g.color}},lines=g.lines}
            merged[#merged+1]=existing; byKey[key]=existing
        end
    end
    return merged
end
GV.MergeCompareRows=mergeRows

function GV.InitCompare(getDB,metadata,lookup,roles,colors)
    local tip=GameTooltip
    if not tip then return end
    -- Independent frame: no GameTooltip template or FlareUI tooltip opacity hooks.
    local panel=CreateFrame('Frame','GearVaultComparePanel',UIParent,'BackdropTemplate')
    panel:SetFrameStrata('TOOLTIP'); panel:SetFrameLevel(100)
    panel:SetClampedToScreen(true); panel:EnableMouse(false); panel:Hide()
    panel:SetBackdrop({edgeFile='Interface\\Tooltips\\UI-Tooltip-Border',edgeSize=12})
    panel:SetBackdropBorderColor(.65,.53,.34,1)
    local bg=panel:CreateTexture(nil,'BACKGROUND'); bg:SetPoint('TOPLEFT',3,-3); bg:SetPoint('BOTTOMRIGHT',-3,3)
    bg:SetColorTexture(.045,.037,.027,1)
    local fonts,separators={},{}
    local function roleText(group)
        local names={}
        for _,role in ipairs(group.roles) do
            local r,g,b=unpack(role.color)
            names[#names+1]=string.format('|cff%02x%02x%02x%s|r',math.floor(r*255+.5),math.floor(g*255+.5),math.floor(b*255+.5),role.name)
        end
        return table.concat(names,' / ')
    end
    local function render(groups,width)
        local fi,si,y=0,0,10
        local pad=12; local inner=width-2*pad
        panel:SetWidth(width)
        local function font(text,heading)
            fi=fi+1
            local f=fonts[fi]
            if not f then
                f=panel:CreateFontString(nil,'OVERLAY','GameTooltipText'); fonts[fi]=f
                f:SetJustifyV('TOP'); f:SetJustifyH('LEFT'); f:SetWordWrap(true)
                if f.SetNonSpaceWrap then f:SetNonSpaceWrap(true) end
            end
            local path,size,flags=GameTooltipText:GetFont()
            if path and size then f:SetFont(path,size+(heading and 2 or 1),flags) end
            f:SetTextColor(.91,.89,.84,1); f:ClearAllPoints(); f:SetWidth(0); f:SetHeight(0)
            f:SetText(text); f:Show(); return f
        end
        local function put(f,x,w,align)
            f:SetJustifyH(align or 'LEFT'); f:SetPoint('TOPLEFT',panel,'TOPLEFT',x,-y); f:SetWidth(w)
            return math.max(f:GetStringHeight(),select(2,f:GetFont()) or 12)
        end
        local function line(text,right,heading,indent)
            indent=indent or 0
            local w=inner-indent; local x=pad+indent
            local a=font(text,heading)
            if right and right~='' then
                local b=font(right,false)
                local bw=math.ceil(b:GetStringWidth())+2
                if a:GetStringWidth()+bw+12<=w then
                    local h1=put(a,x,w-bw-10); local h2=put(b,x+w-bw,bw,'RIGHT')
                    y=y+math.max(h1,h2)+3
                else
                    y=y+put(a,x,w)+3; y=y+put(b,x,w)+3
                end
            else y=y+put(a,x,w)+3 end
        end
        line('|cffffd36bGearVault|r',nil,true); y=y+3
        for i,g in ipairs(groups) do
            if i>1 then
                y=y+3; si=si+1
                local sep=separators[si]
                if not sep then sep=panel:CreateTexture(nil,'ARTWORK'); separators[si]=sep; sep:SetColorTexture(.32,.26,.18,1) end
                sep:ClearAllPoints(); sep:SetPoint('TOPLEFT',panel,'TOPLEFT',pad,-y); sep:SetSize(inner,1); sep:Show(); y=y+7
            end
            if #g.lines==1 and not g.lines[1].right then
                line(roleText(g),g.lines[1].text,true)
            else
                line(roleText(g),nil,true)
                for j,l in ipairs(g.lines) do
                    if l.kind=='effect' and (j==1 or g.lines[j-1].kind~='effect') then y=y+2 end
                    line(l.text,l.right,false,l.kind=='effect' and 6 or 0)
                end
            end
        end
        for i=fi+1,#fonts do fonts[i]:Hide() end
        for i=si+1,#separators do separators[i]:Hide() end
        panel:SetHeight(y+7)
    end
    local function active() return IsControlKeyDown() and not IsShiftKeyDown() end
    local queued,busy=false,false
    local lastSignature,lastKey
    local dirty=true
    local hidePending=false
    local function hide()
        lastSignature=nil; lastKey=nil; dirty=true; if panel:IsShown() then panel:Hide() end
    end
    -- Native tooltips may hide/clear and rebuild in consecutive frames.
    -- Keep the independent panel visible during that short transition.
    local function deferHide()
        if hidePending or not panel:IsShown() then return end
        hidePending=true
        C_Timer.After(.12,function()
            hidePending=false
            if not active() or not tip:IsShown() or not itemKey(select(2,safe(tip.GetItem,tip))) then hide() end
        end)
    end
    local function getCandidate()
        if not tip:IsShown() or (tip.IsForbidden and tip:IsForbidden()) or not active() then return end
        local _,link=safe(tip.GetItem,tip)
        if not itemKey(link) then return end
        local r={link=link}; metadata(r)
        if not slotsByType[r.equip] then return end
        -- Resolve the physical copy only when the hovered owner exposes its location.
        local owner=safe(tip.GetOwner,tip)
        local loc=owner and safe(owner.GetItemLocation,owner)
        if not loc and owner and ItemLocation then
            local bag=safe(owner.GetBagID,owner)
            local slot=safe(owner.GetID,owner)
            if type(bag)=='number' and type(slot)=='number' and slot>0 then loc=safe(ItemLocation.CreateFromBagAndSlot,ItemLocation,bag,slot) end
        end
        if loc and C_Item then
            local actual=safe(C_Item.GetItemLink,loc)
            if itemKey(actual)==itemKey(link) then r.guid=safe(C_Item.GetItemGUID,loc) end
        end
        return r
    end
    local anchor
    local function place()
        local scale=tip:GetEffectiveScale()/UIParent:GetEffectiveScale()
        local right,left=tip:GetRight(),tip:GetLeft()
        local screen=UIParent:GetWidth()
        local width=panel:GetWidth()*panel:GetEffectiveScale()/UIParent:GetEffectiveScale()
        local point,relative,x,y
        if right and screen-right*scale>=width+8 then point,relative,x,y='TOPLEFT','TOPRIGHT',5,0
        elseif left and left*scale>=width+8 then point,relative,x,y='TOPRIGHT','TOPLEFT',-5,0
        else
            local bottom=tip:GetBottom(); local height=panel:GetHeight()*panel:GetEffectiveScale()/UIParent:GetEffectiveScale()
            if bottom and bottom*scale>=height+8 then point,relative,x,y='TOPLEFT','BOTTOMLEFT',0,-5
            else point,relative,x,y='BOTTOMLEFT','TOPLEFT',0,5 end
        end
        local anchorKey=point..relative
        if anchor~=anchorKey then
            panel:ClearAllPoints(); panel:SetPoint(point,tip,relative,x,y); anchor=anchorKey
        end
    end
    local function update()
        local db=getDB(); local r=db and getCandidate()
        if not r then
            if not active() then hide()
            elseif not tip:IsShown() or not itemKey(select(2,safe(tip.GetItem,tip))) then deferHide()
            else hide() end
            return
        end
        local k=r.link..'|'..tostring(r.guid or '')
        if not dirty and lastKey==k and panel:IsShown() then place(); return end
        dirty=false; lastKey=k
        uniqueInfo(r)
        local rows=buildRows(db,r,lookup,roles,colors)
        if #rows==0 then hide(); return end
        local sig={r.link}
        for _,g in ipairs(rows) do sig[#sig+1]=g.role; for _,l in ipairs(g.lines) do sig[#sig+1]=l.text..(l.right or '') end end
        sig=table.concat(sig,'\n')
        if sig~=lastSignature or not panel:IsShown() then
            local groups=mergeRows(rows)
            local complex=false
            for _,g in ipairs(groups) do
                if #g.lines>1 then complex=true; break end
            end
            local maxWidth=math.max(180,UIParent:GetWidth()-24)
            render(groups,math.min(complex and 370 or 300,maxWidth))
            if panel:GetHeight()>UIParent:GetHeight()-24 and maxWidth>430 then render(groups,math.min(480,maxWidth)) end
            panel:Show(); lastSignature=sig
        end
        place()
    end
    local function schedule()
        if queued or busy or not active() then return end
        queued=true
        C_Timer.After(0,function()
            queued=false; busy=true
            local ok,err=pcall(update)
            busy=false
            if not ok then
                hide()
                GV.compareError=true -- Keep failure state without chat output.
            end
        end)
    end
    tip:HookScript('OnShow',schedule)
    tip:HookScript('OnHide',deferHide)
    pcall(tip.HookScript,tip,'OnTooltipCleared',schedule)
    pcall(tip.HookScript,tip,'OnTooltipSetItem',schedule)
    if TooltipDataProcessor and Enum and Enum.TooltipDataType and Enum.TooltipDataType.Item then
        pcall(TooltipDataProcessor.AddTooltipPostCall,Enum.TooltipDataType.Item,function(t) if t==tip then schedule() end end)
    end
    local events=CreateFrame('Frame')
    for _,e in ipairs({'MODIFIER_STATE_CHANGED','GET_ITEM_INFO_RECEIVED','ITEM_DATA_LOAD_RESULT','TOOLTIP_DATA_UPDATE'}) do pcall(events.RegisterEvent,events,e) end
    events:SetScript('OnEvent',function(_,event,key,state)
        if event=='MODIFIER_STATE_CHANGED' then
            if key=='LCTRL' or key=='RCTRL' or key=='CTRL' or key=='LSHIFT' or key=='RSHIFT' or key=='SHIFT' then
                if not active() then hide() end
                schedule()
            end
        elseif tip:IsShown() and active() then dirty=true; schedule() end
    end)
    GV.RefreshCompare=function() dirty=true; if tip:IsShown() and active() then schedule() end end
end
