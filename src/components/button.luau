local pressable = require('./pressable')
local text = require('./text')
local anchor_point = require('./anchor_point')

type used<T> = T | () -> T
type layout = { [string | number]: any }

type button = {
    text: used<string>,
    activated: (() -> ())?,
    layout: layout?,
}

local function button(props: button)
    return pressable {
        activated = props.activated,

        layout = {
            Name = 'Button',
            Size = UDim2.new(1, -16, 0, 40),
            AutomaticSize = Enum.AutomaticSize.None,

            props.layout
        },

        text {
            Name = 'Label',
            Text = props.text,

            Size = UDim2.fromScale(1, 1),
            AutomaticSize = Enum.AutomaticSize.None,

            anchor_point(0.5, 0.5),

            TextWrapped = false,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        },
    }
end

return button