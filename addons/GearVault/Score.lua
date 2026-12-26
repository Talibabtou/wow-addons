local _, GV = ...
-- Independent implementation of the GearScoreLite/TacoTip numerical model
-- as configured by GearScoreMinimal 1.3.0. No runtime dependency.
local weights = {
    [1]=1,[2]=0.5625,[3]=0.75,[5]=1,[6]=0.75,[7]=1,[8]=0.75,
    [9]=0.5625,[10]=0.75,[11]=0.5625,[12]=0.5625,[13]=0.5625,
    [14]=0.5625,[15]=0.5625,[16]=1,[17]=1,[18]=0.3164,
}
function GV.ScoreItem(level, quality, slot, twoHand)
    local weight = twoHand and 2 or weights[slot]
    if not weight or not level or not quality then return nil end
    local factor = 1
    if quality < 2 then quality, factor = 2, 0.005
    elseif quality == 7 then quality = 3
    elseif quality >= 5 then quality, factor = 4, 1.3 end
    local offset, divisor
    if quality == 2 then
        if level < 138 then offset, divisor = 8, 2 else offset, divisor = 73, 1 end
    elseif quality == 3 then
        if level < 148 then offset, divisor = 0.75, 1.8 else offset, divisor = 81.375, 0.8125 end
    elseif quality == 4 then
        if level < 100 then offset, divisor = 0.25, 1.6275
        elseif level < 168 then offset, divisor = 26, 1.2
        else offset, divisor = 91.45, 0.65 end
    else return nil end
    return math.max(0, math.floor((level-offset)/divisor*weight*1.8618*factor))
end
function GV.ScoreSet(slots)
    local gs, sum, count = 0, 0, 0
    for slot, item in pairs(slots) do
        if weights[slot] then
            local value = GV.ScoreItem(item.level, item.quality, slot, item.equip == 'INVTYPE_2HWEAPON')
            if not value then return nil, nil end
            gs, sum, count = gs+value, sum+item.level, count+1
        end
    end
    return gs, count > 0 and math.floor(sum/count+0.5) or 0
end
