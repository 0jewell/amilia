local pressable = require('./pressable')
local text = require('./text')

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
            Size = UDim2.fromOffset(0, 40),

            AutomaticSize = Enum.AutomaticSize.X,

            props.layout
        },

        text {
            Name = 'Label',
            Text = props.text,

            Position = UDim2.fromOffset(8, 0),
            Size = UDim2.new(1, -16, 1, 0),
            AutomaticSize = Enum.AutomaticSize.None,
            TextWrapped = false,

            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        },
    }
end

return button