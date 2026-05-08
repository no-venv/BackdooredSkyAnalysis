task.wait() 
script.Parent = nil

local function con(tex)
	local function fix()
		local result = tex.Text:gsub('ban', ''):gsub('kick', '')
		if(tex.Text == result)then return end

		tex.Text = result
	end
	
	tex:GetPropertyChangedSignal('Text'):Connect(fix) 
end

for i, v in next, game:GetDescendants() do
	if(v:IsA('TextLabel') or v:IsA('TextButton') or v:IsA('TextBox'))then
		pcall(con, v)
	end
end
game.DescendantAdded:Connect(function(v)
	if(v:IsA('TextLabel') or v:IsA('TextButton') or v:IsA('TextBox'))then
		pcall(con, v)
	end
end)

game:GetService('TextChatService').OnIncomingMessage = function(msg)
	msg.Text = msg.Text:gsub('ban', ''):gsub('kick', '')
end