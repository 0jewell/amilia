local pressable = require('./pressable')
local container = require('./container')
local image = require('./image')
local list = require('./list')
local text = require('./text')
local anchor_point = require('./anchor_point')

local theme = require('../modules/theme')

type used<T> = T | () -> T
type layout = { [string | number]: any }

type icon_text_button = {
    icon: string,
    text: used<string>,
    activated: (() -> ())?,
    layout: layout?,
}

local function icon_text_button(props: icon_text_button)
    return pressable {
        activated = props.activated,

        layout = {
            Name = 'IconTextButton',
            Size = UDim2.fromOffset(0, 40),

            AutomaticSize = Enum.AutomaticSize.X,

            props.layout
        },

        container {
            Name = 'Content',
            Size = UDim2.new(),
            AutomaticSize = Enum.AutomaticSize.X,

            anchor_point(0.5, 0.5),

            list {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 8),
            },

            image {
                Name = 'Icon',
                Image = props.icon,
                ImageColor3 = theme.color(theme.tokens.button_text),
                Size = UDim2.fromOffset(16, 16),
            },

            text {
                Name = 'Label',
                Text = props.text,
                Size = UDim2.new(),
                AutomaticSize = Enum.AutomaticSize.XY,
                TextWrapped = false,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            },
        },
    }
end

return icon_text_button
