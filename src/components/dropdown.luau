local vide = require('../../roblox_packages/vide')
local create, changed, indexes = vide.create, vide.changed, vide.indexes
local source, derive, spring, read = vide.source, vide.derive, vide.spring, vide.read

local background = require('./background')
local stroke = require('./stroke')
local state_color = require('./state_color')
local text = require('./text')
local list = require('./list')
local tooltip = require('./tooltip')

type used<T> = T | () -> T
type source<T> = (() -> T) & ((T) -> T)
type layout = { [string | number]: any }

type item = {
    text: used<string>,
    tooltip: used<string>?,
    activated: (() -> ())?,
}

type dropdown = {
    items: { item },
    selected: source<number>?,
    placeholder: used<string>?,
    activated: ((number, item) -> ())?,
    layout: layout?,
}

local function dropdown(props: dropdown)
    local open = source(false)
    local toggle_gui_state = source(Enum.GuiState.Idle)
    local selected: source<number> = props.selected or source(1)
    local items = source(props.items)
    local toggle_color = spring(state_color(toggle_gui_state), 0.12)

    local selected_text = derive(function()
        local item = items()[selected()]

        if item then
            return read(item.text)
        end

        return if props.placeholder ~= nil
            then read(props.placeholder)
            else 'Select'
    end)

    local menu_height = derive(function()
        return #items() * 30
    end)

    return create 'Frame' {
        Name = 'Dropdown',
        Size = UDim2.new(1, -16, 0, 34),
        BackgroundTransparency = 1,
        ZIndex = 5,

        props.layout,

        create 'TextButton' {
            Name = 'Toggle',
            Size = UDim2.fromScale(1, 1),
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            Text = '',
            ZIndex = 5,

            Activated = function()
                open(not open())
            end,

            changed('GuiState', toggle_gui_state),

            background {
                flat = true,
                color = toggle_color,

                layout = {
                    BackgroundTransparency = 0.55,
                    ZIndex = 5,
                },

                stroke {
                    Transparency = 0.7,
                },

                text {
                    Text = selected_text,
                    Position = UDim2.fromOffset(8, 0),
                    Size = UDim2.new(1, -28, 1, 0),
                    AutomaticSize = Enum.AutomaticSize.None,
                    TextWrapped = false,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                },

                text {
                    Name = 'Indicator',
                    Text = function()
                        return if open() then '^' else 'v'
                    end,
                    Position = UDim2.new(1, -22, 0, 0),
                    Size = UDim2.fromOffset(14, 34),
                    AutomaticSize = Enum.AutomaticSize.None,
                    TextWrapped = false,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                },
            },
        },

        background {
            Name = 'Menu',
            flat = true,

            layout = {
                Visible = open,
                Position = UDim2.fromOffset(0, 38),
                Size = function()
                    return UDim2.new(1, 0, 0, menu_height())
                end,
                BackgroundTransparency = 0.1,
                ZIndex = 8,
            },

            list {
                Padding = UDim.new(0, 0),
                SortOrder = Enum.SortOrder.LayoutOrder,
            },

            stroke {
                Transparency = 0.5,
                Thickness = 1,
            },

            indexes(items, function(item_state, index)
                local gui_state = source(Enum.GuiState.Idle)
                local color = spring(state_color(gui_state), 0.12)
                local hovering = derive(function()
                    return gui_state() == Enum.GuiState.Hover
                end)

                return create 'TextButton' {
                    Name = `Item{index}`,

                    Size = UDim2.new(1, 0, 0, 30),
                    BackgroundTransparency = 1,

                    Text = '',
                    ZIndex = 9,

                    changed('GuiState', gui_state),

                    Activated = function()
                        local item = item_state()

                        selected(index)
                        open(false)

                        if props.activated then
                            props.activated(index, item)
                        end

                        if item.activated then
                            item.activated()
                        end
                    end,

                    background {
                        flat = true,
                        color = color,

                        layout = {
                            BackgroundTransparency = function()
                                return if selected() == index then 0.4 else 0.75
                            end,
                            ZIndex = 9,
                        },
                    },

                    text {
                        Text = derive(function()
                            return read(item_state().text)
                        end),

                        Position = UDim2.fromOffset(8, 0),
                        Size = UDim2.new(1, -16, 1, 0),
                        AutomaticSize = Enum.AutomaticSize.None,

                        TextWrapped = false,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                    },

                    tooltip {
                        text = derive(function()
                            local item = item_state()

                            return if item.tooltip ~= nil
                                then read(item.tooltip)
                                else ''
                        end),

                        visible = derive(function()
                            return item_state().tooltip ~= nil and hovering()
                        end),

                        offset = 6,

                        layout = {
                            Position = UDim2.new(0.5, 0, 0, 0),
                            ZIndex = 50,
                        },
                    },
                }
            end),
        },
    }
end

return dropdown
