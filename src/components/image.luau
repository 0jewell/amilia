local vide = require('../../roblox_packages/vide')
local create = vide.create

type used<T> = T | () -> T

type image = {
    Image: used<string>,
    ImageColor3: used<Color3>?,
    ImageTransparency: used<number>?,
    ScaleType: Enum.ScaleType?
}

local function image(props: image)
	return create 'ImageLabel' {
		Name = 'Image',
		Size = UDim2.fromOffset(64, 64),
		BackgroundTransparency = 1,

		props
	}
end

return image