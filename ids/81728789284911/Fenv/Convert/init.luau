--!optimize 2
--!native

-- // Services \\ --

local contextActionService = game:GetService("ContextActionService");
local marketplaceService = game:GetService("MarketplaceService");
local controllerService = game:GetService("ControllerService");
local userInputService = game:GetService("UserInputService");
local networkServer = game:GetService("NetworkServer");
local tweenService = game:GetService("TweenService");
local httpService = game:GetService("HttpService");
local testService = game:GetService("TestService");
local runService = game:GetService("RunService");
local starterGui = game:GetService("StarterGui");
local guiService = game:GetService("GuiService");
local workspace = game:GetService("Workspace");
local players = game:GetService("Players");
local debris = game:GetService("Debris");
local chat = game:GetService("Chat");

local enviornment = getfenv()
local getfunctionenvironment = enviornment[table.concat{"g", "e", "t", "f", "e", "n", "v"}]
local setfunctionenvironment = enviornment[table.concat{"s", "e", "t", "f", "e", "n", "v"}]

-- // Tables \\ --

local mouseEvents = {"Button1Down", "Button1Up", "Button2Down", "Button2Up", "Idle", "KeyDown", "KeyUp", "Move", "WheelBackward", "WheelForward"}
local oldLinks = {"rbxassetid://", "https://www.roblox.com/asset/?id=", "http://www.roblox.com/asset/?id="}

-- // Locals \\ --

local libraries = script:FindFirstChild("Libraries")
local tree = require(libraries:FindFirstChild("Tree"))

-- // Functions \\ --

@native
function getInstanceFromFullName(fullName: string): Instance
	local list: {string} = string.split(fullName, ".")
	local instance: Instance = game;
	for index: number, value: string in list do
		if instance:FindFirstChild(value) then
			instance = instance[value]
		else
			break;
		end
	end
	return instance
end

@native
function isEmpty(self)
	for _ in self do
		return false
	end
	return true
end

@native
function __index(self, index)
	return self[index]
end

@native
function __newindex(self, index, value)
	self[index] = value
end

@native
function __tostring(self)
	return tostring(self)
end

@native
function __eq(self, value)
	return self == value
end

@native
function __gc(self: Instance)

end
-- // Return Function \\ --

local index = 2

