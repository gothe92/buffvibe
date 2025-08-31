-- BuffVibe.lua
-- Fő fájl - inicializálás és beállítási ablak

BuffVibe = BuffVibe or {}

-- Lock állapot (alapértelmezetten false - mozgatható)
BuffVibe.isLocked = false

-- Show debug information
function BuffVibe_ShowDebugInfo()
    print("|cFF00FF00[BuffVibe]|r === DEBUG INFORMATION ===")
    
    -- Player buffs
    if BuffVibe.playerBuffs then
        print("|cFF00FF00[BuffVibe]|r ✅ Player buffs display: EXISTS")
        print("|cFF00FF00[BuffVibe]|r 📍 Position: LEFT")
    else
        print("|cFF00FF00[BuffVibe]|r ❌ Player buffs display: NOT EXISTS")
    end
    
    -- Player debuffs
    if BuffVibe.playerDebuffs then
        print("|cFF00FF00[BuffVibe]|r ✅ Player debuffs display: EXISTS")
        print("|cFF00FF00[BuffVibe]|r 📍 Position: RIGHT")
    else
        print("|cFF00FF00[BuffVibe]|r ❌ Player debuffs display: NOT EXISTS")
    end
    
    -- Enemy debuffs
    if BuffVibe.enemyDebuffs then
        print("|cFF00FF00[BuffVibe]|r ✅ Enemy debuffs display: EXISTS")
        print("|cFF00FF00[BuffVibe]|r 📍 Position: LEFT")
    else
        print("|cFF00FF00[BuffVibe]|r ❌ Enemy debuffs display: NOT EXISTS")
    end
    
    -- Enemy buffs
    if BuffVibe.enemyBuffs then
        print("|cFF00FF00[BuffVibe]|r ✅ Enemy buffs display: EXISTS")
        print("|cFF00FF00[BuffVibe]|r 📍 Position: TOP")
    else
        print("|cFF00FF00[BuffVibe]|r ❌ Enemy buffs display: NOT EXISTS")
    end
    
    -- Party buffs
    if BuffVibe.partyBuffs then
        print("|cFF00FF00[BuffVibe]|r ✅ Party buffs display: EXISTS")
        print("|cFF00FF00[BuffVibe]|r 📍 Position: BOTTOM")
    else
        print("|cFF00FF00[BuffVibe]|r ❌ Party buffs display: NOT EXISTS")
    end
    
    -- Update timer
    if BuffVibe.updateFrame then
        print("|cFF00FF00[BuffVibe]|r ✅ Update timer: ACTIVE")
    else
        print("|cFF00FF00[BuffVibe]|r ❌ Update timer: NOT ACTIVE")
    end
    
    -- Current status
    print("|cFF00FF00[BuffVibe]|r === CURRENT STATUS ===")
    print("|cFF00FF00[BuffVibe]|r 🎯 Target: " .. (UnitExists("target") and UnitName("target") or "NONE"))
    print("|cFF00FF00[BuffVibe]|r 👥 Party: " .. (GetNumPartyMembers() or 0) .. " members")
    print("|cFF00FF00[BuffVibe]|r 🏃‍♂️ Player buffs: " .. (UnitBuff("player", 1) and "YES" or "NO"))
    print("|cFF00FF00[BuffVibe]|r 🚫 Player debuffs: " .. (UnitDebuff("player", 1) and "YES" or "NO"))
    
    print("|cFF00FF00[BuffVibe]|r === COMMANDS ===")
    print("|cFF00FF00[BuffVibe]|r /bv - Settings window")
    print("|cFF00FF00[BuffVibe]|r /bv debug - Debug information")
    print("|cFF00FF00[BuffVibe]|r /bv reload - Reload addon")
end

-- Addon inicializálása
function BuffVibe_OnLoad()
    print("|cFF00FF00[BuffVibe]|r Arena-specifikus buff/debuff tracker betöltve!")
    print("|cFF00FF00[BuffVibe]|r Használat:")
    print("|cFF00FF00[BuffVibe]|r /bv - Beállítási ablak megnyitása")
    print("|cFF00FF00[BuffVibe]|r /bv reload - Addon újratöltése")
    print("|cFF00FF00[BuffVibe]|r A buff ikonok folyamatosan láthatóak játék közben!")
    
    -- Slash command regisztrálása
    SLASH_BUFFVIBE1 = "/bv"
    SlashCmdList["BUFFVIBE"] = function(msg)
        if msg == "reload" then
            ReloadUI()
        elseif msg == "debug" then
            BuffVibe_ShowDebugInfo()
        else
            BuffVibe_ShowSettings()
        end
    end
    
    -- Folyamatos tracking indítása
    BuffVibe_StartTracking()
