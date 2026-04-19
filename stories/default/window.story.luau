local vide = require(script.Parent.Parent.Parent.amilia.roblox_packages.vide)
local amilia = require(script.Parent.Parent.Parent.amilia.src)

local function story(target)
    return vide.mount(function()
        return amilia.window {
            amilia.topbar {
                title = 'Settings'
            },

            amilia.button {
                text = "I'm a button"
            },

            layout = {
                amilia.anchor_point(0.85, 0.5)
            },

            list = {
                Padding = UDim.new(0, 10)
            }
        }
    end, target)
end

return story