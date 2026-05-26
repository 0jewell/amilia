local vide = require('../../amilia/roblox_packages/vide')
local amilia = require('../../amilia/src')

local source = vide.source

local function story(target)
    return vide.mount(function()
        local position = source(UDim2.fromScale(0.5, 0.5))
        local selected_quality = source(1)

        return amilia.background {
            Size = UDim2.fromScale(1, 1),

            amilia.draggable_window {
                title = 'Controls',
                position = position,
                flat = true,

                layout = {
                    Size = UDim2.fromOffset(280, 330),
                    amilia.anchor_point(0.5, 0.5),
                },

                amilia.scroll_frame {
                    layout = {
                        Size = UDim2.new(1, -18, 1, -12),
                        Position = UDim2.fromOffset(9, 6),
                    },

                    amilia.list {
                        Padding = UDim.new(0, 10),
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    },

                    amilia.text {
                        Text = 'Dropdown',
                        Size = UDim2.new(1, -16, 0, 18),
                        AutomaticSize = Enum.AutomaticSize.None,
                        TextWrapped = false,
                    },

                    amilia.dropdown {
                        selected = selected_quality,
                        items = {
                            { text = 'Low quality', tooltip = 'Fastest preset' },
                            { text = 'Medium quality', tooltip = 'Balanced preset' },
                            { text = 'High quality', tooltip = 'Sharpest preset' },
                        },
                    },

                    amilia.tooltip {
                        text = 'Hover tooltip',

                        layout = {
                            Size = UDim2.fromOffset(120, 32),
                        },

                        amilia.button {
                            text = 'Hover me',

                            layout = {
                                Size = UDim2.fromOffset(120, 32),
                            },
                        },
                    },

                    amilia.divider {
                        Size = UDim2.new(1, -16, 0, 1),
                    },

                    amilia.text {
                        Text = 'Scroll frame content',
                        Size = UDim2.new(1, -16, 0, 18),
                        AutomaticSize = Enum.AutomaticSize.None,
                        TextWrapped = false,
                    },

                    amilia.button {
                        text = 'First action',
                    },

                    amilia.button {
                        text = 'Second action',
                    },

                    amilia.button {
                        text = 'Third action',
                    },

                    amilia.button {
                        text = 'Fourth action',
                    },
                },
            },
        }
    end, target)
end

return story
