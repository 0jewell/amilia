local vide = require('../../roblox_packages/vide')
local create, changed = vide.create, vide.changed
local source, spring = vide.source, vide.spring
local derive, read = vide.derive, vide.read

local background = require('./background')
local stroke = require('./stroke')

local theme = require('../modules/theme')

type used<T> = T | () -> T
type source<T> = (() -> T) & ((T) -> T)
type layout = { [string | number]: any }

type textbox = {
    text: source<string>?,
    placeholder: used<string>?,
    clear_text_on_focus: boolean?,
    multi_line: boolean?,
    layout: layout?,
}

local function textbox(props: textbox)
    local gui_state = source(Enum.GuiState.Idle)
    local focused = source(false)

    local value = props.text or source('')
    local multi_line = props.multi_line == true

    local focused_stroke_color = theme.color(theme.tokens.textbox_stroke_focused)
    local hovered_stroke_color = theme.color(theme.tokens.textbox_stroke_hover)
    local unfocused_stroke_color = theme.color(theme.tokens.stroke_primary)
    local background_color = theme.color(theme.tokens.button_background_default)

    local stroke_color = spring(derive(function()
        if focused() then
            return read(focused_stroke_color)
        end

        if gui_state() == Enum.GuiState.Hover then
            return read(hovered_stroke_color)
        end

        return read(unfocused_stroke_color)
    end), 0.12)

    return create 'TextBox' {
        Size = UDim2.new(1, -32, 0, 30),

        BackgroundTransparency = 1,

        ClearTextOnFocus = props.clear_text_on_focus,
        MultiLine = multi_line,

        Font = Enum.Font.SourceSans,
        Text = value,
        TextColor3 = theme.color(theme.tokens.text_primary),
        TextSize = 16,
        TextWrapped = multi_line,
        TextXAlignment = Enum.TextXAlignment.Left,

        TextYAlignment = if multi_line
            then Enum.TextYAlignment.Top
            else Enum.TextYAlignment.Center,

        PlaceholderText = props.placeholder or '',
        PlaceholderColor3 = theme.color(theme.tokens.button_border),

        props.layout,

        Focused = function()
            focused(true)
        end,

        FocusLost = function()
            focused(false)
        end,

        changed('GuiState', gui_state),
        changed('Text', value),

        background {
            flat = true,
            color = background_color,

            layout = {
                Size = UDim2.new(1, 16, 1, 0),
                Position = UDim2.fromOffset(-8, 0),

                BackgroundTransparency = 0.55,
                ZIndex = 0,
            },

            stroke {
                Color = stroke_color,
            },
        },
    }
end

return textbox