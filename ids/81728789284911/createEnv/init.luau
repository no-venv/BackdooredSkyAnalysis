local m, r = script.env, require

return function()
	return r(m:Clone())
end