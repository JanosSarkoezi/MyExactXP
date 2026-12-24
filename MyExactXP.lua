local frame = CreateFrame("Frame", "ExactXPFrame", UIParent)
frame:SetSize(110, 24)
frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
frame:SetFrameStrata("DIALOG")

-- Einfacher Hintergrund (funktioniert in jeder WoW-Version)
local bg = frame:CreateTexture(nil, "BACKGROUND")
bg:SetAllPoints(true)
bg:SetColorTexture(0, 0, 0, 0.7)

local text = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
text:SetPoint("CENTER")
text:SetTextColor(1, 1, 1, 1)

frame:SetMovable(true)
frame:RegisterForDrag("LeftButton")

frame:SetScript("OnDragStart", function(self)
    if not ExactXPDB.locked then
        self:StartMoving()
    end
end)

frame:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    local point, _, relativePoint, xOfs, yOfs = self:GetPoint()
    ExactXPDB.point = point
    ExactXPDB.relativePoint = relativePoint
    ExactXPDB.x = xOfs
    ExactXPDB.y = yOfs
end)

local function ApplyLockState()
    if ExactXPDB.locked then
        frame:EnableMouse(false)
        bg:Hide()
    else
        frame:EnableMouse(true)
        bg:Show()
    end
end

local function UpdateXP()
    local maxLevel = GetMaxLevelForPlayerExpansion and GetMaxLevelForPlayerExpansion() or 60
    if UnitLevel("player") >= maxLevel and ExactXPDB.locked then
        text:SetText("")
        return
    end

    local currXP = UnitXP("player")
    local maxXP = UnitXPMax("player")

    if maxXP and maxXP > 0 then
        local percent = (currXP / maxXP) * 100
        local formatted = string.format("%.2f%%", percent):gsub("%.", ",")
        text:SetText(formatted)
    else
        text:SetText(ExactXPDB.locked and "" or "0,00%")
    end
end

SLASH_EXACTXP1 = "/ex"
SlashCmdList["EXACTXP"] = function(msg)
    local cmd = string.lower(strtrim(msg or ""))
    if cmd == "reset" then
        ExactXPDB.locked = false
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
        ExactXPDB.point = "CENTER"
        ExactXPDB.relativePoint = "CENTER"
        ExactXPDB.x = 0
        ExactXPDB.y = 0
        ApplyLockState()
        UpdateXP()
        print("|cffffd100ExactXP:|r In die Bildschirmmitte zurückgesetzt.")
    elseif cmd == "" or cmd == "lock" then
        ExactXPDB.locked = not ExactXPDB.locked
        ApplyLockState()
        UpdateXP()
        if ExactXPDB.locked then
            print("|cffffd100ExactXP:|r Position |cffff4040gesperrt|r.")
        else
            print("|cffffd100ExactXP:|r Position |cff40ff40entsperrt|r (mit linker Maustaste ziehen).")
        end
    end
end

frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("PLAYER_XP_UPDATE")
frame:RegisterEvent("PLAYER_LEVEL_UP")

frame:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" and arg1 == "MyExactXP" then
        ExactXPDB = ExactXPDB or {}
        if ExactXPDB.locked == nil then
            ExactXPDB.locked = false
        end
        if ExactXPDB.point then
            self:ClearAllPoints()
            self:SetPoint(ExactXPDB.point, UIParent, ExactXPDB.relativePoint, ExactXPDB.x, ExactXPDB.y)
        end
        ApplyLockState()
    else
        UpdateXP()
    end
end)
