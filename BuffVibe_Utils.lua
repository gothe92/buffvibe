-- BuffVibe_Utils.lua
-- Segédfüggvények

BuffVibe = BuffVibe or {}

-- Debuff típus meghatározása
function BuffVibe_GetDebuffType(spellName, debuffType)
    if debuffType then
        return debuffType
    end

    -- Először ellenőrizzük a class-specific debuff konfigurációt
    if BuffVibe.config.classDebuffs and BuffVibe.config.classDebuffs[spellName] then
        return BuffVibe.config.classDebuffs[spellName].type
    end

    -- Spell név alapján típus meghatározása (fallback)
    local lowerName = string.lower(spellName)

    -- Stun
    if string.find(lowerName, "stun") or string.find(lowerName, "hammer") or string.find(lowerName, "bash") then
        return "Stun"
    end

    -- Fear
    if string.find(lowerName, "fear") or string.find(lowerName, "horror") then
        return "Fear"
    end

    -- Silence
    if string.find(lowerName, "silence") or string.find(lowerName, "gag") then
        return "Silence"
    end

    -- Root
    if string.find(lowerName, "root") or string.find(lowerName, "entangle") or string.find(lowerName, "freeze") then
        return "Root"
    end

    -- Slow
    if string.find(lowerName, "slow") or string.find(lowerName, "cripple") or string.find(lowerName, "hamstring") then
        return "Slow"
    end

    return "Magic" -- Alapértelmezett
end

-- Buff prioritás meghatározása
function BuffVibe_GetBuffPriority(spellName, unitCaster)
    if BuffVibe.config.importantBuffs[spellName] then
        return BuffVibe.config.importantBuffs[spellName].priority
    end

    if BuffVibe.config.dispelableBuffs[spellName] then
        return 1
    end

    return 3 -- Alacsony prioritás
end

-- Buff class és spec ellenőrzése
function BuffVibe_IsBuffForClass(spellName, targetClass, targetSpec)
    if not BuffVibe.config.importantBuffs[spellName] then
        return false
    end
    
    local buffInfo = BuffVibe.config.importantBuffs[spellName]
    
    -- Ha nincs spec megadva, csak class-t ellenőrizzük
    if not targetSpec then
        return buffInfo.class == targetClass
    end
    
    -- Ha van spec, azt is ellenőrizzük
    return buffInfo.class == targetClass and buffInfo.spec == targetSpec
end

-- Debuff dispel-able ellenőrzése
function BuffVibe_IsDebuffDispelable(spellName)
    if BuffVibe.config.classDebuffs and BuffVibe.config.classDebuffs[spellName] then
        return BuffVibe.config.classDebuffs[spellName].dispelable
    end
    return false
end

-- Szín meghatározása
function BuffVibe_GetColor(spellName, debuffType, isDebuff)
    if isDebuff then
        local debuffType = BuffVibe_GetDebuffType(spellName, debuffType)
        if BuffVibe.config.debuffTypes[debuffType] then
            return BuffVibe.config.debuffTypes[debuffType].color
        end
    else
        -- Buff színek
        if BuffVibe.config.dispelableBuffs[spellName] then
            return {0, 0, 1} -- Kék dispel-able buffokhoz
        end
        
        local priority = BuffVibe_GetBuffPriority(spellName)
        if priority == 1 then
            return {0, 1, 0} -- Zöld kritikus buffokhoz
        elseif priority == 2 then
            return {1, 1, 0} -- Sárga fontos buffokhoz
        end
    end
    
    return {1, 1, 1} -- Fehér alapértelmezett
end

-- Alert rendszer
function BuffVibe_ShowAlert(message, alertType)
    if alertType == "sound" then
        PlaySound("RaidWarning")
    end
    
    -- Chat üzenet
    if alertType == "chat" then
        print("|cFF00FF00[BuffVibe]|r " .. message)
    end
    
    -- Visual alert (frame flash)
    if alertType == "visual" then
        -- TODO: Frame flash effect
    end
end

-- Pulse effect
function BuffVibe_StartPulse(frame, duration)
    if frame.pulse then
        frame.pulse.elapsed = 0
        frame.pulse:SetScript("OnUpdate", function(pulseFrame, elapsed)
            pulseFrame.elapsed = pulseFrame.elapsed + elapsed
            local alpha = 0.5 + 0.5 * math.sin(pulseFrame.elapsed * 10)
            frame.icon:SetVertexColor(1, alpha, alpha)
            
            if pulseFrame.elapsed >= duration then
                frame.icon:SetVertexColor(1, 1, 1)
                pulseFrame:SetScript("OnUpdate", nil)
            end
        end)
    end
end

-- Idő formázás (perc/másodperc)
function BuffVibe_FormatTime(timeLeft)
    if timeLeft > 60 then
        local minutes = math.floor(timeLeft / 60)
        return minutes
    else
        local seconds = math.floor(timeLeft)
        return seconds
    end
end
