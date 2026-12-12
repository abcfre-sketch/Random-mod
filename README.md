# Claude Credits (Fabric, Minecraft Java 1.21.11)

## Commands (everyone can use them, no op needed)
- `/credits` - says this mod is Claude generated.
- `/randomkit` - gives you a random PvP kit.
- `/randomkit <targets>` - every target gets their OWN random kit, e.g. `/randomkit @a`.
- `/randomkit <targets> same` - one kit is rolled and EVERYONE gets a copy, e.g. `/randomkit @a same`.
- `/randomkit reload` - reloads `config.json` and `loot_table.txt` without restarting.

## What a kit is
- 36 inventory slots (hotbar + main): each is empty 25% of the time, otherwise a random item
  from the loot table with a random amount from 1 up to its normal stack size.
- 4 armor slots: each is empty 50% of the time, otherwise a random wearable item from the loot table
  that fits the slot (armor, plus elytra, carved pumpkins and mob heads).
- Offhand: empty 50% of the time, otherwise any item from the loot table.
- Enchanting: every enchantable item has a 25% chance to get a random eligible enchantment at a random
  level (1 up to vanilla max), then re-rolls the 25% for another until a roll fails. Conflicting enchantments
  are never combined. Enchanted Books always get at least one.
- Potions, splash/lingering potions and tipped arrows get a random potion type with an effect.
- "Colored" entries (wool, banners...) pick a random one of the 16 colors.
- Every name in the loot table has the same chance.
- Reset on roll: before the kit is given the player gets full health, full hunger, no effects, no fire,
  full air and is put in survival mode.

## Config (created on first launch in `.minecraft/config/claude-credits/`)
`config.json`:

| Option | Default | What it does |
|---|---|---|
| `emptySlotChance` | 0.25 | chance each inventory slot is empty |
| `emptyArmorChance` | 0.5 | chance each armor slot is empty |
| `emptyOffhandChance` | 0.5 | chance the offhand is empty |
| `enchantChance` | 0.25 | chance to enchant, re-rolled after each success |
| `includeUnobtainables` | true | include spawn eggs, barrier, command block etc. |
| `resetPlayer` | true | reset health/hunger/effects/fire/air on roll |
| `setSurvivalMode` | true | also switch to survival (needs `resetPlayer`) |

Chances go from 0.0 to 1.0. `loot_table.txt` (same folder) is the item list: comma separated English item
names, edit it freely. Run `/randomkit reload` after changing either file.
If you want the newest built-in loot table after updating the mod, delete `loot_table.txt` and it is recreated.
Names that match no item in this Minecraft version are skipped and listed in `logs/latest.log` (search `[randomkit]`).

## Build (pick one)
The Gradle wrapper is already included, so there is nothing to set up except Java.

**A) No terminal, Windows:** install JDK 21 (https://adoptium.net), then double-click `build.bat`.

**B) IntelliJ IDEA (free Community edition):** File > Open > select this folder, trust the project,
wait for the Gradle import (let it download JDK 21 if asked), then open the Gradle panel on the right
and double-click Tasks > build > build.

**C) Nothing installed, in the browser:** upload this folder to a new GitHub repository. Open the
Actions tab, run "Build mod", then download the `claude-credits-mod` artifact from the finished run.

**D) Terminal:** `./gradlew build` (Windows: `gradlew.bat build`).

The mod is `build/libs/claude-credits-1.2.0.jar` (not the `-sources` one).
Put it in `.minecraft/mods` with Fabric API and launch the Fabric 1.21.11 profile.
To test without installing: `./gradlew runClient`, or the `runClient` task in IntelliJ.

## Other Minecraft version?
Copy the versions from https://fabricmc.net/develop into `gradle.properties` and
update the `minecraft` line in `fabric.mod.json`.
