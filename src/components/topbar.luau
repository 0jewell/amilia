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

local function numeric_count(props): number
    local count = 0

    for key in props do
        if type(key) == 'number' then
            count += 1
        end
    end

    return count
end

local function topbar(props: topbar)
    local action_count = numeric_count(props)
    local actions_width = if action_count > 0 then action_count * 20 + math.max(action_count - 1, 0) * 4 else 0

    return background {
        Name = 'Topbar',
        flat = true,
        color = theme.color(theme.tokens.topbar_background),

        text {
            Name = 'Title',
            Text = props.title,
            Position = UDim2.fromOffset(8, 6),
            Size = UDim2.new(1, -(actions_width + 20), 1, -12),
            AutomaticSize = Enum.AutomaticSize.None,
            TextSize = 16,
            TextWrapped = false,
            TextYAlignment = Enum.TextYAlignment.Center
        },

        container {
            Name = 'Actions',
            Size = UDim2.fromOffset(actions_width, 20),
            Position = UDim2.new(1, -(actions_width + 8), 0.5, -10),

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