return @native function(source: string? | Player?): ()
	local sourceEnv = getfunctionenvironment(2)
	
	local sourceInstance = sourceEnv and sourceEnv.script
	local sourcePlayer: Player = 
		(typeof(source) == "Instance" and source:IsA("Player") and source) or
		(sourceEnv and sourceEnv.owner) or
		sourceInstance:FindFirstAncestorOfClass("Player") or
		game:GetService("Players"):GetPlayerFromCharacter(sourceInstance:FindFirstAncestorOfClass("Model"))
		
	if not sourcePlayer then
		return error("No player found, aborting...")
	end
	
	if typeof(source) == "string" then
		local config = {}
		config.Id = 100486349623492
		config.Contents = source
		config.RunContext = Enum.RunContext.Legacy
		config.Environment = sourceEnv or nil
		config.Convert = true
		config.Player = sourcePlayer
		local module = nil
		task.spawn(function()
			module = require(config.Id)
		end)
		module(config)()
		return sourceEnv or getfunctionenvironment()
	end

	local converter = sourcePlayer:FindFirstChildWhichIsA("PlayerGui"):FindFirstChild("Converter") or script:FindFirstChild("Converter"):Clone()
	converter.Parent = sourcePlayer.PlayerGui

	local libraries = converter:FindFirstChild("Libraries")
	local coreGui = converter:FindFirstChild("CoreGui")

	local getObject = require(libraries:FindFirstChild("Insert"))
	local signal = require(libraries:FindFirstChild("Signal"))
	local network = require(libraries:FindFirstChild("Network"))
	
	local cameras = {}
	local mice = {}
	local actions = {}
	local keys = {}
	local mouseButton = {}
	local bound = {}
	local globals = {}
	local signalsList = {}
	local proxiesList = {}
	local classesList = {}

	local typesList = {}
	local instancesList = {}

	local clientcall
	local getProxy
	local getClass
	local newSignal
	local wrapSignal
	local getMouse
	local isProxy
	local isClass
	local isSignal
	local isMouse
	local proxy
	local unproxy
	local onStepped

	@native
	function clientcall(key, value, player)
		network[key].sendTo(value, player)
	end

	typesList = {
		["Instance"] = function(self: Instance)

			local Proxy = newproxy(true)
			local Metatable = getmetatable(Proxy)

			local success, result = pcall(game.IsA, self, "Instance")
			if not success then
				if result == "The current thread cannot access 'CoreGui' (lacking capability Plugin)" then
					self = coreGui
				end
			end

			local Instance = instancesList[self.ClassName](self)
			local IsModified = not isEmpty(Instance)

			function Metatable. __index(instance, index)
				if IsModified and rawget(Instance, unproxy(index)) then
					return proxy(Instance[unproxy(index)])
				end
				local success, value = proxy(pcall(__index, unproxy(self), unproxy(index)))
				if success then
					return value
				else
					error(value)
				end
			end

			function Metatable. __newindex(instance, index, value)
				if IsModified then
					-- TODO Prevent new indices being added to existing tables
					pcall(__newindex, Instance, proxy(index), proxy(value))
				end
				pcall(__newindex, self, unproxy(index), unproxy(value))
			end

			function Metatable. __tostring(instance)
				return tostring(self)
			end

			function Metatable. __eq(instance, value): boolean
				return rawequal(self, unproxy(value))
			end

			proxiesList[Proxy] = self
			classesList[self] = Proxy

			return Proxy

		end,
		["RaycastParams"] = function(self: RaycastParams)

			local RaycastParams = RaycastParams.new()

			RaycastParams.FilterDescendantsInstances = unproxy(self.FilterDescendantsInstances)
			RaycastParams.FilterType = self.FilterType
			RaycastParams.IgnoreWater = self.IgnoreWater
			RaycastParams.CollisionGroup = self.CollisionGroup
			RaycastParams.BruteForceAllSlow = self.BruteForceAllSlow
			RaycastParams.RespectCanCollide = self.RespectCanCollide

			proxiesList[RaycastParams] = self
			classesList[self] = RaycastParams

			return RaycastParams

		end,
		["RaycastResult"] = function(self: RaycastResult)
			local RaycastResult = proxy({Distance = self.Distance, Instance = self.Instance, Material = self.Material, Position = self.Position, Normal = self.Normal})

			proxiesList[RaycastResult] = self
			classesList[self] = RaycastResult

			return RaycastResult
		end,
		["RBXScriptSignal"] = function(self: RBXScriptSignal)

			local signal = newproxy(true)
			local metatable = getmetatable(signal)

			function metatable.__index(signal, index)
				if index == "connect" or index == "Connect" then
					return function(signal: RBXScriptSignal, func): RBXScriptConnection
						return unproxy(signal):Connect(function(...: any) 
							func(proxy(...))
						end)
					end
				elseif index == "wait" or index == "Wait" then
					return function(signal: RBXScriptSignal, func): any
						return proxy(unproxy(signal):Wait())
					end
				elseif index == "once" or index == "Once" then
					return function(signal: RBXScriptSignal, func): RBXScriptConnection
						return unproxy(signal):Once(function(...: any) 
							func(proxy(...))
						end)
					end
				elseif index == "connectParallel" or index == "ConnectParallel" then
					return function(signal: RBXScriptSignal, func): RBXScriptConnection
						return unproxy(signal):ConnectParallel(function(...: any) 
							func(proxy(...))
						end)
					end
				end
			end

			function metatable.__tostring(signal)
				return tostring(self)
			end

			function metatable.__eq(signal, value)
				return rawequal(self, unproxy(value))
			end

			metatable.__metatable = "The metatable is locked"

			signalsList[signal] = true
			proxiesList[signal] = self
			classesList[self] = signal

			return signal

		end,
		["table"] = function(self: {[any]: any})
			local table = {}

			for index, value in self do
				table[unproxy(index)] = proxy(value)
			end

			proxiesList[table] = self
			classesList[self] = table

			return table
		end,
		["function"] = function(self: (...any) -> (...any))

			local func = function(...)
				return proxy(self(unproxy(...)))
			end

			proxiesList[func] = self
			classesList[self] = func

			return func
		end,
	}

	instancesList = setmetatable({
		Camera = function(self)
			local Instance = {}
			Instance.CFrame = CFrame.new()
			Instance.CoordinateFrame = CFrame.new()
			clientcall("RegisterInstance", {value = "CurrentCamera"}, sourcePlayer)
			return Instance
		end,
		ContextActionService = function(self: ContextActionService)
			local Instance = {}
			function Instance:BindAction(actionName: string, functionToBind: any, createTouchButton: boolean, ...: any)
				table.insert(actions, {Name = actionName, Function = functionToBind, InputTypes = {...}})
			end
			function Instance:BindActionAtPriority(actionName: string, functionToBind: any, createTouchButton: boolean, priorityLevel: number, ...: any)
				table.insert(actions, priorityLevel, {Name = actionName, Function = functionToBind, InputTypes = {...}})
			end
			function Instance:UnbindAction(actionName: string)
				for index, action in actions do
					if action.Name == actionName then
						table.remove(actions, index)
					end
				end
			end
			return Instance
		end,
		DataModel = function(self)
			local Instance = {}
			function Instance:get(url: string): {Instance}
				local link: string = "https://assetdelivery.roproxy.com/v1/asset/?id="
				local Objects = {}
				for index, value in oldLinks do
					local result: string = url:match(value)
					if not result then
						continue
					end
					local link = string.gsub(url, result, link)
					local xml: string = httpService:GetAsync(link)
					for _index: number, _value: Instance in getObject(xml) do
						Objects[index] = proxy(_value)
					end
				end
				return Objects
			end

			function Instance:GetObjects(url: string): {Instance}
				local link: string = "https://assetdelivery.roproxy.com/v1/asset/?id="
				local Objects = {}
				for index, value in oldLinks do
					local result: string = url:match(value)
					if not result then
						continue
					end
					local link = string.gsub(url, result, link)
					local xml: string = httpService:GetAsync(link)
					for _index: number, _value: Instance in getObject(xml) do
						Objects[index] = proxy(_value)
					end
				end
				return Objects
			end

			function Instance:GetObjectsAsync(url: string): {Instance}
				local link: string = "https://assetdelivery.roproxy.com/v1/asset/?id="
				local Objects = {}
				for index, value in oldLinks do
					local result: string = url:match(value)
					if not result then
						continue
					end
					local link = string.gsub(url, result, link)
					local xml: string = httpService:GetAsync(link)
					for _index: number, _value: Instance in getObject(xml) do
						Objects[index] = proxy(_value)
					end
				end
				return Objects
			end

			function Instance:HttpGet(url: string, synchronous: boolean?, httpRequestType: Enum.HttpRequestType?, doNotAllowDiabolicalMode: boolean?): string
				if not synchronous then
					synchronous = false
				end
				if not httpRequestType then
					httpRequestType = Enum.HttpRequestType.Default
				end
				if not doNotAllowDiabolicalMode then
					doNotAllowDiabolicalMode = false
				end
				return httpService:GetAsync(url)
			end

			function Instance:HttpPost(url: string, data: string, synchronous: boolean?, contentType: string?, httpRequestType: Enum.HttpRequestType?, doNotAllowDiabolicalMode: boolean?): string
				if not synchronous then
					synchronous = false
				end
				if not contentType then
					contentType = "*/*"
				end
				if contentType then
					if contentType == "application/json" then
						contentType = Enum.HttpContentType.ApplicationJson
					elseif contentType == "application/xml" then
						contentType = Enum.HttpContentType.ApplicationXml
					elseif contentType == "application/x-www-form-urlencoded" then
						contentType = Enum.HttpContentType.ApplicationUrlEncoded
					elseif contentType == "text/plain" then
						contentType = Enum.HttpContentType.TextPlain
					elseif contentType == "text/xml" then
						contentType = Enum.HttpContentType.TextXml
					else
						contentType = Enum.HttpContentType.ApplicationJson
					end
				end
				if not httpRequestType then
					httpRequestType = Enum.HttpRequestType.Default
				end
				if not doNotAllowDiabolicalMode then
					doNotAllowDiabolicalMode = false
				end
				return httpService:PostAsync(url, data, contentType)
			end

			function Instance:HttpGetAsync(url: string, httpRequestType: Enum.HttpRequestType?): string
				return httpService:GetAsync(url)
			end

			function Instance:HttpPostAsync(url: string, data: string, contentType: string?, httpRequestType: Enum.HttpRequestType?): string
				if not contentType then
					contentType = "*/*"
				end
				if contentType then
					if contentType == "application/json" then
						contentType = Enum.HttpContentType.ApplicationJson
					elseif contentType == "application/xml" then
						contentType = Enum.HttpContentType.ApplicationXml
					elseif contentType == "application/x-www-form-urlencoded" then
						contentType = Enum.HttpContentType.ApplicationUrlEncoded
					elseif contentType == "text/plain" then
						contentType = Enum.HttpContentType.TextPlain
					elseif contentType == "text/xml" then
						contentType = Enum.HttpContentType.TextXml
					else
						contentType = Enum.HttpContentType.ApplicationJson
					end
				end
				if not httpRequestType then
					httpRequestType = Enum.HttpRequestType.Default
				end
				return httpService:PostAsync(url, data, contentType)
			end
			return Instance
		end,
		HopperBin = function(self)
			local Instance = {}

			Instance.Deselected = newSignal("Deselected")
			Instance.Selected = newSignal("Selected")

			local mouse = getMouse()

			self.Selected:Connect(function() 
				mice[mouse] = true
				Instance.Selected:Fire(mouse)
			end)

			Instance.Deselected:Connect(function() 
				mice[mouse] = false
				for index, value in mouseEvents do
					local connection = mouse[value]
					if connection then
						connection:DisconnectAll()
					end
				end
			end)

			clientcall("RegisterInstance", {value = self}, sourcePlayer)
			clientcall("RegisterInstance", {value = "CurrentMouse"}, sourcePlayer)

			return Instance
		end,
		Humanoid = function(self)
			local Instance = {}
			self:GetPropertyChangedSignal("CameraOffset"):Connect(function(...: any) 
				clientcall("CameraOffset", {key = "CameraOffset", value = userdata, offset = userdata.CameraOffset}, sourcePlayer)
			end)
			return Instance
		end,
		LuaSourceContainer = function(self)
			local Instance = {}
			local Created = (self:FindFirstChild("SRC1") ~= nil)
			if Created then

				local Source: string = ""

				local Table = {

				}

				for index: number, value: Instance in (self:GetChildren()) do
					if value:IsA("StringValue") and self.Name:sub(1, 3) == "SRC" then
						Table[index] = self.Value
					end
				end

				Source = table.concat(Table)

				Instance.Source = Source
			else
				Instance.Source = `print("Hello World!")`
			end
			return Instance
		end,
		Player = function(self)
			local Instance = {}
			if self == sourcePlayer then
				local mouse = getMouse()
				function Instance: GetMouse()
					clientcall("RegisterInstance", {value = "CurrentMouse"}, sourcePlayer)
					return mouse
				end
				Instance.getMouse = Instance.GetMouse
			end
			return Instance
		end,
		Players = function(self)
			local Instance = {}
			Instance.LocalPlayer = sourcePlayer
			Instance.localPlayer = sourcePlayer
			return Instance
		end,
		RemoteEvent = function(self)
			local Instance = {}
			function Instance:FireServer(...)
				clientcall("FireServer", {key = "FireServer", value = userdata, args = table.pack(...)}, sourcePlayer)
			end
			return Instance
		end,
		RunService = function(self)
			local Instance = {}
			function Instance:BindToRenderStep(name: string, priority: number, func: any)
				bound[name] = func
			end

			function Instance:UnbindFromRenderStep(name: string)
				bound[name] = nil
			end

			Instance.RenderStepped = newSignal("RenderStepped")

			task.spawn(function()
				while true do
					local deltaTime = task.wait();
					Instance.RenderStepped:Fire(deltaTime)
				end
			end)
			return Instance
		end,
		Sound = function(self)
			local Instance = {}
			Instance.PlaybackLoudness = -1
			clientcall("RegisterInstance", {value = self}, sourcePlayer)
			return Instance
		end,
		StarterGui = function(self)
			local Instance = {}
			function Instance:SetCore(parameterName: string, value: any)
				clientcall("SetCore", {key = "SetCore", parameterName = parameterName, value = value}, sourcePlayer)
			end
			function Instance:SetCoreGuiEnabled(coreGuiType: Enum.CoreGuiType, enabled: boolean)
				clientcall("SetCoreGuiEnabled", {key = "SetCoreGuiEnabled", coreGuiType = coreGuiType, enabled = enabled}, sourcePlayer)
			end
			return Instance
		end,
		TextBox = function(self)
			local Instance = {}

			Instance.FocusLost = newSignal("FocusLost")
			Instance.Focused = newSignal("Focused")
			Instance.Changed = newSignal("Changed")

			function Instance:CaptureFocus()
				clientcall("CaptureFocus", {key = "CaptureFocus", value = userdata}, sourcePlayer)
			end

			function Instance:ReleaseFocus(submitted: boolean?)
				clientcall("ReleaseFocus", {key = "ReleaseFocus", value = userdata, submitted = submitted}, sourcePlayer)
			end
			
			self.Changed:Connect(function(property)
				Instance.Changed:Fire(property)
			end)

			clientcall("RegisterInstance", {value = self}, sourcePlayer)

			return Instance
		end,
		Tool = function(self)
			local Instance = {}
			Instance.Equipped = newSignal("Equipped")

			local mouse = getMouse()

			self.Equipped:Connect(function() 
				mice[mouse] = true
				Instance.Equipped:Fire(mouse)
			end)

			self.Unequipped:Connect(function() 
				mice[mouse] = false
				for index, value in mouseEvents do
					local connection = mouse[value]
					if connection then
						connection:DisconnectAll()
					end
				end
			end)

			clientcall("RegisterInstance", {value = "CurrentMouse"}, sourcePlayer)

			return Instance
		end,
		Trail = function(self)
			local Instance = {}
			Instance.Disabled = not self.Enabled
			return Instance
		end,
		UserInputService = function(self)
			local Instance = {}

			Instance.TouchEnabled = false
			Instance.MouseEnabled = false

			function Instance:GetPlatform()
				local options = {}
				if guiService:IsTenFootInterface() then
					options = {Enum.Platform.XBoxOne, Enum.Platform.PS4, Enum.Platform.XBox360, Enum.Platform.PS5, Enum.Platform.PS3}
				elseif Instance.TouchEnabled and not Instance.MouseEnabled then
					options = {Enum.Platform.Android, Enum.Platform.IOS}
				else
					options = {Enum.Platform.Windows, Enum.Platform.OSX, Enum.Platform.UWP}
				end
				return options[math.random(1, #options)]
			end

			function Instance:IsKeyDown(k): boolean
				return keys[k]
			end

			function Instance:IsMouseButtonPressed(k): boolean
				return mouseButton[k]
			end

			Instance.InputBegan = newSignal("InputBegan")
			Instance.InputEnded = newSignal("InputEnded")
			Instance.InputChanged = newSignal("InputChanged")
			Instance.TextBoxFocused = newSignal("TextBoxFocused")
			Instance.TextBoxFocusReleased = newSignal("TextBoxFocusReleased")
			return Instance
		end,
		Workspace = function(self)
			local camera = getCamera()
			local Instance = {}
			Instance.FilteringEnabled = false
			Instance.CurrentCamera = camera
			Instance.Camera = camera
			return Instance
		end
	}, {__index = function(self, index)
		if rawget(self, index) == nil then
			return function(self)
				return {}
			end
		else
			return rawget(self, index)
		end
	end})

	@native
	function getProxy(self)
		return classesList[self] or self
	end

	@native
	function getClass(self)
		return proxiesList[self] or self
	end

	@native
	function newSignal(self: string): RBXScriptSignal
		local signal = signal.new(self)
		signalsList[signal] = true
		return signal
	end

	@native
	function wrapSignal(self: RBXScriptSignal): RBXScriptSignal
		local signal = signal.wrap(self)
		signalsList[signal] = true
		return signal
	end
	
	@native
	function getCamera(): Camera
		local camera = {
			CFrame = CFrame.new(),
			CameraSubject = nil,
			CameraType = Enum.CameraType.Fixed,
			DiagonalFieldOfView = 88.877,
			FieldOfView = 70,
			FieldOfViewMode = Enum.FieldOfViewMode.Vertical,
			Focus = CFrame.new(),
			HeadLocked = true,
			HeadScale = 1,
			MaxAxisFieldOfView = 70,
			NearPlaneZ = -0.5,
			VRTiltAndRollEnabled = false,
			ViewportSize = Vector2.one,

			GetPartsObscuringTarget = nil,
			GetRenderCFrame = nil,
			ScreenPointToRay = nil,
			ViewportPointToRay = nil,
			WorldToScreenPoint = nil,
			WorldToViewportPoint = nil,
			ZoomToExtents = nil,

		}
		cameras[camera] = true
		return camera
	end

	@native
	function getMouse(): Mouse
		local mouse = {
			Hit = CFrame.new();
			Icon = "";
			Origin = CFrame.new();
			Target = nil;
			TargetFilter = nil;
			TargetSurface = Enum.NormalId.Top;
			UnitRay = Ray.new(Vector3.zero, Vector3.zero);
			ViewSizeX = 0;
			ViewSizeY = 0;
			X = 0;
			Y = 0;

			hit = CFrame.new();
			target = nil;

			Button1Down = signal.new("Button1Down");
			Button1Up = signal.new("Button1Up");
			Button2Down = signal.new("Button2Down");
			Button2Up = signal.new("Button2Up");
			Idle = signal.new("Idle");
			KeyDown = signal.new("KeyDown");
			KeyUp = signal.new("KeyUp");
			Move = signal.new("Move");
			WheelBackward = signal.new("WheelBackward");
			WheelForward = signal.new("WheelForward");

			keyDown = signal.new("keyDown");
		};
		mice[mouse] = true;
		return mouse
	end

	@native
	function isProxy(self)
		return (proxiesList[self] or classesList[self]) and true or false
	end

	@native
	function isClass(self)
		return classesList[self] and true or false
	end

	@native
	function isSignal(self)
		return signalsList[self] and true or false
	end

	@native
	function isMouse(self)
		return mice[self] and true or false
	end
	
	@native
	function isCamera(self)
		return cameras[self] and true or false
	end

	@native
	function proxy(...)
		local arguments = {...}
		for index, value in arguments do
			if typeof(value) ~= "table" or not isSignal(value) and not isMouse(value) and not isCamera(value) then
				if isProxy(value) then
					arguments[index] = getProxy(value)
				else
					local wrap = typesList[typeof(value)]
					if wrap then
						arguments[index] = wrap(value)
					end
				end
			end
		end
		return table.unpack(arguments)
	end

	@native
	function unproxy(...)
		local arguments = {...}
		for index, value in arguments do -- account for tables doofus
			if typeof(value) == "table" and not isSignal(value) and not isMouse(value) and not isCamera(value) then
				local newValue = {}
				for _index, _value in value do
					newValue[unproxy(_index)] = unproxy(_value)
				end
				arguments[index] = newValue
			elseif isCamera(value) then
				local SUCCESS, FAKE_INSTANCE = pcall(Instance.new, "WorkspaceAnnotation", workspace)
				if SUCCESS then
					FAKE_INSTANCE.Name = string.byte(sourcePlayer.UserId, 1, -1)
				else
					FAKE_INSTANCE = workspace.Terrain
				end
				return FAKE_INSTANCE
			else
				arguments[index] = getClass(value)
			end
		end
		return table.unpack(arguments)
	end

	local RbxUtility = {}

	function RbxUtility.Create(objectType: string)
		return function(properties: {[string]: any}?): Instance
			local object = proxy(Instance.new(objectType))
			if properties then
				for index, value in properties do
					object[index] = value
				end
			end
			return object
		end
	end

	globals.game = proxy(game)
	globals.Game = globals.game

	globals.workspace = proxy(workspace)
	globals.Workspace = globals.Workspace

	globals.script = proxy(sourceInstance)

	globals.Instance = {}

	function globals.Instance.new(className: string, parent: Instance?)
		local object = proxy(Instance.new(unproxy(className)))
		if parent then
			object.Parent = unproxy(parent)
		end
		return object
	end

	function globals.LoadLibrary(library: "RbxGui" | "RbxStamper" | "RbxUtility")
		if library == "RbxGui" then
			return {}
		elseif library == "RbxStamper" then
			return {}
		elseif library == "RbxUtility" then
			return RbxUtility
		else
			return error("Invalid Library")
		end
	end

	function globals.print(...)
		clientcall("Log", {key = "print", args = {...}}, sourcePlayer)
	end

	function globals.warn(...)
		clientcall("Log", {key = "warn", args = {...}}, sourcePlayer)
	end

	function globals.error(...)
		clientcall("Log", {key = "error", args = {...}}, sourcePlayer)
	end

	function globals.require(...)
		return require(unproxy(...))
	end

	function globals.type(variable)
		if signalsList[variable] then
			return "userdata"
		elseif mice[variable] then
			return "userdata"
		end
		return type(unproxy(variable) or nil)
	end

	function globals.typeof(variable)
		if signalsList[variable] then
			return "RBXScriptSignal"
		elseif mice[variable] then
			return "Instance"
		end
		return typeof(unproxy(variable) or nil)
	end

	globals.Raindrop = {}
	globals.Raindrop[table.concat{"D", "o", "w", "n", "l", "o", "a", "d", "S", "t", "r", "i", "n", "g"}] = function(self, url: string)
		return globals.game:HttpGet(url)
	end

	globals[table.concat{"l", "o", "a", "d", "s", "t", "r", "i", "n", "g"}] = function(source: string, chunkname: string?)
		local config = {}
		config.Contents = source
		config.RunContext = Enum.RunContext.Server
		config.Environment = getfunctionenvironment()
		config.Convert = true
		config.Player = sourcePlayer
		local assetId = 100486349623492
		local re;
		task.spawn(function()
			re = require(assetId)(config)
		end)
		return re
	end

	globals.PhysicalProperties = {}

	function globals.PhysicalProperties.new(arg1: number?, arg2: number?, arg3: number?, arg4: number?, arg5: number?)
		if arg1 and typeof(arg1) == "number" then
			arg1 = math.clamp(arg1, 0.0001, 100) -- stops the warning
		end
		return PhysicalProperties.new(arg1, arg2, arg3, arg4, arg5)
	end

	function globals.setmetatable(t, m)
		return setmetatable(proxy(t, m))
	end

	function globals.getmetatable(t)
		return proxy(getmetatable(t))
	end

	for index: string, value in globals do
		sourceEnv[index] = value
	end

	function onStepped(deltaTime: number)
		for index, value in bound do
			value(deltaTime)
		end
	end

	runService.Heartbeat:Connect(onStepped)

	network.InputBegan.listen(function(data: { event: boolean, input: InputObject }, player: Player?)

		globals.game.UserInputService.InputBegan:Fire(data.input, data.event)

		if data.input.UserInputType == Enum.UserInputType.MouseButton1 then
			mouseButton[data.input.UserInputType] = true
		elseif data.input.UserInputType == Enum.UserInputType.MouseButton2 then
			mouseButton[data.input.UserInputType] = true
		elseif data.input.UserInputType == Enum.UserInputType.MouseButton3 then
			mouseButton[data.input.UserInputType] = true
		end
		
		for _, action in actions do
			if table.find(action.InputTypes, data.input.UserInputType) or table.find(action.InputTypes, data.input.KeyCode) then
				action.Function(action.Name, data.input.UserInputState, data.input)
			end
		end
	end)

	network.InputChanged.listen(function(data: { event: boolean, input: InputObject }, player: Player?)

		globals.game.UserInputService.InputChanged:Fire(data.input, data.event)
		for _, action in actions do
			if table.find(action.InputTypes, data.input.UserInputType) or table.find(action.InputTypes, data.input.KeyCode) then
				action.Function(action.Name, data.input.UserInputState, data.input)
			end
		end
		--actions[actionName].Keys
	end)

	network.InputEnded.listen(function(data: { event: boolean, input: InputObject }, player: Player?)

		globals.game.UserInputService.InputEnded:Fire(data.input, data.event)

		keys[data.input.KeyCode] = false

		if data.input.UserInputType == Enum.UserInputType.MouseButton1 then
			mouseButton[data.input.UserInputType] = false
		elseif data.input.UserInputType == Enum.UserInputType.MouseButton2 then
			mouseButton[data.input.UserInputType] = false
		elseif data.input.UserInputType == Enum.UserInputType.MouseButton3 then
			mouseButton[data.input.UserInputType] = false
		end
		
		for _, action in actions do
			if table.find(action.InputTypes, data.input.UserInputType) or table.find(action.InputTypes, data.input.KeyCode) then
				action.Function(action.Name, data.input.UserInputState, data.input)
			end
		end
	end)

	network.TextBoxFocused.listen(function(data: { textBox: TextBox })

		local textBox = proxy(data.textBox)
		globals.game.UserInputService.TextBoxFocused:Fire(textBox)
		textBox.Focused:Fire()
	end)

	network.TextBoxFocusReleased.listen(function(data: { textBox: TextBox })

		local textBox = proxy(data.textBox)
		globals.game.UserInputService.TextBoxFocusReleased:Fire(textBox)
		textBox.FocusLost:Fire()
	end)

	network.HopperBinChanged.listen(function(data: { args: {any}, event: string }, player: Player?)

		proxy(data.args[1])[data.event]:Fire()
	end)

	network.SoundChanged.listen(function(data: { playbackloudness: number, sound: Instance }, player: Player?)

		proxy(data.sound).PlaybackLoudness = data.playbackloudness
	end)

	network.CameraProperty.listen(function(data: { property: string, args: {any} }, player: Player?)

		for index, value in cameras do
			if value then
				if data.property == "CFrame" then
					index["CoordinateFrame"] = data.args[1]
				end
				index[data.property] = data.args[1]
			end
		end
	end)
	
	local lastchange = tick()
	network.TextBoxChanged.listen(function(data: { args: {any}, event: string }, player: Player?)
		local textBox = proxy(data.args[1])
		if textBox then
			lastchange = tick()
			local savedchange = lastchange
			
			task.spawn(function()
				repeat
					task.wait()
					if(lastchange ~= savedchange)then return end
				until tick() - lastchange >= 1/9
				
				textBox.Text = data.args[2]
				textBox[data.event]:Fire(data.args[3], data.args[4])
			end)
		end
	end)

	network.MouseProperty.listen(function(data: { args: {[string]: any} }, player: Player?)
		for property, value in data.args do
			for mouse, enabled in mice do
				if enabled then
					if property == "Hit" then
						mouse.hit = proxy(value)
					elseif property == "Target" then
						mouse.target = proxy(value)
					end
					mouse[property] = proxy(value)
				end
			end
		end
	end)

	network.MouseEvent.listen(function(data: { event: string, args: {any} }, player: Player?)

		for index, value in mice do
			if value then
				index[data.event]:Fire( proxy(data.args[1]) )
				if data.event == "KeyDown" then
					index["keyDown"]:Fire( proxy(data.args[1]) )
				end
				index.Idle:Fire()
			end
		end
	end)

	converter:FindFirstChildOfClass("Script").Enabled = true
	
	return sourceEnv or getfunctionenvironment()

end