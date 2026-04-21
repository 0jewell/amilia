local vide = require('../../roblox_packages/vide')
local create, changed = vide.create, vide.changed
local source, derive = vide.source, vide.derive

local anchor_point = require('./anchor_point')
local background = require('./background')
local container = require('./container')
local stroke = require('./stroke')
local text = require('./text')

local theme = require('../modules/theme')

type source<T> = (() -> T) & ((T) -> T)
type layout = { [string | number]: any }

type slider = {
    value: source<number>?,
    step: number?,
    layout: layout?,
}

local function slider(props: slider)
	local dragging = source(false)

	local track_position = source(Vector2.zero)
	local track_size = source(Vector2.zero)

	local value: source<number> = props.value or source(0)
	local step = props.step

    local value_text = derive(function()
        local formatted = string.format('%.2f', value())

        formatted = string.gsub(formatted, '0+$', '')
        formatted = string.gsub(formatted, '%.$', '')

        return formatted
    end)

	local function set_value(next_value: number)
		local new_value = math.clamp(next_value, 0, 1)

		if step then
			new_value = math.round(new_value / step) * step
			new_value = math.clamp(new_value, 0, 1)
		end

		value(new_value)
	end

	local function update(input: InputObject)
		if not dragging() then
			return
		end

		local input_type = input.UserInputType

		local valid = input_type == Enum.UserInputType.MouseMovement
			or input_type == Enum.UserInputType.Touch
			or input_type == Enum.UserInputType.MouseButton1

		if not valid then
			return
		end

		local absolute_position = track_position()
		local absolute_size = track_size()
		local track_left = absolute_position.X
		local track_right = track_left + absolute_size.X

		if track_right <= track_left then
			return
		end

		local percentage = math.map(input.Position.X, track_left, track_right, 0, 1)
		set_value(percentage)
	end

	local function begin(input: InputObject)
		local input_type = input.UserInputType
		local valid = input_type == Enum.UserInputType.MouseButton1 or input_type == Enum.UserInputType.Touch

		if not valid then
			return
		end

		dragging(true)
		update(input)
	end

	local function finish(input: InputObject)
		local input_type = input.UserInputType
		local valid = input_type == Enum.UserInputType.MouseButton1 or input_type == Enum.UserInputType.Touch

		if valid then
			dragging(false)
		end
	end

    return create 'TextButton' {
        Name = 'Slider',
        Size = UDim2.fromOffset(200, 14),

        BackgroundTransparency = 1,
        Text = '',

        props.layout,

        InputBegan = begin,
        InputChanged = update,
        InputEnded = finish,

        container {
            Name = 'Track',
            Size = UDim2.new(0.8, 0, 0, 4),

            anchor_point(0.5, 0.5),

			changed('AbsolutePosition', track_position),
			changed('AbsoluteSize', track_size),

            background {
                flat = true,

                layout = {
                    BackgroundTransparency = 0.55,
                },

                stroke {
                    Transparency = 0.7,
                },
            },

            background {
                Name = 'Fill',
                flat = true,
                color = theme.color(theme.tokens.button_text),

                layout = {
                    Size = function()
                        return UDim2.new(value(), 0, 1, 0)
                    end,

                    BackgroundTransparency = 0.2,
                },
            },

            background {
                Name = 'Thumb',
                flat = true,
                color = theme.color(theme.tokens.button_text),
                anchor_point(0.5, 0.5),

                layout = {
                    Position = function()
                        return UDim2.fromScale(value(), 0.5)
                    end,

                    Size = function()
                        return if dragging()
                            then UDim2.fromOffset(8, 8)
                            else UDim2.fromOffset(10, 10)
                    end,

                    BackgroundTransparency = 0,
                    ZIndex = 2,
                },

                stroke {
                    Color = theme.color(theme.tokens.window_background),
                    Transparency = 0.2,
                    Thickness = 1,
                },

                background {
                    Name = 'ValueTooltip',
                    flat = true,

                    layout = {
                        Visible = dragging,

                        AutomaticSize = Enum.AutomaticSize.XY,

                        BackgroundTransparency = 0.15,
                        ZIndex = 3,
                    },

                    anchor_point(0.5, -4),

                    stroke {
                        Transparency = 0.5,
                        Thickness = 1,
                    },

                    create 'UIPadding' {
                        PaddingTop = UDim.new(0, 4),
                        PaddingBottom = UDim.new(0, 4),
                        PaddingLeft = UDim.new(0, 3),
                        PaddingRight = UDim.new(0, 3),
                    },

                    text {
                        Text = value_text,

                        AutomaticSize = Enum.AutomaticSize.XY,
                        Position = UDim2.new(),
                        Size = UDim2.new(),

                        TextWrapped = false,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                    },
                },
            },
        },
    }
end

return slider