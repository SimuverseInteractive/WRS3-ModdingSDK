# WRS3_SampleSnowballCannon

Sample mod: a snowball cannon that players buy in the shop (**Slope Utilities > Decoration**, 1000 EUR) and place in the world. Interacting with the placed cannon fires a giant snowball. Placed cannons can be moved and sold like the game's own placeables, and they are stored in the savegame.

## Contents

| File | Purpose |
|---|---|
| `Lua/mod.lua` | Mod description, lists the Lua scripts |
| `Lua/Placeables/SampleSnowballCannon.lua` | Placeable data table: shop section, price, blueprint, outline components, shop images |
| `Lua/Environment/IE_SampleSnowballCannon.lua` | Interactable data table: what happens when a player interacts with the cannon |
| `Lua/l10n/texts_en.lua`, `texts_de.lua` | Texts for the shop |
| `Content/BP_SnowballCannon` | The cannon actor (parent `BP_IE` from the game, `LuaDataTableName = mods.WRS3_SampleSnowballCannon.IE_SampleSnowballCannon`) |
| `Content/Meshes/` | Cannon mesh, materials, texture |
| `Content/UI/SnowballCannon_Stencil`, `SnowballCannon_Outdoor` | Shop images (1920x1080) |

## How it works

### Placeable (shop + placement)

- A data table with `contentType = "placeable"` is listed in the shop section given by `shopGroup`: `PlaceablesSnowPark`, `PlaceablesSafety`, `PlaceablesRacing`, `PlaceablesMarking`, `PlaceablesLighting` or `PlaceablesDecoration`.
- `blueprintFilename` is the actor spawned when the player places the object. The placement ghost is the same blueprint with an empty Lua class, so its logic doesn't run.
- `luaClassName`: BP_SnowballCannon has its own Lua class (InteractableEnvironment, from `BP_IE`), so it stays unset. A blueprint without a Lua class needs `luaClassName = "WRS_PlaceableActor"`, otherwise the game can't sell or remove it.
- `highlightComponents` are the mesh components that get the outline while placing and on the map.
- The data table is registered as `mods.WRS3_SampleSnowballCannon.SampleSnowballCannon`. Savegames store this name. A savegame with a placed cannon also loads without the mod; the cannon is then left out.

### Interactable (the shot)

- BP_SnowballCannon is a child of the game's `BP_IE` (the parent of doors and gates). Its `LuaDataTableName` must be the full name of the interactable data table, including the `mods.<ModName>.` prefix.
- `onInit` replaces `applyInteractionState`, so every interaction fires a shot instead of opening/closing. The shot spawns the game's `BP_WRS_Snowball`, scales it and calls its `launch` function with a velocity in cm/s.
- In multiplayer the game sends the interaction to the other players, so every player spawns the shot locally.
