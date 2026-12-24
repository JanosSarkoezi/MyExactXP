local ExactXP = {}
ExactXP.__index = ExactXP

function ExactXP:New(addonName)
    local self = setmetatable({
        addonName = addonName,
    }, ExactXP)

    self:CreateUI()
    self:RegisterEvents()
    return self
end

function ExactXP:CreateUI()
    self.frame = CreateFrame("Frame", "ExactXPFrame", UIParent)
    self.frame:SetSize(110, 24)
    self.frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    self.frame:SetFrameStrata("DIALOG")

    self.bg = self.frame:CreateTexture(nil, "BACKGROUND")
    self.bg:SetAllPoints(true)
    self.bg:SetColorTexture(0, 0, 0, 0.7)

    self.text = self.frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    self.text:SetPoint("CENTER")
    self.text:SetTextColor(1, 1, 1, 1)

    self.frame:SetMovable(true)
    self.frame:RegisterForDrag("LeftButton")

    self.frame:SetScript("OnDragStart", function(f)
        if ExactXPDB and not ExactXPDB.locked then
            f:StartMoving()
        end
    end)

    self.frame:SetScript("OnDragStop", function(f)
        f:StopMovingOrSizing()
        local point, _, relativePoint, xOfs, yOfs = f:GetPoint()
        ExactXPDB.point = point
        ExactXPDB.relativePoint = relativePoint
        ExactXPDB.x = xOfs
        ExactXPDB.y = yOfs
    end)
end

function ExactXP:ApplyLockState()
    if ExactXPDB.locked then
        self.frame:EnableMouse(false)
        self.bg:Hide()
    else
        self.frame:EnableMouse(true)
        self.bg:Show()
    end
end

function ExactXP:Update()
    local maxLevel = GetMaxLevelForPlayerExpansion and GetMaxLevelForPlayerExpansion() or 60
    if UnitLevel("player") >= maxLevel and ExactXPDB.locked then
        self.text:SetText("")
        return
    end

    local currXP = UnitXP("player")
    local maxXP = UnitXPMax("player")

    if maxXP and maxXP > 0 then
        local percent = (currXP / maxXP) * 100
        local formatted = string.format("%.2f%%", percent):gsub("%.", ",")
        self.text:SetText(formatted)
    else
        self.text:SetText(ExactXPDB.locked and "" or "0,00%")
    end
end

function ExactXP:HandleSlash(msg)
    local cmd = string.lower(strtrim(msg or ""))
    if cmd == "reset" then
        ExactXPDB.locked = false
        self.frame:ClearAllPoints()
        self.frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
        ExactXPDB.point = "CENTER"
        ExactXPDB.relativePoint = "CENTER"
        ExactXPDB.x = 0
        ExactXPDB.y = 0
        self:ApplyLockState()
        self:Update()
        print("ExactXP: In die Bildschirmmitte zurückgesetzt.")
    elseif cmd == "" or cmd == "lock" then
        ExactXPDB.locked = not ExactXPDB.locked
        self:ApplyLockState()
        self:Update()
    end
end

function ExactXP:RegisterEvents()
    self.frame:RegisterEvent("ADDON_LOADED")
    self.frame:RegisterEvent("PLAYER_ENTERING_WORLD")
    self.frame:RegisterEvent("PLAYER_XP_UPDATE")
    self.frame:RegisterEvent("PLAYER_LEVEL_UP")

    self.frame:SetScript("OnEvent", function(f, event, arg1)
        if event == "ADDON_LOADED" and arg1 == self.addonName then
            ExactXPDB = ExactXPDB or {}
            if ExactXPDB.locked == nil then
                ExactXPDB.locked = false
            end
            if ExactXPDB.point then
                f:ClearAllPoints()
                f:SetPoint(ExactXPDB.point, UIParent, ExactXPDB.relativePoint, ExactXPDB.x, ExactXPDB.y)
            end
            self:ApplyLockState()
        else
            self:Update()
        end
    end)
end

local addonName = ...
local exactXP = ExactXP:New(addonName)

SLASH_EXACTXP1 = "/ex"
SlashCmdList["EXACTXP"] = function(msg)
    exactXP:HandleSlash(msg)
end
