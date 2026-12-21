--
--
-- WRS3_SampleSnowballCannon
-- Module IE_SampleSnowballCannon.lua
--
-- Interactable environment data table of BP_SnowballCannon: interacting with the cannon fires a big snowball.
--
-- The cannon uses the game's InteractableEnvironment class (blueprint parent BP_IE) like doors and gates do. Instead of
-- opening/closing, every interaction is turned into a shot (see onInit). The game's BP_WRS_Snowball handles flight,
-- impact burst and destruction; Lua only spawns and launches it.
--
-- Networking: InteractableEnvironment sends EventInteractableEnvironment_OnInteraction to the other players, which
-- calls applyInteractionState there too, so every player spawns the shot locally (the same way thrown snowballs are
-- synchronized). Interactables are identified by their location, so this also works for cannons placed from the shop.
--
-- The mod loader registers this table as "mods.WRS3_SampleSnowballCannon.IE_SampleSnowballCannon". That full name
-- is the LuaDataTableName of BP_SnowballCannon (class default).
--
-- Optional: a scene component named "Muzzle" in BP_SnowballCannon (X axis along the barrel) overrides the muzzle
-- position and direction below.
--
--
-- Author:	Simuverse GmbH
-- Date:	15/12/2026
--
--

local SNOWBALL_BLUEPRINT		= "/WRS3_Core/09_GameFramework/Snowball/BP_WRS_Snowball.BP_WRS_Snowball";
local SNOWBALL_BODY_COMPONENT	= "Sphere"; -- physics body of BP_WRS_Snowball (DefaultSceneRoot > Sphere > Snowball mesh > SpecialSnowballMesh)
local CANNON_COMPONENT			= "non_realistic_cannon";
local MUZZLE_COMPONENT			= "Muzzle";

-- muzzle centre in the cannon mesh's local space, [m] before the component scale (mesh vertices end at x = 37.5)
local MUZZLE_LOCAL_FORWARD		= 37.5;
local MUZZLE_LOCAL_UP			= 29.7;
local BARREL_ELEVATION_DEG		= 14;	-- barrel angle of the mesh, rising towards +X

local SNOWBALL_SCALE			= 15;	-- size of the shot relative to a thrown snowball
-- [m] spawn distance in front of the muzzle per unit of scale, so the ball does not overlap the barrel
-- (1 m was enough at scale 12, this grows with the ball's radius)
local SNOWBALL_CLEARANCE_PER_SCALE	= 0.1;
local LAUNCH_SPEED				= 28;	-- [m/s] along the barrel
local RELOAD_TIME				= 0.4;	-- [s] between two shots of the same cannon

--- Muzzle location and launch direction in world space
---@param cannon InteractableEnvironment
---@return Vector3? location [m]
---@return Vector3? direction
local function getMuzzle(cannon)
	local muzzle = Actor.getSceneComponent(cannon, MUZZLE_COMPONENT);
	if muzzle ~= nil then
		return SceneComponent.getLocation(muzzle), SceneComponent.getForwardVector(muzzle);
	end;

	local mesh = Actor.getSceneComponent(cannon, CANNON_COMPONENT);
	if mesh == nil then
		printf("[IE_SampleSnowballCannon] Warning: component '%s' not found", CANNON_COMPONENT);
		return nil, nil;
	end;

	local forward	= SceneComponent.getForwardVector(mesh);
	local up		= SceneComponent.getUpVector(mesh);
	local scale		= SceneComponent.getScale(mesh);
	local location	= SceneComponent.getLocation(mesh)
		+ forward:multiply(MUZZLE_LOCAL_FORWARD * scale.x)
		+ up:multiply(MUZZLE_LOCAL_UP * scale.z);

	local elevation	= math.rad(BARREL_ELEVATION_DEG);
	local direction	= (forward:multiply(math.cos(elevation)) + up:multiply(math.sin(elevation))):normalized();
	return location, direction;
end;

--- Spawns and launches one big snowball
---@param cannon InteractableEnvironment
local function fire(cannon)
	local now = getTime();
	if cannon._nextShotTime ~= nil and now < cannon._nextShotTime then
		return;
	end;
	cannon._nextShotTime = now + RELOAD_TIME;

	local muzzle, direction = getMuzzle(cannon);
	if muzzle == nil or direction == nil then
		return;
	end;

	local origin	= muzzle + direction:multiply(SNOWBALL_CLEARANCE_PER_SCALE * SNOWBALL_SCALE);
	local snowball	= Actor.spawn(SNOWBALL_BLUEPRINT, Transform:new(origin, Vector3.zero));
	if snowball == nil then
		printf("[IE_SampleSnowballCannon] Warning: could not spawn %s", SNOWBALL_BLUEPRINT);
		return;
	end;

	if snowball.launch == nil then
		printf("[IE_SampleSnowballCannon] Warning: BP_WRS_Snowball has no Lua function 'launch'");
		snowball:destroy(true);
		return;
	end;

	-- Scale the sphere
	local body = Actor.getSceneComponent(snowball, SNOWBALL_BODY_COMPONENT);
	if body == nil then
		printf("[IE_SampleSnowballCannon] Warning: BP_WRS_Snowball has no '%s' component", SNOWBALL_BODY_COMPONENT);
	else
		SceneComponent.setScale(body, Vector3:new(SNOWBALL_SCALE, SNOWBALL_SCALE, SNOWBALL_SCALE));
	end;

	-- Blueprint Lua values are not unit converted: [cm/s]
	snowball:launch(direction:multiply(LAUNCH_SPEED * 100));
end;

---@type InteractableEnvironment_DataTable
local dataTable = {
	contentType		= "interactableEnvironment",
	contentName		= "IE_SampleSnowballCannon",
	interactable	= {
		name				= "$WRS3_SampleSnowballCannon_Title",
		isStaticMesh		= true,
		animateTransform	= false,
		boneName			= CANNON_COMPONENT,
	},

	title			= "$WRS3_SampleSnowballCannon_Title",
	author			= "$GameDeveloper",

	description			= "",
	previewFilename		= "",

	--- Called once per cannon before the interactable is created
	---@param self InteractableEnvironment
	onInit			= function(self)
		-- a cannon has no open/closed state: every interaction (local or received over the network) is one shot.
		-- _targetState/_currentState stay false, so the base class never blocks input for a running animation.
		self.applyInteractionState = function(cannon, state, snapToEnd)
			-- snapToEnd is only used by the join sync, which must not fire
			if not snapToEnd then
				fire(cannon);
			end;
		end;
		self.setState = function(cannon, state) end;
	end,
};

g_contentManager:addContent(dataTable);
