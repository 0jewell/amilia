local vide = require('../../roblox_packages/vide')
local create, indexes, changed = vide.create, vide.indexes, vide.changed
local source, derive, spring = vide.source, vide.derive, vide.spring
type source<T> = vide.source<T>

local anchor_point = require('./anchor_point')
local background = require('./background')
local container = require('./container')
local image = require('./image')
local list = require('./list')
local stroke = require('./stroke')

local theme = require('../modules/theme')

type used<T> = T | () -> T
type layout = { [string | number]: any }

type item = {
    icon: string,
    activated: (() -> ())?,
}

type navbar = {
    items: { item },
    selected: source<number>?,
    activated: ((number) -> ())?,
    layout: layout?,
}

local ITEM_WIDTH = 24
local ITEM_GAP = 18

local function blend(a: Color3, b: Color3, t: number): Color3
    return Color3.new(
        a.R + (b.R - a.R) * t,
        a.G + (b.G - a.G) * t,
        a.B + (b.B - a.B) * t
    )
end

local function navbar(props: navbar)
    local selected: source<number> = props.selected or source(1)
    local items = source(props.items)

    local selected_color = theme.color(theme.tokens.button_text)
    local idle_color = theme.color(theme.tokens.stroke_primary)

    return background {
        Name = 'Navbar',
        flat = true,
        color = theme.color(theme.tokens.topbar_background),

        layout = {
            Size = UDim2.new(1, 0, 0, 36),
            BackgroundTransparency = 0.55,

            props.layout
        },

        container {
            list {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, ITEM_GAP),
            },

            indexes(items, function(item, index)
                local gui_state = source(Enum.GuiState.Idle)

                local icon_color = spring(function()
                    local current_selected = selected() == index
                    local selected_value = selected_color()
                    local idle_value = idle_color()
                    local base = if current_selected then selected_value else idle_value

                    if gui_state() == Enum.GuiState.Press then
                        return blend(base, Color3.new(), 0.4)
                    end

                    if gui_state() == Enum.GuiState.Hover then
                        return blend(base, Color3.new(), 0.3)
                    end

                    if current_selected then
                        return selected_value
                    end

                    return idle_value
                end, 0.14, 0.9)
                local icon_size = spring(function()
                    if gui_state() == Enum.GuiState.Press then
                        return UDim2.fromOffset(24, 24)
                    end

                    if gui_state() == Enum.GuiState.Hover then
                        return UDim2.fromOffset(23, 23)
                    end

                    return UDim2.fromOffset(20, 20)
                end, 0.14, 0.9)

                return create 'TextButton' {
                    Name = `NavItem{index}`,
                    Size = UDim2.fromOffset(ITEM_WIDTH, 24),

                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Text = '',

                    changed('GuiState', gui_state),

                    Activated = function()
                        selected(index)

                        if props.activated then
                            props.activated(index)
                        end

                        local current = item()

                        if current.activated then
                            current.activated()
                        end
                    end,

                    background {
                        Name = 'SelectedBackground',
                        flat = true,
                        color = theme.color(theme.tokens.button_background_hover),

                        layout = {
                            Size = UDim2.fromOffset(28, 28),
                            BackgroundTransparency = function()
                                if selected() == index then
                                    return 0.35
                                end

                                return 1
                            end,

                            anchor_point(0.5, 0.5)
                        },

                        stroke {
                            Color = theme.color(theme.tokens.button_text),
                            Thickness = 1,
                            Transparency = 0.4,

                            Enabled = function()
                                return selected() == index
                            end
                        }
                    },

                    image {
                        Image = derive(function()
                            return item().icon
                        end),

                        ImageColor3 = icon_color,

                        ScaleType = Enum.ScaleType.Fit,
                        Size = icon_size,

                        anchor_point(0.5, 0.5)
                    }
                }
            end)
        }
    }
end

return navbar
