local vide = require('../../roblox_packages/vide')
local create, action = vide.create, vide.action
local source, read, cleanup = vide.source, vide.read, vide.cleanup

local anchor_point = require('./anchor_point')
local background = require('./background')
local container = require('./container')
local stroke = require('./stroke')

local theme = require('../modules/theme')

type layout = { [string | number]: any }

type slider = {
    value: (() -> number)?,
    update_value: ((number) -> ())?,
    step: number?,
    layout: layout?,
}

local function slider(props: slider)
    local dragging = source(false)
    local internal_value = source(0)

    local value = props.value or internal_value
    local step = props.step

    local function set_value(next_value: number)
        local new_value = math.clamp(next_value, 0, 1)

        if step then
            new_value = math.round(new_value / step) * step
            new_value = math.clamp(new_value, 0, 1)
        end

        if props.update_value then
            props.update_value(new_value)
        else
            internal_value(new_value)
        end
    end

    return create 'TextButton' {
        Name = 'Slider',
        Size = UDim2.fromOffset(200, 14),

        BackgroundTransparency = 1,
        Text = '',

        props.layout,

        action(function(_instance)
            local instance = _instance :: GuiButton

            local function update(input: InputObject)
                if not read(dragging) then
                    return
                end

                local input_type = input.UserInputType

                local valid = input_type == Enum.UserInputType.MouseMovement
                    or input_type == Enum.UserInputType.Touch
                    or input_type == Enum.UserInputType.MouseButton1

                if not valid then
                    return
                end

                local track_width = instance.AbsoluteSize.X * 0.8
                local track_left = instance.AbsolutePosition.X + instance.AbsoluteSize.X * 0.1

                local delta = input.Position.X - track_left
                local percentage = delta / math.max(track_width, 1)
                set_value(percentage)
            end

            local function begin(input: InputObject)
                local input_type = input.UserInputType
                local valid = input_type == Enum.UserInputType.MouseButton1
                    or input_type == Enum.UserInputType.Touch

                if not valid then
                    return
                end

                dragging(true)
                update(input)
            end

            local function finish(input: InputObject)
                local input_type = input.UserInputType
                local valid = input_type == Enum.UserInputType.MouseButton1
                    or input_type == Enum.UserInputType.Touch

                if valid then
                    dragging(false)
                end
            end

            local began = instance.InputBegan:Connect(begin)
            local changed = instance.InputChanged:Connect(update)
            local ended = instance.InputEnded:Connect(finish)

            cleanup(began)
            cleanup(changed)
            cleanup(ended)
        end),

        container {
            Name = 'Track',
            Size = UDim2.new(0.8, 0, 0, 4),

            anchor_point(0.5, 0.5),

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
                        return UDim2.new(read(value), 0, 1, 0)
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
                        return UDim2.fromScale(read(value), 0.5)
                    end,

                    Size = function()
                        return if read(dragging)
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
            },
        },
    }
end

return slider
