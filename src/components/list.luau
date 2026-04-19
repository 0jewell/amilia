local vide = require('../../roblox_packages/vide')
local create = vide.create

type list = {
    FillDirection: Enum.FillDirection?,

    HorizontalAlignment: Enum.HorizontalAlignment?,
    VerticalAlignment: Enum.VerticalAlignment?,

    Padding: UDim?,

    HorizontalFlex: Enum.UIFlexAlignment?,
    VerticalFlex: Enum.UIFlexAlignment?,

    SortOrder: Enum.SortOrder?,
}

local function list(props: list)
    return create 'UIListLayout' {
        props
    }
end

return list