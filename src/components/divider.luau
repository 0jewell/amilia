local vide = require('../../roblox_packages/vide')
local create = vide.create

local theme = require('../modules/theme')

type divider = {
    AnchorPoint: Vector2?,
    Size: UDim2?,
    Position: UDim2?,
    ZIndex: number?,
}

local function divider(props: divider)
    return create 'Frame' {
        Name = 'Divider',

        BackgroundColor3 = theme.color(theme.tokens.divider),
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,

        ZIndex = 1,
        Size = UDim2.new(0.8, 0, 0, 1),
        Position = UDim2.new(),
        AnchorPoint = Vector2.new(),

        props
    }
end

return divider