local TweenService: TweenService = game:GetService("TweenService")
local GuiService: GuiService = game:GetService("GuiService")

local TopbarInset: Rect = GuiService.TopbarInset

local Instance = {
	new = Instance.new
}

GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(function()
	TopbarInset = GuiService.TopbarInset
end)

local Button: GuiButton = script.Parent

local Instances = {
	[1] = script:WaitForChild("Ripplename"),
	[2] = script:WaitForChild("Tooltip"),
	[3] = script:WaitForChild("Transparency"),
	[4] = script:WaitForChild("UseParentColor"),
	[5] = script:WaitForChild("animated_Color"),
	[6] = script:WaitForChild("DropShadow3"),
	[7] = script:WaitForChild("RippleContainer"),
	[8] = script:WaitForChild("TooltipFrame"),
	[9] = script:WaitForChild("animated_Rounded"),
	[10] = script:WaitForChild("shadow"),
}

local Clones = {
	[1] = Instances[7]:Clone(),
	[2] = Instances[8]:Clone(),
	[3] = Instances[9]:Clone(),
	[4] = Instances[10]:Clone(),
}

local Booleans = {
	["Clicked"] = false,
	["Entered"] = false
}

local Functions = {}

Clones[2].Parent = Button

function Instance: New(String: string, Table: {[string]: any}): Instance
	local instance = self.new(String)
	for index: string, value: any in Table do
		instance[index] = value
	end
	return instance
end



local ImageLabel: ImageLabel = Instance:New("ImageLabel", {
	Parent = Button,
	ClipsDescendants = true,
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Size = UDim2.new(1, 0, 1, 0),
	Position = UDim2.new(0, 0, 0, 0),
	BackgroundColor3 = Instances[5].Value,
	Name = "TransIn"
})

if Button:IsA("ImageButton") then
	ImageLabel.Image = Button.Image
else
	ImageLabel.Image = ""
end

Instance:New("UIGradient", {
	Parent = ImageLabel,
})

Instance:New("Frame", {
	Parent = Button,
	Size = UDim2.new(1, 0, 1, 0),
	Position = UDim2.new(0, 0, 0, 0),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	Name = "BackFrame"
})

ImageLabel.ImageTransparency = 1
Button.AutoButtonColor = false
Clones[4].Parent = nil
ImageLabel.ZIndex = 3
Button.ZIndex = 2
RippleFrame = Instances[7]:Clone()
RippleFrame.Parent = Button

function Functions. ChangeColor()

	if Instances[4].Value == true then
		if Button:IsA("ImageButton") then
			Instances[9].ImageColor3 = Button.ImageColor3
			ImageLabel.BackgroundColor3 = Button.ImageColor3
			ImageLabel.ImageColor3 = Button.ImageColor3
		else
			Instances[9].ImageColor3 = Button.BackgroundColor3
			ImageLabel.BackgroundColor3 = Button.BackgroundColor3
			ImageLabel.ImageColor3 = Button.BackgroundColor3
		end
	else
		Instances[9].ImageColor3 = Instances[5].Value
		ImageLabel.BackgroundColor3 = Instances[5].Value
		ImageLabel.ImageColor3 = Instances[5].Value
		if Button:IsA("ImageButton") then
			ImageLabel.ScaleType = Button.ScaleType
			if Button.ScaleType == Enum.ScaleType.Slice then
				ImageLabel.SliceCenter = Button.SliceCenter
			elseif Button.ScaleType == Enum.ScaleType.Tile then
				ImageLabel.TileSize = Button.TileSize
			end
		end
	end

end

Functions.ChangeColor()
Instances[5].Changed:Connect(Functions.ChangeColor)

local Debounce: boolean = false
local Clicked: number = 0

