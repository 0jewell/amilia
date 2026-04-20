local vide = require('../../amilia/roblox_packages/vide')
local amilia = require('../../amilia/src')
local icons = require('../../amilia/src/modules/icons')

local source, derive = vide.source, vide.derive

local function story(target)
    return vide.mount(function()
        local selected = source(1)
        local label = derive(function()
            if selected() == 1 then
                return 'Home'
            end

            if selected() == 2 then
                return 'Settings'
            end

            return 'Info'
        end)

        return amilia.background {
            flat = false,
            color = amilia.theme.color(amilia.theme.tokens.window_background),

            layout = {
                Size = UDim2.fromOffset(260, 180),
                amilia.anchor_point(0.5, 0.5)
            },

            amilia.stroke {
                Transparency = 0.9,
                Thickness = 1
            },

            amilia.topbar {
                title = 'Navbar'
            },

            amilia.text {
                Text = label,
                TextXAlignment = Enum.TextXAlignment.Center,

                Size = UDim2.new(1, -16, 0, 0),
                Position = UDim2.fromOffset(8, 56)
            },

            amilia.navbar {
                selected = selected,
                items = {
                    { icon = icons.home },
                    { icon = icons.sliders },
                    { icon = icons.info },
                },

                layout = {
                    Position = UDim2.new(0, 0, 1, -36)
                }
            }
        }
    end, target)
end

return story
