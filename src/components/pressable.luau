local vide = require('../../roblox_packages/vide')
local create, changed = vide.create, vide.changed
local source, spring = vide.source, vide.spring

local background = require('./background')
local stroke = require('./stroke')
local state_color = require('./state_color')

type layout = { [string | number]: any }

type pressable = {
    activated: (() -> ())?,
    layout: layout?,
}

local function pressable(props: pressable)
    local gui_state = source(Enum.GuiState.Idle)
    local color = spring(state_color(gui_state), 0.12)

    return create 'TextButton' {
        Name = 'Pressable',
        Size = UDim2.fromOffset(20, 20),

        BackgroundTransparency = 1,
        Text = '',

        props.layout,

        Activated = function()
            local activated = props.activated

            if activated then
                activated()
            end
        end,

        changed('GuiState', gui_state),

        background {
            flat = true,
            color = color,

            layout = {
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 0.55,
            },

            stroke {},

            unpack(props),
        },
    }
end

return pressable