local vide = require('../../roblox_packages/vide')
local create = vide.create
local theme = require('../modules/theme')

type used<T> = T | () -> T

type stroke = {
    Color: used<Color3>?,
    Transparency: number?,
    Thickness: number?,
    BorderStrokePosition: Enum.BorderStrokePosition?,
    ApplyStrokeMode: Enum.ApplyStrokeMode?,
    Enabled: used<boolean>?,
}

local function stroke(props: stroke)
    return create 'UIStroke' {
        Color = theme.color(theme.tokens.stroke_primary),
        Transparency = 0.85,

        props
    }
end

return stroke