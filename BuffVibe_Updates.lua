-- BuffVibe_Updates.lua
-- Frissítési logika és funkciók

BuffVibe = BuffVibe or {}

-- Player buff frissítése
function BuffVibe_UpdatePlayerBuffDisplay()
    if not BuffVibe.playerBuffs then return end
    
    local buffIndex = 1
    for i = 1, 40 do
        local name, _, icon, count, debuffType, duration, expirationTime, unitCaster, _, _, spellId = UnitBuff("player", i)
        if name and unitCaster == "player" and duration and duration > 0 and buffIndex <= 15 then
            local buffFrame = BuffVibe.playerBuffs["buff" .. buffIndex]
            if buffFrame then
                buffFrame.icon:SetTexture(icon)
                
                -- Prioritás alapján ikon méret
                local priority = BuffVibe_GetBuffPriority(name)
                if priority == 1 then
                    buffFrame.icon:SetSize(48, 48) -- 2x nagyobb kritikus buffokhoz
                else
                    buffFrame.icon:SetSize(40, 40) -- Normál méret
                end
                
                -- Szín beállítása
                local color = BuffVibe_GetColor(name, nil, false)
                buffFrame.icon:SetVertexColor(color[1], color[2], color[3])
                
                if count and count > 1 then
                    buffFrame.stack:SetText(count)
                    buffFrame.stack:Show()
                else
                    buffFrame.stack:Hide()
                end
                
                if duration and duration > 0 then
                    local timeLeft = expirationTime - GetTime()
                    if timeLeft > 0 then
                        -- Idő megjelenítése percben vagy másodpercben
                        local timeText = BuffVibe_FormatTime(timeLeft)
                        buffFrame.time:SetText(timeText)
                        buffFrame.time:Show()
                        
                        -- Pulse effect ha 10 másodperc alatt lejár
                        if timeLeft <= 10 then
                            BuffVibe_StartPulse(buffFrame, timeLeft)
                        end
                    else
                        buffFrame.time:Hide()
                    end
                else
                    buffFrame.time:Hide()
                end
                
                buffFrame:Show()
                buffIndex = buffIndex + 1
            end
        end
    end
    
    -- Rejtett buff frame-ek elrejtése
    for i = buffIndex, 15 do
        local buffFrame = BuffVibe.playerBuffs["buff" .. i]
        if buffFrame then
            buffFrame:Hide()
        end
    end
end

-- Player debuff frissítése
function BuffVibe_UpdatePlayerDebuffDisplay()
    if not BuffVibe.playerDebuffs then return end
    
    local debuffIndex = 1
    for i = 1, 40 do
        local name, _, icon, count, debuffType, duration, expirationTime, unitCaster, _, _, spellId = UnitDebuff("player", i)
        if name and debuffIndex <= 20 then
            local debuffFrame = BuffVibe.playerDebuffs["debuff" .. debuffIndex]
            if debuffFrame then
                debuffFrame.icon:SetTexture(icon)
                
                -- Szín beállítása
                local color = BuffVibe_GetColor(name, debuffType, true)
                debuffFrame.icon:SetVertexColor(color[1], color[2], color[3])
                
                if count and count > 1 then
                    debuffFrame.stack:SetText(count)
                    debuffFrame.stack:Show()
                else
                    debuffFrame.stack:Hide()
                end
                
                if duration and duration > 0 then
                    local timeLeft = expirationTime - GetTime()
                    if timeLeft > 0 then
                        -- Idő megjelenítése percben vagy másodpercben
                        local timeText = BuffVibe_FormatTime(timeLeft)
                        debuffFrame.time:SetText(timeText)
                        debuffFrame.time:Show()
                        
                        -- Pulse effect ha 5 másodperc alatt lejár
                        if timeLeft <= 5 then
                            BuffVibe_StartPulse(debuffFrame, timeLeft)
                        end
                        
                        -- Alert ha kritikus debuff
                        local debuffType = BuffVibe_GetDebuffType(name, debuffType)
                        if BuffVibe.config.debuffTypes[debuffType] and BuffVibe.config.debuffTypes[debuffType].priority == 1 then
                            if timeLeft <= 2 and not debuffFrame.alerted then
                                BuffVibe_ShowAlert("Kritikus debuff lejár: " .. name, "sound")
                                debuffFrame.alerted = true
                            end
                        end
                    else
                        debuffFrame.time:Hide()
                    end
                else
                    debuffFrame.time:Hide()
                end
                
                debuffFrame:Show()
                debuffIndex = debuffIndex + 1
            end
        end
    end
    
    -- Rejtett debuff frame-ek elrejtése
    for i = debuffIndex, 20 do
        local debuffFrame = BuffVibe.playerDebuffs["debuff" .. i]
        if debuffFrame then
            debuffFrame:Hide()
            debuffFrame.alerted = false
        end
    end
