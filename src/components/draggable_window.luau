local userinput = game:GetService('UserInputService')

local vide = require('../../roblox_packages/vide')
local create, action, changed = vide.create, vide.action, vide.changed
local source, cleanup = vide.source, vide.cleanup

local background = require('./background')
local stroke = require('./stroke')
local container = require('./container')
local list = require('./list')
local topbar = require('./topbar')

type used<T> = T | () -> T
type source<T> = (() -> T) & ((T) -> T)
type layout = { [string | number]: any }

type draggable_window = {
    title: used<string>,
    position: source<UDim2>?,
    flat: boolean?,
    color: Color3 | (() -> Color3)?,
    Size: UDim2?,
    height: number?,
    layout: layout?,
    list: layout?,
    topbar: { [string | number]: any }?,
    topbar_list: layout?,
}

local function numeric_count(props): number
    local count = 0

    if props == nil then
        return 0
    end

    for key in props do
        if type(key) == 'number' then
            count += 1
        end
    end

    return count
end

local function draggable_window(props: draggable_window)
    local dragging = source(false)

    local initial_position = if props.layout and props.layout.Position ~= nil
        then props.layout.Position
        else UDim2.fromOffset(120, 120)

    local internal_position = source(initial_position)

    local position: source<UDim2> = props.position or internal_position

    local drag_offset = source(Vector2.zero)
    local absolute_position = source(Vector2.zero)
    local absolute_size = source(Vector2.zero)
    local anchor = source(Vector2.zero)

    local height = props.height or 28
    local action_count = numeric_count(props.topbar)

    local actions_width = action_count > 0
        and action_count * 20 + math.max(action_count - 1, 0) * 4
        or 0

    local size = UDim2.fromOffset(200, 300)

    local function input_position(input: InputObject): Vector2
        local position = input.Position
        return Vector2.new(position.X, position.Y)
    end

    local function update(input: InputObject)
        if not dragging() then
            return
        end

        local input_type = input.UserInputType
        local valid = input_type == Enum.UserInputType.MouseMovement
            or input_type == Enum.UserInputType.Touch

        if not valid then
            return
        end

        local offset = drag_offset()
        local mouse = input_position(input)
        local anchor_position = mouse - offset

        position(UDim2.fromOffset(
            anchor_position.X,
            anchor_position.Y
        ))
    end

    local function begin(input: InputObject)
        local input_type = input.UserInputType

        local valid = input_type == Enum.UserInputType.MouseButton1
            or input_type == Enum.UserInputType.Touch

        if not valid then
            return
        end

        local window_position = absolute_position()
        local window_size = absolute_size()
        local window_anchor = anchor()
        local mouse = input_position(input)

        local anchor_position = Vector2.new(
            window_position.X + window_size.X * window_anchor.X,
            window_position.Y + window_size.Y * window_anchor.Y
        )

        drag_offset(mouse - anchor_position)
        dragging(true)
    end

    local function finish(input: InputObject)
        local input_type = input.UserInputType
        local valid = input_type == Enum.UserInputType.MouseButton1
            or input_type == Enum.UserInputType.Touch

        if valid then
            dragging(false)
        end
    end

    return background {
        Name = 'DraggableWindow',
        flat = props.flat,
        color = props.color,

        changed('AbsolutePosition', absolute_position),
        changed('AbsoluteSize', absolute_size),
        changed('AnchorPoint', anchor),

        stroke {
            Transparency = 0.9,
            Thickness = 1
        },

        layout = {
            Position = position,
            Size = size,

            props.layout
        },

        topbar {
            title = props.title,
            height = height,
            list = props.topbar_list,
            props.topbar,
        },

        create 'TextButton' {
            Name = 'DragHandle',
            Size = UDim2.new(1, -(actions_width + 16), 0, height),

            BackgroundTransparency = 1,
            Text = '',
            ZIndex = 2,

            InputBegan = begin,

            action(function()
                local input_changed = userinput.InputChanged:Connect(update)
                local input_ended = userinput.InputEnded:Connect(finish)

                cleanup(input_changed)
                cleanup(input_ended)
            end),
        },

        container {
            Name = 'Content',
            Size = UDim2.new(1, 0, 1, -height),
            Position = UDim2.fromOffset(0, height),

            list {
                Padding = UDim.new(0, 7),
                HorizontalAlignment = Enum.HorizontalAlignment.Center,

                props.list
            },

            unpack(props)
        }
    }
end

return draggable_window
