local text = require('./text')
local background = require('./background')
local container = require('./container')
local list = require('./list')

local theme = require('../modules/theme')

type used<T> = T | () -> T
type layout = { [string | number]: any }

type topbar = {
    title: used<string>,
    height: number?,
    list: layout?,

    layout: {
        BackgroundColor3: used<Color3>?,
        BackgroundTransparency: number?
    }?
}

local function topbar(props: topbar)
    return background {
        Name = 'Topbar',
        flat = true,
        color = theme.color(theme.tokens.topbar_background),

        text {
            Name = 'Title',
            Text = props.title,
            Position = UDim2.fromOffset(8, 6),
            Size = UDim2.new(1, -56, 1, -12),
            AutomaticSize = Enum.AutomaticSize.None,
            TextSize = 16,
            TextWrapped = false,
            TextYAlignment = Enum.TextYAlignment.Center
        },

        container {
            Name = 'Actions',
            Size = UDim2.new(0, 40, 1, 0),
            Position = UDim2.new(1, -44, 0, 0),

            list {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 4),

                props.list
            },

            unpack(props)
        },

        layout = {
            Size = UDim2.new(1, 0, 0, props.height or 28),
            BackgroundTransparency = 0.55,

            props.layout
        },
    }
end

return topbar