function Functions. OnDown(w: number, x: number)

	x -= (TopbarInset.Height - 36)
	if Debounce then
		return
	end
	Debounce = not Debounce
	Clicked += 1;
	if not Booleans.Clicked then
		Booleans.Clicked = not Booleans.Clicked
	end
	Clones[4].Size = UDim2.new(1, 12, 1, 13)
	if Instances[4].Value == true then
		if Button.ClassName == "ImageButton" then
			Instances[9].ImageColor3 = Button.ImageColor3
			ImageLabel.BackgroundColor3 = Button.ImageColor3
		else
			Instances[9].ImageColor3 = Button.BackgroundColor3
			ImageLabel.BackgroundColor3 = Button.BackgroundColor3
		end
	end
	for index: number, value: GuiObject in RippleFrame:GetChildren() do
		Instances[9].Position = UDim2.new(0, w - value.AbsolutePosition.X, 0, x - value.AbsolutePosition.Y - 35)
		Instances[9].Size = UDim2.new(0, 0, 0, 0)
		local AnimatedRounded: ImageLabel = Instances[9]:Clone()
		AnimatedRounded.Parent = value
		AnimatedRounded.Name = Clicked
		AnimatedRounded.ZIndex = 3
		local B: number = 0
		local C: number = 0.6
		if Button.AbsoluteSize.X > Button.AbsoluteSize.Y then
			B = Button.AbsoluteSize.X * 1.5
		elseif Button.AbsoluteSize.X < Button.AbsoluteSize.Y then
			B = Button.AbsoluteSize.Y * 1.5
		elseif Button.AbsoluteSize.X == Button.AbsoluteSize.Y then
			B = Button.AbsoluteSize.X * 1.5
		end
		AnimatedRounded:TweenSizeAndPosition(
			UDim2.fromOffset(B, B), 
			UDim2.fromOffset(Button.AbsoluteSize.X / 2 + Button.AbsolutePosition.X - value.AbsolutePosition.X, Button.AbsoluteSize.Y / 2 + Button.AbsolutePosition.Y - value.AbsolutePosition.Y),
			Enum.EasingDirection.Out, 
			Enum.EasingStyle.Quad, 
			C, 
			true, 
			nil
		)
	end
	
	while Booleans.Clicked do
		task.wait()
	end
	
	for index: number, value: GuiObject in RippleFrame:GetChildren() do
		local D: GuiObject = value:FindFirstChild(Clicked)
		local E = value
		local B = 0
		local C = 0.4
		if Button.AbsoluteSize.X > Button.AbsoluteSize.Y then
			B = Button.AbsoluteSize.X * 1.5
		elseif Button.AbsoluteSize.X < Button.AbsoluteSize.Y then
			B = Button.AbsoluteSize.Y * 1.5
		elseif Button.AbsoluteSize.X == Button.AbsoluteSize.Y then
			B = Button.AbsoluteSize.X * 1.5
		end
		D:TweenSizeAndPosition(
			UDim2.fromOffset(B, B), 
			UDim2.fromOffset(Button.AbsoluteSize.X / 2 + Button.AbsolutePosition.X - E.AbsolutePosition.X, Button.AbsoluteSize.Y / 2 + Button.AbsolutePosition.Y - E.AbsolutePosition.Y),
			Enum.EasingDirection.Out, 
			Enum.EasingStyle.Quad, 
			C, 
			true, 
			nil
		)
		local Tween: Tween = TweenService:Create(D, TweenInfo.new(5/3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {["ImageTransparency"] = 1})
		Tween:Play()
		Tween.Completed:Connect(function(playbackState: Enum.PlaybackState) 
			D:Destroy()
		end)
	end

	Debounce = not Debounce

end

function Functions. OnClick(w: number, x: number)

	Clones[4].Size = UDim2.new(1, 10, 1, 12)
	Booleans.Clicked = false

end

function Functions. OnEnter(w: number, x: number)

	Booleans.Entered = true

	if Instances[3].Value == true then
		TweenService:Create(ImageLabel, TweenInfo.new(1/6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {["ImageTransparency"] = 0.8, ["BackgroundTransparency"] = 0.8}):Play()
	end

	if Instances[2].Value ~= "" then
		if Clones[2]:FindFirstChild("TextLabel") then
			local F = Clones[2]:FindFirstChild("TextLabel")
			F.Text = Instances[2].Value
			Clones[2].Size = UDim2.new(Clones[2].Size.X.Scale, F.TextBounds.X + 4, Clones[2].Size.Y.Scale, Clones[2].Size.Y.Offset)

			TweenService:Create(Clones[2], TweenInfo.new(1/3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {["ImageTransparency"] = 0}):Play()
			TweenService:Create(F, TweenInfo.new(1/3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {["TextTransparency"] = 0}):Play()

			while Booleans.Entered do
				task.wait()
			end

			TweenService:Create(Clones[2], TweenInfo.new(1/3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {["ImageTransparency"] = 1}):Play()
			TweenService:Create(F, TweenInfo.new(1/3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {["TextTransparency"] = 1}):Play()
		end
	end

	Clones[4].Size = UDim2.new(1, 10, 1, 12)
end

function Functions. OnLeave(w: number, x: number)

	Booleans.Entered = false
	Clones[4].Size = UDim2.new(1, 10, 1, 11)
	Booleans.Clicked = false
	TweenService:Create(ImageLabel, TweenInfo.new(1/6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {["ImageTransparency"] = 1, ["BackgroundTransparency"] = 1}):Play()

end

Button.MouseButton1Click:Connect(Functions.OnClick)
Button.MouseButton1Down:Connect(Functions.OnDown)
Button.MouseEnter:Connect(Functions.OnEnter)
Button.MouseLeave:Connect(Functions.OnLeave)