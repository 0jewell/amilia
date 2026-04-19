local image = require('./image')
local theme = require('../modules/theme')

type shadow = {
    Size: UDim2?,
    Position: UDim2?,
    ZIndex: number?,
    ImageTransparency: number?,
}

local function shadow(props: shadow)
    return image {
        Name = 'Shadow',

        Size = props.Size or UDim2.new(1, 6, 1, 6),
        Position = props.Position or UDim2.fromOffset(-3, -3),
        ZIndex = props.ZIndex or 0,

        Image = 'rbxasset://textures/StudioSharedUI/dropShadow.png',
        ImageColor3 = theme.color(theme.tokens.drop_shadow),
        ImageTransparency = props.ImageTransparency or 0.7,

        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(8, 8, 8, 8),
        SliceScale = 0.5,

        props,
    }
end

return shadow