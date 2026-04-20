local pressable = require('./pressable')
local image = require('./image')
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

        image {
            Name = 'Icon',
            Image = props.icon,
            ImageColor3 = theme.color(theme.tokens.button_text),

            Size = UDim2.fromOffset(20, 20),

            anchor_point(0.1, 0.5)
        },

        text {
            Name = 'Label',
            Text = props.text,

            Position = UDim2.fromOffset(24, 0),
            Size = UDim2.new(1, -32, 1, 0),
            AutomaticSize = Enum.AutomaticSize.None,
            TextWrapped = false,

            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        },
    }
end

return icon_text_button