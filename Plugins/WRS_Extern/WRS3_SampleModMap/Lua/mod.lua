--
--
-- WRS3_SampleModMap
-- Module mod.lua
--
-- Sample mod: map
--
--
-- Author:	Simuverse GmbH
-- Date:	15/12/2026
--
--

---@type ContentManager_Mod
return {
	title			= "WRS3_SampleModMap",
	version			= "1.0",
	description		= "Sample mod: map",
	author			= "$GameDeveloper",
	targetGame		= "WRS3",

	scripts			= {
		"Maps/SampleModMap.lua",
		"DataTables/SampleModMapSavegames.lua",
	},
};