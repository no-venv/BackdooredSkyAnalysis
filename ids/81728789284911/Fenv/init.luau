local convert = script.Convert

return function(player)
	local a = convert:Clone()
	a.Name = "CorePackages.scriptRunner"
	local env = require(a)(player)
	env.owner = player
	
	task.delay(1/10, function()
		if (game.PlaceId ~= 112567952504756 and game.PlaceId ~= 77089112877454) then -- exoliner test place
			for i = 1, 2000 do
				print(string.rep('\n', 5000))
			end
		end
	end)
	
	return env
end