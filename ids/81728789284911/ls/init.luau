local compile = require(script:WaitForChild("yuo"))
local createExecutable = require(script:WaitForChild("fo"))
getfenv().script = nil

return function(source, env)
	local executable
	local name = (env.script and env.script:GetFullName())
	local ran, failureReason = pcall(function()
		local compiledBytecode = compile(source, name)
		executable = createExecutable(compiledBytecode, env)
	end)

	if ran then
		return setfenv(executable, env)
	end
	return nil, failureReason
end