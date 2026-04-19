local vide = require('../../roblox_packages/vide')
local create = vide.create
local theme = require('../modules/theme')

type used<T> = T | () -> T 

type text = {
    Text: used<string>,
    TextColor3: used<Color3>?,
    Font: Enum.Font?,
    TextSize: number?,
    TextWrapped: boolean?,
    TextXAlignment: Enum.TextXAlignment?,
    TextYAlignment: Enum.TextYAlignment?,
    AutomaticSize: Enum.AutomaticSize?,
    Size: UDim2?,
}

local function text(props: text)
    return create 'TextLabel' {
        Name = 'Text',

        Size = UDim2.new(1, -16, 0, 0),
        Position = UDim2.new(0, 8),

        BackgroundTransparency = 1,

        TextColor3 = theme.color(theme.tokens.text_primary),
        Font = Enum.Font.SourceSans,
        TextSize = 16,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,

        AutomaticSize = Enum.AutomaticSize.Y,

        props
    }
end

return text
