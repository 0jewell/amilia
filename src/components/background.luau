local vide = require('../../roblox_packages/vide')
local create = vide.create

local tiled_squares = require('./tiled_squares')
local theme = require('../modules/theme')

type used<T> = T | () -> T
type layout = { [string | number]: any }

type background = {
    flat: boolean?,
    color: used<Color3>?,
    layout: layout?,
}

local function background(props: background)
    return create 'Frame' {
        Name = 'Background',
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = props.color or theme.color(theme.tokens.window_background),
        BackgroundTransparency = 0.5,
        ClipsDescendants = not props.flat,

        not props.flat and tiled_squares(),

        props.layout,
        unpack(props)
    }
end

return background
