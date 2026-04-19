local vide = require('../../roblox_packages/vide')
local derive, read = vide.derive, vide.read

local theme = require('../modules/theme')

local function state_color(gui_state: () -> Enum.GuiState): () -> Color3
    local default_color = theme.color(theme.tokens.button_background_default)
    local hover_color = theme.color(theme.tokens.button_background_hover)
    local pressed_color = theme.color(theme.tokens.button_background_pressed)

    return derive(function()
        if gui_state() == Enum.GuiState.Press then
            return read(pressed_color)

        elseif gui_state() == Enum.GuiState.Hover then
            return read(hover_color)

        else
            return read(default_color)
        end
    end)
end

return state_color