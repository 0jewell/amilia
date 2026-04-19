local vide = require('../../roblox_packages/vide')
local source, derive = vide.source, vide.derive

local tokens = require('@self/tokens')
local dark = require('@self/dark')
local light = require('@self/light')

export type token = typeof(tokens.window_background)

export type palette = {
    [token]: Color3
}

export type theme = {
    name: string,
    colors: palette,
}

local current = source(dark)

local function get(): theme
    return current()
end

local function set(next_theme: theme)
    current(next_theme)
end

local function color(token: token): () -> Color3
    return derive(function()
        return current().colors[token]
    end)
end

return {
    tokens = tokens,
    themes = {
        dark = dark,
        light = light,
    },
    current = current,
    get = get,
    set = set,
    color = color,
}