end

-- Toggle lock state
function BuffVibe_ToggleLock()
    BuffVibe.isLocked = not BuffVibe.isLocked
    
    -- Update display panels lock state
    BuffVibe_UpdateDisplayLockState()
    
    -- Chat message
    if BuffVibe.isLocked then
        print("|cFF00FF00[BuffVibe]|r 🔒 Display panels locked!")
    else
        print("|cFF00FF00[BuffVibe]|r 🔓 Display panels movable!")
    end
end

-- Update display panels lock state
function BuffVibe_UpdateDisplayLockState()
    -- Player buffs
    if BuffVibe.playerBuffs then
        BuffVibe.playerBuffs:SetMovable(not BuffVibe.isLocked)
        BuffVibe.playerBuffs:EnableMouse(not BuffVibe.isLocked)
        if not BuffVibe.isLocked then
            BuffVibe.playerBuffs:RegisterForDrag("LeftButton")
        else
            BuffVibe.playerBuffs:RegisterForDrag()
        end
        -- Background and text only visible when not locked
        if BuffVibe.playerBuffs.background then
            BuffVibe.playerBuffs.background:SetShown(not BuffVibe.isLocked)
        end
        -- Hide text when locked
        if BuffVibe.playerBuffs.title then
            BuffVibe.playerBuffs.title:SetShown(not BuffVibe.isLocked)
        end
    end
    
    -- Player debuffs
    if BuffVibe.playerDebuffs then
        BuffVibe.playerDebuffs:SetMovable(not BuffVibe.isLocked)
        BuffVibe.playerDebuffs:EnableMouse(not BuffVibe.isLocked)
        if not BuffVibe.isLocked then
            BuffVibe.playerDebuffs:RegisterForDrag("LeftButton")
        else
            BuffVibe.playerDebuffs:RegisterForDrag()
        end
        if BuffVibe.playerDebuffs.background then
            BuffVibe.playerDebuffs.background:SetShown(not BuffVibe.isLocked)
        end
        if BuffVibe.playerDebuffs.title then
            BuffVibe.playerDebuffs.title:SetShown(not BuffVibe.isLocked)
        end
    end
    
    -- Enemy debuffs
    if BuffVibe.enemyDebuffs then
        BuffVibe.enemyDebuffs:SetMovable(not BuffVibe.isLocked)
        BuffVibe.enemyDebuffs:EnableMouse(not BuffVibe.isLocked)
        if not BuffVibe.isLocked then
            BuffVibe.enemyDebuffs:RegisterForDrag("LeftButton")
        else
            BuffVibe.enemyDebuffs:RegisterForDrag()
        end
        if BuffVibe.enemyDebuffs.background then
            BuffVibe.enemyDebuffs.background:SetShown(not BuffVibe.isLocked)
        end
        if BuffVibe.enemyDebuffs.title then
            BuffVibe.enemyDebuffs.title:SetShown(not BuffVibe.isLocked)
        end
    end
    
    -- Enemy buffs
    if BuffVibe.enemyBuffs then
        BuffVibe.enemyBuffs:SetMovable(not BuffVibe.isLocked)
        BuffVibe.enemyBuffs:EnableMouse(not BuffVibe.isLocked)
        if not BuffVibe.isLocked then
            BuffVibe.enemyBuffs:RegisterForDrag("LeftButton")
        else
            BuffVibe.enemyBuffs:RegisterForDrag()
        end
        if BuffVibe.enemyBuffs.background then
            BuffVibe.enemyBuffs.background:SetShown(not BuffVibe.isLocked)
        end
        if BuffVibe.enemyBuffs.title then
            BuffVibe.enemyBuffs.title:SetShown(not BuffVibe.isLocked)
        end
    end
    
    -- Party buffs
    if BuffVibe.partyBuffs then
        BuffVibe.partyBuffs:SetMovable(not BuffVibe.isLocked)
        BuffVibe.partyBuffs:EnableMouse(not BuffVibe.isLocked)
        if not BuffVibe.isLocked then
            BuffVibe.partyBuffs:RegisterForDrag("LeftButton")
        else
            BuffVibe.partyBuffs:RegisterForDrag()
        end
        if BuffVibe.partyBuffs.background then
            BuffVibe.partyBuffs.background:SetShown(not BuffVibe.isLocked)
        end
        if BuffVibe.partyBuffs.title then
            BuffVibe.partyBuffs.title:SetShown(not BuffVibe.isLocked)
        end
    end
