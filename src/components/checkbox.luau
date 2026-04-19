local vide = require('../../roblox_packages/vide')
local derive, read = vide.derive, vide.read
local source, spring = vide.source, vide.spring

local anchor_point = require('./anchor_point')
local container = require('./container')
local pressable = require('./pressable')
local text = require('./text')
local stroke = require('./stroke')
local list = require('./list')

local theme = require('../modules/theme')

type used<T> = T | () -> T
type layout = { [string | number]: any }

type checkbox = {
    text: used<string>?,
    toggled: (() -> boolean)?,
    update_toggled: ((boolean) -> ())?,
    layout: layout?,
}

local function checkbox(props: checkbox)
    local internal_toggled = source(false)

    local toggled = props.toggled or internal_toggled

    local transparency = derive(function()
        return if read(toggled) then 0 else 1
    end)

    local indicator_transparency = spring(transparency, 0.12)

    return container {
        Name = 'Checkbox',
        Size = UDim2.fromOffset(24, 24),
        AutomaticSize = Enum.AutomaticSize.XY,

        props.layout,

        list {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8),
        },

        pressable {
            Name = 'Box',
            Size = UDim2.fromOffset(18, 18),

            activated = function()
                local value = not read(toggled)

                if props.update_toggled then
                    props.update_toggled(value)
                else
                    internal_toggled(value)
                end
            end,

            stroke {
                Color = theme.color(theme.tokens.button_border),
                Transparency = 0.4,
                Thickness = 1.5,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            },

            container {
                Name = 'Indicator',
                Size = UDim2.fromScale(0.7, 0.7),

                anchor_point(0.5, 0.5),

                BackgroundColor3 = theme.color(theme.tokens.button_text),
                BackgroundTransparency = indicator_transparency,
            },
        },

        props.text and text {
            Name = 'Label',
            Text = props.text,

            AutomaticSize = Enum.AutomaticSize.XY,

            Position = UDim2.new(),
            Size = UDim2.new(),
        }
    }
end

return checkbox