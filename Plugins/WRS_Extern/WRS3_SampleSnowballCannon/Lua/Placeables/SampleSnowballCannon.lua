--
--
-- WRS3_SampleSnowballCannon
-- Module SampleSnowballCannon.lua
--
-- Placeable data table: lists the cannon in the shop and lets players place, move and sell it, like the game's own
-- placeables (WRS3_Core/Lua/DataTables/Placeables).
--
-- - contentType "placeable": the shop lists every placeable data table whose `shopGroup` is one of its sections:
--   PlaceablesSnowPark, PlaceablesSafety, PlaceablesRacing, PlaceablesMarking, PlaceablesLighting, PlaceablesDecoration.
-- - blueprintFilename: the actor that is spawned when the player places the object. BP_SnowballCannon is an
--   InteractableEnvironment (parent BP_IE) with its own Lua class, so `luaClassName` stays unset. A blueprint without
--   a Lua class needs `luaClassName = "WRS_PlaceableActor"`, otherwise the game can't sell or remove it.
-- - highlightComponents: mesh components that get the outline while placing and on the map.
-- - previewFilename / mainImageFilename: shop images (1920x1080 textures, the object on the right half).
--   The stencil image has a transparent background.
--
-- The mod loader registers this table as "mods.WRS3_SampleSnowballCannon.SampleSnowballCannon". Savegames store
-- that name: a savegame with a placed cannon loads without the mod too, the cannon is then left out.
--
--
-- Author:	Simuverse GmbH
-- Date:	15/12/2026
--
--

---@type WRS_Placeable_DataTable
local dataTable = {
	contentType			= "placeable",
	contentName			= "SampleSnowballCannon",

	author				= "$GameDeveloper",
	title				= "$WRS3_SampleSnowballCannon_Title",
	description			= "$WRS3_SampleSnowballCannon_Description",
	infos				= "$WRS3_SampleSnowballCannon_Infos",

	previewFilename		= "/WRS3_SampleSnowballCannon/UI/SnowballCannon_Stencil.SnowballCannon_Stencil",
	mainImageFilename	= "/WRS3_SampleSnowballCannon/UI/SnowballCannon_Outdoor.SnowballCannon_Outdoor",

	-- shop tab "Slope Utilities", section "Decoration"
	shopGroup			= "PlaceablesDecoration",
	-- [EUR], selling refunds 75 %
	price				= 1000,

	blueprintFilename	= "/WRS3_SampleSnowballCannon/BP_SnowballCannon.BP_SnowballCannon",

	highlightComponents	= { "non_realistic_cannon" },
	-- the cannon is too big to groom around: hide it while a player grooms a slope next to it (default)
	hideDuringSlopeGrooming	= true,
	slopeFootprintRadiusM	= 2,
};

g_contentManager:addContent(dataTable);
