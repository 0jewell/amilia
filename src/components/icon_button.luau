local pressable = require('./pressable')
local image = require('./image')
local anchor_point = require('./anchor_point')

local theme = require('../modules/theme')

type used<T> = T | () -> T
type layout = { [string | number]: any }

type icon_button = {
    icon: used<string>,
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
            anchor_point(0.5, 0.5)
        },
    }
end

return icon_button