end

-- Enemy debuff frissítése
function BuffVibe_UpdateEnemyDebuffDisplay()
    if not BuffVibe.enemyDebuffs then return end
    
    local target = "target"
    if not UnitExists(target) then 
        -- Debug: ha nincs target, rejtsd el az összes debuff frame-et
        for i = 1, 20 do
            local debuffFrame = BuffVibe.enemyDebuffs["debuff" .. i]
            if debuffFrame then
                debuffFrame:Hide()
            end
        end
        return 
    end
    
    local debuffIndex = 1
    for i = 1, 40 do
        local name, _, icon, count, debuffType, duration, expirationTime, unitCaster, _, _, spellId = UnitDebuff(target, i)
        if name and unitCaster == "player" and duration and duration > 0 and debuffIndex <= 20 then
            local debuffFrame = BuffVibe.enemyDebuffs["debuff" .. debuffIndex]
            if debuffFrame then
                debuffFrame.icon:SetTexture(icon)
                
                -- Prioritás alapján ikon méret
                local debuffType = BuffVibe_GetDebuffType(name, debuffType)
                if BuffVibe.config.debuffTypes[debuffType] and BuffVibe.config.debuffTypes[debuffType].priority == 1 then
                    debuffFrame.icon:SetSize(36, 36) -- 1.5x nagyobb kritikus debuffokhoz
                else
                    debuffFrame.icon:SetSize(24, 24) -- Normál méret
                end
                
                -- Szín beállítása
                local color = BuffVibe_GetColor(name, debuffType, true)
                debuffFrame.icon:SetVertexColor(color[1], color[2], color[3])
                
                if count and count > 1 then
                    debuffFrame.stack:SetText(count)
                    debuffFrame.stack:Show()
                else
                    debuffFrame.stack:Hide()
                end
                
                if duration and duration > 0 then
                    local timeLeft = expirationTime - GetTime()
                    if timeLeft > 0 then
                        -- Idő megjelenítése percben vagy másodpercben
                        local timeText = BuffVibe_FormatTime(timeLeft)
                        debuffFrame.time:SetText(timeText)
                        debuffFrame.time:Show()
                        
                        -- Pulse effect ha 5 másodperc alatt lejár
                        if timeLeft <= 5 then
                            BuffVibe_StartPulse(debuffFrame, timeLeft)
                        end
                    else
                        debuffFrame.time:Hide()
                    end
                else
                    debuffFrame.time:Hide()
                end
                
                debuffFrame:Show()
                debuffIndex = debuffIndex + 1
            end
        end
    end
    
    -- Rejtett debuff frame-ek elrejtése
    for i = debuffIndex, 20 do
        local debuffFrame = BuffVibe.enemyDebuffs["debuff" .. i]
        if debuffFrame then
            debuffFrame:Hide()
        end
    end
end

