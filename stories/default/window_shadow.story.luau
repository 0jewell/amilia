local vide = require('../../amilia/roblox_packages/vide')
local amilia = require('../../amilia/src')

local function story(target)
	return vide.mount(function()
		return amilia.container {
            Size = UDim2.fromScale(1, 1),

            amilia.container {
                Size = UDim2.fromOffset(260, 220),

                amilia.anchor_point(0.5, 0.5),

                amilia.shadow {
                    ZIndex = 0,
                    ImageTransparency = 0.55,
                },

                amilia.window {
                    Size = UDim2.fromScale(1, 1),
                    flat = true,

                    layout = {
                        ZIndex = 1,
                    },

                    amilia.topbar {
                        title = 'Shadow',
                    },

                    amilia.text {
                        Text = 'Flat window with drop shadow.',
                    },

                    list = {
                        Padding = UDim.new(0, 10)
                    },
                },
            },
		}
	end, target)
end

return story
