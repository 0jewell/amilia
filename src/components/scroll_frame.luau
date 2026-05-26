local vide = require('../../roblox_packages/vide')
local create = vide.create

local theme = require('../modules/theme')

type layout = { [string | number]: any }

type scroll_frame = {
    AutomaticCanvasSize: Enum.AutomaticSize?,
    ScrollingDirection: Enum.ScrollingDirection?,
    ScrollBarThickness: number?,
    CanvasSize: UDim2?,
    layout: layout?,
}

local function scroll_frame(props: scroll_frame)
    return create 'ScrollingFrame' {
        Name = 'ScrollFrame',
        Size = UDim2.fromScale(1, 1),

        BackgroundTransparency = 1,
        BorderSizePixel = 0,

        AutomaticCanvasSize = props.AutomaticCanvasSize or Enum.AutomaticSize.Y,
        CanvasSize = props.CanvasSize or UDim2.new(),
        ScrollingDirection = props.ScrollingDirection or Enum.ScrollingDirection.Y,
        ScrollBarThickness = props.ScrollBarThickness or 4,
        ScrollBarImageColor3 = theme.color(theme.tokens.button_text),
        ScrollBarImageTransparency = 0.45,

        props.layout,
        unpack(props),
    }
end

return scroll_frame