-- Enemy buff frissítése
function BuffVibe_UpdateEnemyBuffDisplay()
    if not BuffVibe.enemyBuffs then return end
    
    local target = "target"
    if not UnitExists(target) then 
        -- Debug: ha nincs target, rejtsd el az összes buff frame-et
        for i = 1, 20 do
            local buffFrame = BuffVibe.enemyBuffs["buff" .. i]
            if buffFrame then
                buffFrame:Hide()
            end
        end
        return 
    end
    
    local buffIndex = 1
    for i = 1, 40 do
        local name, _, icon, count, debuffType, duration, expirationTime, unitCaster, _, _, spellId = UnitBuff(target, i)
        if name and buffIndex <= 20 then
            local buffFrame = BuffVibe.enemyBuffs["buff" .. buffIndex]
            if buffFrame then
                -- Csak a konfigurált fontos buffokat mutatjuk
                if BuffVibe.config.importantBuffs[name] then
                    buffFrame.icon:SetTexture(icon)
                    
                    -- Stack szám
                    if count and count > 1 then
                        buffFrame.stack:SetText(count)
                        buffFrame.stack:Show()
                    else
                        buffFrame.stack:Hide()
                    end
                    
                    -- Idő megjelenítése percben vagy másodpercben
                    if duration and duration > 0 then
                        local timeLeft = expirationTime - GetTime()
                        if timeLeft > 0 then
                            local timeText = BuffVibe_FormatTime(timeLeft)
                            buffFrame.time:SetText(timeText)
                            buffFrame.time:Show()
                            
                            -- Pulse effect ha hamarosan lejár
                            if timeLeft <= 10 then
                                BuffVibe_StartPulse(buffFrame, timeLeft)
                            end
                        else
                            buffFrame.time:Hide()
                        end
                    else
                        buffFrame.time:Hide()
                    end
                    
                    -- Dispel jelző és szín (kék ha dispel-able)
                    if BuffVibe.config.dispelableBuffs[name] then
                        buffFrame.dispel:Show()
                        -- Kék szín a dispel-able buffokhoz
                        buffFrame.icon:SetVertexColor(0, 0, 1)
                    else
                        buffFrame.dispel:Hide()
                        -- Fehér szín a nem dispel-able buffokhoz
                        buffFrame.icon:SetVertexColor(1, 1, 1)
                    end
                    
                    buffFrame:Show()
                    buffIndex = buffIndex + 1
                end
            end
        end
    end
    
    -- Rejtett buff frame-ek elrejtése
    for i = buffIndex, 20 do
        local buffFrame = BuffVibe.enemyBuffs["buff" .. i]
        if buffFrame then
            buffFrame:Hide()
        end
    end
end

