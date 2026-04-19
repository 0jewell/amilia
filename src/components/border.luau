local image = require('./image')
local anchor_point = require('./anchor_point')

local assets = require('../modules/assets')

type used<T> = T | () -> T

type border = {
    ImageColor3: used<Color3>?,
    ImageTransparency: number?,
}

local function border(props: border?)
    return image {
        Name = 'Border',
        anchor_point(0.5, 0.5),

        Size = UDim2.new(
            UDim.new(1, 0),
            UDim.new(1, 0)
        ),

        Image = assets.square_border,
        ImageTransparency = 0.5,

        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(10, 10, 98, 97),

        props
    }
end

return border