end

-- Beállítási ablak megnyitása
function BuffVibe_ShowSettings()
    if BuffVibe.settingsFrame then
        BuffVibe.settingsFrame:Show()
        return
    end
    
    BuffVibe_CreateFrame()
end

-- Start continuous tracking
function BuffVibe_StartTracking()
    BuffVibe_CreatePlayerBuffDisplay()
    BuffVibe_CreatePlayerDebuffDisplay()
    BuffVibe_CreateEnemyDebuffDisplay()
    BuffVibe_CreateEnemyBuffDisplay()
    BuffVibe_CreatePartyBuffDisplay()
    BuffVibe_StartUpdateTimer()
    
    -- Set initial lock state
    BuffVibe_UpdateDisplayLockState()
end

-- Beállítási ablak player buff frissítése
function BuffVibe_UpdatePlayerBuffs()
    local frame = BuffVibe.settingsFrame
    if not frame then return end
    
    -- Régi frame-ek törlése
    for i = 1, 15 do
        local oldFrame = frame.playerContent["playerBuff" .. i]
        if oldFrame then
            oldFrame:Hide()
        end
    end
    
    local buffIndex = 1
    local yOffset = 0
    
    for i = 1, 40 do
        local name, _, icon, count, debuffType, duration, expirationTime, unitCaster, _, _, spellId = UnitBuff("player", i)
        if name and unitCaster == "player" and duration and duration > 0 then
            local buffFrame = frame.playerContent["playerBuff" .. buffIndex]
            if not buffFrame then
                buffFrame = BuffVibe_CreateVerticalBuffFrame(buffIndex, "player")
            end
            
            buffFrame:SetPoint("TOPLEFT", frame.playerContent, "TOPLEFT", 0, yOffset)
            buffFrame.icon:SetTexture(icon)
            buffFrame.name:SetText(name)
            
            if count and count > 1 then
                buffFrame.count:SetText(count)
                buffFrame.count:Show()
            else
                buffFrame.count:Hide()
            end
            
            if duration and duration > 0 then
                local timeLeft = expirationTime - GetTime()
                if timeLeft > 0 then
                    if timeLeft > 60 then
                        local minutes = math.floor(timeLeft / 60)
                        buffFrame.time:SetText(minutes .. "p")
                    else
                        local seconds = math.floor(timeLeft)
                        buffFrame.time:SetText(seconds .. "s")
                    end
                    buffFrame.time:Show()
                else
                    buffFrame.time:Hide()
                end
            else
                buffFrame.time:Hide()
            end
            
            buffFrame:Show()
            buffIndex = buffIndex + 1
            yOffset = yOffset - 30
            
            if buffIndex > 15 then break end
        end
    end
end

