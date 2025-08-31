-- BuffVibe_Display.lua
-- Display funkciók és UI létrehozás

BuffVibe = BuffVibe or {}

-- Player buff display létrehozása
function BuffVibe_CreatePlayerBuffDisplay()
    local playerBuffs = CreateFrame("Frame", "BuffVibePlayerBuffs", UIParent)
    playerBuffs:SetSize(200, 200)
    playerBuffs:SetPoint("LEFT", UIParent, "LEFT", 10, 0)
    playerBuffs:SetMovable(true)
    playerBuffs:EnableMouse(true)
    playerBuffs:RegisterForDrag("LeftButton")
    playerBuffs:SetScript("OnDragStart", playerBuffs.StartMoving)
    playerBuffs:SetScript("OnDragStop", playerBuffs.StopMovingOrSizing)
    
    -- Background (only visible when not locked)
    playerBuffs.background = playerBuffs:CreateTexture(nil, "BACKGROUND")
    playerBuffs.background:SetAllPoints()
    playerBuffs.background:SetColorTexture(0, 0, 0, 0.3)
    playerBuffs.background:SetShown(not BuffVibe.isLocked)
    
    -- Title (only visible when not locked)
    playerBuffs.title = playerBuffs:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    playerBuffs.title:SetPoint("TOP", playerBuffs, "TOP", 0, -5)
    playerBuffs.title:SetText("Player Buffs")
    playerBuffs.title:SetShown(not BuffVibe.isLocked)
    
    -- Cím
    playerBuffs.title = playerBuffs:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    playerBuffs.title:SetPoint("TOP", playerBuffs, "TOP", 0, -5)
    playerBuffs.title:SetText("Saját Buffok")
    
    -- Buff lista
    playerBuffs.content = CreateFrame("Frame", nil, playerBuffs)
    playerBuffs.content:SetPoint("TOPLEFT", playerBuffs, "TOPLEFT", 5, -25)
    playerBuffs.content:SetSize(190, 170)
    
    -- Buff frame-ek létrehozása (5x3 rács)
    for i = 1, 15 do
        local buffFrame = CreateFrame("Frame", nil, playerBuffs.content)
        buffFrame:SetSize(40, 40)
        local row = math.ceil(i / 5)
        local col = ((i - 1) % 5) + 1
        buffFrame:SetPoint("TOPLEFT", playerBuffs.content, "TOPLEFT", (col-1) * 45, -(row-1) * 45)
        
        -- Ikon
        buffFrame.icon = buffFrame:CreateTexture(nil, "ARTWORK")
        buffFrame.icon:SetSize(40, 40)
        buffFrame.icon:SetPoint("TOPLEFT", buffFrame, "TOPLEFT", 0, 0)
        
        -- Stack szám
        buffFrame.stack = buffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        buffFrame.stack:SetPoint("TOPLEFT", buffFrame.icon, "TOPLEFT", 0, 0)
        buffFrame.stack:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
        buffFrame.stack:SetTextColor(1, 1, 1)
        
        -- Idő (ikon közepén)
        buffFrame.time = buffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        buffFrame.time:SetPoint("CENTER", buffFrame.icon, "CENTER", 0, 0)
        buffFrame.time:SetFont("Fonts\\FRIZQT__.TTF", 24)
        buffFrame.time:SetTextColor(1, 1, 1)
        
        -- Pulse effect frame
        buffFrame.pulse = CreateFrame("Frame", nil, buffFrame)
        buffFrame.pulse:SetAllPoints(buffFrame.icon)
        buffFrame.pulse:SetFrameLevel(10)
        
        playerBuffs["buff" .. i] = buffFrame
    end
    
    BuffVibe.playerBuffs = playerBuffs
end

