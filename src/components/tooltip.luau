local vide = require('../../roblox_packages/vide')
local create, source = vide.create, vide.source
local derive, read = vide.derive, vide.read

local anchor_point = require('./anchor_point')
local background = require('./background')
local stroke = require('./stroke')
local text = require('./text')

type used<T> = T | () -> T
type layout = { [string | number]: any }

type tooltip = {
    text: used<string>,
    visible: used<boolean>?,
    offset: number?,
    layout: layout?,
}

local function tooltip(props: tooltip)
    local hovering = source(false)
    local offset = props.offset or 8

    local visible = derive(function()
        if props.visible ~= nil then
            return read(props.visible)
        end

        return hovering()
    end)

    return create 'Frame' {
        Name = 'Tooltip',

        Size = UDim2.new(),
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundTransparency = 1,

        props.layout,

        MouseEnter = function()
            hovering(true)
        end,

        MouseLeave = function()
            hovering(false)
        end,

        unpack(props),

        background {
            Name = 'Bubble',
            flat = true,

            layout = {
                Visible = visible,

                Size = UDim2.new(),
                Position = UDim2.new(0.5, 0, 0, -offset),
                AutomaticSize = Enum.AutomaticSize.XY,

                BackgroundTransparency = 0.15,
                ZIndex = 50,
            },

            anchor_point(0.5, 1),

            stroke {
                Transparency = 0.5,
                Thickness = 1,
            },

            create 'UIPadding' {
                PaddingTop = UDim.new(0, 4),
                PaddingBottom = UDim.new(0, 4),
                PaddingLeft = UDim.new(0, 6),
                PaddingRight = UDim.new(0, 6),
            },

            text {
                Text = props.text,
                Position = UDim2.new(),
                Size = UDim2.new(),
                AutomaticSize = Enum.AutomaticSize.XY,
                ZIndex = 51,
                TextWrapped = false,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
            },
        },
    }
end

return tooltip
