# BuffVibe - Arena-specific Buff/Debuff Tracker

## Description
BuffVibe is a WoW 3.3.5a (WotLK) compatible addon that **continuously** displays important buffs and debuffs during gameplay. It's specifically optimized for arena gameplay but also useful in PvE.

## Main Features

### 🎯 **Arena-specific Features**
- **CC Tracking**: Automatic detection of stun, fear, silence, root, slow debuffs
- **Color Coding**: Color coding for different debuff types
  - 🔴 **Red**: Critical debuffs (stun, fear, silence)
  - 🟡 **Yellow**: Important debuffs (root, slow, disarm)
  - 🔵 **Blue**: Dispel-able debuffs (magic, disease, poison, curse)
- **Priority System**: Important buffs displayed with larger icons
- **Dispel Tracking**: Indication of dispel-able buffs/debuffs
- **Class-specific Buff Tracking**: Important buffs for every class and spec
- **Dispel-able Buff Highlighting**: Blue color for dispel targets

### 📊 **3-Section Display**
1. **Player Buffs** (left side)
   - Only own active buffs (passive filtered out)
   - Icon size based on priority
   - Stack numbers and time
   - Pulse effect before expiration

2. **Enemy Debuffs** (left side)
   - Own debuffs on enemy target
   - Critical debuffs with larger icons
   - Color coding and priority

3. **Enemy Buffs** (left side)
   - **Only important class-specific buffs** (from configured list)
   - **Dispel-able buffs highlighted in blue**
   - Stack numbers and time
   - Pulse effect before expiration

4. **Party Buffs** (bottom)
   - Party members' buffs and debuffs
   - Dispel-able debuff indication
   - Name and class display

### 🎯 **Class-specific Buff Tracking**
- **Death Knight**: Vampiric Blood, Bone Armor, Anti-Magic Shell
- **Druid**: Eclipse, Berserk, Tree of Life, Nature's Swiftness
- **Hunter**: Bestial Wrath, Deterrence, Aspects
- **Mage**: Arcane Power, Ice Block, Combustion, Icy Veins
- **Paladin**: Divine Shield, Avenging Wrath, Divine Protection
- **Priest**: Pain Suppression, Power Infusion, Shadowform
- **Rogue**: Cold Blood, Evasion, Shadow Dance, Preparation
- **Shaman**: Elemental Mastery, Nature's Swiftness, Tidal Force
- **Warlock**: Soul Burn, Metamorphosis, Backlash
- **Warrior**: Bladestorm, Shield Wall, Last Stand, Berserker Rage

### 🔴 **Class-specific Debuff Tracking**
- **Death Knight**: Chains of Ice, Frost Fever, Blood Plague, Strangulate
- **Druid**: Entangling Roots, Hibernate, Faerie Fire, Moonfire
- **Hunter**: Freezing Trap, Serpent Sting, Concussive Shot, Wing Clip
- **Mage**: Polymorph, Frost Nova, Deep Freeze, Frostbolt slow
- **Paladin**: Hammer of Justice, Repentance, Turn Evil
- **Priest**: Psychic Scream, Mind Control, Shadow Word: Pain, Devouring Plague
- **Rogue**: Blind, Sap, Cheap Shot, Kidney Shot, Crippling Poison
- **Shaman**: Hex, Frost Shock, Flame Shock, Earthbind Totem
- **Warlock**: Fear, Howl of Terror, Banish, Corruption, Unstable Affliction
- **Warrior**: Charge stun, Intimidating Shout, Hamstring, Disarm, Rend

### 🔵 **Dispel-able Buff Highlighting**
- **Blue color**: Every dispel-able buff highlighted in blue
- **Dispel indicator**: Separate icon indicates dispel-able buffs
- **Arena strategy**: Easily identifiable dispel targets

### 🎨 **Visual Elements**
- **No background/border**: Clean, minimalist appearance
- **Stack numbers**: On every icon TOPLEFT position
- **Time display**: In minutes (>1 min) or seconds (≤1 min)
- **Pulse effect**: When buff/debuff expires soon
- **Movable panels**: Every section separately movable
- **Lock/Unlock system**: Toggle between movable and locked states
- **Background visibility**: Only visible when unlocked

### 🔒 **Lock/Unlock System**
- **Locked state**: Panels cannot be moved, no background/text visible
- **Unlocked state**: Panels movable, background and titles visible
- **Toggle button**: In settings window to switch between states
- **Visual feedback**: Clear indication of current lock state

### 🔔 **Alert System**
- **Sound alerts**: When critical debuffs expire
- **Chat notifications**: About dispel needs
- **Visual alerts**: Frame flash effects (under development)

## Usage

### Commands
- `/bv` - Open settings window
- `/bv reload` - Reload addon
- `/bv debug` - Show debug information

### Settings Window
- **3 sections**: Player, Enemy, Party buffs detailed view
- **Auto-refresh**: Every 1 second
- **Manual refresh**: With refresh button
- **Lock toggle**: Switch between locked/unlocked states
- **Reload**: Reload addon

## Technical Details

### File Structure
- **`BuffVibe.lua`** - Main file, initialization
- **`BuffVibe_Config.lua`** - Configuration and settings
- **`BuffVibe_Utils.lua`** - Helper functions
- **`BuffVibe_Display.lua`** - Display functions and UI
- **`BuffVibe_Updates.lua`** - Update logic

### Compatibility
- **WoW 3.3.5a** (WotLK) compatible
- **WoW 3.3.5a API** usage
- **Custom timer** implementation (instead of C_Timer)

### Performance
- **100ms updates**: Continuous tracking
- **Optimized**: Only necessary frames updated
- **Memory efficient**: Hidden frames automatically hidden

## Installation

1. Extract the `BuffVibe` folder to `World of Warcraft/Interface/AddOns/` directory
2. Restart WoW or use the `/reload` command
3. The addon starts automatically and displays buff panels

## Development Plan

### Next Versions
- [x] **Class-specific buffs**: Important buffs for every class and spec
- [x] **Talent-based tracking**: Spec-specific abilities
- [ ] **Arena positions**: Pre-set positions
- [ ] **Sound customization**: Custom sounds
- [ ] **Profile system**: Save different settings

### Bug Fixes
- [x] **WoW 3.3.5a compatibility**
- [x] **Passive buff filtering**
- [x] **Timer number sizing**
- [x] **Modular file structure**
- [x] **Lock/Unlock system**
- [x] **Background visibility control**

## Support

If you encounter problems or have suggestions:
- Use `/bv debug` to show system status
- Check chat for error messages
- Ensure WoW version compatibility (3.3.5a)

## Changelog

### Version 1.0
- Initial release with basic buff tracking
- 3-section display system
- Arena-specific buff/debuff detection

### Version 1.1
- Added class-specific buff tracking
- Implemented dispel-able buff highlighting
- Added debuff type detection

### Version 1.2
- Added lock/unlock system
- Background and text visibility control
- English localization
- Enhanced settings window