-- Player debuff display létrehozása
function BuffVibe_CreatePlayerDebuffDisplay()
    local playerDebuffs = CreateFrame("Frame", "BuffVibePlayerDebuffs", UIParent)
    playerDebuffs:SetSize(200, 200)
    playerDebuffs:SetPoint("RIGHT", UIParent, "RIGHT", -10, 0)
    playerDebuffs:SetMovable(true)
    playerDebuffs:EnableMouse(true)
    playerDebuffs:RegisterForDrag("LeftButton")
    playerDebuffs:SetScript("OnDragStart", playerDebuffs.StartMoving)
    playerDebuffs:SetScript("OnDragStop", playerDebuffs.StopMovingOrSizing)
    
    -- Background (only visible when not locked)
    playerDebuffs.background = playerDebuffs:CreateTexture(nil, "BACKGROUND")
    playerDebuffs.background:SetAllPoints()
    playerDebuffs.background:SetColorTexture(0, 0, 0, 0.3)
    playerDebuffs.background:SetShown(not BuffVibe.isLocked)
    
    -- Title (only visible when not locked)
    playerDebuffs.title = playerDebuffs:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    playerDebuffs.title:SetPoint("TOP", playerDebuffs, "TOP", 0, -5)
    playerDebuffs.title:SetText("Player Debuffs")
    playerDebuffs.title:SetShown(not BuffVibe.isLocked)
    
    -- Cím
    playerDebuffs.title = playerDebuffs:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    playerDebuffs.title:SetPoint("TOP", playerDebuffs, "TOP", 0, -5)
    playerDebuffs.title:SetText("Saját Debuffok")
    
    -- Debuff lista
    playerDebuffs.content = CreateFrame("Frame", nil, playerDebuffs)
    playerDebuffs.content:SetPoint("TOPLEFT", playerDebuffs, "TOPLEFT", 5, -25)
    playerDebuffs.content:SetSize(190, 170)
    
            -- Debuff frame-ek létrehozása (5x4 rács)
        for i = 1, 20 do
            local debuffFrame = CreateFrame("Frame", nil, playerDebuffs.content)
            debuffFrame:SetSize(50, 50)
            local row = math.ceil(i / 5)
            local col = ((i - 1) % 5) + 1
            debuffFrame:SetPoint("TOPLEFT", playerDebuffs.content, "TOPLEFT", (col-1) * 55, -(row-1) * 55)
            
            -- Ikon
            debuffFrame.icon = debuffFrame:CreateTexture(nil, "ARTWORK")
            debuffFrame.icon:SetSize(40, 40)
            debuffFrame.icon:SetPoint("TOPLEFT", debuffFrame, "TOPLEFT", 0, 0)
        
        -- Stack szám
        debuffFrame.stack = debuffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        debuffFrame.stack:SetPoint("TOPLEFT", debuffFrame.icon, "TOPLEFT", 0, 0)
        debuffFrame.stack:SetFont("Fonts\\FRIZQT__.TTF", 12, "OUTLINE")
        debuffFrame.stack:SetTextColor(1, 1, 1)
        
        -- Idő (ikon közepén)
        debuffFrame.time = debuffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        debuffFrame.time:SetPoint("CENTER", debuffFrame.icon, "CENTER", 0, 0)
        debuffFrame.time:SetFont("Fonts\\FRIZQT__.TTF", 20)
        debuffFrame.time:SetTextColor(1, 1, 1)
        
        -- Pulse effect frame
        debuffFrame.pulse = CreateFrame("Frame", nil, debuffFrame)
        debuffFrame.pulse:SetAllPoints(debuffFrame.icon)
        debuffFrame.pulse:SetFrameLevel(10)
        
        playerDebuffs["debuff" .. i] = debuffFrame
    end
    
    BuffVibe.playerDebuffs = playerDebuffs
end

