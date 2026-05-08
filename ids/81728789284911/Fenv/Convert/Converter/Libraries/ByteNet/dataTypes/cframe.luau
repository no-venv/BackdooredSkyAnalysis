local bufferWriter = require(script.Parent.Parent.process.bufferWriter)
local types = require(script.Parent.Parent.types)

local f32NoAlloc = bufferWriter.f32NoAlloc
local alloc = bufferWriter.alloc
local toAxisAngle = CFrame.identity.ToAxisAngle
local fromAxisAngle = CFrame.fromAxisAngle
local readf32 = buffer.readf32
local newvec3 = Vector3.new

-- thanks jack :p
local cframe = {
	read = function(b: buffer, cursor: number): (CFrame, number)
		
		local x = readf32(b, cursor)
		local y = readf32(b, cursor + 4)
		local z = readf32(b, cursor + 8)
		local rx = readf32(b, cursor + 12)
		local ry = readf32(b, cursor + 16)
		local rz = readf32(b, cursor + 20)
		local r = readf32(b, cursor + 24)

		-- Re-construct the CFrame from the axis-angle representation
		
		local pos = newvec3(x, y, z)
		local axis = newvec3(rx, ry, rz)
		local angle = r

		return fromAxisAngle(axis, angle) + pos, 28
	end,
	write = function(value: CFrame): ()
		
		local axis, angle = toAxisAngle(value)
		
		-- Convert the CFrame to an axis-angle representation
		
		local x = value.X
		local y = value.Y
		local z = value.Z
		local rx = axis.X
		local ry = axis.Y
		local rz = axis.Z
		local r = angle
		
		-- Math done, write it now
		
		alloc(28)
		f32NoAlloc(x)
		f32NoAlloc(y)
		f32NoAlloc(z)
		f32NoAlloc(rx)
		f32NoAlloc(ry)
		f32NoAlloc(rz)
		f32NoAlloc(r)
	end,
}

return function(): types.dataTypeInterface<CFrame>
	return cframe
end
