# WRS3_SampleModMap

Sample mod: an own map (`LV_WRS3_SampleMap`) with landscape, landscape material, buildings and slope data.

## Contents

| File | Purpose |
|---|---|
| `Lua/mod.lua` | Mod description, lists the Lua scripts |
| `Lua/Maps/SampleModMap.lua` | Map data table and map class |
| `Lua/DataTables/SampleModMapSavegames.lua` | Savegame data table: the map's entry in the map selection |
| `Lua/Savegames/SampleModMapSavegame.lua` | The savegame a new game on the map starts from (unmodified game savegame) |
| `Content/01_Level/LV_WRS3_SampleMap` | The map (World Partition) |
| `Content/01_Level/SharedAssets/` | Landscape layer infos |
| `Content/02_Materials/` | Landscape material |
| `Content/06_Tools/` | Building and slope data blueprints |

## How it works

- The map data table (`contentType = "map"`) names the level (`levelName`) and the map class.
- The map class must not have the same name as the mod: the game registers each mod's sandbox as the global `<ModName>`.
- The map appears in the map selection through a savegame data table (`contentType = "savegame"`), listed in `mod.lua`. In the data table, set `savegame = "<map content name>"`: the map then appears in the map selection and a new game starts on the empty map.
- Optional: to configure how a new game starts (e.g. the time of day), let it start from a savegame instead:
  1. Start the map in the game (the map cannot be started in the SDK editor currently), set it up as a new game should start (e.g. set the time with the chat command `/setDaytime`), and save.
  2. Copy the savegame file unchanged from `%userprofile%\Documents\My Games\Winter Resort Simulator 3\Savegames` into the `Lua/Savegames/` folder of the mod's plugin.
  3. In the data table, replace the map name by `includeDataOnly("Savegames/<File>.lua")`.
