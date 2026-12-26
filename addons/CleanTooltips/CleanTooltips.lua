local function Normalize(text)
    if issecretvalue and issecretvalue(text) then return nil end
    if type(text) ~= "string" then return nil end
    text = text:gsub("|[cC]%x%x%x%x%x%x%x%x", ""):gsub("|[rR]", "")
    text = text:gsub("’", "'"):gsub("\194\160", " "):gsub("\226\128\175", " ")
    text = text:gsub("[%s]+", " "):lower()
    return text:gsub("^[%s<]+", ""):gsub("[%s>.]+$", "")
end

local function IsHint(text)
    return text and (text:match("^clic droit pour%f[%W]") or
        text:match("^right[ %-]click to%f[%W]") or
        text:match("^right[ %-]click for%f[%W]"))
end

local chatHints = {
    ["clic droit pour les paramètres d'onglet"] = true,
    ["right click for tab settings"] = true,
    ["right-click for tab settings"] = true,
}
local nativeChatHint = Normalize(CHAT_TAB_RIGHT_CLICK)
if nativeChatHint and nativeChatHint ~= "" then chatHints[nativeChatHint] = true end

local function IsChatTab(owner)
    for i = 1, 4 do
        if not owner then break end
        if owner.IsForbidden and owner:IsForbidden() then return false end
        local name = owner.GetName and owner:GetName()
        if name and (name:match("^ChatFrame%d+Tab$") or name == "ChatFrameChannelButton") then
            return true
        end
        owner = owner.GetParent and owner:GetParent()
    end
    return false
end

local hooked = setmetatable({}, {__mode = "k"})
local function Clean(self)
    local state = hooked[self]
    if not state or state.busy or (self.IsForbidden and self:IsForbidden()) or not self:IsShown() then return end
    if IsChatTab(self:GetOwner()) then self:Hide(); return end
    local name = self:GetName()
    if not name then return end
    local count = self:NumLines()
    local changed = false
    for i = 1, count do
        local left = _G[name .. "TextLeft" .. i]
        local right = _G[name .. "TextRight" .. i]
        local l = left and Normalize(left:GetText())
        local r = right and Normalize(right:GetText())
        if (l and chatHints[l]) or (r and chatHints[r]) then
            self:Hide()
            return
        end
        local lh, rh = IsHint(l), IsHint(r)
        if lh or rh then
            if lh then left:SetText(""); left:Hide() end
            if rh then right:SetText(""); right:Hide() end
            changed = true
            -- Remove a trailing spacer only when the entire final row was a hint.
            if i == count and i > 1 and (lh or l == "" or not left or not left:IsShown()) and
                (rh or r == "" or not right or not right:IsShown()) then
                local prev = _G[name .. "TextLeft" .. (i - 1)]
                local prevRight = _G[name .. "TextRight" .. (i - 1)]
                local p = prev and Normalize(prev:GetText())
                local pr = prevRight and Normalize(prevRight:GetText())
                if prev and p == "" and (not prevRight or pr == "" or not prevRight:IsShown()) then
                    prev:Hide()
                end
            end
        end
    end
    if changed then
        state.busy = true
        self:Show()
        state.busy = false
    end
end

local function Schedule(self)
    local state = hooked[self]
    if not state or state.busy or state.pending then return end
    state.pending = true
    C_Timer.After(0, function()
        state.pending = false
        Clean(self)
    end)
end

local function HookTooltip(frame)
    if not frame or hooked[frame] or (frame.IsForbidden and frame:IsForbidden()) then return end
    if not frame.IsObjectType or not frame:IsObjectType("GameTooltip") or not frame:GetName() then return end
    if not frame.NumLines or not frame.GetOwner or not frame.AddLine then return end
    hooked[frame] = {}
    hooksecurefunc(frame, "Show", Clean)
    hooksecurefunc(frame, "Show", Schedule)
    hooksecurefunc(frame, "AddLine", Schedule)
    if frame.AddDoubleLine then hooksecurefunc(frame, "AddDoubleLine", Schedule) end
end

-- Find native and addon-provided named GameTooltip frames. No continuous polling.
local function Discover()
    HookTooltip(GameTooltip)
    HookTooltip(ItemRefTooltip)
    if not EnumerateFrames then return end
    local frame = EnumerateFrames()
    while frame do
        HookTooltip(frame)
        frame = EnumerateFrames(frame)
    end
end

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("ADDON_LOADED")
local discoveryPending = false
events:SetScript("OnEvent", function()
    if discoveryPending then return end
    discoveryPending = true
    C_Timer.After(0, function()
        discoveryPending = false
        Discover()
    end)
end)
Discover()