-- Party buff frissítése
function BuffVibe_UpdatePartyBuffDisplay()
    if not BuffVibe.partyBuffs then return end
    
    -- Debug: ha nincs party, rejtsd el az összes party frame-et
    local hasParty = false
    for i = 1, 4 do
        local partyUnit = "party" .. i
        if UnitExists(partyUnit) then
            hasParty = true
            break
        end
    end
    
    if not hasParty then
        for i = 1, 4 do
            local partyMember = BuffVibe.partyBuffs["member" .. i]
            if partyMember then
                partyMember:Hide()
            end
        end
        return
    end
    
    for i = 1, 4 do
        local partyUnit = "party" .. i
        if UnitExists(partyUnit) then
            local partyMember = BuffVibe.partyBuffs["member" .. i]
            if partyMember then
                partyMember:Show()
                
                -- Név frissítése
                local name = UnitName(partyUnit)
                if name then
                    partyMember.name:SetText(name)
                end
                
                -- Buff ikonok frissítése
                local buffIndex = 1
                for j = 1, 20 do
                    local buffName, _, buffIcon, buffCount, buffDebuffType, buffDuration, buffExpirationTime, buffUnitCaster, _, _, buffSpellId = UnitBuff(partyUnit, j)
                    if buffName and buffIndex <= 20 then
                        local buffIconFrame = partyMember["buff" .. buffIndex]
                        if buffIconFrame then
                            buffIconFrame.texture:SetTexture(buffIcon)
                            
                            -- Szín beállítása
                            local color = BuffVibe_GetColor(buffName, nil, false)
                            buffIconFrame.texture:SetVertexColor(color[1], color[2], color[3])
                            
                            if buffCount and buffCount > 1 then
                                buffIconFrame.stack:SetText(buffCount)
                                buffIconFrame.stack:Show()
                            else
                                buffIconFrame.stack:Hide()
                            end
                            
                            if buffDuration and buffDuration > 0 then
                                local timeLeft = buffExpirationTime - GetTime()
                                if timeLeft > 0 then
                                    -- Idő megjelenítése percben vagy másodpercben
                                    local timeText = BuffVibe_FormatTime(timeLeft)
                                    buffIconFrame.time:SetText(timeText)
                                    buffIconFrame.time:Show()
                                else
                                    buffIconFrame.time:Hide()
                                end
                            else
                                buffIconFrame.time:Hide()
                            end
                            
                            buffIconFrame:Show()
                            buffIndex = buffIndex + 1
                        end
                    end
                end
                
                -- Rejtett buff ikonok elrejtése
                for j = buffIndex, 20 do
                    local buffIcon = partyMember["buff" .. j]
                    if buffIcon then
                        buffIcon:Hide()
                    end
                end
                
                -- Debuff ikonok frissítése (dispel-able)
                local debuffIndex = 1
                for j = 1, 20 do
                    local debuffName, _, debuffIcon, debuffCount, debuffDebuffType, debuffDuration, debuffExpirationTime, debuffUnitCaster, _, _, debuffSpellId = UnitDebuff(partyUnit, j)
                    if debuffName and debuffIndex <= 10 then
                        local debuffIconFrame = partyMember["debuff" .. debuffIndex]
                        if debuffIconFrame then
                            debuffIconFrame.texture:SetTexture(debuffIcon)
                            
                            -- Szín beállítása
                            local color = BuffVibe_GetColor(debuffName, debuffDebuffType, true)
                            debuffIconFrame.texture:SetVertexColor(color[1], color[2], color[3])
                            
                            if debuffCount and debuffCount > 1 then
                                debuffIconFrame.stack:SetText(debuffCount)
                                debuffIconFrame.stack:Show()
                            else
                                debuffIconFrame.stack:Hide()
                            end
                            
                            if debuffDuration and debuffDuration > 0 then
                                local timeLeft = debuffExpirationTime - GetTime()
                                if timeLeft > 0 then
                                    -- Idő megjelenítése percben vagy másodpercben
                                    local timeText = BuffVibe_FormatTime(timeLeft)
                                    debuffIconFrame.time:SetText(timeText)
                                    debuffIconFrame.time:Show()
                                    
                                    -- Alert ha dispel-able debuff lejár
                                    if (BuffVibe_IsDebuffDispelable(debuffName) or (debuffDebuffType and (debuffDebuffType == "Magic" or debuffDebuffType == "Disease" or debuffDebuffType == "Poison" or debuffDebuffType == "Curse"))) and timeLeft <= 3 and not debuffIconFrame.alerted then
                                        BuffVibe_ShowAlert("Dispel szükséges: " .. debuffName .. " on " .. name, "chat")
                                        debuffIconFrame.alerted = true
                                    end
                                else
                                    debuffIconFrame.time:Hide()
                                end
                            else
                                debuffIconFrame.time:Hide()
                            end
                            
                            debuffIconFrame:Show()
                            debuffIndex = debuffIndex + 1
                        end
                    end
                end
                
                -- Rejtett debuff ikonok elrejtése
                for j = debuffIndex, 10 do
                    local debuffIcon = partyMember["debuff" .. j]
                    if debuffIcon then
                        debuffIcon:Hide()
                        debuffIcon.alerted = false
                    end
                end
            end
        end
    end
end

-- Minden display frissítése
function BuffVibe_UpdateAllDisplays()
    BuffVibe_UpdatePlayerBuffDisplay()
    BuffVibe_UpdatePlayerDebuffDisplay()
    BuffVibe_UpdateEnemyDebuffDisplay()
    BuffVibe_UpdateEnemyBuffDisplay()
    BuffVibe_UpdatePartyBuffDisplay()
end

-- Timer indítása
function BuffVibe_StartUpdateTimer()
    -- Folyamatos frissítés OnUpdate script-tel (100ms)
    BuffVibe.updateFrame = CreateFrame("Frame")
    BuffVibe.updateFrame.elapsed = 0
    BuffVibe.updateFrame:SetScript("OnUpdate", function(frame, elapsed)
        frame.elapsed = frame.elapsed + elapsed
        if frame.elapsed >= 0.1 then
            frame.elapsed = 0
            BuffVibe_UpdateAllDisplays()
        end
    end)
end
