local vide = require('../../roblox_packages/vide')
local create = vide.create

type grid = {
    CellSize: UDim2?,
    CellPadding: UDim2?,

    HorizontalAlignment: Enum.HorizontalAlignment?,
    VerticalAlignment: Enum.VerticalAlignment?
}

local function grid(props: grid)
    return create 'UIGridLayout' {
        props
    }
end

return grid