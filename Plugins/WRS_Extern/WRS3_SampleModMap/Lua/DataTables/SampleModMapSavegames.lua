--
--
-- WRS3_SampleModMap
-- Module SampleModMapSavegames.lua
--
-- Savegames from which a new game on the sample map can be started. Each one is a tile in the map selection.
--
-- `savegame` is an unmodified savegame file in Savegames/: save the game, then copy the savegame file into this folder.
-- To update one, overwrite it with a new savegame file. For maps without configuration, it can be the name of the map instead.
--
--
-- Author:	Simuverse GmbH
-- Date:	15/12/2026
--
--

---@type Savegame_DataTable
local SampleModMapSavegame = {
	contentType		= "savegame",
	contentName		= "SampleModMapSavegame",

	title			= "Sample Map",
	description		= "Start a new game on the sample map",
	author			= "$GameDeveloper",

	-- optional: image of the tile, otherwise the preview image of the map (`mapPreviewFilename`)
	--previewFilename	= "/WRS3_SampleModMap/...",

	-- a new game can start from a savegame file
	-- for maps without configuration, simply set the map content name instead: savegame = "LV_WRS3_SampleMap",
	savegame		= includeDataOnly("Savegames/SampleModMapSavegame.lua"),
};
g_contentManager:addContent(SampleModMapSavegame);
