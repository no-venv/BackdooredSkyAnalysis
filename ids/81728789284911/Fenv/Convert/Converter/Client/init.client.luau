local players = game:GetService("Players")
local guiService = game:GetService("GuiService")
local starterGui = game:GetService("StarterGui")
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")

local camera = workspace.CurrentCamera
local localPlayer = players.LocalPlayer
local mouse = localPlayer:GetMouse()

local converter = script.Parent
local libraries = converter:FindFirstChild("Libraries")

local network = require(libraries:WaitForChild("Network"))
local signal = require(libraries:WaitForChild("Signal"))

local keyboardEnabled = userInputService.KeyboardEnabled
local mouseEnabled = userInputService.MouseEnabled
local currentCamera = false
local currentMouse = false

local dragify = function(guiObject, dragSpeed)
	local dragToggle = nil;
	local dragSpeed = dragSpeed or 0.3;
	local dragInput = nil;
	local dragStart = nil;
	local dragPos = nil;
	local startPos;

	local function updateInput(input)
		local Delta = input.Position - dragStart
		local Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + Delta.X, startPos.Y.Scale, startPos.Y.Offset + Delta.Y)
		tweenService:Create(guiObject, TweenInfo.new(dragSpeed), {Position = Position}):Play()
	end

	local function MainInputBegan(input)
		if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and userInputService:GetFocusedTextBox() == nil then
			dragToggle = true
			dragStart = input.Position
			startPos = guiObject.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragToggle = false
				end
			end)
		end
	end

	local function MainInputChanged(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end

	local function UserInputServiceChanged(input)
		if input == dragInput and dragToggle then
			updateInput(input)
		end
	end

	local Connection1 = guiObject.InputBegan:Connect(MainInputBegan)
	local Connection2 = guiObject.InputChanged:Connect(MainInputChanged)
	local Connection3 = userInputService.InputChanged:Connect(UserInputServiceChanged)
end

local get: <object, property, value>(object, property) -> value
xpcall(function(...)
	return game[""]
end, function()
	get = debug.info(2, "f")
end)

local set: <object, property, value>(object, property, value) -> ()
xpcall(function()
	game[""] = nil
end, function()
	set = debug.info(2, "f")
end)

network.RegisterInstance.listen(function(data: { value: Instance | string }, player: Player?) 
	if typeof(data.value) == "string" then
		if data.value == "CurrentCamera" then
			if not currentCamera then
				currentCamera = true
				camera.Changed:Connect(function(property: string) 
					network.CameraProperty.send({property = property, args = {camera[property]}})
				end)
				for index, value in {"CFrame", "CameraSubject", "CameraType", "DiagonalFieldOfView", "FieldOfView", "FieldOfViewMode", "Focus", "HeadLocked", "HeadScale", "MaxAxisFieldOfView", "NearPlaneZ", "VRTiltAndRollEnabled", "ViewportSize"} do
					network.CameraProperty.send({property = value, args = {camera[value]}})
				end
			end
		elseif data.value == "CurrentMouse" then
			if not currentMouse then
				currentMouse = true

				if not mouseEnabled or not keyboardEnabled then
					local inputs = script:WaitForChild("Inputs")
					inputs.Enabled = true
					if not mouseEnabled then
						local buttons: {[string]: TextButton} = {}
						for index, value in inputs.Mouse.Holder.Background:GetDescendants() do
							if value:IsA("TextButton") then
								local Effect = script.Material_Button_LUA:Clone()
								Effect.Parent = value
								Effect.Enabled = true
								if value.Name == "left" then
									buttons.Button1 = value
								elseif value.Name == "middle" then
									buttons.Button3 = value
								elseif value.Name == "right" then
									buttons.Button2 = value
								end
							end
						end
						for index: string, value: TextButton in buttons do
							value.MouseButton1Down:Connect(function(x: number, y: number) 
								network.MouseEvent.send({event = `{index}Down`, args = {nil}})
							end)
							value.MouseButton1Up:Connect(function(x: number, y: number) 
								network.MouseEvent.send({event = `{index}Up`, args = {nil}})
							end)
						end
						inputs.Mouse.Visible = true
						dragify(inputs.Mouse, 0.5)
					end
					if not keyboardEnabled then
						local keys: {[string]: TextButton} = {}
						for index, value in inputs.Keyboard.Holder.Background:GetDescendants() do
							if value:IsA("TextButton") then
								local Effect = script.Material_Button_LUA:Clone()
								Effect.Parent = value
								Effect.Enabled = true
								if value.Name == "f1" then
									keys[string.char(26)] = value
								elseif value.Name == "f2" then
									keys[string.char(27)] = value
								elseif value.Name == "f3" then
									keys[string.char(28)] = value
								elseif value.Name == "f4" then
									keys[string.char(29)] = value
								elseif value.Name == "f5" then
									keys[string.char(30)] = value
								elseif value.Name == "f6" then
									keys[string.char(31)] = value
								elseif value.Name == "f7" then
									keys[string.char(32)] = value
								elseif value.Name == "f8" then
									keys[string.char(33)] = value
								elseif value.Name == "f9" then
									keys[string.char(34)] = value
								elseif value.Name == "f10" then
									keys[string.char(35)] = value
								elseif value.Name == "f11" then
									keys[string.char(36)] = value
								elseif value.Name == "f12" then
									keys[string.char(37)] = value
								elseif value.Name == "lock" then

								else
									keys[value.Name] = value
								end
							end
						end
						for index: string, value: TextButton in keys do
							value.MouseButton1Down:Connect(function(x: number, y: number) 
								network.MouseEvent.send({event = 'KeyDown', args = {index}})
							end)
							value.MouseButton1Up:Connect(function(x: number, y: number) 
								network.MouseEvent.send({event = 'KeyUp', args = {index}})
							end)
						end
						inputs.Keyboard.Visible = true
						dragify(inputs.Keyboard, 0.5)
					end
				end

				mouse.KeyDown:Connect(function(key: string)
					network.MouseEvent.send({event = 'KeyDown', args = {key}})
				end)

				mouse.KeyUp:Connect(function(key: string)
					network.MouseEvent.send({event = 'KeyUp', args = {key}}) 
				end)

				mouse.Button1Down:Connect(function()
					network.MouseEvent.send({event = 'Button1Down', args = {nil}})
				end)

				mouse.Button1Up:Connect(function()
					network.MouseEvent.send({event = 'Button1Up', args = {nil}})
				end)

				mouse.Button2Down:Connect(function()
					network.MouseEvent.send({event = 'Button2Down', args = {nil}})
				end)

				mouse.Button2Up:Connect(function()
					network.MouseEvent.send({event = 'Button2Up', args = {nil}})
				end)

				mouse.WheelForward:Connect(function()
					network.MouseEvent.send({event = 'WheelForward', args = {nil}})
				end)

				mouse.WheelBackward:Connect(function()
					network.MouseEvent.send({event = 'WheelBackward', args = {nil}})
				end)

				mouse.Move:Connect(function() 
					network.MouseEvent.send({event = 'Move', args = {nil}})
				end)

				mouse.Idle:Connect(function() 
					--network.MouseEvent.send({event = 'Idle', args = {nil}})
				end)
				
				local prevMouse = {}
				prevMouse.Hit = get(mouse,"Hit");
				prevMouse.Icon = get(mouse,"Icon");
				prevMouse.Origin = get(mouse,"Origin");
				prevMouse.Target = get(mouse,"Target");
				prevMouse.TargetFilter = get(mouse,"TargetFilter");
				prevMouse.TargetSurface = get(mouse,"TargetSurface");
				prevMouse.UnitRay = get(mouse,"UnitRay");
				prevMouse.ViewSizeX = get(mouse,"ViewSizeX");
				prevMouse.ViewSizeY = get(mouse,"ViewSizeY");
				prevMouse.X = get(mouse,"X");
				prevMouse.Y = get(mouse,"Y");
				
				local data = {}
				for index, value in prevMouse do
					if value ~= get(mouse, index) then
						prevMouse[index] = mouse[index]
						data[index] = mouse[index]
					end
				end
				network.MouseProperty.send({args = data})

				task.spawn(function()
					while true do
						data = {}
						for index, value in prevMouse do
							if value ~= get(mouse, index) then
								prevMouse[index] = mouse[index]
								data[index] = mouse[index]
							end
						end
						network.MouseProperty.send({args = data})
						task.wait(1/30)
					end
				end)
			end
		end
	elseif typeof(data.value) == "Instance" then
		if data.value:IsA("HopperBin") then
			data.value.Deselected:Connect(function() 
				network.HopperBinChanged.send({event = 'Deselected', args = {data.value}})
			end)
		elseif data.value:IsA("Sound") then
			if data.value.IsPlaying then
				runService.Heartbeat:Once(function(...: any) 
					while data.value and data.value.IsPlaying and data.value.TimePosition < data.value.TimeLength do
						network.SoundChanged.send({sound = data.value, playbackloudness = data.value.PlaybackLoudness})
						task.wait()
					end
				end)
			end
			data.value:GetPropertyChangedSignal("Playing"):Connect(function(...: any)
				while data.value and data.value.IsPlaying and data.value.TimePosition < data.value.TimeLength do
					network.SoundChanged.send({sound = data.value, playbackloudness = data.value.PlaybackLoudness})
					task.wait()
				end
			end)
		elseif data.value:IsA("TextBox") then
			data.value.FocusLost:Connect(function(enterPressed: boolean, inputThatCausedFocusLoss: InputObject) 
				network.TextBoxChanged.send({event = 'FocusLost', args = {data.value, data.value.Text, enterPressed, inputThatCausedFocusLoss}})
			end)
			data.value.Focused:Connect(function() 
				network.TextBoxChanged.send({event = 'Focused', args = {data.value, data.value.Text}})
			end)
			runService.Heartbeat:Once(function(deltaTime: number) 
				network.TextBoxChanged.send({event = 'Changed', args = {data.value, data.value.Text, "Text"}})
			end)
			data.value:GetPropertyChangedSignal("Text"):Connect(function(...: any) 
				network.TextBoxChanged.send({event = 'Changed', args = {data.value, data.value.Text, "Text"}})
			end)
		end
	end
end)

userInputService.InputChanged:Connect(function(input: InputObject, gameProcessedEvent: boolean)
	local fakeIo = {KeyCode=input.KeyCode,UserInputType=input.UserInputType,Delta=input.Delta,Position=input.Position,UserInputState=input.UserInputState}
	--network.InputChanged.send({input = fakeIo, event = gameProcessedEvent})
end)

userInputService.InputBegan:Connect(function(input: InputObject, gameProcessedEvent: boolean)
	local fakeIo = {KeyCode=input.KeyCode,UserInputType=input.UserInputType,Delta=input.Delta,Position=input.Position,UserInputState=input.UserInputState}
	network.InputBegan.send({input = fakeIo, event = gameProcessedEvent})
end)

userInputService.InputEnded:Connect(function(input: InputObject, gameProcessedEvent: boolean)
	local fakeIo = {KeyCode=input.KeyCode,UserInputType=input.UserInputType,Delta=input.Delta,Position=input.Position,UserInputState=input.UserInputState}
	network.InputEnded.send({input = fakeIo, event = gameProcessedEvent})
end)

userInputService.TextBoxFocused:Connect(function(textboxFocused: TextBox) 
	network.TextBoxFocused.send({textBox = textboxFocused})
end)

userInputService.TextBoxFocusReleased:Connect(function(textboxReleased: TextBox) 
	network.TextBoxFocusReleased.send({textBox = textboxReleased})
end)

network.FireServer.listen(function(data: { args: {unknown}, key: string, value: RemoteEvent }, player: Player?) 
	data.value:FireServer(table.unpack(data.args))
end)

network.CaptureFocus.listen(function(data: { key: string, value: TextBox }, player: Player?) 
	data.value:CaptureFocus()
end)

network.ReleaseFocus.listen(function(data: { key: string, value: TextBox, submitted: boolean? }, player: Player?) 
	data.value:ReleaseFocus(data.submitted)
end)

network.SetCoreGuiEnabled.listen(function(data: { coreGuiType: Enum.CoreGuiType, enabled: boolean, key: string }, player: Player?) 
	starterGui:SetCoreGuiEnabled(data.coreGuiType, data.enabled)
end)

network.CameraOffset.listen(function(data: { key: string, offset: Vector3, value: Humanoid }, player: Player?) 
	data.value.CameraOffset = data.offset
end)

network.SetCore.listen(function(data: { key: string, parameterName: string, value: unknown }, player: Player?) 
	starterGui:SetCore(data.parameterName, data.value)
end)

network.Log.listen(function(data: { args: {unknown}, key: string }, player: Player?) 
	if data.key == "print" then
		task.spawn(print, table.unpack(data.args))
	elseif data.key == "warn" then
		task.spawn(warn, table.unpack(data.args))
	elseif data.key == "error" then
		task.spawn(error, table.unpack(data.args))
	end
end)

network.TextBoxChanged.listen(function(data: { event: string, args: {any} }, player: Player?)
	if data.event == "Changed" then
		data.args[1][data.args[2]] = data.args[3]
	end
end)