-- Enemy debuff display létrehozása
function BuffVibe_CreateEnemyDebuffDisplay()
    local enemyDebuffs = CreateFrame("Frame", "BuffVibeEnemyDebuffs", UIParent)
    enemyDebuffs:SetSize(200, 200)
    enemyDebuffs:SetPoint("LEFT", UIParent, "LEFT", 10, 0)
    enemyDebuffs:SetMovable(true)
    enemyDebuffs:EnableMouse(true)
    enemyDebuffs:RegisterForDrag("LeftButton")
    enemyDebuffs:SetScript("OnDragStart", enemyDebuffs.StartMoving)
    enemyDebuffs:SetScript("OnDragStop", enemyDebuffs.StopMovingOrSizing)
    
    -- Background (only visible when not locked)
    enemyDebuffs.background = enemyDebuffs:CreateTexture(nil, "BACKGROUND")
    enemyDebuffs.background:SetAllPoints()
    enemyDebuffs.background:SetColorTexture(0, 0, 0, 0.3)
    enemyDebuffs.background:SetShown(not BuffVibe.isLocked)
    
    -- Title (only visible when not locked)
    enemyDebuffs.title = enemyDebuffs:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    enemyDebuffs.title:SetPoint("TOP", enemyDebuffs, "TOP", 0, -5)
    enemyDebuffs.title:SetText("Enemy Debuffs")
    enemyDebuffs.title:SetShown(not BuffVibe.isLocked)
    
    -- Cím
    enemyDebuffs.title = enemyDebuffs:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    enemyDebuffs.title:SetPoint("TOP", enemyDebuffs, "TOP", 0, -5)
    enemyDebuffs.title:SetText("Enemy Debuffok")
    
    -- Debuff lista
    enemyDebuffs.content = CreateFrame("Frame", nil, enemyDebuffs)
    enemyDebuffs.content:SetPoint("TOPLEFT", enemyDebuffs, "TOPLEFT", 5, -25)
    enemyDebuffs.content:SetSize(190, 170)
    
            -- Debuff frame-ek létrehozása (5x4 rács)
        for i = 1, 20 do
            local debuffFrame = CreateFrame("Frame", nil, enemyDebuffs.content)
            debuffFrame:SetSize(50, 50)
            local row = math.ceil(i / 5)
            local col = ((i - 1) % 5) + 1
            debuffFrame:SetPoint("TOPLEFT", enemyDebuffs.content, "TOPLEFT", (col-1) * 55, -(row-1) * 55)
            
            -- Ikon
            debuffFrame.icon = debuffFrame:CreateTexture(nil, "ARTWORK")
            debuffFrame.icon:SetSize(40, 40)
            debuffFrame.icon:SetPoint("TOPLEFT", debuffFrame, "TOPLEFT", 0, 0)
        
        -- Stack szám
        debuffFrame.stack = debuffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        debuffFrame.stack:SetPoint("TOPLEFT", debuffFrame.icon, "TOPLEFT", 0, 0)
        debuffFrame.stack:SetFont("Fonts\\FRIZQT__.TTF", 12, "OUTLINE")
        debuffFrame.stack:SetTextColor(1, 1, 1)
        
        -- Idő (ikon közepén)
        debuffFrame.time = debuffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        debuffFrame.time:SetPoint("CENTER", debuffFrame.icon, "CENTER", 0, 0)
        debuffFrame.time:SetFont("Fonts\\FRIZQT__.TTF", 20)
        debuffFrame.time:SetTextColor(1, 1, 1)
        
        -- Pulse effect frame
        debuffFrame.pulse = CreateFrame("Frame", nil, debuffFrame)
        debuffFrame.pulse:SetAllPoints(debuffFrame.icon)
        debuffFrame.pulse:SetFrameLevel(10)
        
        enemyDebuffs["debuff" .. i] = debuffFrame
    end
    
    BuffVibe.enemyDebuffs = enemyDebuffs
end