-- Beállítási ablak enemy debuff frissítése
function BuffVibe_UpdateEnemyDebuffs()
    local frame = BuffVibe.settingsFrame
    if not frame then return end
    
    -- Régi frame-ek törlése
    for i = 1, 20 do
        local oldFrame = frame.enemyContent["enemyDebuff" .. i]
        if oldFrame then
            oldFrame:Hide()
        end
    end
    
    local target = "target"
    if not UnitExists(target) then return end
    
    local debuffIndex = 1
    local xOffset = 0
    local yOffset = 0
    
    for i = 1, 40 do
        local name, _, icon, count, debuffType, duration, expirationTime, unitCaster, _, _, spellId = UnitDebuff(target, i)
        if name and unitCaster == "player" and duration and duration > 0 then
            local debuffFrame = frame.enemyContent["enemyDebuff" .. debuffIndex]
            if not debuffFrame then
                debuffFrame = BuffVibe_CreateHorizontalDebuffFrame(debuffIndex, "enemy")
            end
            
            debuffFrame:SetPoint("TOPLEFT", frame.enemyContent, "TOPLEFT", xOffset, yOffset)
            debuffFrame.icon:SetTexture(icon)
            
            if count and count > 1 then
                debuffFrame.count:SetText(count)
                debuffFrame.count:Show()
            else
                debuffFrame.count:Hide()
            end
            
            if duration and duration > 0 then
                local timeLeft = expirationTime - GetTime()
                if timeLeft > 0 then
                    if timeLeft > 60 then
                        local minutes = math.floor(timeLeft / 60)
                        debuffFrame.time:SetText(minutes .. "p")
                    else
                        local seconds = math.floor(timeLeft)
                        debuffFrame.time:SetText(seconds .. "s")
                    end
                    debuffFrame.time:Show()
                else
                    debuffFrame.time:Hide()
                end
            else
                debuffFrame.time:Hide()
            end
            
            debuffFrame:Show()
            debuffIndex = debuffIndex + 1
            xOffset = xOffset + 35
            
            if xOffset >= 170 then
                xOffset = 0
                yOffset = yOffset - 35
            end
            
            if debuffIndex > 20 then break end
        end
    end
end

-- Beállítási ablak party buff frissítése
function BuffVibe_UpdatePartyBuffs()
    local frame = BuffVibe.settingsFrame
    if not frame then return end
    
    -- Régi frame-ek törlése
    for i = 1, 4 do
        for j = 1, 20 do
            local oldBuffFrame = frame.partyContent["partyBuff" .. i .. "_" .. j]
            if oldBuffFrame then
                oldBuffFrame:Hide()
            end
        end
    end
    
    for i = 1, 4 do
        local partyUnit = "party" .. i
        if UnitExists(partyUnit) then
            local name = UnitName(partyUnit)
            if name then
                local yOffset = -(i - 1) * 40
                local xOffset = 0
                local buffCount = 0
                local partyIndex = 1
                
                for j = 1, 20 do
                    local buffName, _, buffIcon, buffCount, buffDebuffType, buffDuration, buffExpirationTime, buffUnitCaster, _, _, buffSpellId = UnitBuff(partyUnit, j)
                    if buffName and buffCount < 5 then
                        local buffIconFrame = frame.partyContent["partyBuff" .. i .. "_" .. partyIndex]
                        if not buffIconFrame then
                            buffIconFrame = BuffVibe_CreateHorizontalBuffFrame(partyIndex, "party")
                        end
                        
                        buffIconFrame:SetPoint("TOPLEFT", frame.partyContent, "TOPLEFT", xOffset, yOffset)
                        buffIconFrame.icon:SetTexture(buffIcon)
                        
                        if buffCount and buffCount > 1 then
                            buffIconFrame.count:SetText(buffCount)
                            buffIconFrame.count:Show()
                        else
                            buffIconFrame.count:Hide()
                        end
                        
                        if buffDuration and buffDuration > 0 then
                            local timeLeft = buffExpirationTime - GetTime()
                            if timeLeft > 0 then
                                if timeLeft > 60 then
                                    local minutes = math.floor(timeLeft / 60)
                                    buffIconFrame.time:SetText(minutes .. "p")
                                else
                                    local seconds = math.floor(timeLeft)
                                    buffIconFrame.time:SetText(seconds .. "s")
                                end
                                buffIconFrame.time:Show()
                            else
                                buffIconFrame.time:Hide()
                            end
                        else
                            buffIconFrame.time:Hide()
                        end
                        
                        buffIconFrame:Show()
                        xOffset = xOffset + 30
                        buffCount = buffCount + 1
                        partyIndex = partyIndex + 1
                        
                        if buffCount >= 5 then break end -- Max 5 buff per party tag
                    end
                end
                
                yOffset = yOffset - 30
            end
        end
    end
end

-- Minden szekció frissítése
function BuffVibe_UpdateAllSections()
    BuffVibe_UpdatePlayerBuffs()
    BuffVibe_UpdateEnemyDebuffs()
    BuffVibe_UpdatePartyBuffs()
end

