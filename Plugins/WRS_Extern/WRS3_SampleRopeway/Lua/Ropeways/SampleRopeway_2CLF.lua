--
--
-- WRS3_SampleRopeway
-- Module SampleRopeway_2CLF.lua
--
-- Ropeway data table of the sample chairlift, based on the game's Doppelmayr 2-CLF.
--
-- - Stations: the mod's own level instances (Content/Levels/LVI_SampleRopeway_*). Each station needs the splines,
--   ports and sensors named below. The station's `offset` moves the level instance relative to the slot point [m].
-- - Carriers and supports come from the game (`carrierTypes`, `supportType`), so the mod needs no models for them.
-- - The sample stations have no passenger waypoints (ConveyorLift*/LiftExit*), so the waypoint entries and the
--   sensors that only feed them (PassengersEnter, PassengersExit) are left out.
-- - Images and logo reuse the game's 2-CLF images; a mod can ship its own textures and use /WRS3_SampleRopeway/... paths.
--
-- The mod loader registers this table as "mods.WRS3_SampleRopeway.SampleRopeway_2CLF".
--
--
-- Author:	Simuverse GmbH
-- Date:	15/12/2026
--
--

---@type RWRopeway_DataTable
local dataTable = {
	contentType					= "ropeway",
	contentName					= "SampleRopeway_2CLF",
	previewFilename				= "/WRS3_Core/10_UI/VehicleImages/2CLF_ValleyStation_Stencil.2CLF_ValleyStation_Stencil",
	mainImageFilename			= "/WRS3_Core/10_UI/VehicleImages/2CLF_ValleyStation_Outdoor.2CLF_ValleyStation_Outdoor",
	logoFilename				= "/WRS3_Core/10_UI/Logos/Doppelmayr-Gruppe_logo.Doppelmayr-Gruppe_logo",

	author						= "$GameDeveloper",
	title						= "Sample Chairlift (2-CLF)",
	description					= "Sample mod: fixed-grip 2-seater chairlift with own stations",

	gauge						= 4,
	ropeDiameter				= 38,
	ropeTensioningForce			= 15*9.81,
	nativeDirection				= ERWNativeDirection.Rightup,

	supportType					= "CLF_supports_shaft",
	buildRules					= {
		ropeGroundClearanceMax		= 20,
		supportGroupJoinSpacing		= 0.50,
	},
	carrierTypes				= { "Doppelmayr_4E98", },
	ropewayType					= "2-CLF",
	hasParkingStation			= false,
	tags						= { "CLF", "2-CLF", "NoParking", "Sample", },

	intervalMin					= 7,
	intervalMax					= 20,
	maxSpeed					= 5,

	priceFixed					= 28000,
	pricePerMeter				= 30,


	stations					= {
		{
			levelInstance		= "/WRS3_SampleRopeway/Levels/LVI_SampleRopeway_ValleyStation.LVI_SampleRopeway_ValleyStation",
			price				= 84000,
			offset				= Vector3:new(0, 0, 3.3),
			ports				= {
				{		left	= "Incoming",	right	= "Outgoing",	},
			},
			splines				= {
				{	name		= "Spline01",	useRopeDrive	= true,		},
			},
			ropeSplines			= {	"Spline01",	},
			wayPointGraph		= "CLF_WayPointGraphEntrance",
		},
		{
			levelInstance		= "/WRS3_SampleRopeway/Levels/LVI_SampleRopeway_MountainStation.LVI_SampleRopeway_MountainStation",
			price				= 63000,
			offset				= Vector3:new(0, 0, 4.55),
			ports				= {
				{		left	= "Incoming",	right	= "Outgoing",	},
			},
			splines				= {
				{	name		= "Spline02",	useRopeDrive	= true,		},
			},
			ropeSplines			= {	"Spline02",	},
			wayPointGraph		= "CLF_WayPointGraphExit",
		},
	},

	controls					= {{
		class					= PSS3000,
		speedLevels				= {
			[1]					= 1.2,
			[2]					= 0.5,
		},
		---@type PSS3000_Station_DataTable[]
		stations				= {
			{
				internalName		= "DST",
				isDrivingStation	= true,
				CIS					= {
					sensor1			= "CIS",
				},
				sensors				= {
					{	name		= "CIS",				path	= "Spline01",	position	=	-2.0,	},
					{	name		= "PortionerOpen",		path	= "Spline01",	position	=	5.25,	},
				},
			},
			{
				internalName		= "RST",
				isDrivingStation	= false,
				staffed				= false,
				CIS					= {
					sensor1			= "CIS",
				},
				sensors				= {
					{	name		= "CIS",			path	= "Spline02",	position	=	-2.0,	},
				},
			},
		},
	}},
};

g_contentManager:addContent(dataTable);
