--
--
-- WRS3_SampleRopeway
-- Module mod.lua
--
-- Sample mod: an own chairlift type (fixed-grip 2-seater) with the mod's own valley and mountain station.
--
--
-- Author:	Simuverse GmbH
-- Date:	15/12/2026
--
--

---@type ContentManager_Mod
return {
	title			= "WRS3_SampleRopeway",
	version			= "1.0",
	description		= "Sample mod: chairlift with own valley and mountain station",
	author			= "$GameDeveloper",
	targetGame		= "WRS3",

	scripts			= {
		"Ropeways/SampleRopeway_2CLF.lua",
	},
};
