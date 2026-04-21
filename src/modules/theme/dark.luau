local tokens = require('./tokens')

return {
    name = 'dark',

    colors = {
        [tokens.window_background] = Color3.new(),
        [tokens.topbar_background] = Color3.new(),
        [tokens.text_primary] = Color3.fromRGB(255, 255, 255),
        [tokens.drop_shadow] = Color3.fromRGB(0, 0, 0),
        [tokens.divider] = Color3.fromRGB(255, 255, 255),
        [tokens.stroke_primary] = Color3.fromRGB(255, 255, 255),
        [tokens.tile_image] = Color3.fromRGB(255, 255, 255),
        [tokens.button_background_default] = Color3.fromRGB(16, 16, 16),
        [tokens.button_background_hover] = Color3.fromRGB(29, 28, 28),
        [tokens.button_background_pressed] = Color3.fromRGB(58, 58, 58),
        [tokens.button_text] = Color3.fromRGB(255, 255, 255),
        [tokens.button_border] = Color3.fromRGB(255, 255, 255),
        [tokens.textbox_stroke_hover] = Color3.fromRGB(170, 170, 170),
        [tokens.textbox_stroke_focused] = Color3.fromRGB(124, 207, 255),
    }
}
