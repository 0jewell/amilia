local vide = require('../../amilia/roblox_packages/vide')
local amilia = require('../../amilia/src')

local source = vide.source

local function story(target)
    return vide.mount(function()
        local position = source(UDim2.fromOffset(280, 120))

        return amilia.background {
            Size = UDim2.fromScale(1, 1),

            amilia.draggable_window {
                title = 'Draggable Window',
                position = position,
                flat = true,

                amilia.text {
                    Text = 'Drag me by the top bar.'
                },

                amilia.button {
                    text = 'I still work'
                },

                list = {
                    Padding = UDim.new(0, 10)
                }
            },
        }
    end, target)
end

return story