-- Enemy buff display létrehozása
function BuffVibe_CreateEnemyBuffDisplay()
    local enemyBuffs = CreateFrame("Frame", "BuffVibeEnemyBuffs", UIParent)
    enemyBuffs:SetSize(200, 200)
    enemyBuffs:SetPoint("TOP", UIParent, "TOP", 0, -10)
    enemyBuffs:SetMovable(true)
    enemyBuffs:EnableMouse(true)
    enemyBuffs:RegisterForDrag("LeftButton")
    enemyBuffs:SetScript("OnDragStart", enemyBuffs.StartMoving)
    enemyBuffs:SetScript("OnDragStop", enemyBuffs.StopMovingOrSizing)
    
    -- Background (only visible when not locked)
    enemyBuffs.background = enemyBuffs:CreateTexture(nil, "BACKGROUND")
    enemyBuffs.background:SetAllPoints()
    enemyBuffs.background:SetColorTexture(0, 0, 0, 0.3)
    enemyBuffs.background:SetShown(not BuffVibe.isLocked)
    
    -- Title (only visible when not locked)
    enemyBuffs.title = enemyBuffs:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    enemyBuffs.title:SetPoint("TOP", enemyBuffs, "TOP", 0, -5)
    enemyBuffs.title:SetText("Enemy Buffs")
    enemyBuffs.title:SetShown(not BuffVibe.isLocked)
    
    -- Cím
    enemyBuffs.title = enemyBuffs:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    enemyBuffs.title:SetPoint("TOP", enemyBuffs, "TOP", 0, -5)
    enemyBuffs.title:SetText("Enemy Buffok")
    
    -- Buff lista
    enemyBuffs.content = CreateFrame("Frame", nil, enemyBuffs)
    enemyBuffs.content:SetPoint("TOPLEFT", enemyBuffs, "TOPLEFT", 5, -25)
    enemyBuffs.content:SetSize(190, 170)
    
            -- Buff frame-ek létrehozása (5x4 rács)
        for i = 1, 20 do
            local buffFrame = CreateFrame("Frame", nil, enemyBuffs.content)
            buffFrame:SetSize(50, 50)
            local row = math.ceil(i / 5)
            local col = ((i - 1) % 5) + 1
            buffFrame:SetPoint("TOPLEFT", enemyBuffs.content, "TOPLEFT", (col-1) * 55, -(row-1) * 55)
            
            -- Ikon
            buffFrame.icon = buffFrame:CreateTexture(nil, "ARTWORK")
            buffFrame.icon:SetSize(40, 40)
            buffFrame.icon:SetPoint("TOPLEFT", buffFrame, "TOPLEFT", 0, 0)
        
        -- Stack szám
        buffFrame.stack = buffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        buffFrame.stack:SetPoint("TOPLEFT", buffFrame.icon, "TOPLEFT", 0, 0)
        buffFrame.stack:SetFont("Fonts\\FRIZQT__.TTF", 12, "OUTLINE")
        buffFrame.stack:SetTextColor(1, 1, 1)
        
        -- Idő (ikon közepén)
        buffFrame.time = buffFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        buffFrame.time:SetPoint("CENTER", buffFrame.icon, "CENTER", 0, 0)
        buffFrame.time:SetFont("Fonts\\FRIZQT__.TTF", 20)
        buffFrame.time:SetTextColor(1, 1, 1)
        
        -- Dispel jelző
        buffFrame.dispel = buffFrame:CreateTexture(nil, "OVERLAY")
        buffFrame.dispel:SetSize(8, 8)
        buffFrame.dispel:SetPoint("BOTTOMRIGHT", buffFrame.icon, "BOTTOMRIGHT", 0, 0)
        buffFrame.dispel:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
        buffFrame.dispel:SetTexCoord(0.578125, 0.828125, 0.078125, 0.328125)
        buffFrame.dispel:SetVertexColor(0, 0, 1)
        
        enemyBuffs["buff" .. i] = buffFrame
    end
    
    BuffVibe.enemyBuffs = enemyBuffs
end

