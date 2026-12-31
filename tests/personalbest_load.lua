-- Run manually from repository root with Lua 5.4. No files written.
local P={}
for _,file in ipairs({"Runs","Model"}) do
    assert(loadfile("addons/PersonalBest/"..file..".lua"))("PersonalBest",P)
end
for _,n in ipairs({10000,50000,100000}) do
    P.db={visits={{0,1,"Raid",60,62,20,"PALADIN"}},bosses={},rows={}}
    for i=1,n do
        local id=i%50
        local t={1,id,"Boss "..id,i,120,true,"Vindicte",62,60,20,"2026-01-01","Test",60000+i%337}
        t.spells="1=30000;123=18000;456="..(t[13]-48000)
        P.db.bosses[i]=t
    end
    collectgarbage()
    local mem=collectgarbage("count")
    local start=os.clock()
    local list={}
    for i,t in ipairs(P.db.bosses) do
        if not P.dungeon(P.db.visits[t[1]]) then list[#list+1]=i end
    end
    local step,get=P.pageOrder(list,"day",false)
    while not step(750) do end
    for i=1,7 do assert(get(i)) end
    local elapsed=os.clock()-start
    collectgarbage()
    local size=collectgarbage("count")-mem
    local latest=P.listRecord(get(1))
    assert(latest.stamp==n)
    local timer=os.clock()
    assert(P.personalBest(latest))
    local _,count=P.compare(latest)
    assert(count==n/50-1)
    local first=os.clock()-timer
    timer=os.clock()
    step,get=P.pageOrder(list,"dps",false)
    while not step(750) do end
    assert(P.listRecord(get(1)).amount==60336)
    print(("%d: date %.1f ms, list %.2f MiB, first comparison %.1f ms, DPS first page %.1f ms"):format(
        n,elapsed*1000,size/1024,first*1000,(os.clock()-timer)*1000))
end