-- Függőleges buff frame (saját buffokhoz)
function BuffVibe_CreateVerticalBuffFrame(index, section)
    local frame = BuffVibe.settingsFrame
    local buffFrame = CreateFrame("Frame", "BuffVibe" .. section .. "Buff" .. index, frame[section .. "Content"])
    buffFrame:SetSize(150, 30)
    
    -- Ikon
    buffFrame.icon = buffFrame:CreateTexture(nil, "ARTWORK")
    buffFrame.icon:SetSize(24, 24)
    buffFrame.icon:SetPoint("LEFT", buffFrame, "LEFT", 0, 0)
    
    -- Név
    buffFrame.name = buffFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    buffFrame.name:SetPoint("LEFT", buffFrame.icon, "RIGHT", 5, 0)
    buffFrame.name:SetWidth(80)
    buffFrame.name:SetJustifyH("LEFT")
    buffFrame.name:SetFont("Fonts\\FRIZQT__.TTF", 10)
    
    -- Számláló
    buffFrame.count = buffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    buffFrame.count:SetPoint("TOPLEFT", buffFrame.icon, "TOPLEFT", 0, 0)
    buffFrame.count:SetFont("Fonts\\FRIZQT__.TTF", 10, "OUTLINE")
    
    -- Idő
    buffFrame.time = buffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    buffFrame.time:SetPoint("RIGHT", buffFrame, "RIGHT", -5, 0)
    buffFrame.time:SetFont("Fonts\\FRIZQT__.TTF", 9)
    
    return buffFrame
end

-- Vízszintes debuff frame (enemy debuffokhoz)
function BuffVibe_CreateHorizontalDebuffFrame(index, section)
    local frame = BuffVibe.settingsFrame
    local debuffFrame = CreateFrame("Frame", "BuffVibe" .. section .. "Debuff" .. index, frame[section .. "Content"])
    debuffFrame:SetSize(30, 30)
    
    -- Ikon
    debuffFrame.icon = debuffFrame:CreateTexture(nil, "ARTWORK")
    debuffFrame.icon:SetSize(24, 24)
    debuffFrame.icon:SetPoint("TOPLEFT", debuffFrame, "TOPLEFT", 0, 0)
    
    -- Név (tooltip)
    debuffFrame.name = debuffFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    debuffFrame.name:SetText("")
    
    -- Számláló
    debuffFrame.count = debuffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    debuffFrame.count:SetPoint("TOPLEFT", debuffFrame.icon, "TOPLEFT", 0, 0)
    debuffFrame.count:SetFont("Fonts\\FRIZQT__.TTF", 10, "OUTLINE")
    
    -- Idő
    debuffFrame.time = debuffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    debuffFrame.time:SetPoint("BOTTOM", debuffFrame.icon, "BOTTOM", 0, 0)
    debuffFrame.time:SetFont("Fonts\\FRIZQT__.TTF", 8)
    
    return debuffFrame
end

-- Vízszintes buff frame (party buffokhoz)
function BuffVibe_CreateHorizontalBuffFrame(index, section)
    local frame = BuffVibe.settingsFrame
    local buffFrame = CreateFrame("Frame", "BuffVibe" .. section .. "Buff" .. index, frame[section .. "Content"])
    buffFrame:SetSize(25, 25)
    
    -- Ikon
    buffFrame.icon = buffFrame:CreateTexture(nil, "ARTWORK")
    buffFrame.icon:SetSize(20, 20)
    buffFrame.icon:SetPoint("TOPLEFT", buffFrame, "TOPLEFT", 0, 0)
    
    -- Név (tooltip)
    buffFrame.name = buffFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    buffFrame.name:SetText("")
    
    -- Számláló
    buffFrame.count = buffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    buffFrame.count:SetPoint("TOPLEFT", buffFrame.icon, "TOPLEFT", 0, 0)
    buffFrame.count:SetFont("Fonts\\FRIZQT__.TTF", 8, "OUTLINE")
    
    -- Idő
    buffFrame.time = buffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    buffFrame.time:SetPoint("BOTTOM", buffFrame.icon, "BOTTOM", 0, 0)
    buffFrame.time:SetFont("Fonts\\FRIZQT__.TTF", 7)
    
    return buffFrame
end

-- Addon betöltése
BuffVibe_OnLoad()
