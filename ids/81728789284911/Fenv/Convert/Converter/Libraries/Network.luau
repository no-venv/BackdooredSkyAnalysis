local self = script
local ByteNet = require(self.Parent.ByteNet)

return ByteNet.defineNamespace("Network", function()
	return {
		RegisterInstance = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				value = ByteNet.unknown
			})
		}),

		FireServer = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				key = ByteNet.string,
				value = ByteNet.unknown,
				args = ByteNet.unknown
			})
		});

		CaptureFocus = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				key = ByteNet.string,
				value = ByteNet.unknown
			})
		});

		ReleaseFocus = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				key = ByteNet.string,
				value = ByteNet.unknown,
				submitted = ByteNet.bool
			})
		});

		CameraOffset = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				key = ByteNet.string,
				value = ByteNet.unknown,
				offset = ByteNet.vec3
			})
		});

		SetCore = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				key = ByteNet.string,
				parameterName = ByteNet.string,
				value = ByteNet.unknown
			})
		});

		SetCoreGuiEnabled = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				key = ByteNet.string,
				coreGuiType = ByteNet.unknown,
				enabled = ByteNet.bool
			})
		});

		Log = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				key = ByteNet.string,
				args = ByteNet.unknown
			})
		});

		-----------------------------------

		InputBegan = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				input = ByteNet.unknown,
				event = ByteNet.bool
			})
		});

		InputChanged = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				input = ByteNet.unknown,
				event = ByteNet.bool
			})
		});

		InputEnded = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				input = ByteNet.unknown,
				event = ByteNet.bool
			})
		});

		TextBoxFocused = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				textBox = ByteNet.inst,
			})
		});

		TextBoxFocusReleased = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				textBox = ByteNet.inst,
			})
		});

		HopperBinChanged = ByteNet.definePacket({
			reliabilityType = "unreliable",
			value = ByteNet.struct({
				event = ByteNet.string,
				args = ByteNet.unknown
			})
		});

		SoundChanged = ByteNet.definePacket({
			reliabilityType = "unreliable",
			value = ByteNet.struct({
				sound = ByteNet.inst,
				playbackloudness = ByteNet.float64
			})
		});

		TextBoxChanged = ByteNet.definePacket({
			reliabilityType = "reliable",
			value = ByteNet.struct({
				event = ByteNet.string,
				args = ByteNet.unknown
			})
		});

		MouseEvent = ByteNet.definePacket({
			reliabilityType = "unreliable",
			value = ByteNet.struct({
				event = ByteNet.string,
				args = ByteNet.unknown
			})
		});

		MouseProperty = ByteNet.definePacket({
			reliabilityType = "unreliable",
			value = ByteNet.struct({
				args = ByteNet.map(ByteNet.string, ByteNet.unknown)
			})
		});
		
		CameraProperty = ByteNet.definePacket({
			reliabilityType = "unreliable",
			value = ByteNet.struct({
				property = ByteNet.string,
				args = ByteNet.unknown
			})
		});
	}
end)