-- Party buff display létrehozása
function BuffVibe_CreatePartyBuffDisplay()
    local partyBuffs = CreateFrame("Frame", "BuffVibePartyBuffs", UIParent)
    partyBuffs:SetSize(900, 250)
    partyBuffs:SetPoint("BOTTOM", UIParent, "BOTTOM", 0, 10)
    partyBuffs:SetMovable(true)
    partyBuffs:EnableMouse(true)
    partyBuffs:RegisterForDrag("LeftButton")
    partyBuffs:SetScript("OnDragStart", partyBuffs.StartMoving)
    partyBuffs:SetScript("OnDragStop", partyBuffs.StopMovingOrSizing)
    
    -- Background (only visible when not locked)
    partyBuffs.background = partyBuffs:CreateTexture(nil, "BACKGROUND")
    partyBuffs.background:SetAllPoints()
    partyBuffs.background:SetColorTexture(0, 0, 0, 0.3)
    partyBuffs.background:SetShown(not BuffVibe.isLocked)
    
    -- Title (only visible when not locked)
    partyBuffs.title = partyBuffs:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    partyBuffs.title:SetPoint("TOP", partyBuffs, "TOP", 0, -5)
    partyBuffs.title:SetText("Party Buffs")
    partyBuffs.title:SetShown(not BuffVibe.isLocked)
    
    -- Cím
    partyBuffs.title = partyBuffs:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    partyBuffs.title:SetPoint("TOP", partyBuffs, "TOP", 0, -5)
    partyBuffs.title:SetText("Party Buffok")
    
    -- Party tagok
    for i = 1, 4 do
        local partyMember = CreateFrame("Frame", nil, partyBuffs)
        partyMember:SetSize(200, 200)
        partyMember:SetPoint("TOPLEFT", partyBuffs, "TOPLEFT", 10 + (i-1) * 220, -25)
        
        -- Név
        partyMember.name = partyMember:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        partyMember.name:SetPoint("TOP", partyMember, "TOP", 0, -5)
        partyMember.name:SetFont("Fonts\\FRIZQT__.TTF", 10)
        
        -- Buff ikonok (5x4 rács)
        for j = 1, 20 do
            local buffIcon = CreateFrame("Frame", nil, partyMember)
            buffIcon:SetSize(40, 40)
            local row = math.ceil(j / 5)
            local col = ((j - 1) % 5) + 1
            buffIcon:SetPoint("TOPLEFT", partyMember, "TOPLEFT", (col-1) * 45, -(row-1) * 45 - 20)
            
            -- Ikon
            buffIcon.texture = buffIcon:CreateTexture(nil, "ARTWORK")
            buffIcon.texture:SetSize(40, 40)
            buffIcon.texture:SetPoint("TOPLEFT", buffIcon, "TOPLEFT", 0, 0)
            
            -- Stack szám
            buffIcon.stack = buffIcon:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            buffIcon.stack:SetPoint("TOPLEFT", buffIcon.texture, "TOPLEFT", 0, 0)
            buffIcon.stack:SetFont("Fonts\\FRIZQT__.TTF", 10, "OUTLINE")
            buffIcon.stack:SetTextColor(1, 1, 1)
            
            -- Idő (ikon közepén)
            buffIcon.time = buffIcon:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            buffIcon.time:SetPoint("CENTER", buffIcon.texture, "CENTER", 0, 0)
            buffIcon.time:SetFont("Fonts\\FRIZQT__.TTF", 24)
            buffIcon.time:SetTextColor(1, 1, 1)
            
            partyMember["buff" .. j] = buffIcon
        end
        
        -- Debuff ikonok (5x2 rács)
        for j = 1, 10 do
            local debuffIcon = CreateFrame("Frame", nil, partyMember)
            debuffIcon:SetSize(40, 40)
            local row = math.ceil(j / 5)
            local col = ((j - 1) % 5) + 1
            debuffIcon:SetPoint("TOPLEFT", partyMember, "TOPLEFT", (col-1) * 45, -(row-1) * 45 - 100)
            
            -- Ikon
            debuffIcon.texture = debuffIcon:CreateTexture(nil, "ARTWORK")
            debuffIcon.texture:SetSize(40, 40)
            debuffIcon.texture:SetPoint("TOPLEFT", debuffIcon, "TOPLEFT", 0, 0)
            
            -- Stack szám
            debuffIcon.stack = debuffIcon:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            debuffIcon.stack:SetPoint("TOPLEFT", debuffIcon.texture, "TOPLEFT", 0, 0)
            debuffIcon.stack:SetFont("Fonts\\FRIZQT__.TTF", 8, "OUTLINE")
            debuffIcon.stack:SetTextColor(1, 1, 1)
            
            -- Idő (ikon közepén)
            debuffIcon.time = debuffIcon:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            debuffIcon.time:SetPoint("CENTER", debuffIcon.texture, "CENTER", 0, 0)
            debuffIcon.time:SetFont("Fonts\\FRIZQT__.TTF", 20)
            debuffIcon.time:SetTextColor(1, 1, 1)
            
            partyMember["debuff" .. j] = debuffIcon
        end
        
        partyBuffs["member" .. i] = partyMember
    end
    
    BuffVibe.partyBuffs = partyBuffs
end

