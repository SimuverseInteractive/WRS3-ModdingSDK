--
--
-- WRS3_SampleModMap
-- Module mod.lua
--
-- Main lua file for WRS3_SampleModMap Plugin
--
--
-- Author:	Dominik Kerschbaumer
-- Date:	20/01/2026
--
--
-- Copyright (C) Simuverse GmbH, Confidential. All Rights Reserved.
--
-- This is proprietary to Simuverse GmbH. Any contents of this file
-- are considered trade secrets. Therefore, any reproduction or
-- distribution, partly or as a whole, is strictly forbidden except
-- by explicit permission of Simuverse GmbH.
--
--

---@type ContentManager_Mod
return {
	title			= "WRS3_SampleModMap",
	version			= "1.0",
	description		= "An example map to demonstrate modding in Winter Resort Simulator 3",
	author			= "$GameDeveloper",
	targetGame		= "WRS3",

	scripts			= {
		"Maps/SampleModMap.lua",
		"l10n/texts_en.lua",
	},
};