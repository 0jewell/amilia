local pressable = require('./pressable')
local image = require('./image')

local theme = require('../modules/theme')

type layout = { [string | number]: any }

type icon_button = {
    icon: string,
    activated: (() -> ())?,
    layout: layout?,
}

local function icon_button(props: icon_button)
    return pressable {
        activated = props.activated,

        layout = {
            Name = 'IconButton',
            Size = UDim2.fromOffset(20, 20)
        },

        image {
            Name = 'Icon',
            Image = props.icon,
            ImageColor3 = theme.color(theme.tokens.button_text),

            Size = UDim2.fromOffset(12, 12),
            Position = UDim2.fromOffset(4, 4),
        },
    }
end

return icon_button