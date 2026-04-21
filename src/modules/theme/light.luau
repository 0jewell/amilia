local tokens = require('./tokens')

return {
    name = 'light',

    colors = {
        [tokens.window_background] = Color3.fromRGB(235, 242, 255),
        [tokens.topbar_background] = Color3.fromRGB(213, 219, 230),
        [tokens.text_primary] = Color3.fromRGB(18, 24, 38),
        [tokens.drop_shadow] = Color3.fromRGB(0, 0, 0),
        [tokens.divider] = Color3.fromRGB(18, 24, 38),
        [tokens.stroke_primary] = Color3.fromRGB(18, 24, 38),
        [tokens.tile_image] = Color3.fromRGB(18, 24, 38),
        [tokens.button_background_default] = Color3.fromRGB(214, 224, 240),
        [tokens.button_background_hover] = Color3.fromRGB(188, 202, 224),
        [tokens.button_background_pressed] = Color3.fromRGB(30, 38, 56),
        [tokens.button_text] = Color3.fromRGB(18, 24, 38),
        [tokens.button_border] = Color3.fromRGB(18, 24, 38),
        [tokens.textbox_stroke_hover] = Color3.fromRGB(0, 0, 0),
        [tokens.textbox_stroke_focused] = Color3.fromRGB(124, 207, 255)
    }
}
