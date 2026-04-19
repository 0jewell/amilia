local background = require('./background')
local stroke = require('./stroke')
local container = require('./container')
local list = require('./list')

type layout = { [string | number]: any }

type window = {
    Size: UDim2?,
    color: Color3 | (() -> Color3)?,
    flat: boolean?,

    layout: layout?,
    list: layout?
}

local function window(props: window)
    local size = UDim2.fromOffset(200, 300)

    if props.Size ~= nil then
        size = props.Size
    end

    return background {
		Name = 'Window',
        flat = props.flat,
        color = props.color,

        stroke {
            Transparency = 0.9,
            Thickness = 1
        },

        container {
            list {
                Padding = UDim.new(0, 7),
                HorizontalAlignment = Enum.HorizontalAlignment.Center,

                props.list
            },

            unpack(props)
        },

        layout = {
            Size = size,

            props.layout
        }
	}
end 

return window
