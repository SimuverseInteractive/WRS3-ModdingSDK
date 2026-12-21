# WRS3_SampleRopeway

Sample mod: an own chairlift type (fixed-grip 2-seater, based on the game's Doppelmayr 2-CLF) with its own valley and mountain station.

## Contents

| File | Purpose |
|---|---|
| `Lua/mod.lua` | Mod description, lists the Lua scripts |
| `Lua/Ropeways/SampleRopeway_2CLF.lua` | Ropeway data table: stations, carriers, supports, controls, prices |
| `Content/Levels/LVI_SampleRopeway_ValleyStation` | Valley station level instance (driving station, spline `Spline01`) |
| `Content/Levels/LVI_SampleRopeway_MountainStation` | Mountain station level instance (spline `Spline02`) |
| `Content/Levels/LVI_SampleRopeway_Slot` | Ropeway slot level instance, for maps that offer a building slot for this ropeway |

## How it works

- The data table is registered as `mods.WRS3_SampleRopeway.SampleRopeway_2CLF` (the mod loader adds the prefix `mods.<ModName>.`).
- Each entry in `stations` points to a level instance of the mod. The station must contain the splines, ports and sensors that the data table names.
- Carriers (`carrierTypes`) and supports (`supportType`) are taken from the game, so the mod needs no models for them.
- The sample stations have no passenger waypoints, so passengers can't board. Add `ConveyorLift*`/`LiftExit*` waypoints and the `PassengersEnter`/`PassengersExit` sensors for a full station.
