--
--
-- WRS3_SampleSnowballCannon
-- Module mod.lua
--
-- Sample mod: a snowball cannon that players buy in the shop (Slope Utilities > Decoration) and place in the world.
-- Interacting with the placed cannon fires a big snowball.
--
--
-- Author:	Simuverse GmbH
-- Date:	15/12/2026
--
--

---@type ContentManager_Mod
return {
	title			= "WRS3_SampleSnowballCannon",
	version			= "1.0",
	description		= "Sample mod: placeable snowball cannon",
	author			= "$GameDeveloper",
	targetGame		= "WRS3",

	scripts			= {
		"l10n/texts_en.lua",
		"l10n/texts_de.lua",
		"Environment/IE_SampleSnowballCannon.lua",
		"Placeables/SampleSnowballCannon.lua",
	},
};
