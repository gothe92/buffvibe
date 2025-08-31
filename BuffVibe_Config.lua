-- BuffVibe_Config.lua
-- Konfiguráció és beállítások

BuffVibe = BuffVibe or {}

-- Konfiguráció
BuffVibe.config = {
    -- Debuff típusok és színek
    debuffTypes = {
        -- Kritikus debuffok (piros)
        ["Stun"] = {color = {1, 0, 0}, priority = 1},
        ["Fear"] = {color = {1, 0, 0}, priority = 1},
        ["Silence"] = {color = {1, 0, 0}, priority = 1},
        ["Charm"] = {color = {1, 0, 0}, priority = 1},
        ["Confuse"] = {color = {1, 0, 0}, priority = 1},
        ["Polymorph"] = {color = {1, 0, 0}, priority = 1},
        ["Incapacitate"] = {color = {1, 0, 0}, priority = 1},
        ["Banish"] = {color = {1, 0, 0}, priority = 1},
        ["Sleep"] = {color = {1, 0, 0}, priority = 1},
        ["Blind"] = {color = {1, 0, 0}, priority = 1},

        -- Fontos debuffok (sárga)
        ["Root"] = {color = {1, 1, 0}, priority = 2},
        ["Slow"] = {color = {1, 1, 0}, priority = 2},
        ["Snare"] = {color = {1, 1, 0}, priority = 2},
        ["Disarm"] = {color = {1, 1, 0}, priority = 2},
        ["Freeze"] = {color = {1, 1, 0}, priority = 2},

        -- Dispel-able debuffok (kék)
        ["Magic"] = {color = {0, 0, 1}, priority = 3},
        ["Disease"] = {color = {0.5, 0.3, 0}, priority = 3},
        ["Poison"] = {color = {0, 1, 0}, priority = 3},
        ["Curse"] = {color = {1, 0, 1}, priority = 3},

        -- Speciális típusok
        ["Interrupt"] = {color = {1, 0.5, 0}, priority = 2},
        ["Dot"] = {color = {1, 0.3, 0.3}, priority = 3},
        ["Debuff"] = {color = {0.7, 0.7, 0.7}, priority = 3}
    },

    -- Class-specific debuffok (enemy tracking)
    classDebuffs = {
        -- Death Knight
        ["Chains of Ice"] = {type = "slow", dispelable = true, class = "DEATHKNIGHT"},
        ["Death and Decay"] = {type = "slow", dispelable = false, class = "DEATHKNIGHT"},
        ["Frost Fever"] = {type = "disease", dispelable = true, class = "DEATHKNIGHT"},
        ["Blood Plague"] = {type = "disease", dispelable = true, class = "DEATHKNIGHT"},
        ["Strangulate"] = {type = "silence", dispelable = false, class = "DEATHKNIGHT"},
        ["Mind Freeze"] = {type = "interrupt", dispelable = false, class = "DEATHKNIGHT"},

        -- Druid
        ["Entangling Roots"] = {type = "root", dispelable = true, class = "DRUID"},
        ["Cyclone"] = {type = "banish", dispelable = false, class = "DRUID"},
        ["Hibernate"] = {type = "sleep", dispelable = true, class = "DRUID"},
        ["Faerie Fire"] = {type = "debuff", dispelable = true, class = "DRUID"},
        ["Moonfire"] = {type = "dot", dispelable = true, class = "DRUID"},
        ["Rake"] = {type = "dot", dispelable = false, class = "DRUID"},
        ["Rip"] = {type = "dot", dispelable = false, class = "DRUID"},

        -- Hunter
        ["Freezing Trap"] = {type = "freeze", dispelable = true, class = "HUNTER"},
        ["Hunter's Mark"] = {type = "debuff", dispelable = true, class = "HUNTER"},
        ["Serpent Sting"] = {type = "poison", dispelable = true, class = "HUNTER"},
        ["Viper Sting"] = {type = "poison", dispelable = true, class = "HUNTER"},
        ["Concussive Shot"] = {type = "slow", dispelable = true, class = "HUNTER"},
        ["Wing Clip"] = {type = "slow", dispelable = true, class = "HUNTER"},
        ["Intimidation"] = {type = "stun", dispelable = false, class = "HUNTER"},

        -- Mage
        ["Polymorph"] = {type = "polymorph", dispelable = true, class = "MAGE"},
        ["Frost Nova"] = {type = "root", dispelable = true, class = "MAGE"},
        ["Deep Freeze"] = {type = "stun", dispelable = false, class = "MAGE"},
        ["Frostbolt slow"] = {type = "slow", dispelable = true, class = "MAGE"},
        ["Counterspell"] = {type = "interrupt", dispelable = false, class = "MAGE"},
        ["Ignite"] = {type = "dot", dispelable = true, class = "MAGE"},

        -- Paladin
        ["Hammer of Justice"] = {type = "stun", dispelable = false, class = "PALADIN"},
        ["Repentance"] = {type = "incapacitate", dispelable = true, class = "PALADIN"},
        ["Turn Evil"] = {type = "fear", dispelable = true, class = "PALADIN"},
        ["Consecration"] = {type = "dot", dispelable = false, class = "PALADIN"},
        ["Seal of Light/Wisdom/Command"] = {type = "debuff", dispelable = true, class = "PALADIN"},

        -- Priest
        ["Psychic Scream"] = {type = "fear", dispelable = true, class = "PRIEST"},
        ["Mind Control"] = {type = "charm", dispelable = true, class = "PRIEST"},
        ["Shadow Word: Pain"] = {type = "dot", dispelable = true, class = "PRIEST"},
        ["Vampiric Touch"] = {type = "dot", dispelable = true, class = "PRIEST"},
        ["Devouring Plague"] = {type = "disease", dispelable = true, class = "PRIEST"},
        ["Silence"] = {type = "silence", dispelable = false, class = "PRIEST"},
        ["Mind Flay slow"] = {type = "slow", dispelable = true, class = "PRIEST"},

        -- Rogue
        ["Blind"] = {type = "blind", dispelable = true, class = "ROGUE"},
        ["Sap"] = {type = "incapacitate", dispelable = true, class = "ROGUE"},
        ["Cheap Shot"] = {type = "stun", dispelable = false, class = "ROGUE"},
        ["Kidney Shot"] = {type = "stun", dispelable = false, class = "ROGUE"},
        ["Gouge"] = {type = "incapacitate", dispelable = true, class = "ROGUE"},
        ["Crippling Poison"] = {type = "poison", dispelable = true, class = "ROGUE"},
        ["Mind-numbing Poison"] = {type = "poison", dispelable = true, class = "ROGUE"},
        ["Deadly Poison"] = {type = "poison", dispelable = true, class = "ROGUE"},

        -- Shaman
        ["Hex"] = {type = "polymorph", dispelable = true, class = "SHAMAN"},
        ["Frost Shock"] = {type = "slow", dispelable = true, class = "SHAMAN"},
        ["Earth Shock"] = {type = "interrupt", dispelable = false, class = "SHAMAN"},
        ["Flame Shock"] = {type = "dot", dispelable = true, class = "SHAMAN"},
        ["Earthbind Totem slow"] = {type = "slow", dispelable = false, class = "SHAMAN"},

        -- Warlock
        ["Fear"] = {type = "fear", dispelable = true, class = "WARLOCK"},
        ["Howl of Terror"] = {type = "fear", dispelable = true, class = "WARLOCK"},
        ["Banish"] = {type = "banish", dispelable = true, class = "WARLOCK"},
        ["Seduce"] = {type = "charm", dispelable = true, class = "WARLOCK"},
        ["Corruption"] = {type = "dot", dispelable = true, class = "WARLOCK"},
        ["Unstable Affliction"] = {type = "dot", dispelable = true, class = "WARLOCK"},
        ["Curse of Agony"] = {type = "curse", dispelable = true, class = "WARLOCK"},
        ["Curse of Elements"] = {type = "curse", dispelable = true, class = "WARLOCK"},
        ["Curse of Tongues"] = {type = "curse", dispelable = true, class = "WARLOCK"},

        -- Warrior
        ["Charge stun"] = {type = "stun", dispelable = false, class = "WARRIOR"},
        ["Intercept stun"] = {type = "stun", dispelable = false, class = "WARRIOR"},
        ["Intimidating Shout"] = {type = "fear", dispelable = true, class = "WARRIOR"},
        ["Hamstring"] = {type = "slow", dispelable = true, class = "WARRIOR"},
        ["Piercing Howl"] = {type = "slow", dispelable = true, class = "WARRIOR"},
        ["Disarm"] = {type = "disarm", dispelable = true, class = "WARRIOR"},
        ["Rend"] = {type = "dot", dispelable = false, class = "WARRIOR"}
    },

    -- Arena-specifikus fontos buffok (minden class és spec)
    importantBuffs = {
        -- Death Knight
        ["Vampiric Blood"] = {priority = 1, class = "DEATHKNIGHT", spec = "blood"},
        ["Bone Armor"] = {priority = 2, class = "DEATHKNIGHT", spec = "blood"},
        ["Anti-Magic Shell"] = {priority = 1, class = "DEATHKNIGHT", spec = "blood"},
        ["Unbreakable Armor"] = {priority = 2, class = "DEATHKNIGHT", spec = "frost"},
        ["Icebound Fortitude"] = {priority = 1, class = "DEATHKNIGHT", spec = "frost"},
        ["Unholy Presence"] = {priority = 2, class = "DEATHKNIGHT", spec = "unholy"},

        -- Druid
        ["Eclipse (Solar)"] = {priority = 1, class = "DRUID", spec = "balance"},
        ["Eclipse (Lunar)"] = {priority = 1, class = "DRUID", spec = "balance"},
        ["Barkskin"] = {priority = 1, class = "DRUID", spec = "balance"},
        ["Berserk"] = {priority = 1, class = "DRUID", spec = "feral"},
        ["Tiger's Fury"] = {priority = 2, class = "DRUID", spec = "feral"},
        ["Savage Roar"] = {priority = 2, class = "DRUID", spec = "feral"},
        ["Tree of Life"] = {priority = 1, class = "DRUID", spec = "restoration"},
        ["Nature's Swiftness"] = {priority = 1, class = "DRUID", spec = "restoration"},

        -- Hunter
        ["Bestial Wrath"] = {priority = 1, class = "HUNTER", spec = "beast_mastery"},
        ["Aspect of the Dragonhawk"] = {priority = 2, class = "HUNTER", spec = "beast_mastery"},
        ["Trueshot Aura"] = {priority = 2, class = "HUNTER", spec = "marksmanship"},
        ["Aspect of the Hawk"] = {priority = 2, class = "HUNTER", spec = "marksmanship"},
        ["Deterrence"] = {priority = 1, class = "HUNTER", spec = "survival"},
        ["Aspect of the Viper"] = {priority = 2, class = "HUNTER", spec = "survival"},

        -- Mage
        ["Arcane Power"] = {priority = 1, class = "MAGE", spec = "arcane"},
        ["Presence of Mind"] = {priority = 2, class = "MAGE", spec = "arcane"},
        ["Ice Block"] = {priority = 1, class = "MAGE", spec = "arcane"},
        ["Mana Shield"] = {priority = 2, class = "MAGE", spec = "arcane"},
        ["Combustion"] = {priority = 1, class = "MAGE", spec = "fire"},
        ["Hot Streak"] = {priority = 2, class = "MAGE", spec = "fire"},
        ["Icy Veins"] = {priority = 1, class = "MAGE", spec = "frost"},
        ["Ice Barrier"] = {priority = 2, class = "MAGE", spec = "frost"},

        -- Paladin
        ["Divine Favor"] = {priority = 1, class = "PALADIN", spec = "holy"},
        ["Divine Shield"] = {priority = 1, class = "PALADIN", spec = "holy"},
        ["Divine Protection"] = {priority = 2, class = "PALADIN", spec = "holy"},
        ["Sacred Weapon"] = {priority = 2, class = "PALADIN", spec = "protection"},
        ["Avenging Wrath"] = {priority = 1, class = "PALADIN", spec = "retribution"},
        ["The Art of War"] = {priority = 2, class = "PALADIN", spec = "retribution"},

        -- Priest
        ["Pain Suppression"] = {priority = 1, class = "PRIEST", spec = "discipline"},
        ["Power Infusion"] = {priority = 1, class = "PRIEST", spec = "discipline"},
        ["Inner Fire"] = {priority = 2, class = "PRIEST", spec = "discipline"},
        ["Guardian Spirit"] = {priority = 1, class = "PRIEST", spec = "holy"},
        ["Spirit of Redemption"] = {priority = 1, class = "PRIEST", spec = "holy"},
        ["Shadowform"] = {priority = 1, class = "PRIEST", spec = "shadow"},
        ["Dispersion"] = {priority = 1, class = "PRIEST", spec = "shadow"},

        -- Rogue
        ["Cold Blood"] = {priority = 1, class = "ROGUE", spec = "assassination"},
        ["Evasion"] = {priority = 2, class = "ROGUE", spec = "assassination"},
        ["Cloak of Shadows"] = {priority = 1, class = "ROGUE", spec = "assassination"},
        ["Blade Flurry"] = {priority = 1, class = "ROGUE", spec = "combat"},
        ["Adrenaline Rush"] = {priority = 1, class = "ROGUE", spec = "combat"},
        ["Shadow Dance"] = {priority = 1, class = "ROGUE", spec = "subtlety"},
        ["Preparation"] = {priority = 1, class = "ROGUE", spec = "subtlety"},

        -- Shaman
        ["Elemental Mastery"] = {priority = 1, class = "SHAMAN", spec = "elemental"},
        ["Nature's Swiftness"] = {priority = 1, class = "SHAMAN", spec = "elemental"},
        ["Shamanistic Rage"] = {priority = 1, class = "SHAMAN", spec = "elemental"},
        ["Maelstrom Weapon"] = {priority = 2, class = "SHAMAN", spec = "enhancement"},
        ["Feral Spirit"] = {priority = 1, class = "SHAMAN", spec = "enhancement"},
        ["Tidal Force"] = {priority = 1, class = "SHAMAN", spec = "restoration"},
        ["Mana Tide Totem"] = {priority = 1, class = "SHAMAN", spec = "restoration"},

        -- Warlock
        ["Soul Burn"] = {priority = 1, class = "WARLOCK", spec = "affliction"},
        ["Demon Armor"] = {priority = 2, class = "WARLOCK", spec = "affliction"},
        ["Dark Pact"] = {priority = 1, class = "WARLOCK", spec = "affliction"},
        ["Metamorphosis"] = {priority = 1, class = "WARLOCK", spec = "demonology"},
        ["Fel Domination"] = {priority = 2, class = "WARLOCK", spec = "demonology"},
        ["Backlash"] = {priority = 1, class = "WARLOCK", spec = "destruction"},
        ["Nether Protection"] = {priority = 2, class = "WARLOCK", spec = "destruction"},

        -- Warrior
        ["Bladestorm"] = {priority = 1, class = "WARRIOR", spec = "arms"},
        ["Recklessness"] = {priority = 1, class = "WARRIOR", spec = "arms"},
        ["Shield Wall"] = {priority = 1, class = "WARRIOR", spec = "arms"},
        ["Retaliation"] = {priority = 2, class = "WARRIOR", spec = "arms"},
        ["Bloodthirst"] = {priority = 1, class = "WARRIOR", spec = "fury"},
        ["Enrage"] = {priority = 2, class = "WARRIOR", spec = "fury"},
        ["Berserker Rage"] = {priority = 1, class = "WARRIOR", spec = "fury"},
        ["Last Stand"] = {priority = 1, class = "WARRIOR", spec = "protection"},
        ["Shield Block"] = {priority = 2, class = "WARRIOR", spec = "protection"}
    },

    -- Dispel-able buffok (kék színnel kiemelve)
    dispelableBuffs = {
        -- Death Knight
        ["Bone Armor"] = true,
        ["Unbreakable Armor"] = true,
        ["Unholy Presence"] = true,

        -- Druid
        ["Eclipse (Solar)"] = true,
        ["Eclipse (Lunar)"] = true,
        ["Tiger's Fury"] = true,
        ["Savage Roar"] = true,
        ["Tree of Life"] = true,
        ["Nature's Swiftness"] = true,

        -- Hunter
        ["Aspect of the Dragonhawk"] = true,
        ["Trueshot Aura"] = true,
        ["Aspect of the Hawk"] = true,
        ["Aspect of the Viper"] = true,

        -- Mage
        ["Arcane Power"] = true,
        ["Presence of Mind"] = true,
        ["Mana Shield"] = true,
        ["Combustion"] = true,
        ["Hot Streak"] = true,
        ["Icy Veins"] = true,
        ["Ice Barrier"] = true,

        -- Paladin
        ["Divine Favor"] = true,
        ["Divine Protection"] = true,
        ["Sacred Weapon"] = true,
        ["Avenging Wrath"] = true,
        ["The Art of War"] = true,

        -- Priest
        ["Pain Suppression"] = true,
        ["Power Infusion"] = true,
        ["Inner Fire"] = true,
        ["Guardian Spirit"] = true,

        -- Rogue
        ["Cold Blood"] = true,
        ["Evasion"] = true,
        ["Blade Flurry"] = true,
        ["Adrenaline Rush"] = true,

        -- Shaman
        ["Elemental Mastery"] = true,
        ["Nature's Swiftness"] = true,
        ["Maelstrom Weapon"] = true,
        ["Tidal Force"] = true,

        -- Warlock
        ["Soul Burn"] = true,
        ["Demon Armor"] = true,
        ["Fel Domination"] = true,
        ["Backlash"] = true,
        ["Nether Protection"] = true,

        -- Warrior
        ["Recklessness"] = true,
        ["Shield Wall"] = true,
        ["Retaliation"] = true,
        ["Enrage"] = true,
        ["Last Stand"] = true,
        ["Shield Block"] = true
    }
}
