local vide = require('../../amilia/roblox_packages/vide')
local amilia = require('../../amilia/src')
local icons = require('../../amilia/src/modules/icons')

local derive, source = vide.derive, vide.source

local function story(target)
	return vide.mount(function()
        local username = source('')

        local fps = derive(function()
            local delta = amilia.delta()
            local value = math.round(1 / math.max(delta, 1 / 240))

            return `FPS: {value}`
        end)

        local change_theme_text = derive(function()
            local current = amilia.theme.current()

            if current.name == 'dark' then
                return 'Change to light'
            end

            return 'Change to dark'
        end)

		return amilia.background {
			Size = UDim2.fromScale(1, 1),

            amilia.container {
                Size = UDim2.fromOffset(220, 380),

                amilia.anchor_point(0.85, 0.5),

                amilia.list {
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                },

                amilia.window {
                    Size = UDim2.fromOffset(150, 50),
                    flat = true,

                    LayoutOrder = 1,

                    amilia.text {
                        Text = fps,

                        Position = UDim2.fromOffset(8, 0),
                        Size = UDim2.new(1, -16, 1, 0),
                        AutomaticSize = Enum.AutomaticSize.None,
                        TextWrapped = false,

                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                    },
                },

                amilia.window {
                    flat = true,
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(200, 350),

                    amilia.topbar {
                        title = "Settings",

                        amilia.icon_button {
                            icon = icons.settings
                        },

                        amilia.icon_button {
                            icon = icons.x
                        }
                    },

                    amilia.button {
                        text = "I'm a button",
                    },

                    amilia.icon_text_button {
                        icon = icons.settings,
                        text = 'Icon text button',
                    },

                    amilia.button {
                        text = change_theme_text,

                        activated = function()
                            local current = amilia.theme.get()

                            if current.name == 'dark' then
                                amilia.theme.set(amilia.theme.themes.light)
                            else
                                amilia.theme.set(amilia.theme.themes.dark)
                            end
                        end,
                    },

                    amilia.checkbox {
                        text = 'Enable blur',
                    },

                    amilia.slider {
                        step = 0.1,
                    },

                    amilia.textbox {
                        text = username,
                        placeholder = 'Username',
                    },

                    amilia.divider {},

                    amilia.text {
                        Text = 'oi meu nome é julia tenho 23 anos e eu adoro comer melão'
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