-- Beállítási ablak létrehozása
function BuffVibe_CreateFrame()
    local frame = CreateFrame("Frame", "BuffVibeSettings", UIParent)
    frame:SetSize(600, 500)
    frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
    
    -- Title
    frame.title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    frame.title:SetPoint("TOP", frame, "TOP", 0, -10)
    frame.title:SetText("BuffVibe - Arena Settings")
    
    -- Player szekció
    frame.playerSection = CreateFrame("Frame", nil, frame)
    frame.playerSection:SetSize(180, 200)
    frame.playerSection:SetPoint("TOPLEFT", frame, "TOPLEFT", 10, -40)
    
    frame.playerSection.title = frame.playerSection:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    frame.playerSection.title:SetPoint("TOP", frame.playerSection, "TOP", 0, -5)
    frame.playerSection.title:SetText("Player Buffs")
    
    frame.playerContent = CreateFrame("Frame", nil, frame.playerSection)
    frame.playerContent:SetPoint("TOPLEFT", frame.playerSection, "TOPLEFT", 5, -25)
    frame.playerContent:SetSize(170, 170)
    
    -- Enemy szekció
    frame.enemySection = CreateFrame("Frame", nil, frame)
    frame.enemySection:SetSize(180, 200)
    frame.enemySection:SetPoint("TOP", frame, "TOP", 0, -40)
    
    frame.enemySection.title = frame.enemySection:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    frame.enemySection.title:SetPoint("TOP", frame.enemySection, "TOP", 0, -5)
    frame.enemySection.title:SetText("Enemy Debuffs")
    
    frame.enemyContent = CreateFrame("Frame", nil, frame.enemySection)
    frame.enemyContent:SetPoint("TOPLEFT", frame.enemySection, "TOPLEFT", 5, -25)
    frame.enemyContent:SetSize(170, 170)
    
    -- Party szekció
    frame.partySection = CreateFrame("Frame", nil, frame)
    frame.partySection:SetSize(180, 200)
    frame.partySection:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -10, -40)
    
    frame.partySection.title = frame.partySection:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    frame.partySection.title:SetPoint("TOP", frame.partySection, "TOP", 0, -5)
    frame.partySection.title:SetText("Party Buffs")
    
    frame.partyContent = CreateFrame("Frame", nil, frame.partySection)
    frame.partyContent:SetPoint("TOPLEFT", frame.partySection, "TOPLEFT", 5, -25)
    frame.partyContent:SetSize(170, 170)
    
    -- Gombok
    frame.buttonFrame = CreateFrame("Frame", nil, frame)
    frame.buttonFrame:SetSize(200, 30)
    frame.buttonFrame:SetPoint("BOTTOM", frame, "BOTTOM", 0, 10)
    
    frame.refreshButton = CreateFrame("Button", nil, frame.buttonFrame, "UIPanelButtonTemplate")
    frame.refreshButton:SetSize(80, 25)
    frame.refreshButton:SetPoint("LEFT", frame.buttonFrame, "LEFT", 0, 0)
    frame.refreshButton:SetText("Refresh")
    frame.refreshButton:SetScript("OnClick", function()
        BuffVibe_UpdateAllSections()
    end)
    
    frame.lockButton = CreateFrame("Button", nil, frame.buttonFrame, "UIPanelButtonTemplate")
    frame.lockButton:SetSize(80, 25)
    frame.lockButton:SetPoint("CENTER", frame.buttonFrame, "CENTER", 0, 0)
    frame.lockButton:SetText("Lock")
    frame.lockButton:SetScript("OnClick", function()
        BuffVibe_ToggleLock()
        -- Update button text
        if BuffVibe.isLocked then
            frame.lockButton:SetText("Unlock")
        else
            frame.lockButton:SetText("Lock")
        end
    end)
    
    frame.reloadButton = CreateFrame("Button", nil, frame.buttonFrame, "UIPanelButtonTemplate")
    frame.reloadButton:SetSize(80, 25)
    frame.reloadButton:SetPoint("RIGHT", frame.buttonFrame, "RIGHT", 0, 0)
    frame.reloadButton:SetText("Reload")
    frame.reloadButton:SetScript("OnClick", function()
        ReloadUI()
    end)
    
    -- Bezárás gomb
    frame.closeButton = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
    frame.closeButton:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
    frame.closeButton:SetScript("OnClick", function()
        frame:Hide()
    end)
    
    -- Auto-frissítés timer
    frame.elapsed = 0
    frame:SetScript("OnUpdate", function(frame, elapsed)
        frame.elapsed = frame.elapsed + elapsed
        if frame.elapsed >= 1.0 then
            frame.elapsed = 0
            BuffVibe_UpdateAllSections()
        end
    end)
    
    BuffVibe.settingsFrame = frame
    
    -- Első frissítés
    BuffVibe_UpdateAllSections()
end
