--
--
-- WRS3_SampleModMap
-- Module SampleModMap.lua
--
-- Map file for SampleModMap
--
--
-- Author:	Simuverse GmbH
-- Date:	15/12/2026
--
--

---@class WRS3_SampleMap : BaseMap
WRS3_SampleMap = Class("WRS3_SampleMap", WRS3_SampleMap, BaseMap);

---@type Map_DataTable
local SampleMap_DataTable = {
	contentType		= "map",
	contentName		= "LV_WRS3_SampleMap",
	class			=  WRS3_SampleMap,
	levelName		= "LV_WRS3_SampleMap",

	title			= "Sample Map",
	subtitle		= "Created by Simuverse Interactive",
	author			= "$GameDeveloper",

	description		= "Sample Map",
};

g_contentManager:addContent(SampleMap_DataTable);

--- Creates a new instance of this class
---@return BaseMap
function WRS3_SampleMap:new()
	self = BaseMap:emptyNew();

	self.levelName		= "LV_WRS3_SampleMap";
	self.displayName	= "Simuverse Sample Map";

	EventManager.callModListeners("onMapCreated", self);

	return self;
end;
