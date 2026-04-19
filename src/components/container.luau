local vide = require('../../roblox_packages/vide')
local create = vide.create

local function container(props)
    return create 'Frame' {
        Name = 'Container',
        Size = UDim2.fromScale(1, 1),

        BackgroundTransparency = 1,

        props
    }
end

return container